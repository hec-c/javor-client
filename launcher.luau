local HttpService = game:GetService("HttpService")
local AnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local API = "https://rscg.sannaluppa.com/api/v1"
local IDENTITY_PATH = "Javor/telemetry_identity.json"
local PREFERENCES_PATH = "Javor/loader_preferences.json"
local PENDING_REPORT_PATH = "Javor/pending_loader_report.json"
local DOCK_POSITION_PATH = "Javor/dock_position.json"
local LOADER_VERSION = "secure-v4.17-shared-cascade-production"
local CASCADE_VERSION = "1.4.0"
local CASCADE_URL = "https://github.com/cascadeui/Cascade/releases/download/v1.4.0/dist.luau"
local ENV = (type(getgenv) == "function" and getgenv()) or _G
local LOCK = "__javor_secure_loader_v2"
local IsIOS=false
pcall(function()
	local platform=tostring(UserInputService:GetPlatform())
	IsIOS=string.find(string.upper(platform),"IOS",1,true)~=nil
end)
-- Some iOS executors sandbox GetPlatform(). Touch-only input is a more useful
-- compatibility signal than silently falling into the desktop Cascade path.
if not IsIOS and UserInputService.TouchEnabled==true
	and UserInputService.KeyboardEnabled~=true then
	IsIOS=true
end
local THEMES = {
	{name="Dark Red",color=Color3.fromRGB(224,72,72)},
	{name="Dark Blue",color=Color3.fromRGB(38,135,255)},
	{name="Dark Graphite",color=Color3.fromRGB(160,166,177)},
	{name="Dark Purple",color=Color3.fromRGB(170,112,255)},
	{name="Dark Green",color=Color3.fromRGB(73,190,112)},
	{name="Dark Orange",color=Color3.fromRGB(240,140,70)},
	{name="Dark Pink",color=Color3.fromRGB(230,87,157)},
	{name="Dark Yellow",color=Color3.fromRGB(255,214,10)},
	{name="Light Red",color=Color3.fromRGB(255,59,48)},
	{name="Light Blue",color=Color3.fromRGB(24,112,220)},
	{name="Light Graphite",color=Color3.fromRGB(92,98,110)},
	{name="Light Purple",color=Color3.fromRGB(132,79,214)},
	{name="Light Green",color=Color3.fromRGB(40,205,65)},
	{name="Light Orange",color=Color3.fromRGB(255,149,0)},
	{name="Light Pink",color=Color3.fromRGB(255,45,85)},
	{name="Light Yellow",color=Color3.fromRGB(255,204,0)},
}
local LoaderContext={stage="bootstrap",identity=nil,requestFn=nil,lastResponse=nil}

assert(type(ENV) == "table", "global environment unavailable")
assert(ENV[LOCK] == nil, "loader is already running")
ENV[LOCK] = true
rawset(ENV,"__JAVOR_MAIN_UI_HOLD",true)
local MainBridge={Released=false,Revision=0,Appearance=nil,UiLibrary=nil}
rawset(ENV,"__JAVOR_LOADER_BRIDGE",MainBridge)
local function loadCascadeLibrary()
	local provided=MainBridge.UiLibrary
	if type(provided)=="table" and provided.Name=="Cascade"
		and provided.Version==CASCADE_VERSION and type(provided.Module)=="table"
		and type(provided.Module.New)=="function" then
		return provided.Module
	end
	local compiler=ENV.loadstring or loadstring or load
	assert(type(compiler)=="function","Cascade requires loadstring")
	local cascadeSource=game:HttpGet(CASCADE_URL)
	-- Preserve the synchronous settings callbacks used by the production UI.
	-- Deferred ValueChanged calls can run after config/sync guards are released.
	local callbackPatches
	cascadeSource,callbackPatches=string.gsub(cascadeSource,
		"task%s*%.%s*spawn%s*%(%s*c%s*%.%s*ValueChanged%s*,%s*([%a_][%w_]*)%s*,%s*([%a_][%w_]*)%s*%)",
		"c.ValueChanged(%1,%2)")
	assert(callbackPatches==8,"Cascade settings callback patch failed")
	local dropdownPatches
	cascadeSource,dropdownPatches=string.gsub(cascadeSource,
		"DisplayOrder%s*=%s*201","DisplayOrder=450")
	assert(dropdownPatches==1,"Cascade dropdown layer patch failed")
	local cascadeChunk,compileError=compiler(cascadeSource,"@Javor/Cascade")
	cascadeSource=nil
	assert(type(cascadeChunk)=="function","Cascade compile failed: "..tostring(compileError))
	local Cascade=cascadeChunk()
	assert(type(Cascade)=="table" and type(Cascade.New)=="function","Cascade start failed")
	MainBridge.UiLibrary={Name="Cascade",Version=CASCADE_VERSION,Module=Cascade}
	return Cascade
end
local PreloadedPreferences
do
	local readFile=ENV.readfile or readfile
	local isFile=ENV.isfile or isfile
	if type(readFile)=="function" and type(isFile)=="function" then
		pcall(function()
			if isFile(PREFERENCES_PATH) then
				local saved=HttpService:JSONDecode(readFile(PREFERENCES_PATH))
				if type(saved)=="table" then PreloadedPreferences=saved end
			end
		end)
	end
end
local SkipLauncher=type(PreloadedPreferences)=="table"
	and PreloadedPreferences.setup_complete==true
	and PreloadedPreferences.show_every_time~=true
	or IsIOS
if SkipLauncher then
	local saved=type(PreloadedPreferences)=="table" and PreloadedPreferences or {}
	local appearance={
		theme=tostring(saved.theme or "Dark Red"),
		scale=math.clamp(tonumber(saved.scale) or 1,0.7,1.3),
		transparency=math.clamp(tonumber(saved.transparency) or 0,0,0.6),
		blur=saved.blur==true,
		shadow=saved.shadow~=false,
		setup_complete=true,show_every_time=false,
		menu_style=(IsIOS or saved.menu_style=="Legacy") and "Legacy" or "Cascade",
	}
	rawset(ENV,"__JAVOR_BOOT_THEME",appearance.theme)
	rawset(ENV,"__JAVOR_BOOT_APPEARANCE",appearance)
	MainBridge.Appearance=appearance
	MainBridge.Revision+=1
end

-- This intentionally lives in the loader rather than the main script: it can
-- render before authentication, downloading and compilation have finished.
-- The small public API is also the extension point for future loader stages.
local function createBootstrap()
	local previous=rawget(ENV,"__javor_bootstrap_ui")
	if type(previous)=="table" and type(previous.Destroy)=="function" then
		pcall(previous.Destroy,previous)
	end

	local Cascade=loadCascadeLibrary()

	local function themeIndex(name)
		for index,theme in ipairs(THEMES) do
			if theme.name==name then return index end
		end
		return 1
	end
	local preferences={version=5,theme="Dark Red",scale=1,transparency=0,blur=false,
		shadow=true,setup_complete=false,show_every_time=false,menu_style="Cascade"}
	local readFile=ENV.readfile or readfile
	local isFile=ENV.isfile or isfile
	if type(readFile)=="function" and type(isFile)=="function" then
		pcall(function()
			if not isFile(PREFERENCES_PATH) then return end
			local saved=HttpService:JSONDecode(readFile(PREFERENCES_PATH))
			if type(saved)=="table" then
				preferences.theme=tostring(saved.theme or preferences.theme)
				-- v2 used a self-resizing slider and could persist a value that was
				-- never actually applied. Reset that stale value once during migration.
				if tonumber(saved.version)>=3 then
					preferences.scale=math.clamp(tonumber(saved.scale) or preferences.scale,0.7,1.3)
				end
				preferences.transparency=math.clamp(tonumber(saved.transparency) or preferences.transparency,0,0.6)
				preferences.blur=saved.blur==true
				preferences.shadow=saved.shadow~=false
				preferences.setup_complete=saved.setup_complete==true
				preferences.show_every_time=saved.show_every_time==true
				preferences.menu_style=saved.menu_style=="Legacy" and "Legacy" or "Cascade"
			end
		end)
	end
	local selectedThemeIndex=themeIndex(preferences.theme)
	local selectedTheme=THEMES[selectedThemeIndex]
	preferences.theme=selectedTheme.name
	local function cascadePreset(name)
		local words={}
		for word in string.gmatch(name or "","%S+") do words[#words+1]=word end
		return words[1] or "Dark",words[2] or "Red"
	end
	local baseName,accentName=cascadePreset(selectedTheme.name)
	local App=Cascade.New({
		WindowPill=false,
		Theme=Cascade.Themes[baseName] or Cascade.Themes.Dark,
		Accent=Cascade.Accents[accentName] or Cascade.Accents.Red,
	})
	local loaderRoot=App.__instance or App
	pcall(function()
		loaderRoot.Name="JavorLoader"
		loaderRoot.DisplayOrder=250
		loaderRoot.Enabled=true
	end)
	local Window=App:Window({
		Title="Javor",
		Subtitle="Loader",
		Searching=false,
		Draggable=true,
		Resizable=true,
		CanExit=false,
		CanMinimize=false,
		CanZoom=true,
		Dropshadow=preferences.shadow,
		UIBlur=preferences.blur,
		Size=UDim2.fromOffset(680,460),
	})
	local camera=workspace.CurrentCamera
	local viewport=camera and camera.ViewportSize or Vector2.new(784,544)
	local fitScale=math.clamp(math.min((viewport.X-24)/680,(viewport.Y-24)/460),0.52,1.3)
	local wantedScale=math.min(preferences.scale,fitScale)
	if Window.Structures and Window.Structures.Scale then Window.Structures.Scale.Scale=wantedScale end

	local sidebar=Window:Section({Title="JAVOR",Disclosure=false,Expanded=true})
	local startupTab=sidebar:Tab({
		Title="Startup",Icon=Cascade.Symbols.squareStack3dUp,Selected=true,
	})

	local localPlayer=Players.LocalPlayer
	local playerName=localPlayer and
		((localPlayer.DisplayName and localPlayer.DisplayName~="" and localPlayer.DisplayName)
			or localPlayer.Name) or "player"
	local welcomeSection=startupTab:PageSection({
		Title="Welcome, "..tostring(playerName),
		Subtitle="Review the status, then load the main script.",
	})
	local startupForm=welcomeSection:Form()
	local stageRow=startupForm:Row({SearchIndex="startup status error stage"})
	local stageStack=stageRow:Left():TitleStack({
		Title="Ready",
		Subtitle="Waiting for confirmation.",
	})
	local statusLabel=stageRow:Right():Label({Text="Waiting",TextSize=14,TextTransparency=0})
	local progressRow=startupForm:Row({SearchIndex="startup progress"})
	progressRow:Left():TitleStack({
		Title="Progress",Subtitle="Current launch stage",
	})
	local progressLabel=progressRow:Right():Label({Text="0%",TextSize=14,TextTransparency=0})
	local launchRow=startupForm:Row({SearchIndex="start launch continue"})
	launchRow:Left():TitleStack({
		Title="Main script",Subtitle="Nothing runs until you confirm",
	})
	local launchControls=launchRow:Right()
	local startButton

	local baseNames={"Dark","Light"}
	local accentNames={"Red","Blue","Graphite","Purple","Green","Orange","Pink","Yellow"}
	local scaleNames={"70%","80%","90%","100%","110%","120%","130%"}
	local scaleValues={0.7,0.8,0.9,1,1.1,1.2,1.3}
	local appearanceSection=startupTab:PageSection({
		Title="Appearance",Subtitle="Applied to the loader and main menu.",
	})
	local appearanceForm=appearanceSection:Form()
	local themeRow=appearanceForm:Row({SearchIndex="theme appearance light dark"})
	themeRow:Left():TitleStack({
		Title="Theme",Subtitle="Dark or light interface",
	})
	local accentRow=appearanceForm:Row({SearchIndex="accent color red blue graphite purple green orange pink"})
	accentRow:Left():TitleStack({
		Title="Accent",Subtitle="Interface highlight color",
	})
	local scaleRow=appearanceForm:Row({SearchIndex="scale size interface"})
	scaleRow:Left():TitleStack({Title="Scale",Subtitle="Overall interface size"})
	local transparencyRow=appearanceForm:Row({SearchIndex="transparency opacity background"})
	transparencyRow:Left():TitleStack({Title="Transparency",Subtitle="Window background transparency"})
	local blurRow=appearanceForm:Row({SearchIndex="glass blur effect"})
	blurRow:Left():TitleStack({Title="Glass blur",Subtitle="Blur the game behind the window"})
	local shadowRow=appearanceForm:Row({SearchIndex="drop shadow effect"})
	shadowRow:Left():TitleStack({Title="Drop shadow",Subtitle="Window depth effect"})
	local styleRow=appearanceForm:Row({SearchIndex="menu style cascade legacy interface"})
	styleRow:Left():TitleStack({Title="Menu style",Subtitle="Cascade or previous interface"})
	local themePopup,accentPopup
	local scalePopup,transparencySlider,blurToggle,shadowToggle,stylePopup

	local errorSection=startupTab:PageSection({
		Title="Launch error",Subtitle="The loader will remain open.",Visible=false,
	})
	local errorForm=errorSection:Form()
	local errorRow=errorForm:Row({SearchIndex="error details technical"})
	local errorStack=errorRow:Left():TitleStack({Title="Unknown error",Subtitle="No details"})
	local copyError=errorRow:Right():Button({
		Label="Copy error",State="Destructive",Visible=false,
		Pushed=function()
			local clipboard=ENV.setclipboard or ENV.toclipboard or setclipboard or toclipboard
			if type(clipboard)=="function" then
				pcall(clipboard,tostring(LoaderContext.error or "unknown loader failure"))
			end
		end,
	})

	local function savePreferences()
		local writeFile=ENV.writefile or writefile
		local makeFolder=ENV.makefolder or makefolder
		if type(writeFile)~="function" then return false end
		return pcall(function()
			if type(makeFolder)=="function" then pcall(makeFolder,"Javor") end
			writeFile(PREFERENCES_PATH,HttpService:JSONEncode(preferences))
		end)
	end
	local saveRevision=0
	local function scheduleSave()
		saveRevision+=1
		local revision=saveRevision
		task.delay(0.3,function()
			if revision==saveRevision then savePreferences() end
		end)
	end
	local function explainFailure(message)
		local value=string.lower(tostring(message or ""))
		if string.find(value,"could not resolve host",1,true) or string.find(value,"dns",1,true) then
			return "Javor API could not be resolved. Check DNS, VPN, or system proxy."
		elseif string.find(value,"transfer closed",1,true) or string.find(value,"outstanding read",1,true) then
			return "The connection closed during download. This is usually a temporary proxy issue."
		elseif string.find(value,"http 401",1,true) then
			return "Authorization was rejected. The local profile will be refreshed on the next launch."
		elseif string.find(value,"http 403",1,true) then
			return "The server rejected the session or build. Use the original launch command."
		elseif string.find(value,"http 5",1,true) then
			return "Javor API is temporarily unavailable. Try again shortly."
		elseif string.find(value,"loadstring",1,true) then
			return "The executor does not provide a compatible Luau compiler."
		elseif string.find(value,"hwid",1,true) then
			return "The executor did not provide an identifier for the secure session."
		elseif string.find(value,"compile failed",1,true) then
			return "The build could not be compiled by this executor."
		end
		return "An unexpected launch error occurred."
	end

	local api={
		Version=3,Root=App.__instance or App,Card=Window,App=App,Window=Window,
		State="greeting",Theme=selectedTheme.name,
		ShownAt=os.clock(),MinimumVisibleTime=1.1,Closing=false,Closed=false,
		StartRequested=false,Appearance=preferences,
	}
	local function applyProgressContrast()
		local controls=App.Theme and App.Theme.Controls
		local baseNameNow=(preferences.theme:match("^(%S+)")) or "Dark"
		local accentState=controls and (baseNameNow=="Light" and controls.Selection or controls.SwitchAccent)
		local accentColor=accentState and accentState[1] and accentState[1].Value
		local contrastColor=baseNameNow=="Light" and Color3.fromRGB(18,20,24)
			or Color3.fromRGB(255,255,255)
		pcall(function()
			stageStack.Structures.Title.TextTransparency=0
			stageStack.Structures.Title.TextSize=16
			stageStack.Structures.Subtitle.TextTransparency=0.05
			if typeof(accentColor)=="Color3" then
				stageStack.Structures.Title.TextColor3=accentColor
			end
			statusLabel.TextColor3=contrastColor
			progressLabel.TextColor3=contrastColor
			statusLabel.TextTransparency=0
			progressLabel.TextTransparency=0
		end)
	end
	function api:PublishAppearance()
		local appearance={
			theme=preferences.theme,scale=preferences.scale,
			transparency=preferences.transparency,blur=preferences.blur,shadow=preferences.shadow,
			setup_complete=preferences.setup_complete==true,
			show_every_time=preferences.show_every_time==true,
			menu_style=preferences.menu_style,
		}
		rawset(ENV,"__JAVOR_BOOT_APPEARANCE",appearance)
		MainBridge.Appearance=appearance
		MainBridge.Revision+=1
	end
	function api:ApplyAppearance(persist)
		if self.Closed then return end
		pcall(function()
			if Window.Dropshadow~=preferences.shadow then Window.Dropshadow=preferences.shadow end
			if Window.UIBlur~=preferences.blur then Window.UIBlur=preferences.blur end
			local scale=Window.Structures and Window.Structures.Scale
			if scale then
				scale.Scale=Window.Maximized==true and 1 or preferences.scale
			end
		end)
		task.defer(function()
			pcall(function()
				local body=Window.Structures and Window.Structures.Body
				if body then body.BackgroundTransparency=preferences.transparency end
			end)
		end)
		self:PublishAppearance()
		if persist~=false then scheduleSave() end
	end
	function api:SetGreeting(title,subtitle)
		if self.Closed then return end
		if title~=nil then welcomeSection.Title=tostring(title) end
		if subtitle~=nil then welcomeSection.Subtitle=tostring(subtitle) end
		self.State="greeting"
	end
	function api:SetStatus(text)
		if self.Closed then return end
		stageStack.Subtitle=tostring(text or "")
		self.State="status"
	end
	function api:SetStage(title,detail,progress)
		if self.Closed then return end
		if title~=nil then stageStack.Title=tostring(title) end
		if detail~=nil then stageStack.Subtitle=tostring(detail) end
		self.State="loading"
		statusLabel.Text=(tonumber(progress) or 0)>=1 and "Ready" or "Loading"
		if progress~=nil then self:SetProgress(progress) end
		applyProgressContrast()
	end
	function api:SetProgress(value)
		if self.Closed or value==nil then return end
		value=math.clamp(tonumber(value) or 0,0,1)
		progressLabel.Text=tostring(math.floor(value*100+0.5)).."%"
		applyProgressContrast()
	end
	function api:SetAccent(color)
		if self.Closed or typeof(color)~="Color3" then return end
	end
	function api:SetTheme(themeName,persist)
		if self.Closed then return false end
		selectedThemeIndex=themeIndex(themeName)
		local theme=THEMES[selectedThemeIndex]
		local nextBase,nextAccent=cascadePreset(theme.name)
		self.Theme=theme.name
		preferences.theme=theme.name
		App.Theme=Cascade.Themes[nextBase] or Cascade.Themes.Dark
		App.Accent=Cascade.Accents[nextAccent] or Cascade.Accents.Red
		task.defer(applyProgressContrast)
		rawset(ENV,"__JAVOR_BOOT_THEME",theme.name)
		local baseIndex=table.find(baseNames,nextBase) or 1
		local allowedAccents=accentNames
		local accentIndex=table.find(allowedAccents,nextAccent) or 1
		if themePopup then
			themePopup.Label=nextBase
			if themePopup.Value~=baseIndex then themePopup.Value=baseIndex end
		end
		if accentPopup then
			accentPopup.Options=allowedAccents
			accentPopup.Label=nextAccent
			if accentPopup.Value~=accentIndex then accentPopup.Value=accentIndex end
		end
		self:ApplyAppearance(persist)
		return true
	end
	function api:RequestStart()
		if self.Closed or self.StartRequested then return end
		self.StartRequested=true
		preferences.setup_complete=true
		savePreferences()
		self.State="confirmed"
		if startButton then
			startButton.Label="Starting..."
			startButton.Active=false
		end
		stageStack.Title="Confirmed"
		stageStack.Subtitle="Checking the environment and connecting to Javor API."
		statusLabel.Text="Queued"
	end
	function api:WaitForStart()
		while not self.StartRequested and not self.Closed do task.wait(0.05) end
		return self.StartRequested and not self.Closed
	end
	function api:CycleTheme(direction)
		if self.Closed then return end
		selectedThemeIndex=((selectedThemeIndex-1+(direction or 1))%#THEMES)+1
		self:SetTheme(THEMES[selectedThemeIndex].name,true)
	end
	function api:Fail(message,reported)
		if self.Closed then return end
		self.State="error"
		statusLabel.Text="Error"
		stageStack.Title="Javor did not start"
		stageStack.Subtitle=explainFailure(message)
		errorSection.Visible=true
		errorStack.Title="Error · "..tostring(LoaderContext.stage or "unknown")
		errorStack.Subtitle=tostring(message or "Unknown error"):gsub("%s+"," "):sub(1,500)
		copyError.Visible=type(ENV.setclipboard or ENV.toclipboard or setclipboard or toclipboard)=="function"
		self:SetProgress(nil)
		pcall(function()
			App:Notification({App="JAVOR",Title="Launch failed",
				Subtitle=explainFailure(message),Icon=Cascade.Symbols.exclamationmarkTriangle,
				Duration=8})
		end)
	end
	function api:Close(immediate)
		if self.Closed or self.Closing then return end
		if not immediate then
			local remaining=self.MinimumVisibleTime-(os.clock()-self.ShownAt)
			if remaining>0 then
				self.Closing=true
				task.delay(remaining,function() self.Closing=false;self:Close(false) end)
				return
			end
		end
		self.Closed=true
		local function destroy()
			local root=App.__instance or App
			if root and root.Destroy then pcall(root.Destroy,root) end
			if rawget(ENV,"__javor_bootstrap_ui")==self then rawset(ENV,"__javor_bootstrap_ui",nil) end
			if rawget(ENV,"__JAVOR_LOADER_BRIDGE")==MainBridge then
				rawset(ENV,"__JAVOR_LOADER_BRIDGE",nil)
			end
			rawset(ENV,"__JAVOR_BOOT_THEME",nil)
			rawset(ENV,"__JAVOR_BOOT_APPEARANCE",nil)
		end
		if immediate then destroy();return end
		pcall(function() Window.Minimized=true end)
		task.delay(0.28,destroy)
	end
	api.Destroy=function(self) self:Close(true) end

	themePopup=themeRow:Right():PullDownButton({
		Options=baseNames,Value=table.find(baseNames,baseName) or 1,Label=baseName,
		ValueChanged=function(self,index)
			local nextBase=self.Options and self.Options[index]
			if not nextBase then return end
			self.Label=nextBase
			local allowed=accentNames
			local currentAccent=(api.Theme:match("%s+(.+)$")) or "Red"
			if not table.find(allowed,currentAccent) then currentAccent=allowed[1] end
			api:SetTheme(nextBase.." "..currentAccent,true)
		end,
	})
	local initialAllowed=accentNames
	accentPopup=accentRow:Right():PullDownButton({
		Options=initialAllowed,Value=table.find(initialAllowed,accentName) or 1,Label=accentName,
		ValueChanged=function(self,index)
			local nextAccent=self.Options and self.Options[index]
			local currentBase=(api.Theme:match("^(%S+)")) or "Dark"
			if nextAccent then self.Label=nextAccent;api:SetTheme(currentBase.." "..nextAccent,true) end
		end,
	})
	local initialScaleIndex=1
	local closestScaleDistance=math.huge
	for index,value in ipairs(scaleValues) do
		local distance=math.abs(value-preferences.scale)
		if distance<closestScaleDistance then initialScaleIndex=index;closestScaleDistance=distance end
	end
	scalePopup=scaleRow:Right():PullDownButton({
		Options=scaleNames,Value=initialScaleIndex,Label=scaleNames[initialScaleIndex],
		ValueChanged=function(self,index)
			self.Label=scaleNames[index] or "100%"
			preferences.scale=scaleValues[index] or 1
			api:ApplyAppearance(true)
		end,
	})
	transparencySlider=transparencyRow:Right():Slider({
		Minimum=0,Maximum=0.6,Value=preferences.transparency,
		ValueChanged=function(_,value)
			preferences.transparency=math.clamp(tonumber(value) or 0,0,0.6)
			api:ApplyAppearance(true)
		end,
	})
	blurToggle=blurRow:Right():Toggle({
		Value=preferences.blur,
		ValueChanged=function(_,value)
			preferences.blur=value==true
			api:ApplyAppearance(true)
		end,
	})
	shadowToggle=shadowRow:Right():Toggle({
		Value=preferences.shadow,
		ValueChanged=function(_,value)
			preferences.shadow=value==true
			api:ApplyAppearance(true)
		end,
	})
	stylePopup=styleRow:Right():PullDownButton({
		Options={"Cascade","Legacy"},
		Value=preferences.menu_style=="Legacy" and 2 or 1,
		Label=preferences.menu_style,
		ValueChanged=function(self,index)
			local style=(index==2) and "Legacy" or "Cascade"
			preferences.menu_style=style
			local label=self.Structures and self.Structures.CurrentTab
			local target=label
			if type(label)=="table" then
				local ok,value=pcall(function() return label.__instance end)
				if ok and typeof(value)=="Instance" then target=value end
			end
			pcall(function() target.Visible=true;target.Text=style end)
			scheduleSave()
			api:PublishAppearance()
		end,
	})
	startButton=launchControls:Button({
		Label="Load main script",State="Primary",
		Pushed=function() api:RequestStart() end,
	})
	local windowControls=Window.Structures and Window.Structures.WindowControls
	local zoomButton=windowControls and windowControls.Zoom
	if zoomButton and zoomButton.MouseButton1Click then
		zoomButton.MouseButton1Click:Connect(function()
			task.defer(function() api:ApplyAppearance(false) end)
		end)
	end
	api:SetTheme(selectedTheme.name,false)
	api:ApplyAppearance(false)
	applyProgressContrast()
	rawset(ENV,"__javor_bootstrap_ui",api)
	return api
end

local function createSimpleBootstrap()
	local previous=rawget(ENV,"__javor_bootstrap_ui")
	if type(previous)=="table" and type(previous.Destroy)=="function" then
		pcall(previous.Destroy,previous)
	end
	local player=Players.LocalPlayer
	local playerGui=player and player:FindFirstChildOfClass("PlayerGui")
	if not playerGui then return nil end
	local gui=Instance.new("ScreenGui")
	gui.Name="JavorLoader"
	gui.ResetOnSpawn=false
	gui.IgnoreGuiInset=true
	gui.DisplayOrder=10000
	gui.Parent=playerGui
	local frame=Instance.new("Frame")
	frame.AnchorPoint=Vector2.new(0.5,0)
	frame.Position=UDim2.new(0.5,0,0,24)
	frame.Size=UDim2.fromOffset(300,82)
	frame.BackgroundColor3=Color3.fromRGB(12,14,18)
	frame.BackgroundTransparency=0.08
	frame.BorderSizePixel=0
	frame.Parent=gui
	local corner=Instance.new("UICorner")
	corner.CornerRadius=UDim.new(0,10)
	corner.Parent=frame
	local stroke=Instance.new("UIStroke")
	stroke.Color=Color3.fromRGB(224,72,72)
	stroke.Thickness=1
	stroke.Transparency=0.15
	stroke.Parent=frame
	local title=Instance.new("TextLabel")
	title.BackgroundTransparency=1
	title.Position=UDim2.fromOffset(14,10)
	title.Size=UDim2.new(1,-28,0,22)
	title.Font=Enum.Font.GothamBold
	title.TextSize=15
	title.TextColor3=Color3.fromRGB(255,255,255)
	title.TextXAlignment=Enum.TextXAlignment.Left
	title.Text="Javor"
	title.Parent=frame
	local status=Instance.new("TextLabel")
	status.BackgroundTransparency=1
	status.Position=UDim2.fromOffset(14,34)
	status.Size=UDim2.new(1,-28,0,18)
	status.Font=Enum.Font.GothamMedium
	status.TextSize=12
	status.TextColor3=Color3.fromRGB(220,225,235)
	status.TextXAlignment=Enum.TextXAlignment.Left
	status.Text="Loading"
	status.Parent=frame
	local progress=Instance.new("TextLabel")
	progress.BackgroundTransparency=1
	progress.Position=UDim2.fromOffset(14,56)
	progress.Size=UDim2.new(1,-28,0,16)
	progress.Font=Enum.Font.GothamBold
	progress.TextSize=12
	progress.TextColor3=Color3.fromRGB(224,72,72)
	progress.TextXAlignment=Enum.TextXAlignment.Left
	progress.Text="0%"
	progress.Parent=frame
	local api={Theme="Dark Red",Appearance=MainBridge.Appearance,Closed=false}
	function api:SetStage(stage,detail,value)
		if self.Closed then return end
		title.Text=tostring(stage or "Javor")
		status.Text=tostring(detail or "")
		if value~=nil then
			progress.Text=tostring(math.floor(math.clamp(tonumber(value) or 0,0,1)*100+0.5)).."%"
		end
	end
	function api:Fail(message)
		if self.Closed then return end
		title.Text="Javor did not start"
		status.Text=tostring(message or "unknown error"):gsub("%s+"," "):sub(1,140)
		progress.Text="Error"
	end
	function api:PublishAppearance() end
	function api:Close()
		if self.Closed then return end
		self.Closed=true
		if gui then pcall(function() gui:Destroy() end) end
		if rawget(ENV,"__javor_bootstrap_ui")==self then rawset(ENV,"__javor_bootstrap_ui",nil) end
	end
	api.Destroy=api.Close
	rawset(ENV,"__javor_bootstrap_ui",api)
	return api
end

-- A loader-owned control survives the hand-off to the main chunk. It provides
-- a visible recovery path on hosts where the chunk executes but its GUI tree is
-- hidden, reparented or created before PlayerGui is ready.
local function createControlDock()
	local previous=rawget(ENV,"__javor_control_dock")
	if type(previous)=="table" and type(previous.Destroy)=="function" then
		pcall(previous.Destroy,previous)
	end
	local player=Players.LocalPlayer
	local playerGui=player and player:FindFirstChildOfClass("PlayerGui")
	if not playerGui then return nil end
	local gui=Instance.new("ScreenGui")
	gui.Name="JavorControlDock"
	gui.ResetOnSpawn=false
	gui.IgnoreGuiInset=true
	gui.DisplayOrder=100000
	gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
	gui.Parent=playerGui
	local appearance=MainBridge.Appearance or rawget(ENV,"__JAVOR_BOOT_APPEARANCE")
	local themeName=type(appearance)=="table" and appearance.theme or "Dark Red"
	local accent=Color3.fromRGB(224,72,72)
	for _,theme in ipairs(THEMES) do
		if theme.name==themeName then accent=theme.color;break end
	end
	local dockX,dockY=12,54
	local readFile=ENV.readfile or readfile
	local isFile=ENV.isfile or isfile
	if type(readFile)=="function" and type(isFile)=="function" then
		pcall(function()
			if isFile(DOCK_POSITION_PATH) then
				local saved=HttpService:JSONDecode(readFile(DOCK_POSITION_PATH))
				dockX=tonumber(saved.x) or dockX
				dockY=tonumber(saved.y) or dockY
			end
		end)
	end
	local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.zero
	if viewport.X>120 and viewport.Y>70 then
		dockX=math.clamp(dockX,8,viewport.X-100)
		dockY=math.clamp(dockY,8,viewport.Y-48)
	end
	local button=Instance.new("TextButton")
	button.Name="OpenJavor"
	button.AnchorPoint=Vector2.zero
	button.Position=UDim2.fromOffset(dockX,dockY)
	button.Size=UDim2.fromOffset(92,40)
	button.BackgroundColor3=Color3.fromRGB(13,17,24)
	button.BackgroundTransparency=0.08
	button.BorderSizePixel=0
	button.Text=""
	button.TextColor3=Color3.fromRGB(255,255,255)
	button.TextSize=13
	button.Font=Enum.Font.GothamBold
	button.AutoButtonColor=true
	button.Active=true
	button.ZIndex=100
	button.Parent=gui
	local corner=Instance.new("UICorner")
	corner.CornerRadius=UDim.new(0,11)
	corner.Parent=button
	local stroke=Instance.new("UIStroke")
	stroke.Color=accent
	stroke.Thickness=1.5
	stroke.Transparency=0.16
	stroke.Parent=button
	local accentBar=Instance.new("Frame")
	accentBar.Position=UDim2.fromOffset(10,11)
	accentBar.Size=UDim2.fromOffset(3,18)
	accentBar.BackgroundColor3=accent
	accentBar.BorderSizePixel=0
	accentBar.ZIndex=101
	accentBar.Parent=button
	local accentCorner=Instance.new("UICorner")
	accentCorner.CornerRadius=UDim.new(1,0)
	accentCorner.Parent=accentBar
	local caption=Instance.new("TextLabel")
	caption.BackgroundTransparency=1
	caption.Position=UDim2.fromOffset(20,0)
	caption.Size=UDim2.new(1,-26,1,0)
	caption.Text="JAVOR"
	caption.TextColor3=Color3.fromRGB(242,245,250)
	caption.TextSize=13
	caption.Font=Enum.Font.GothamBold
	caption.TextXAlignment=Enum.TextXAlignment.Left
	caption.ZIndex=101
	caption.Parent=button
	local status=Instance.new("TextLabel")
	status.AnchorPoint=Vector2.zero
	status.Position=UDim2.fromOffset(dockX+100,dockY)
	status.Size=UDim2.fromOffset(230,40)
	status.BackgroundColor3=Color3.fromRGB(12,14,18)
	status.BackgroundTransparency=0.12
	status.BorderSizePixel=0
	status.Text="Preparing Javor..."
	status.TextColor3=Color3.fromRGB(240,242,248)
	status.TextSize=12
	status.Font=Enum.Font.GothamMedium
	status.TextWrapped=true
	status.ZIndex=100
	status.Parent=gui
	local statusCorner=Instance.new("UICorner")
	statusCorner.CornerRadius=UDim.new(0,9)
	statusCorner.Parent=status
	local connections={}
	local dragging=false
	local dragPress=nil
	local dragOrigin=Vector2.zero
	local dragButtonOrigin=Vector2.zero
	local dragMoved=false
	local suppressUntil=0
	local function bind(signal,callback)
		local connection=signal:Connect(callback)
		connections[#connections+1]=connection
		return connection
	end
	local function positionStatus()
		local x,y=button.Position.X.Offset,button.Position.Y.Offset
		local currentViewport=workspace.CurrentCamera and
			workspace.CurrentCamera.ViewportSize or Vector2.zero
		local statusX=x+100
		if currentViewport.X>0 and statusX+230>currentViewport.X-8 then
			statusX=math.max(8,x-238)
		end
		status.Position=UDim2.fromOffset(statusX,y)
	end
	local function saveDockPosition()
		local writeFile=ENV.writefile or writefile
		local makeFolder=ENV.makefolder or makefolder
		if type(writeFile)~="function" then return end
		pcall(function()
			if type(makeFolder)=="function" then pcall(makeFolder,"Javor") end
			writeFile(DOCK_POSITION_PATH,HttpService:JSONEncode({
				x=button.Position.X.Offset,y=button.Position.Y.Offset}))
		end)
	end
	positionStatus()
	local api={Gui=gui,Status=status,Button=button,Stroke=stroke,
		AccentBar=accentBar,Accent=accent,Ready=false,Connections=connections}
	function api:SetAccent(color)
		if typeof(color)~="Color3" then return end
		self.Accent=color
		self.Stroke.Color=color
		self.AccentBar.BackgroundColor3=color
	end
	function api:SetStatus(message,isError)
		if not self.Gui or self.Gui.Parent==nil then return end
		self.Status.Text=tostring(message or "")
		self.Status.TextColor3=isError and Color3.fromRGB(255,125,125)
			or Color3.fromRGB(240,242,248)
		self.Stroke.Color=isError and Color3.fromRGB(255,92,92) or self.Accent
		self.Status.Visible=true
		positionStatus()
	end
	function api:Invoke(forceVisible)
		if not self.Ready then
			self:SetStatus("Javor is still loading...",false)
			return false
		end
		local control=rawget(ENV,"__JAVOR_MAIN_TOGGLE")
		local reveal=rawget(ENV,"__JAVOR_MAIN_REVEAL")
		local target=type(control)=="function" and control or reveal
		if type(target)~="function" then
			self:SetStatus("Main UI bridge is missing",true)
			return false
		end
		local ok,result,detail=pcall(target,forceVisible)
		if not ok or result==false then
			self:SetStatus("Main UI error: "..tostring(ok and detail or result),true)
			return false
		end
		self.Status.Visible=false
		return true
	end
	function api:Destroy()
		for _,connection in ipairs(self.Connections or {}) do
			pcall(function() connection:Disconnect() end)
		end
		if self.Gui then pcall(function() self.Gui:Destroy() end) end
		if rawget(ENV,"__javor_control_dock")==self then
			rawset(ENV,"__javor_control_dock",nil)
		end
	end
	bind(button.InputBegan,function(input)
		if input.UserInputType~=Enum.UserInputType.MouseButton1 and
			input.UserInputType~=Enum.UserInputType.Touch then return end
		dragging=true
		dragPress=input
		dragOrigin=Vector2.new(input.Position.X,input.Position.Y)
		dragButtonOrigin=Vector2.new(button.Position.X.Offset,button.Position.Y.Offset)
		dragMoved=false
	end)
	bind(UserInputService.InputChanged,function(input)
		if not dragging or not dragPress then return end
		local usable=(dragPress.UserInputType==Enum.UserInputType.Touch and input==dragPress)
			or (dragPress.UserInputType==Enum.UserInputType.MouseButton1 and
				input.UserInputType==Enum.UserInputType.MouseMovement)
		if not usable then return end
		local point=Vector2.new(input.Position.X,input.Position.Y)
		local delta=point-dragOrigin
		if delta.Magnitude>=6 then dragMoved=true;suppressUntil=os.clock()+0.35 end
		if not dragMoved then return end
		local currentViewport=workspace.CurrentCamera and
			workspace.CurrentCamera.ViewportSize or Vector2.new(1920,1080)
		local x=math.clamp(dragButtonOrigin.X+delta.X,8,math.max(8,currentViewport.X-100))
		local y=math.clamp(dragButtonOrigin.Y+delta.Y,8,math.max(8,currentViewport.Y-48))
		button.Position=UDim2.fromOffset(math.floor(x+0.5),math.floor(y+0.5))
		positionStatus()
	end)
	bind(UserInputService.InputEnded,function(input)
		if not dragging or not dragPress then return end
		local ended=input==dragPress or
			(dragPress.UserInputType==Enum.UserInputType.MouseButton1 and
			 input.UserInputType==Enum.UserInputType.MouseButton1)
		if not ended then return end
		dragging=false
		dragPress=nil
		if dragMoved then saveDockPosition() end
	end)
	bind(button.Activated,function()
		if os.clock()<suppressUntil then return end
		api:Invoke(nil)
	end)
	rawset(ENV,"__javor_control_dock",api)
	return api
end

local bootstrapOk,Bootstrap=true,nil
if IsIOS then
	bootstrapOk,Bootstrap=pcall(createSimpleBootstrap)
	if not bootstrapOk then Bootstrap=nil end
elseif not SkipLauncher then
	bootstrapOk,Bootstrap=pcall(createBootstrap)
	if not bootstrapOk then Bootstrap=nil end
elseif type(MainBridge.Appearance)=="table" and MainBridge.Appearance.menu_style~="Legacy" then
	bootstrapOk=pcall(loadCascadeLibrary)
end

local ControlDock=createControlDock()
local function ensureControlDock()
	if ControlDock and ControlDock.Gui and ControlDock.Gui.Parent~=nil then
		return ControlDock
	end
	ControlDock=createControlDock()
	return ControlDock
end

local function loaderStage(id,title,detail,progress)
	LoaderContext.stage=tostring(id or "unknown")
	local dock=ensureControlDock()
	if dock then
		local percent=progress~=nil and
			(tostring(math.floor(math.clamp(tonumber(progress) or 0,0,1)*100+0.5)).."% - ") or ""
		dock:SetStatus(percent..tostring(title or detail or id or "Loading"),false)
	end
	if Bootstrap and type(Bootstrap.SetStage)=="function" then
		pcall(Bootstrap.SetStage,Bootstrap,title,detail,progress)
	end
end

local function executorInfo()
	local identify=ENV.identifyexecutor or ENV.getexecutorname or identifyexecutor or getexecutorname
	if type(identify)=="function" then
		local packed=table.pack(pcall(identify))
		if packed[1] then
			return tostring(packed[2] or "unknown"),tostring(packed[3] or "")
		end
	end
	return "unknown",""
end

local function loaderReport(message)
	local player=Players.LocalPlayer
	local executorName,executorVersion=executorInfo()
	return {
		loader_version=LOADER_VERSION,
		stage=LoaderContext.stage,
		error=tostring(message or "unknown loader failure"):sub(1,4000),
		http_status=tonumber(LoaderContext.lastResponse),
		client_time=os.time(),
		selected_theme=Bootstrap and Bootstrap.Theme or rawget(ENV,"__JAVOR_BOOT_THEME"),
		place={id=game.PlaceId,universe_id=game.GameId,version=game.PlaceVersion},
		player={user_id=player and player.UserId or nil},
		executor={name=executorName,version=executorVersion},
		capabilities={
			request=type(LoaderContext.requestFn)=="function",
			loadstring=type(ENV.loadstring or loadstring or load)=="function",
			filesystem=type(ENV.writefile or writefile)=="function",
			gethui=type(ENV.gethui or gethui)=="function",
			clipboard=type(ENV.setclipboard or setclipboard)=="function",
		},
	}
end

local function writePendingReport(payload)
	local writeFile=ENV.writefile or writefile
	local makeFolder=ENV.makefolder or makefolder
	if type(writeFile)~="function" then return false end
	return pcall(function()
		if type(makeFolder)=="function" then pcall(makeFolder,"Javor") end
		writeFile(PENDING_REPORT_PATH,HttpService:JSONEncode(payload))
	end)
end

local function deletePendingReport()
	local deleteFile=ENV.delfile or delfile
	local isFile=ENV.isfile or isfile
	if type(deleteFile)~="function" then return end
	pcall(function()
		if type(isFile)~="function" or isFile(PENDING_REPORT_PATH) then
			deleteFile(PENDING_REPORT_PATH)
		end
	end)
end

local function sendLoaderReport(payload)
	local requestFn=LoaderContext.requestFn
	local identity=LoaderContext.identity
	if type(requestFn)~="function" or type(identity)~="table" or
		type(identity.client_token)~="string" then return false end
	local ok,response=pcall(requestFn,{
		Url=API.."/loader-report",Method="POST",
		Headers={
			["Content-Type"]="application/json",
			["Authorization"]="Bearer "..identity.client_token,
			["X-Device-Key"]=tostring(identity.device_key or ""),
		},
		Body=HttpService:JSONEncode(payload),
	})
	if not ok or type(response)~="table" then return false end
	local status=tonumber(response.StatusCode or response.Status or response.status)
	return status==201
end

local function flushPendingReport()
	local readFile=ENV.readfile or readfile
	local isFile=ENV.isfile or isfile
	if type(readFile)~="function" or type(isFile)~="function" then return false end
	local ok,payload=pcall(function()
		if not isFile(PENDING_REPORT_PATH) then return nil end
		return HttpService:JSONDecode(readFile(PENDING_REPORT_PATH))
	end)
	if not ok or type(payload)~="table" then return false end
	if sendLoaderReport(payload) then
		deletePendingReport()
		return true
	end
	return false
end

local function submitLoaderFailure(message)
	LoaderContext.error=tostring(message or "unknown loader failure")
	local payload=loaderReport(message)
	writePendingReport(payload)
	if sendLoaderReport(payload) then deletePendingReport();return true end
	return false
end

local function fail(message)
	local reported=false
	pcall(function() reported=submitLoaderFailure(message) end)
	local dock=ensureControlDock()
	if dock then dock:SetStatus("Startup failed: "..tostring(message):gsub("%s+"," "):sub(1,150),true) end
	if Bootstrap and type(Bootstrap.Fail)=="function" then
		pcall(Bootstrap.Fail,Bootstrap,message,reported)
	end
	ENV[LOCK] = nil
	error("Javor loader: " .. tostring(message), 0)
end

local function run()
	loaderStage("environment","Compatibility check",
		"Checking HTTP, the Luau compiler, and local storage.",0.08)
	local requestFn = ENV.request
		or ENV.http_request
		or (type(ENV.syn) == "table" and ENV.syn.request)
		or (type(ENV.http) == "table" and ENV.http.request)
		or (type(ENV.fluxus) == "table" and ENV.fluxus.request)
		or (type(ENV.krnl) == "table" and ENV.krnl.request)
		or request
		or http_request
	assert(type(requestFn) == "function", "request/http_request is unavailable")
	LoaderContext.requestFn=requestFn

	local loadFn = ENV.loadstring or loadstring or load
	assert(type(loadFn) == "function", "loadstring/load is unavailable")

	local getHwid = ENV.gethwid or ENV.get_hwid or gethwid or get_hwid
	local hwid
	if type(getHwid) == "function" then
		local ok, value = pcall(getHwid)
		if ok and type(value) == "string" and #value >= 8 then
			hwid = value
		end
	end
	if not hwid then
		local ok, value = pcall(AnalyticsService.GetClientId, AnalyticsService)
		if ok and type(value) == "string" and #value >= 8 then
			hwid = value
		end
	end
	assert(type(hwid) == "string" and #hwid >= 8, "HWID unavailable")
	loaderStage("configuration","Loading settings",
		"Syncing the local profile and saved appearance.",0.2)

	local function send(path, method, headers, payload)
		local finalHeaders = headers or {}
		if payload ~= nil then
			finalHeaders["Content-Type"] = "application/json"
		end
		local response = requestFn({
			Url = API .. path,
			Method = method,
			Headers = finalHeaders,
			Body = payload ~= nil and HttpService:JSONEncode(payload) or nil,
		})
		assert(type(response) == "table", "empty HTTP response")
		local status = tonumber(response.StatusCode or response.Status or response.status)
		LoaderContext.lastResponse=status
		local body = response.Body or response.body or ""
		assert(status and status >= 200 and status < 300,
			("HTTP %s: %s"):format(tostring(status), tostring(body):sub(1, 300)))
		return body, response.Headers or response.headers or {}
	end

	local readFile = ENV.readfile or readfile
	local writeFile = ENV.writefile or writefile
	local isFile = ENV.isfile or isfile
	local makeFolder = ENV.makefolder or makefolder
	if type(writeFile) == "function" then
		pcall(function()
			local raw = send("/default-config", "GET", nil, nil)
			local parsed = HttpService:JSONDecode(raw)
			assert(type(parsed) == "table" and parsed.format == "javor-config"
				and type(parsed.data) == "table", "invalid default config")
			if type(makeFolder) == "function" then
				pcall(makeFolder, "Javor")
				pcall(makeFolder, "Javor/configs")
			end
			writeFile("Javor/configs/server-default.json", raw)
			writeFile("Javor/configs/autoload.txt", "server-default")
		end)
	end
	loaderStage("identity","Checking profile",
		"Restoring the local profile or registering this device.",0.36)
	local identity
	if type(readFile) == "function" and type(isFile) == "function" then
		local ok, exists = pcall(isFile, IDENTITY_PATH)
		if ok and exists then
			local readOk, raw = pcall(readFile, IDENTITY_PATH)
			local decodeOk, saved = pcall(HttpService.JSONDecode, HttpService,
				readOk and raw or "")
			if decodeOk and type(saved) == "table" and
				type(saved.user_id) == "string" and
				type(saved.client_token) == "string" and
				type(saved.device_key) == "string" then
				identity = saved
			end
		end
	end
	local function saveIdentity()
		if type(writeFile) ~= "function" or type(identity) ~= "table" then return end
		pcall(function()
			if type(makeFolder) == "function" then pcall(makeFolder, "Javor") end
			writeFile(IDENTITY_PATH, HttpService:JSONEncode(identity))
		end)
	end
	local function registerIdentity()
		local previousKey = type(identity) == "table" and identity.profile_key or nil
		local registerBody = send("/register", "POST", nil, { hwid = hwid })
		local registered = HttpService:JSONDecode(registerBody)
		assert(type(registered) == "table" and type(registered.client_token) == "string"
			and type(registered.device_key) == "string",
			"registration returned no client token")
		identity = registered
		identity.profile_key = previousKey
		saveIdentity()
	end
	if not identity then registerIdentity() end
	LoaderContext.identity=identity

	local authHeaders = {
		["Authorization"] = "Bearer " .. identity.client_token,
		["X-Device-Key"] = tostring(identity.device_key or ""),
	}
	pcall(flushPendingReport)
	loaderStage("session","Creating session",
		"Connecting to Javor API.",0.52)
	local context = {
		place_id = tostring(game.PlaceId),
		job_id = tostring(game.JobId),
		client_nonce = HttpService:GenerateGUID(false) .. HttpService:GenerateGUID(false),
	}
	assert(#context.job_id >= 8, "server JobId unavailable")

	local sessionOk, sessionBody = pcall(send, "/session", "POST", authHeaders, context)
	if not sessionOk then
		loaderStage("session_retry","Refreshing authorization",
			"Refreshing the local profile and retrying.",0.58)
		registerIdentity()
		LoaderContext.identity=identity
		authHeaders.Authorization = "Bearer " .. identity.client_token
		authHeaders["X-Device-Key"] = identity.device_key
		pcall(flushPendingReport)
		sessionBody = send("/session", "POST", authHeaders, context)
	end
	local session = HttpService:JSONDecode(sessionBody)
	assert(type(session) == "table" and type(session.ticket) == "string",
		"session ticket unavailable")

	local scriptHeaders = {
		["Authorization"] = authHeaders.Authorization,
		["X-Device-Key"] = authHeaders["X-Device-Key"],
		["X-Session-Ticket"] = session.ticket,
	}
	loaderStage("download","Downloading",
		"Fetching the main build.",0.7)
	local source, responseHeaders = send("/script", "POST", scriptHeaders, context)
	assert(#source > 128, "script response is unexpectedly small")
	assert(type(responseHeaders["X-Javor-Build"] or responseHeaders["x-javor-build"]) == "string",
		"missing server build identity")
	local buildId=responseHeaders["X-Javor-Build"] or responseHeaders["x-javor-build"]
	if string.find(source,"__JAVOR_CLYDE_USER_STAMP__",1,true) then
		local issuedUser=responseHeaders["X-Javor-User"] or responseHeaders["x-javor-user"]
		local buildSignature=responseHeaders["X-Javor-Build-Signature"]
			or responseHeaders["x-javor-build-signature"]
		assert(type(issuedUser)=="string" and issuedUser:match("^usr_[a-f0-9]+$"),
			"missing inline build user")
		assert(type(buildSignature)=="string" and #buildSignature==64,
			"missing inline build signature")
		local replacements={
			__JAVOR_CLYDE_USER_STAMP__=issuedUser,
			__JAVOR_CLYDE_BUILD_STAMP__=buildId,
			__JAVOR_CLYDE_SIGNATURE_STAMP__=buildSignature,
		}
		for marker,value in pairs(replacements) do
			source=string.gsub(source,marker,HttpService:JSONEncode(value))
		end
		assert(not string.find(source,"__JAVOR_CLYDE_",1,true),
			"inline build stamp replacement incomplete")
	end
	loaderStage("compile","Validating build",
		("Build %s received. Compiling Luau."):format(tostring(buildId):sub(1,18)),0.86)

	identity = nil
	session = nil
	authHeaders = nil
	scriptHeaders = nil
	hwid = nil
	context = nil

	local chunk, compileError = loadFn(source, "@javor")
	source = nil
	assert(type(chunk) == "function", "compile failed: " .. tostring(compileError))
	loaderStage("ready","Ready to launch",
		"The main build is downloaded and validated. Nothing runs until Load main script is pressed.",1)
	if Bootstrap and type(Bootstrap.WaitForStart)=="function" then
		LoaderContext.stage="awaiting_confirmation"
		assert(Bootstrap:WaitForStart(),"launch cancelled before confirmation")
		Bootstrap:PublishAppearance()
	end
	loaderStage("execute","Starting Javor",
		"Creating the main interface and applying your configuration.",1)
	rawset(ENV,"__JAVOR_MAIN_UI_READY",nil)
	rawset(ENV,"__JAVOR_MAIN_UI_ERROR",nil)
	local result=table.pack(chunk())
	local returnedStatus=type(result[1])=="table" and result[1] or nil
	assert(returnedStatus~=nil,"main returned no startup contract")
	assert(returnedStatus.__javor_main_contract=="cascade-v95",
		"main returned an invalid startup contract")
	if returnedStatus and returnedStatus.__javor_main_ui_ready==false then
		error("main interface failed: "..tostring(returnedStatus.__javor_main_ui_error or "Cascade unavailable"),0)
	end
	if Bootstrap and type(Bootstrap.Close)=="function" then
		pcall(Bootstrap.Close,Bootstrap)
	end
	-- The main UI watches the actual loader ScreenGui disappear. Keep the bridge
	-- release as a secondary path for hosts that isolate protected GUI trees.
	task.wait(0.35)
	rawset(ENV,"__JAVOR_MAIN_UI_HOLD",false)
	MainBridge.Released=true
	local controlDock=ensureControlDock()
	if controlDock then
		controlDock.Ready=true
		controlDock:SetStatus("Main loaded - tap J to toggle",false)
	end
	local opened=controlDock and controlDock:Invoke(true) or false
	local reveal=rawget(ENV,"__JAVOR_MAIN_REVEAL")
	if not opened and type(reveal)=="function" then pcall(reveal) end
	if type(reveal)=="function" then
		task.defer(function() pcall(reveal) end)
		task.delay(0.25,function() pcall(reveal) end)
	end
	if controlDock and opened then
		task.delay(5,function()
			if controlDock.Status then controlDock.Status.Visible=false end
		end)
	end
	return table.unpack(result,1,result.n)
end

local packed = table.pack(xpcall(run, function(message)
	return debug and debug.traceback and debug.traceback(tostring(message), 2) or tostring(message)
end))
ENV[LOCK] = nil
if not packed[1] then
	fail(packed[2])
end
return table.unpack(packed, 2, packed.n)
