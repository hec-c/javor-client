-- do not remove this line
local __javorChunkEnv=(type(getfenv)=="function" and getfenv(1)) or nil
local __javorEnv=(type(getgenv)=="function" and getgenv()) or _G
local __javorIssuedUser=__JAVOR_CLYDE_USER_STAMP__
local __javorBuildId=__JAVOR_CLYDE_BUILD_STAMP__
local __javorBuildSignature=__JAVOR_CLYDE_SIGNATURE_STAMP__
local __javorBridge=type(__javorChunkEnv)=="table"
	and rawget(__javorChunkEnv,"__JAVOR_LOADER_BRIDGE") or nil
if type(__javorBridge)~="table" and type(__javorEnv)=="table" then
	__javorBridge=rawget(__javorEnv,"__JAVOR_LOADER_BRIDGE")
end
local function __javorUiHeld()
	if type(__javorBridge)=="table" then return __javorBridge.Released~=true end
	return __javorEnv and rawget(__javorEnv,"__JAVOR_MAIN_UI_HOLD")==true
end
local __javorRuntimeKey="__javor_bloxstrike_runtime_v115"
local __javorCascadeVersion="1.4.0"
if __javorEnv then
	for _,key in ipairs({
		"__javor_bloxstrike_runtime_v86",
		"__javor_bloxstrike_runtime_v87",
		"__javor_bloxstrike_runtime_v88",
		"__javor_bloxstrike_runtime_v89",
		"__javor_bloxstrike_runtime_v90",
		"__javor_bloxstrike_runtime_v91",
		"__javor_bloxstrike_runtime_v92",
		"__javor_bloxstrike_runtime_v93",
		"__javor_bloxstrike_runtime_v94",
		"__javor_bloxstrike_runtime_v95",
		"__javor_bloxstrike_runtime_v96",
		"__javor_bloxstrike_runtime_v97",
		"__javor_bloxstrike_runtime_v98",
		"__javor_bloxstrike_runtime_v99",
		"__javor_bloxstrike_runtime_v100",
		"__javor_bloxstrike_runtime_v101",
		"__javor_bloxstrike_runtime_v102",
		"__javor_bloxstrike_runtime_v103",
		"__javor_bloxstrike_runtime_v104",
		"__javor_bloxstrike_runtime_v105",
		"__javor_bloxstrike_runtime_v106",
		"__javor_bloxstrike_runtime_v107",
		"__javor_bloxstrike_runtime_v108",
		"__javor_bloxstrike_runtime_v109",
		"__javor_bloxstrike_runtime_v110",
		"__javor_bloxstrike_runtime_v111",
		"__javor_bloxstrike_runtime_v112",
		"__javor_bloxstrike_runtime_v113",
		"__javor_bloxstrike_runtime_v114",
		"__javor_bloxstrike_runtime_v115"
    }) do
        local previous=__javorEnv[key]
        if type(previous)=="function" then pcall(previous) end
        __javorEnv[key]=nil
    end
end
local __javorStartingKey=__javorRuntimeKey.."_starting"
local __javorStartingToken={started=os.clock()}
if __javorEnv then
	local previousStart=rawget(__javorEnv,__javorStartingKey)
	local previousAt=type(previousStart)=="table" and tonumber(previousStart.started) or nil
	if previousStart~=nil and (not previousAt or os.clock()-previousAt<30) then
		error("main script is already starting",0)
	end
	rawset(__javorEnv,__javorStartingKey,__javorStartingToken)
	rawset(__javorEnv,"__JAVOR_MAIN_UI_READY",nil)
	rawset(__javorEnv,"__JAVOR_MAIN_UI_ERROR",nil)
	rawset(__javorEnv,"__JAVOR_MAIN_UI_OWNER",nil)
	rawset(__javorEnv,"__JAVOR_MAIN_REVEAL",nil)
	rawset(__javorEnv,"__JAVOR_MAIN_TOGGLE",nil)
end
local __javorEmergencyCleanup=nil
local __javorRuntimeEnvironment=nil
local __javorMainOk,__javorMainStatus=pcall(function()
	local __javorBody=function()
local a1 = game:GetService("Players")
local a2 = game:GetService("RunService")
local a3 = game:GetService("UserInputService")
local a4 = game:GetService("TweenService")
local a5 = game:GetService("ReplicatedStorage")
local a6 = game:GetService("HttpService")
local lp = a1.LocalPlayer
local cm = workspace.CurrentCamera
local __javorPlatform=""
pcall(function() __javorPlatform=tostring(a3:GetPlatform()) end)
local __javorViewport=cm and cm.ViewportSize or Vector2.zero
local __javorPlatformUpper=string.upper(__javorPlatform)
local _mobile = a3.TouchEnabled==true
	or string.find(__javorPlatformUpper,"IOS",1,true)~=nil
	or string.find(__javorPlatformUpper,"ANDROID",1,true)~=nil
	or (a3.KeyboardEnabled~=true and __javorViewport.X>0 and __javorViewport.X<=1200)
function __javorValidBuildStamp()
	return type(__javorIssuedUser)=="string"
		and __javorIssuedUser:match("^usr_[a-f0-9]+$")~=nil
		and type(__javorBuildId)=="string"
		and __javorBuildId:match("^bld_[a-f0-9]+$")~=nil
		and type(__javorBuildSignature)=="string"
		and #__javorBuildSignature==64
		and __javorBuildSignature:match("^[a-f0-9]+$")~=nil
end
if not __javorValidBuildStamp() then
	error(("invalid build stamp (user=%s, build=%s, signature=%s/%s)")
		:format(type(__javorIssuedUser),type(__javorBuildId),
			type(__javorBuildSignature),tostring(type(__javorBuildSignature)=="string"
				and #__javorBuildSignature or 0)),0)
end
local f = {
	e = false,
	nr = false,
	bh = false,
	sp = false,
	nc = false,
	tp = false,
	aa = false,
	ns = false,
	rl = false,
	cf = 70,
	sv = 24,
	rs = 2,
}
local tp = {d=10,h=2,s=1.5,z=100,zmin=20,zmax=500}
local _on = true
local _mv = true
local _wt = false
local _sh = false
_sp = 0
_nc_on = false
_nc_orig = {}
_nc_character = nil
_nc_desc_connection = nil
_aa_on = false
_aa_hm = nil
_aa_orig = nil
_connections = {}
_delayed_tasks = {}
_vm_part_orig = {}
_vm_enabled_orig = {}
_tp_char_orig = {}
_vm_camera = nil
_vm_desc_connection = nil
_tp_char_current = nil
_tp_char_desc_connection = nil
_custom_overlay_parts = setmetatable({},{__mode="k"})
_tp_focus = tp.z
_tp_focus_target = tp.z
_tp_focus_next = 0
_tp_active_last = false
_camera_fov_orig = setmetatable({},{__mode="k"})
_movement_restore_root = nil
_movement_restore_velocity = nil
_unloading = false
_unloaded = false
local X=nil
local _ul=nil
_tp_raycast_params = RaycastParams.new()
_tp_raycast_ignore = {}
M={
	movementReadInternal=false,
	aaVisibleRoot=nil,aaVisibleCFrame=nil,
	flyVisibleRoot=nil,flyVisibleVelocity=nil,flyVisibleAngular=nil,
	jumpReadMasks=setmetatable({},{__mode="k"}),
	propertyEventMasks=setmetatable({},{__mode="k"}),
	propertySignalInfo=setmetatable({},{__mode="k"}),
	cleanModules=setmetatable({},{__mode="k"}),
	hookCleanValues=setmetatable({},{__mode="k"}),
	moduleReadInternal=false,moduleReadHooked=false,
	tableReadHooked=false,propertyEventHooked=false,
	hookRestores={},
	nrVisibleRecoil=Vector3.zero,nrVisibleUntil=0,
	nrInternalRead=false,nrGetterHooked=false,
	ammoRemote=nil,ammoNext=0,ammoHooked=false,ammoHookRestore=nil,ammoHookRetry=0,
	grenadeClass=nil,grenadeHooked=false,grenadeRetry=0,grenadeNext=0,
	scopeHooked=false,scopeHookRetry=0,scopeWeaponClass=nil,scopeUiClass=nil,
	scopeCameraController=nil,
}
function _health_of(character,humanoid)
	if character then
		local value=character:GetAttribute("Health")
		if typeof(value)=="number" then return value end
	end
	return (humanoid and tonumber(humanoid.Health)) or 0
end
function _max_health_of(character,humanoid)
	if character then
		local value=character:GetAttribute("MaxHealth")
		if typeof(value)=="number" and value>0 then return value end
	end
	return math.max((humanoid and tonumber(humanoid.MaxHealth)) or 100,1)
end
function _character_alive(character,humanoid,knownRoot)
					if not character or not character.Parent then return false end
	local root=knownRoot or character:FindFirstChild("HumanoidRootPart")
	if not root or not root:IsA("BasePart") then return false end
	if character:GetAttribute("CharacterType")=="PlayerCustomCharacter" then
		return character:GetAttribute("Dead")==false and
			_health_of(character,humanoid)>0
	end
	return character:GetAttribute("Dead")~=true and
		_health_of(character,humanoid)>0
end
_tp_raycast_params.FilterType=Enum.RaycastFilterType.Exclude
function _set_noclip_part(item)
	if not item:IsA("BasePart") then return end
	if _nc_orig[item]==nil then _nc_orig[item]=item.CanCollide end
	item.CanCollide=false
end
function _restore_noclip()
	if _nc_desc_connection then
		pcall(function() _nc_desc_connection:Disconnect() end)
		_nc_desc_connection=nil
	end
	for item,value in pairs(_nc_orig) do
		if item.Parent then pcall(function() item.CanCollide=value end) end
	end
	table.clear(_nc_orig)
	_nc_character=nil
	_nc_on=false
end
function _enable_noclip(character)
	if _nc_character~=character then
		_restore_noclip()
		_nc_character=character
		for _,item in ipairs(character:GetDescendants()) do
			_set_noclip_part(item)
		end
		_nc_desc_connection=character.DescendantAdded:Connect(function(item)
			if _on and _nc_on and character==_nc_character then
				_set_noclip_part(item)
			end
		end)
		_nc_on=true
		return
	end
			for item in pairs(_nc_orig) do
		if item.Parent then
			if item.CanCollide then item.CanCollide=false end
		else
			_nc_orig[item]=nil
		end
	end
end
function _set_camera_fov(camera,value)
	if not camera then return end
	if _camera_fov_orig[camera]==nil then
		_camera_fov_orig[camera]=camera.FieldOfView
	end
	camera.FieldOfView=value
end
function _restore_camera_fov()
	for camera,value in pairs(_camera_fov_orig) do
		if camera.Parent then pcall(function() camera.FieldOfView=value end) end
	end
	table.clear(_camera_fov_orig)
end
function _restore_movement_velocity()
	local root,velocity=_movement_restore_root,_movement_restore_velocity
	_movement_restore_root=nil
	_movement_restore_velocity=nil
	if root and root.Parent and typeof(velocity)=="Vector3" then
		pcall(function() root.AssemblyLinearVelocity=velocity end)
	end
end
function _connect(signal,callback)
	local connection=signal:Connect(callback)
	table.insert(_connections,connection)
	return connection
end
function _delay(seconds,callback)
	local thread=task.delay(seconds,function()
		local current=coroutine.running()
		local ok,err=pcall(function()
			if _on then callback() end
		end)
		_delayed_tasks[current]=nil
		if not ok then error(err,0) end
	end)
	if coroutine.status(thread)~="dead" then _delayed_tasks[thread]=thread end
	return thread
end
function _defer(callback,...)
	local arguments=table.pack(...)
	local thread=task.defer(function()
		local current=coroutine.running()
		local ok,err=pcall(function()
			if _on then callback(table.unpack(arguments,1,arguments.n)) end
		end)
		_delayed_tasks[current]=nil
		if not ok then error(err,0) end
	end)
	if coroutine.status(thread)~="dead" then _delayed_tasks[thread]=thread end
	return thread
end
function _spawn(callback,...)
	local arguments=table.pack(...)
	local thread=task.spawn(function()
		local current=coroutine.running()
		local ok,err=pcall(function()
			if _on then callback(table.unpack(arguments,1,arguments.n)) end
		end)
		_delayed_tasks[current]=nil
		if not ok then error(err,0) end
	end)
	if coroutine.status(thread)~="dead" then _delayed_tasks[thread]=thread end
	return thread
end
function _hide_viewmodel_item(item)
	if item:IsA("BasePart") then
		if _vm_part_orig[item]==nil then
			local before=item.LocalTransparencyModifier
			if before>=0.99 then return end
			_vm_part_orig[item]=before
		end
		item.LocalTransparencyModifier=1
	elseif item:IsA("SurfaceGui") or item:IsA("BillboardGui") then
		if _vm_enabled_orig[item]==nil then
			_vm_enabled_orig[item]=item.Enabled
		end
		item.Enabled=false
	end
end
function _viewmodels_hidden()
	return next(_vm_part_orig)~=nil or next(_vm_enabled_orig)~=nil
end
function _restore_camera_viewmodels()
	if _vm_desc_connection then
		pcall(function() _vm_desc_connection:Disconnect() end)
		_vm_desc_connection=nil
	end
	_vm_camera=nil
	for item,value in pairs(_vm_part_orig) do
		pcall(function() item.LocalTransparencyModifier=value end)
	end
	for item,value in pairs(_vm_enabled_orig) do
		if item.Parent then pcall(function() item.Enabled=value end) end
	end
	table.clear(_vm_part_orig)
	table.clear(_vm_enabled_orig)
end
function _hide_camera_viewmodels()
	if not cm then return end
	if _vm_camera==cm and _vm_desc_connection and _vm_desc_connection.Connected then
		return
	end
	_restore_camera_viewmodels()
	_vm_camera=cm
	for _,item in ipairs(cm:GetDescendants()) do
		_hide_viewmodel_item(item)
	end
	_vm_desc_connection=cm.DescendantAdded:Connect(function(item)
		if not _on or not f.tp or cm~=_vm_camera then return end
		_hide_viewmodel_item(item)
				_defer(function()
			if _on and f.tp and item.Parent and cm==_vm_camera then
				_hide_viewmodel_item(item)
			end
		end)
	end)
end
function _track_tp_character_item(item)
	if not item:IsA("BasePart") then return end
	if _custom_overlay_parts[item] then return end
	if _tp_char_orig[item]==nil then
		local before=item.LocalTransparencyModifier
										_tp_char_orig[item]=before
	end
	if item.LocalTransparencyModifier~=0 then
		item.LocalTransparencyModifier=0
	end
end
function _restore_tp_character()
	if _tp_char_desc_connection then
		pcall(function() _tp_char_desc_connection:Disconnect() end)
		_tp_char_desc_connection=nil
	end
	_tp_char_current=nil
	for item,value in pairs(_tp_char_orig) do
		if item.Parent then pcall(function() item.LocalTransparencyModifier=value end) end
	end
	table.clear(_tp_char_orig)
end
function _apply_tp_character_visibility()
	for item in pairs(_tp_char_orig) do
		if item.Parent then
			if item.LocalTransparencyModifier~=0 then
				item.LocalTransparencyModifier=0
			end
		else
			_tp_char_orig[item]=nil
		end
	end
end
function _show_tp_character(character)
	if _tp_char_current~=character or not _tp_char_desc_connection or
		not _tp_char_desc_connection.Connected then
		_restore_tp_character()
		_tp_char_current=character
		for _,item in ipairs(character:GetDescendants()) do
			_track_tp_character_item(item)
		end
		_tp_char_desc_connection=character.DescendantAdded:Connect(function(item)
			if _on and f.tp and character==_tp_char_current then
				_track_tp_character_item(item)
			end
		end)
	end
			_apply_tp_character_visibility()
end
function _tok()
	local out={}
	for _=1,10 do
		local pick=math.random(1,52)
		out[#out+1]=string.sub(
			"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz",pick,pick)
	end
	return table.concat(out)
end
_r1=_tok()
_r2=_tok()
function _team_id(player)
	if not player then return nil end
	local team=player.Team
	if team then return team end
	local attribute=player:GetAttribute("Team") or player:GetAttribute("TeamName")
	if attribute~=nil then return attribute end
	local character=player.Character
	if character then
		local fromCharacter=character:GetAttribute("Team")
		if fromCharacter~=nil then return fromCharacter end
				local root=character:FindFirstChild("HumanoidRootPart")
		if root then
			local ok,group=pcall(function() return root.CollisionGroup end)
			if ok and (group=="Terrorists" or group=="Counter-Terrorists") then
				return group
			end
		end
	end
	return nil
end
function _deathmatch()
	local mode=workspace:GetAttribute("ServerGamemode")
		or workspace:GetAttribute("Gamemode")
	return mode=="Deathmatch"
end
function _invulnerable(player,character)
	return (character and (character:GetAttribute("Invincible")==true or
		character:GetAttribute("Invulnerable")==true)) or
		(player and (player:GetAttribute("Invincible")==true or
		player:GetAttribute("Invulnerable")==true)) or false
end
function te(a,b)
	if _deathmatch() then return false end
	local ta,tb=_team_id(a),_team_id(b)
	return ta~=nil and tb~=nil and ta==tb
end
function _combat_team(player)
	local team=_team_id(player)
	if typeof(team)=="Instance" then team=team.Name end
	return team=="Terrorists" or team=="Counter-Terrorists"
end
function _combat_player(player,character,humanoid,root)
	if not player or player.Parent~=a1 or not _combat_team(player) then return false end
	if player:GetAttribute("IsSpectating")==true or
		player:GetAttribute("Dead")==true then return false end
	character=character or player.Character
	if not character or not character:IsDescendantOf(workspace) then return false end
	if _invulnerable(player,character) then return false end
	if character~=player.Character then
		-- BloxStrike keeps an anchored, fully transparent Player.Character shell
		-- while spectating and renders the moving body from Workspace.Debris. The
		-- player attributes are authoritative for life/team state; requiring the
		-- shell itself to pass _character_alive rejects every valid render proxy.
		return root~=nil and root:IsA("BasePart") and
			character:GetAttribute("Dead")~=true
	end
	return _character_alive(character,humanoid,root)
end
function _esp_player(player,character,humanoid,root)
	if not player or player.Parent~=a1 or not _combat_team(player) then return false end
	if player:GetAttribute("IsSpectating")==true or
		player:GetAttribute("Dead")==true then return false end
	character=character or player.Character
	if not character or not character:IsDescendantOf(workspace) then return false end
	if character~=player.Character then
		return root~=nil and root:IsA("BasePart") and
			character:GetAttribute("Dead")~=true
	end
	return _character_alive(character,humanoid,root)
end
_nr_ready = false
_hk_spread = false
_spread_records = {}
_spread_recorded = {}
_weapon_properties_cache = nil
_spread_zero_range = NumberRange.new(0,0)
_hk_speed = false
_camera_controller = nil
_nr_active_until = 0
_nr_enabled_last = false
_nr_zero_profile = {
	Value=Vector3.zero,
	Damper=1,
	Speed=100,
}
_weapon_retry_at = 0
_movement_retry_at = 0
_backend_attempts = {weapon=0,spread=0}
_backend_max_attempts = 3
_reload_watches = setmetatable({},{__mode="k"})
_reload_track_orig = setmetatable({},{__mode="k"})
_reload_speed_watches = setmetatable({},{__mode="k"})
_reload_seen = setmetatable({},{__mode="k"})
function _child(root,...)
	local node=root
	for _,name in ipairs({...}) do
		node=node and node:FindFirstChild(name)
		if not node then return nil end
	end
	return node
end
_ns_cache=nil
function _ns()
	if _ns_cache and _ns_cache.Parent then return _ns_cache end
	if a5:FindFirstChild("Controllers") and a5:FindFirstChild("Database") then
		_ns_cache=a5
		return a5
	end
	local named=a5:FindFirstChild("Bloxstrike | Frog")
	if named then _ns_cache=named;return named end
	for _,child in ipairs(a5:GetChildren()) do
		if child:FindFirstChild("Controllers") and child:FindFirstChild("Database") and
			child:FindFirstChild("Classes") then
			_ns_cache=child
			return child
		end
	end
	return a5
end
function _try_backend(name,installer)
	if (_backend_attempts[name] or 0)>=_backend_max_attempts then return false end
	_backend_attempts[name]=(_backend_attempts[name] or 0)+1
	local ok,result=pcall(installer)
	return ok and result==true
end
function _reset_backend(name)
	_backend_attempts[name]=0
end
HOOK_BY_FUNCTION=false
MASK_MODULE_READS=false
function _hook_method(container,key,handler)
	local target=container and container[key]
	if type(target)~="function" then return false,nil end
	local original=target
	local live=true
	local replacement=function(...)
		if not live then return original(...) end
		return handler(original,...)
	end
																local function tryFunctionHook()
		if type(hookfunction)~="function" then return false,nil end
		local wrapped=replacement
		if type(newcclosure)=="function" then
			local okWrap,made=pcall(newcclosure,replacement)
			if okWrap and type(made)=="function" then wrapped=made end
		end
		local okHook,previous=pcall(hookfunction,target,wrapped)
		if okHook and type(previous)=="function" and previous~=wrapped then
						original=previous
			local undo=function()
				if not live then return end
				live=false
				handler=nil
				return pcall(hookfunction,target,previous)
			end
			return true,target,wrapped,"function",undo
		end
		return false,nil
	end
	if HOOK_BY_FUNCTION then
		local hooked,a,b,mode,undo=tryFunctionHook()
		if hooked then return hooked,a,b,mode,undo end
	end
			local direct=pcall(function() container[key]=replacement end)
	if direct and container[key]==replacement then
		local clean=M.hookCleanValues[container]
		if not clean then clean={};M.hookCleanValues[container]=clean end
		clean[key]=target
		if MASK_MODULE_READS then pcall(M.installModuleReadHook) end
		local restore=function()
			if not live then return end
			live=false
			handler=nil
			pcall(function()
				if container[key]==replacement then container[key]=target end
			end)
			local values=M.hookCleanValues[container]
			if values and values[key]==target then values[key]=nil end
		end
		return true,target,replacement,"direct",restore
	end
					return tryFunctionHook()
end
function M.cloneValue(value,seen)
	if type(value)~="table" then return value end
	seen=seen or {}
	if seen[value] then return seen[value] end
	local copy={}
	seen[value]=copy
	for key,item in next,value do copy[key]=M.cloneValue(item,seen) end
	local meta=getmetatable(value)
	if type(meta)=="table" then pcall(setmetatable,copy,meta) end
	return copy
end
function M.cleanTableRead(container,key,current)
	local methods=M.hookCleanValues[container]
	if methods and methods[key]~=nil then return methods[key],true end
	local record=_spread_recorded[container]
	if record then
		if key=="Range" and not record.preserveRange then return record.Range,true end
		if key=="PerShot" then return record.PerShot,true end
		if key=="MovementMultiplier" then return record.MovementMultiplier,true end
		if key=="JumpShotMinimum" and record.hasJump then
			return record.JumpShotMinimum,true
		end
	end
	return current,false
end
function M.hasCleanTableValues(container)
	return M.hookCleanValues[container]~=nil or _spread_recorded[container]~=nil
end
function M.installTableReadHooks()
	if M.tableReadHooked then return true end
	if type(hookfunction)~="function" then return false end
	local wrap=type(newcclosure)=="function" and newcclosure or function(callback)
		return callback
	end
	local originalRawget,originalNext,originalPairs
	local rawReplacement=wrap(function(container,key)
		local value=originalRawget(container,key)
		local clean,masked=M.cleanTableRead(container,key,value)
		if masked then return clean end
		return value
	end)
	local okRaw,rawOriginal=pcall(hookfunction,rawget,rawReplacement)
	if not okRaw or type(rawOriginal)~="function" then return false end
	originalRawget=rawOriginal
	local nextReplacement=wrap(function(container,key)
		local cursor=key
		while true do
			local nextKey,value=originalNext(container,cursor)
			if nextKey==nil then return nil end
			local clean,masked=M.cleanTableRead(container,nextKey,value)
			if not masked then return nextKey,value end
			if clean~=nil then return nextKey,clean end
			cursor=nextKey
		end
	end)
	local okNext,nextOriginal=pcall(hookfunction,next,nextReplacement)
	if not okNext or type(nextOriginal)~="function" then
		pcall(hookfunction,rawget,originalRawget)
		return false
	end
	originalNext=nextOriginal
	local pairsReplacement=wrap(function(container)
		if type(container)=="table" and M.hasCleanTableValues(container) then
			return nextReplacement,container,nil
		end
		return originalPairs(container)
	end)
	local okPairs,pairsOriginal=pcall(hookfunction,pairs,pairsReplacement)
	if not okPairs or type(pairsOriginal)~="function" then
		pcall(hookfunction,next,originalNext)
		pcall(hookfunction,rawget,originalRawget)
		return false
	end
	originalPairs=pairsOriginal
	M.tableReadHooked=true
	M.hookRestores[#M.hookRestores+1]=function()
		pcall(hookfunction,pairs,originalPairs)
		pcall(hookfunction,next,originalNext)
		pcall(hookfunction,rawget,originalRawget)
		M.tableReadHooked=false
	end
	return true
end
function M.safeRequire(module)
	M.moduleReadInternal=true
	local results=table.pack(pcall(require,module))
	M.moduleReadInternal=false
	return table.unpack(results,1,results.n)
end
function M.installGlockSprayWarningFilter()
	if M.glockWarningHooked or type(hookfunction)~="function" or
		type(warn)~="function" then return M.glockWarningHooked==true end
	local originalWarn
	local active=true
	local wrap=type(newcclosure)=="function" and newcclosure or function(callback)
		return callback
	end
	local replacement=wrap(function(...)
		if active then
			local parts=table.create(select("#",...))
			for index=1,select("#",...) do parts[index]=tostring(select(index,...)) end
			local message=table.concat(parts," ")
			if string.find(message,
				"Glock-18 spray pattern points not equal to magazine size",1,true) then
				return
			end
		end
		return originalWarn(...)
	end)
	local ok,original=pcall(hookfunction,warn,replacement)
	if not ok or type(original)~="function" then return false end
	originalWarn=original
	M.glockWarningHooked=true
	M.hookRestores[#M.hookRestores+1]=function()
		if not active then return end
		active=false
		pcall(hookfunction,warn,originalWarn)
		M.glockWarningHooked=false
	end
	return true
end
pcall(M.installGlockSprayWarningFilter)
function M.installModuleReadHook()
	if M.moduleReadHooked then return M.tableReadHooked end
	if not M.installTableReadHooks() or type(hookfunction)~="function" then return false end
	local active=true
	local originalRequire
	local wrap=type(newcclosure)=="function" and newcclosure or function(callback)
		return callback
	end
	local replacement=wrap(function(module,...)
		if active and not M.moduleReadInternal then
			local clean=M.cleanModules[module]
			if clean~=nil then return clean end
		end
		return originalRequire(module,...)
	end)
	local ok,original=pcall(hookfunction,require,replacement)
	if not ok or type(original)~="function" then return false end
	originalRequire=original
	M.moduleReadHooked=true
	M.hookRestores[#M.hookRestores+1]=function()
		if not active then return end
		active=false
		pcall(hookfunction,require,originalRequire)
		M.moduleReadHooked=false
	end
	return true
end
function M.registerModule(module,value)
	if not module or type(value)~="table" then return false end
	if M.cleanModules[module]==nil then M.cleanModules[module]=M.cloneValue(value) end
	return true
end
function M.propertyEventSuppressed(info,...)
	if not info or not info.object then return false end
	local property=info.property or select(1,...)
	if type(property)~="string" then return false end
	local masks=M.propertyEventMasks[info.object]
	local expires=masks and masks[property]
	return type(expires)=="number" and tick()<=expires
end
function M.installPropertyEventHooks()
	if M.propertyEventHooked then return true end
	if type(hookfunction)~="function" then return false end
	local getSignalTarget=game.GetPropertyChangedSignal
	local connectTarget=game.Changed.Connect
	if type(getSignalTarget)~="function" or type(connectTarget)~="function" then
		return false
	end
	local wrap=type(newcclosure)=="function" and newcclosure or function(callback)
		return callback
	end
	local originalGetSignal,originalConnect
	local getSignalReplacement=wrap(function(object,property)
		local signal=originalGetSignal(object,property)
		M.propertySignalInfo[signal]={object=object,property=property}
		return signal
	end)
	local okSignal,signalOriginal=pcall(hookfunction,getSignalTarget,getSignalReplacement)
	if not okSignal or type(signalOriginal)~="function" then return false end
	originalGetSignal=signalOriginal
	local connectReplacement=wrap(function(signal,callback)
		local info=M.propertySignalInfo[signal]
		if info and type(callback)=="function" then
			return originalConnect(signal,function(...)
				if M.propertyEventSuppressed(info,...) then return end
				return callback(...)
			end)
		end
		return originalConnect(signal,callback)
	end)
	local okConnect,connectOriginal=pcall(hookfunction,connectTarget,connectReplacement)
	if not okConnect or type(connectOriginal)~="function" then
		pcall(hookfunction,getSignalTarget,originalGetSignal)
		return false
	end
	originalConnect=connectOriginal
	M.propertyEventHooked=true
	M.hookRestores[#M.hookRestores+1]=function()
		pcall(hookfunction,connectTarget,originalConnect)
		pcall(hookfunction,getSignalTarget,originalGetSignal)
		M.propertyEventHooked=false
	end
	return true
end
M.jumpPower=19.5
function M.setScriptJump(humanoid)
	M.movementReadInternal=true
	local ok,current=pcall(function() return humanoid.Jump end)
	M.movementReadInternal=false
	if ok then M.jumpReadMasks[humanoid]={value=current,expires=tick()+0.12} end
	humanoid.Jump=true
end
function M.installPropertyOverrides()
	local H={
		install=hookmetamethod,
		wrap=type(newcclosure)=="function" and newcclosure or function(callback)
			return callback
		end,
		active=true,rawHooked=false,
		tracked={CFrame=true,AutoRotate=true,AssemblyLinearVelocity=true,
			AssemblyAngularVelocity=true,CanCollide=true,Jump=true,PlatformStand=true,
			FieldOfView=true,LocalTransparencyModifier=true,Enabled=true,
																		Material=true,Color=true,Reflectance=true,Transparency=true,
			ColorMap=true,NormalMap=true,MetalnessMap=true,RoughnessMap=true,
			AlphaMode=true},
	}
	if type(H.install)~="function" then return false end
	if type(getrawmetatable)=="function" then
		pcall(function()
			H.rawMeta=getrawmetatable(game)
			if type(H.rawMeta)=="table" then
				H.cleanMeta={}
				for key,value in next,H.rawMeta do H.cleanMeta[key]=value end
			end
		end)
	end
	pcall(M.installPropertyEventHooks)
	H.okIndex,H.indexOriginal=pcall(function()
		H.previousIndex=H.install(game,"__index",H.wrap(function(object,key)
			if H.active and typeof(object)=="Instance" then
				if key=="Changed" then
					local signal=H.previousIndex(object,key)
					M.propertySignalInfo[signal]={object=object}
					return signal
				end
				if key=="FieldOfView" and object:IsA("Camera") then return 70 end
				if not M.movementReadInternal then
					if key=="CFrame" and object==M.aaVisibleRoot and M.aaVisibleCFrame then
						return M.aaVisibleCFrame
					elseif key=="AutoRotate" and object==_aa_hm and _aa_orig~=nil then
						return _aa_orig
					elseif key=="AssemblyLinearVelocity" then
						if object==M.flyVisibleRoot and M.flyVisibleVelocity then
							return M.flyVisibleVelocity
						elseif object==_movement_restore_root and _movement_restore_velocity then
							return _movement_restore_velocity
						end
					elseif key=="AssemblyAngularVelocity" and
						object==M.flyVisibleRoot and M.flyVisibleAngular then
						return M.flyVisibleAngular
					elseif key=="PlatformStand" and
						object==M.flyVisibleHum and M.flyVisibleStand~=nil then
						return M.flyVisibleStand
					elseif key=="CanCollide" and _nc_orig[object]~=nil then
						return _nc_orig[object]
					elseif key=="Jump" then
						local mask=M.jumpReadMasks[object]
						if mask and tick()<=mask.expires then return mask.value end
					end
				end
																												if not M.appearanceReadInternal and M.appearanceProps and
					M.appearanceProps[key] then
					local stores=M.appearanceReadMasks
					if stores then
						for index=1,#stores do
							local record=stores[index][object]
							if record then
								local original=record[key]
								if original~=nil then return original end
							end
						end
					end
				end
			end
			return H.previousIndex(object,key)
		end))
		return H.previousIndex
	end)
	H.okNew,H.newOriginal=pcall(function()
		H.previousNewIndex=H.install(game,"__newindex",H.wrap(function(object,key,value)
			if H.active and typeof(object)=="Instance" and H.tracked[key] then
				local ownCaller=type(checkcaller)~="function" or checkcaller()
				if key=="LocalTransparencyModifier" and tonumber(value) and value>=0.98 and
					type(X)=="table" then
					local model=object:FindFirstAncestorOfClass("Model")
					local player=model and a1:GetPlayerFromCharacter(model)
					if player then
						X.transparencyWrites=X.transparencyWrites or {}
						local source,line,name="unknown",nil,nil
						pcall(function()
							if type(debug)=="table" and type(debug.info)=="function" then
								source,line,name=debug.info(2,"sln")
							end
						end)
						local writes=X.transparencyWrites
						writes[#writes+1]={at=tick(),player=player.Name,part=object.Name,
							ownCaller=ownCaller==true,source=tostring(source),line=line,
							functionName=name,team=lp:GetAttribute("Team"),
							isSpectating=lp:GetAttribute("IsSpectating")}
						if #writes>120 then table.remove(writes,1) end
					end
				end
				if ownCaller then
					local masks=M.propertyEventMasks[object]
					if not masks then masks={};M.propertyEventMasks[object]=masks end
					masks[key]=tick()+0.12
				end
			end
			return H.previousNewIndex(object,key,value)
		end))
		return H.previousNewIndex
	end)
	H.indexReady=H.okIndex and type(H.indexOriginal)=="function"
	H.newReady=H.okNew and type(H.newOriginal)=="function"
	if not H.indexReady or not H.newReady then
		H.active=false
		if H.newReady then pcall(function() H.install(game,"__newindex",H.newOriginal) end) end
		if H.indexReady then pcall(function() H.install(game,"__index",H.indexOriginal) end) end
		return false
	end
	if H.cleanMeta then
		H.cleanMeta.__index=H.indexOriginal
		H.cleanMeta.__newindex=H.newOriginal
	end
	if H.cleanMeta and type(getrawmetatable)=="function" and
		type(hookfunction)=="function" then
		H.originalGetRaw=getrawmetatable
		H.okRaw,H.rawOriginal=pcall(hookfunction,getrawmetatable,H.wrap(function(object)
			local result=H.originalGetRaw(object)
			if H.active and typeof(object)=="Instance" and result==H.rawMeta then
				return H.cleanMeta
			end
			return result
		end))
		if H.okRaw and type(H.rawOriginal)=="function" then
			H.originalGetRaw=H.rawOriginal
			H.rawHooked=true
		end
	end
	M.hookRestores[#M.hookRestores+1]=function()
		if not H.active then return end
		H.active=false
		if H.rawHooked then pcall(hookfunction,getrawmetatable,H.originalGetRaw) end
		pcall(function() H.install(game,"__newindex",H.newOriginal) end)
		pcall(function() H.install(game,"__index",H.indexOriginal) end)
	end
	return true
end
function _remove_spread_backend()
	for i=#_spread_records,1,-1 do
		local record=_spread_records[i]
		local config=record.config
		pcall(function()
			local range=config.Range
			if not record.preserveRange and typeof(range)=="NumberRange" and
				range.Min==0 and range.Max==0 then
				config.Range=record.Range
			end
			if config.PerShot==0 then config.PerShot=record.PerShot end
			if config.MovementMultiplier==0 then
				config.MovementMultiplier=record.MovementMultiplier
			end
			if record.hasJump and config.JumpShotMinimum==0 then
				config.JumpShotMinimum=record.JumpShotMinimum
			end
		end)
	end
	table.clear(_spread_records)
	table.clear(_spread_recorded)
	_hk_spread=false
end
function _patch_spread_config(config,preserveRange)
	if _spread_recorded[config] then return false end
	local range=rawget(config,"Range")
	if typeof(range)~="NumberRange" then return false end
	local perShot=rawget(config,"PerShot")
	local recovery=rawget(config,"RecoverySpeed")
	if type(perShot)~="number" and type(recovery)~="number" then return false end
	local record={
		config=config,
		preserveRange=preserveRange==true,
		Range=range,
		PerShot=perShot,
		MovementMultiplier=rawget(config,"MovementMultiplier"),
		hasJump=rawget(config,"JumpShotMinimum")~=nil,
		JumpShotMinimum=rawget(config,"JumpShotMinimum"),
	}
	local ok=pcall(function()
		if not record.preserveRange then config.Range=_spread_zero_range end
		config.PerShot=0
		config.MovementMultiplier=0
		if record.hasJump then config.JumpShotMinimum=0 end
	end)
	local newRange=config.Range
	if not ok or (not record.preserveRange and
		(typeof(newRange)~="NumberRange" or newRange.Min~=0 or newRange.Max~=0)) or
		config.PerShot~=0 or config.MovementMultiplier~=0 then
		pcall(function()
			if not record.preserveRange then config.Range=record.Range end
			config.PerShot=record.PerShot
			config.MovementMultiplier=record.MovementMultiplier
			if record.hasJump then config.JumpShotMinimum=record.JumpShotMinimum end
		end)
		return false
	end
	_spread_recorded[config]=record
	table.insert(_spread_records,record)
	return true
end
function _scan_spread_configs(root,seen,preserveRange)
	if type(root)~="table" or seen[root] then return 0 end
	seen[root]=true
	local count=_patch_spread_config(root,preserveRange) and 1 or 0
	for _,value in pairs(root) do
		if type(value)=="table" then
			count=count+_scan_spread_configs(value,seen,preserveRange)
		end
	end
	return count
end
function _install_weapon_backends()
	local cameraModule=_child(_ns(),"Controllers","CameraController")
	if f.nr and cameraModule and not _nr_ready then
		local okCamera,cameraController=M.safeRequire(cameraModule)
		if okCamera and type(cameraController)=="table" and
			type(cameraController.setWeaponRecoil)=="function" and
			type(cameraController.getWeaponRecoil)=="function" and
			type(cameraController.toWeaponFirePosition)=="function" then
			if not M.registerModule(cameraModule,cameraController) then return false end
			_camera_controller=cameraController
			local hooked,_,_,_,restore=_hook_method(cameraController,"getWeaponRecoil",
				function(original,...)
					local recoil=original(...)
					if not f.nr or M.nrInternalRead then return recoil end
					if tick()<=M.nrVisibleUntil then return M.nrVisibleRecoil end
					return recoil
				end)
			M.nrGetterHooked=hooked==true
			if restore then M.hookRestores[#M.hookRestores+1]=restore end
															local kickHooked,_,_,_,kickRestore=_hook_method(
				cameraController,"weaponKick",function(original,kick,position)
					if f.nr then return end
					return original(kick,position)
				end)
			local recoilHooked,_,_,_,recoilRestore=_hook_method(
				cameraController,"setWeaponRecoil",function(original,profile,multiplier)
					if f.nr then
						return original(_nr_zero_profile,0)
					end
					return original(profile,multiplier)
				end)
			if kickRestore then M.hookRestores[#M.hookRestores+1]=kickRestore end
			if recoilRestore then M.hookRestores[#M.hookRestores+1]=recoilRestore end
			M.nrWriterHooked=kickHooked==true and recoilHooked==true
																		_nr_ready=true
		end
	end
	return _nr_ready
end
function _apply_no_recoil()
	if not _on or not f.nr or not _nr_ready or not _camera_controller then
		_nr_enabled_last=false
		_nr_active_until=0
		return
	end
	local now=tick()
	local recoilActive=_sh
	M.nrInternalRead=true
	local okRecoil,recoil=pcall(_camera_controller.getWeaponRecoil)
	M.nrInternalRead=false
	if okRecoil and typeof(recoil)=="Vector3" and recoil.Magnitude>0.0001 then
		M.nrVisibleRecoil=recoil
		M.nrVisibleUntil=now+0.15
		recoilActive=true
	end
	if not _nr_enabled_last then
		_nr_enabled_last=true
		recoilActive=true
	end
	if recoilActive then _nr_active_until=now+0.15 end
	if now>_nr_active_until then return end
				pcall(function()
		_camera_controller.setWeaponRecoil(_nr_zero_profile,0)
		_camera_controller.toWeaponFirePosition()
	end)
end
function _install_movement_backend()
	if X.simHooked then _hk_speed=true;return true end
	if type(X.installMovementRuntime)~="function" then return false end
	local installed=X.installMovementRuntime()
	_hk_speed=installed==true
	return installed==true
end
function _movement_input_direction()
	if a3:GetFocusedTextBox() then return Vector3.zero end
	local x=(a3:IsKeyDown(Enum.KeyCode.D) and 1 or 0)-
		(a3:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
	local z=(a3:IsKeyDown(Enum.KeyCode.W) and 1 or 0)-
		(a3:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
	if x==0 and z==0 and _mobile then
		local character=lp.Character
		local humanoid=character and character:FindFirstChildOfClass("Humanoid")
		local direction=humanoid and humanoid.MoveDirection or Vector3.zero
		if direction.Magnitude>0.01 then return direction.Unit end
	end
	if x==0 and z==0 then return Vector3.zero end
	local camera=workspace.CurrentCamera
	if not camera then return Vector3.zero end
	local look=Vector3.new(camera.CFrame.LookVector.X,0,camera.CFrame.LookVector.Z)
	local right=Vector3.new(camera.CFrame.RightVector.X,0,camera.CFrame.RightVector.Z)
	if look.Magnitude<0.001 or right.Magnitude<0.001 then return Vector3.zero end
	local direction=look.Unit*z+right.Unit*x
	return direction.Magnitude>0 and direction.Unit or Vector3.zero
end
function _scope_weapon_kind(weapon)
	if type(weapon)~="table" then return nil end
	local properties=weapon.Properties
	if type(properties)~="table" or properties.HasScope~=true then return nil end
	local kind=properties.AimingOptions
	if kind=="SniperScope" or kind=="AutomaticScope" then return kind end
	return nil
end
function _apply_reload_track_speed(weapon,multiplier,primaryTrack)
	local adjusted={}
	local function adjustTrack(track,name,force)
		if typeof(track)~="Instance" or not track:IsA("AnimationTrack") or
			adjusted[track] or track.IsPlaying~=true then return end
		local trackName=string.lower(tostring(name or track.Name or ""))
		if not force and not string.find(trackName,"reload",1,true) then return end
		adjusted[track]=true
		if _reload_track_orig[track]==nil then
			local ok,speed=pcall(function() return track.Speed end)
			_reload_track_orig[track]=ok and speed or 1
		end
		track:AdjustSpeed(multiplier)
		if not _reload_speed_watches[track] then
			local connection
			connection=track.Stopped:Once(function()
				_reload_speed_watches[track]=nil
				local originalSpeed=_reload_track_orig[track]
				_reload_track_orig[track]=nil
				if originalSpeed~=nil then
					pcall(function() track:AdjustSpeed(originalSpeed) end)
				end
			end)
			_reload_speed_watches[track]=connection
		end
	end
	pcall(adjustTrack,primaryTrack,"Reload",true)
				local managers={}
	if type(weapon)=="table" then
		if weapon.Viewmodel and weapon.Viewmodel.Animation then
			table.insert(managers,weapon.Viewmodel.Animation)
		end
		if weapon.CharacterAnimator then
			table.insert(managers,weapon.CharacterAnimator)
		end
	end
	for _,manager in ipairs(managers) do
		if type(manager)=="table" then
			local animations=manager.Animations
			if type(animations)=="table" then
				for name,track in pairs(animations) do
					pcall(adjustTrack,track,name)
				end
			end
			local current=manager.CurrentAnimation
			if type(current)=="string" and type(manager.getAnimation)=="function" then
				local ok,track=pcall(manager.getAnimation,manager,current)
				if ok then pcall(adjustTrack,track,current) end
			end
		end
	end
	local roots={}
	local viewmodel=type(weapon)=="table" and weapon.Viewmodel
	local model=viewmodel and viewmodel.Model
	if typeof(model)=="Instance" then table.insert(roots,model) end
	local character=lp.Character
	if character then table.insert(roots,character) end
	local seen={}
	for _,root in ipairs(roots) do
		for _,item in ipairs(root:GetDescendants()) do
			if item:IsA("Animator") and not seen[item] then
				seen[item]=true
				for _,track in ipairs(item:GetPlayingAnimationTracks()) do
					pcall(adjustTrack,track,track.Name)
				end
			end
		end
	end
end
function _restore_reload_tracks()
	for track,connection in pairs(_reload_speed_watches) do
		pcall(function() connection:Disconnect() end)
		_reload_speed_watches[track]=nil
	end
	for track,speed in pairs(_reload_track_orig) do
		pcall(function() track:AdjustSpeed(speed) end)
	end
	table.clear(_reload_track_orig)
end
function _clear_reload_watch(weapon)
	local connection=_reload_watches[weapon]
	if connection then
		pcall(function() connection:Disconnect() end)
		_reload_watches[weapon]=nil
	end
end
function _watch_reload_mag_in(weapon,track)
	_clear_reload_watch(weapon)
	if not _on or not f.rl or type(weapon)~="table" then return false end
	local properties=weapon.Properties
	if type(properties)~="table" or properties.RechargeTime or
		type(properties.ReloadAnimationCount)~="number" or
		properties.ReloadAnimationCount~=1 then return false end
	if typeof(track)~="Instance" or not track:IsA("AnimationTrack") or
		track.IsPlaying~=true then
		return false
	end
	local reloadIdentity=weapon.CurrentReloadIdentity
	local connection
	connection=track:GetMarkerReachedSignal("MagIn"):Once(function()
		_reload_watches[weapon]=nil
						_defer(function()
			if not _on or not f.rl or weapon.IsDestroyed==true or
				weapon.IsEquipped~=true or weapon.CurrentReloadIdentity~=reloadIdentity then
				return
			end
			local multiplier=math.clamp(tonumber(f.rs) or 1,1,3)
			pcall(_apply_reload_track_speed,weapon,multiplier,track)
		end)
	end)
	_reload_watches[weapon]=connection
	return true
end
function _find_reload_track(weapon)
	if type(weapon)~="table" then return nil end
	local managers={}
	if weapon.Viewmodel and weapon.Viewmodel.Animation then
		managers[#managers+1]=weapon.Viewmodel.Animation
	end
	if weapon.CharacterAnimator then managers[#managers+1]=weapon.CharacterAnimator end
	for _,manager in ipairs(managers) do
		if type(manager)=="table" then
			local animations=manager.Animations
			if type(animations)=="table" then
				local direct=animations.Reload or animations.reload
				if typeof(direct)=="Instance" and direct:IsA("AnimationTrack") and
					direct.IsPlaying then return direct end
				for name,track in pairs(animations) do
					if typeof(track)=="Instance" and track:IsA("AnimationTrack") and
						track.IsPlaying and string.find(string.lower(tostring(name)),
							"reload",1,true) then return track end
				end
			end
			if type(manager.getAnimation)=="function" then
				local ok,track=pcall(manager.getAnimation,manager,"Reload")
				if ok and typeof(track)=="Instance" and track:IsA("AnimationTrack") and
					track.IsPlaying then return track end
			end
		end
	end
	return nil
end
function _step_reload(weapon)
	if not f.rl or type(weapon)~="table" or weapon.IsDestroyed==true or
		weapon.IsEquipped~=true then
		if type(weapon)=="table" then
			_clear_reload_watch(weapon)
			_reload_seen[weapon]=nil
		end
		return
	end
	if weapon.IsReloading~=true then
		_clear_reload_watch(weapon)
		_reload_seen[weapon]=nil
		return
	end
	local track=_find_reload_track(weapon)
	if not track then return end
	local identity=weapon.CurrentReloadIdentity or track
	if _reload_seen[weapon]==identity then return end
	local ok,watching=pcall(_watch_reload_mag_in,weapon,track)
	if ok and watching then _reload_seen[weapon]=identity end
end
function M.getAmmoRemote()
	if M.ammoRemote and type(M.ammoRemote.Send)=="function" then
		return M.ammoRemote
	end
	local module=_child(_ns(),"Database","Security","Remotes")
	if not module then return nil end
	local ok,remotes=M.safeRequire(module)
	local inventory=ok and type(remotes)=="table" and remotes.Inventory
	local remote=type(inventory)=="table" and inventory.ReloadWeapon
	if type(remote)~="table" or type(remote.Send)~="function" then return nil end
	M.ammoRemote=remote
	return remote
end
function M.finishAmmoReload(weapon,infinite)
	if type(weapon)~="table" or weapon.IsDestroyed==true or
		weapon.IsEquipped~=true then return false end
				if weapon.IsBurstShooting==true then return false end
	local properties=weapon.Properties
	local maximum=type(properties)=="table" and tonumber(properties.Rounds)
	local rounds=tonumber(weapon.Rounds)
	if not maximum or not rounds or maximum<=0 or rounds>=maximum then return false end
	local capacity=math.max(tonumber(weapon.Capacity) or 0,0)
	if infinite then
		capacity=math.max(capacity,tonumber(properties.Capacity) or 0,maximum-rounds)
	end
	local loaded=math.min(maximum-rounds,capacity)
	if loaded<=0 then return false end
	local remote=M.getAmmoRemote()
	if not remote or not weapon.Identifier then return false end
	local reloadCount=math.max(math.floor(tonumber(properties.ReloadAnimationCount) or 1),1)
	local perLoad=reloadCount>1 and math.max(maximum/reloadCount,1) or loaded
	local packetRounds,packetCapacity=rounds,capacity
	local packets=reloadCount>1 and math.ceil(loaded/perLoad) or 1
	local sent=pcall(function()
		for _=1,packets do
			remote.Send({Identifier=weapon.Identifier,
				Rounds=packetRounds,Capacity=packetCapacity})
			local amount=math.min(perLoad,maximum-packetRounds,packetCapacity)
			packetRounds=packetRounds+amount
			packetCapacity=math.max(0,packetCapacity-amount)
		end
	end)
	if not sent then return false end
	local deathmatch=workspace:GetAttribute("Gamemode")=="Deathmatch" and reloadCount==1
	weapon.Rounds=deathmatch and maximum or rounds+loaded
	weapon.Capacity=deathmatch and (tonumber(properties.Capacity) or capacity) or
		(infinite and math.max(tonumber(properties.Capacity) or 0,capacity-loaded)
			or math.max(0,capacity-loaded))
	weapon.CurrentReloadIdentity=nil
	weapon.IsReloading=false
	weapon.ReloadStartTick=0
	if weapon.ReloadTrackFinishedConnection then
		pcall(function() weapon.ReloadTrackFinishedConnection:Disconnect() end)
		weapon.ReloadTrackFinishedConnection=nil
	end
	local track=_find_reload_track(weapon)
	if track then pcall(function() track:Stop(0) end) end
	pcall(function()
		local animation=weapon.Viewmodel and weapon.Viewmodel.Animation
		if animation and type(animation.stop)=="function" then
			animation:stop("Reload")
			animation:stop("ReloadAction")
			animation:stop("ReloadEnd")
		end
		local animator=weapon.CharacterAnimator
		if animator and type(animator.stop)=="function" then
			animator:stop("Reload")
			animator:stop("ReloadAction")
			animator:stop("ReloadEnd")
		end
	end)
	return true
end
function M.installAmmoHook()
	if M.ammoHooked then return true end
	local module=_child(_ns(),"Components","Weapon","Classes","Weapon")
	if not module then return false end
	local ok,class=M.safeRequire(module)
	if not ok or type(class)~="table" or type(class.shoot)~="function" then
		return false
	end
	if not M.registerModule(module,class) then return false end
	local hooked,_,_,_,restore=_hook_method(class,"shoot",
		function(original,weapon,...)
			if f.ia and type(weapon)=="table" and weapon.IsEquipped==true and
				weapon.IsDestroyed~=true then
				local properties=weapon.Properties
				local maximum=type(properties)=="table" and tonumber(properties.Rounds)
				local rounds=tonumber(weapon.Rounds)
				if maximum and rounds and rounds<=1 and rounds<maximum then
					M.finishAmmoReload(weapon,true)
				end
			end
			local results=table.pack(original(weapon,...))
												if f.ia and type(weapon)=="table" and weapon.IsEquipped==true and
				weapon.IsDestroyed~=true and (tonumber(weapon.Rounds) or 0)<=0 then
				M.finishAmmoReload(weapon,true)
			end
			return table.unpack(results,1,results.n)
		end)
	M.ammoHooked=hooked==true
	if restore then
		M.ammoHookRestore=restore
		M.hookRestores[#M.hookRestores+1]=restore
	end
	return M.ammoHooked
end
function M.stepAmmo(weapon)
	if not f.ir and not f.ia then return end
	local now=tick()
	if type(X)=="table" and not X.weaponBound and now>=(X.weaponRetry or 0) then
		X.weaponRetry=now+0.5
		pcall(X.installWeapon)
	end
	if (type(weapon)~="table" or weapon.IsDestroyed==true or
		weapon.IsEquipped~=true) and type(X)=="table" and X.weaponBound then
		pcall(X.refreshWeapon)
		weapon=X.weapon
	end
	if type(weapon)~="table" or weapon.IsDestroyed==true or
		weapon.IsEquipped~=true then return end
	if f.ia and not M.ammoHooked and now>=(M.ammoHookRetry or 0) then
		M.ammoHookRetry=now+1
		M.installAmmoHook()
	end
	if now<(M.ammoNext or 0) then return end
	local rounds=tonumber(weapon.Rounds) or 0
	local properties=weapon.Properties
	local maximum=type(properties)=="table" and tonumber(properties.Rounds) or 0
	local low=f.ia and rounds<=1 and rounds<maximum
	if (f.ir and weapon.IsReloading==true) or low then
		local repaired=M.finishAmmoReload(weapon,f.ia)
						M.ammoNext=now+(repaired and 0.06 or 0.015)
	end
end
_connect(a3.InputBegan,function(i,processed)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then
		local consumed=processed==true or (X and X.blocked and X.blocked())
		_sh=not consumed
		if consumed then
			if X then X.firstShotBufferedUntil=0 end
			return
		end
		-- Preserve a short tap made while the round inventory is still being rebuilt.
		-- The coordinator consumes it as soon as an equipped weapon becomes available.
		if X then
			local now=tick()
			X.fireInputAt=now
			if now<(X.roundFireWarmUntil or 0) or type(X.weapon)~="table" then
				X.firstShotBufferedUntil=math.max(now+0.45,X.roundFireWarmUntil or 0)
			end
		end
	end
end)
_connect(a3.InputEnded,function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then
		_sh=false
		if X then
			X.firstShotBufferedUntil=0
			if X.releaseTrigger then X.releaseTrigger(true) end
		end
	end
end)
X={}
X.ownerAttribute="JavorRuntimeOwner"
X.ownerTag="JavorRuntimeOwned"
X.ownerCollection=game:GetService("CollectionService")
do
	local ok,guid=pcall(a6.GenerateGUID,a6,false)
	X.runtimeOwner=ok and tostring(guid) or
		("javor-"..tostring(os.clock()).."-"..tostring(math.random(100000,999999)))
end
X.ownedInstances=setmetatable({},{__mode="k"})
function X.own(instance)
	if typeof(instance)~="Instance" then return instance end
	X.ownedInstances[instance]=true
	pcall(function() instance:SetAttribute(X.ownerAttribute,X.runtimeOwner) end)
	pcall(function() X.ownerCollection:AddTag(instance,X.ownerTag) end)
	return instance
end
function X.destroyOwnedInstances()
	local owned={}
	for instance in pairs(X.ownedInstances or {}) do owned[#owned+1]=instance end
	for index=#owned,1,-1 do
		local instance=owned[index]
		pcall(function() X.ownerCollection:RemoveTag(instance,X.ownerTag) end)
		pcall(function() instance:Destroy() end)
		X.ownedInstances[instance]=nil
	end
end
function X.removeStaleOwnedInstances()
	local ok,tagged=pcall(X.ownerCollection.GetTagged,X.ownerCollection,X.ownerTag)
	if not ok or type(tagged)~="table" then return end
	for _,instance in ipairs(tagged) do
		local owner=nil
		pcall(function() owner=instance:GetAttribute(X.ownerAttribute) end)
		if type(owner)=="string" and string.sub(owner,1,6)=="javor-"
			and owner~=X.runtimeOwner then
			pcall(function() X.ownerCollection:RemoveTag(instance,X.ownerTag) end)
			pcall(function() instance:Destroy() end)
		end
	end
end
function X.removeStaleInterfaceRoots()
	local roots={lp and lp:FindFirstChildOfClass("PlayerGui")}
	pcall(function() roots[#roots+1]=game:GetService("CoreGui") end)
	local hiddenGetter=type(gethui)=="function" and gethui or nil
	if hiddenGetter then
		local ok,root=pcall(hiddenGetter)
		if ok then roots[#roots+1]=root end
	end
	local names={JavorOverlay=true,JavorMain=true,JavorBugReport=true}
	local seen={}
	for _,root in ipairs(roots) do
		if typeof(root)=="Instance" and not seen[root] then
			seen[root]=true
			for _,item in ipairs(root:GetChildren()) do
				if names[item.Name] then pcall(function() item:Destroy() end) end
			end
		end
	end
end
X.removeStaleOwnedInstances()
X.removeStaleInterfaceRoots()
__javorEmergencyCleanup=function()
	if type(_ul)=="function" then pcall(_ul);return end
	_on=false
	local current=coroutine.running()
	for _,connection in ipairs(_connections or {}) do
		pcall(function() connection:Disconnect() end)
	end
	for thread in pairs(_delayed_tasks or {}) do
		if thread~=current then pcall(task.cancel,thread) end
		_delayed_tasks[thread]=nil
	end
	pcall(function()
		if X and X.cascadeApp then
			local root=X.cascadeApp.__instance or X.cascadeApp
			if root and root.Destroy then root:Destroy() end
		end
	end)
	pcall(function() if X and X.destroyOwnedInstances then X.destroyOwnedInstances() end end)
	pcall(function() if g and g.Parent then g:Destroy() end end)
end
X.startedAt=tick()
X.mobile=_mobile
X.perf=_mobile and {
	playerScan=0.15,espFrame=1/30,overlayFast=1/20,overlayInfo=1/20,
	customModels=1/30,worldEffects=1/20,worldStudio=1/15,
	ui=0.35,layout=0.25,worldScan=0.75,healthScan=0.12,stats=0.5,
	toggleScan=0.2,status=0.35,noclipGuard=0.4,nade=1/20,
	grenadeTrack=1/15,hudVisual=1/30,soundVisual=1/15,
	telemetry=900,mlSample=2,mlMax=60,telemetryBoot=15,
	weatherScale=0.45,materialMax=450,materialBudget=320,
	linePool=96,fxPool=64,nearPlaneCheck=1,eventLog=80,
} or {
	playerScan=0.1,espFrame=0,overlayFast=1/30,overlayInfo=1/30,
	customModels=1/60,worldEffects=1/30,worldStudio=1/20,
	ui=0.2,layout=0.12,worldScan=0.4,healthScan=1/15,stats=0.3,
	toggleScan=0.1,status=0.2,noclipGuard=0.25,nade=1/30,
	grenadeTrack=1/30,hudVisual=1/60,soundVisual=1/30,
	telemetry=300,mlSample=0.5,mlMax=300,telemetryBoot=5,
	weatherScale=1,materialMax=1200,materialBudget=900,
	linePool=180,fxPool=160,nearPlaneCheck=0.5,eventLog=160,
}
X.scheduler={next={}}
function X.backgroundInterval(interval)
	return math.max(tonumber(interval) or 0,0)
end
function X.taskDue(name,now,interval)
	interval=X.backgroundInterval(interval)
	if interval<=0 then return true end
	now=now or os.clock()
	local due=X.scheduler.next[name] or 0
	if now<due then return false end
	X.scheduler.next[name]=now+interval
	return true
end
X.mobileAimHeld=false
X.mobileOrbitTouch=nil
X.mobileJumpUntil=0
function X.jumpInputHeld()
	return a3:IsKeyDown(Enum.KeyCode.Space) or
		(_mobile and tick()<(X.mobileJumpUntil or 0))
end
_connect(a3.JumpRequest,function()
	if _mobile then X.mobileJumpUntil=tick()+0.22 end
end)
X.tpMouseDelta=Vector2.zero
X.tpMousePosition=nil
X.tpOrbitAction="__javor_tp_orbit_"..tostring(math.random(100000,999999))
_connect(a3.InputBegan,function(input,processed)
	if not _mobile or processed or input.UserInputType~=Enum.UserInputType.Touch then
		return
	end
	local camera=workspace.CurrentCamera
	local viewport=camera and camera.ViewportSize or Vector2.new(1,1)
	if f.tpfree and not X.menuOpen() and input.Position.X>viewport.X*0.42 then
		X.mobileOrbitTouch=input
	end
end)
_connect(a3.InputChanged,function(input)
	if input.UserInputType==Enum.UserInputType.MouseMovement then
		local raw=input.Delta
		local delta=Vector2.new(raw.X,raw.Y)
		local position=Vector2.new(input.Position.X,input.Position.Y)
		if delta.Magnitude<0.001 and X.tpMousePosition then
			local moved=position-X.tpMousePosition
			if moved.Magnitude<200 then delta=moved end
		end
		X.tpMousePosition=position
		X.tpMouseDelta=X.tpMouseDelta+delta
	elseif _mobile and input.UserInputType==Enum.UserInputType.Touch and
		input==X.mobileOrbitTouch then
		local raw=input.Delta
		X.tpMouseDelta=X.tpMouseDelta+Vector2.new(raw.X,raw.Y)
	end
end)
_connect(a3.InputEnded,function(input)
	if input==X.mobileOrbitTouch then X.mobileOrbitTouch=nil end
end)
function X.setTpOrbitOwnership(camera,want)
	want=want and true or false
	if want and X.tpOrbitOwned and camera and X.tpOrbitCamera~=camera then
		X.setTpOrbitOwnership(X.tpOrbitCamera,false)
	end
	if want then
		if not X.simHooked and tick()>=(X.tpOrbitMovementRetry or 0) then
			X.tpOrbitMovementRetry=tick()+1
			pcall(X.installMovementRuntime)
		end
		if not X.tpOrbitOwned then
			X.tpOrbitOwned=true
			X.tpOrbitCamera=camera
			X.tpOrbitAimLook=camera and camera.CFrame.LookVector or Vector3.new(0,0,-1)
			X.tpOrbitAimUp=camera and camera.CFrame.UpVector or Vector3.yAxis
												local character=lp.Character
			local root=character and character:FindFirstChild("HumanoidRootPart")
			local controller=X.currentCharacterController and X.currentCharacterController()
			X.tpOrbitBodyYaw=type(controller)=="table" and
				(tonumber(controller.CurrentYRotation) or tonumber(controller.TargetYRotation)) or nil
			if X.tpOrbitBodyYaw==nil and root then
				local _,yaw=root.CFrame:ToOrientation()
				X.tpOrbitBodyYaw=yaw
			end
			X.tpOrbitBodyConn=a2.Heartbeat:Connect(function()
				if not X.tpOrbitOwned or f.aa then return end
				local character=lp.Character
				local root=character and character:FindFirstChild("HumanoidRootPart")
				local humanoid=character and character:FindFirstChildOfClass("Humanoid")
				if humanoid~=X.tpOrbitHumanoid then
					if X.tpOrbitHumanoid and X.tpOrbitHumanoid.Parent then
						X.tpOrbitHumanoid.AutoRotate=X.tpOrbitAutoRotate~=false
					end
					X.tpOrbitHumanoid=humanoid
					X.tpOrbitAutoRotate=humanoid and humanoid.AutoRotate or nil
				end
				if humanoid and humanoid.AutoRotate then humanoid.AutoRotate=false end
																local controller=X.charSelf
				if type(controller)~="table" or controller.IsDestroyed==true or
					(character and controller.Character and controller.Character~=character) then
					controller=X.currentCharacterController and X.currentCharacterController() or nil
				end
				if type(controller)=="table" and
					type(controller.TargetYRotation)=="number" then
					if X.tpOrbitBodyYaw==nil then
						X.tpOrbitBodyYaw=tonumber(controller.CurrentYRotation) or
							controller.TargetYRotation
					end
					controller.TargetYRotation=X.tpOrbitBodyYaw
					controller.CurrentYRotation=X.tpOrbitBodyYaw
					local align=root and X.alignOf and X.alignOf(root)
					if align then align.CFrame=CFrame.Angles(0,X.tpOrbitBodyYaw,0) end
				end
			end)
		end
		return
	end
	if not X.tpOrbitOwned then return end
	if X.tpOrbitBodyConn then
		pcall(function() X.tpOrbitBodyConn:Disconnect() end)
	end
	if X.tpOrbitHumanoid and X.tpOrbitHumanoid.Parent then
		pcall(function()
			X.tpOrbitHumanoid.AutoRotate=X.tpOrbitAutoRotate~=false
		end)
	end
	X.tpOrbitOwned=false
	X.tpOrbitCamera=nil
	X.tpOrbitAimLook=nil
	X.tpOrbitAimUp=nil
	X.tpOrbitBodyConn=nil
	X.tpOrbitBodyYaw=nil
	X.tpOrbitHumanoid=nil
	X.tpOrbitAutoRotate=nil
end
X.bhAutoHeld=false
function X.resetBhopAutoJump()
    X.bhAutoHeld=false
	if X.resetBhopAutoStrafe then X.resetBhopAutoStrafe() end
end
function X.stepBhopAutoJump(humanoid)
				if not f.bh or X.flyOn then
		X.resetBhopAutoJump()
		if X.jumpRestore and X.needsCharHook and not X.needsCharHook() then
			X.releaseCharHook()
		end
        return false
    end
    if not X.jumpRestore then X.armCharHook() end
    X.bhAutoHeld=(not a3:GetFocusedTextBox()) and X.jumpInputHeld()
    return X.bhAutoHeld
end
_ec={}
g=nil
_esp_enabled_last=false
_chamsHost=nil
function _chams_parent()
    if not _chamsHost or not _chamsHost.Parent then
		_chamsHost=X.own(Instance.new("Folder"))
        _chamsHost.Name=X.rname()
        _chamsHost.Parent=workspace
    end
    return _chamsHost
end
function _destroy_chams_boxes(o)
    if not o then return end
            if o.highlightVisible then
        pcall(function() o.highlightVisible:Destroy() end)
        o.highlightVisible=nil
    end
    if o.chamsPartHighlights then
        for part,h in pairs(o.chamsPartHighlights) do
            if h then pcall(function() h:Destroy() end) end
            o.chamsPartHighlights[part]=nil
        end
    end
    if o.chamsBaseClone then
        pcall(function() o.chamsBaseClone:Destroy() end)
        o.chamsBaseClone=nil
    end
end
function _destroy_esp(o)
    if not o then return end
    _destroy_chams_boxes(o)
    if o.highlight then pcall(function() o.highlight:Destroy() end) end
    if o.billboard then pcall(function() o.billboard:Destroy() end) end
    if o.box then pcall(function() o.box:Destroy() end) end
    if o.head then pcall(function() o.head:Destroy() end) end
    if o.snap then pcall(function() X.linePut(o.snap) end);o.snap=nil end
    if o.bones then
        for index=#o.bones,1,-1 do
            pcall(function() X.linePut(o.bones[index]) end)
            o.bones[index]=nil
        end
    end
    if o.bonesVisible then
        for index=#o.bonesVisible,1,-1 do
            pcall(function() X.linePut(o.bonesVisible[index]) end)
            o.bonesVisible[index]=nil
        end
    end
end
_connect(a1.PlayerRemoving,function(player)
	local entry=_ec[player]
	if entry then
		_destroy_esp(entry)
		_ec[player]=nil
	end
end)
function _hide_esp(o)
    if not o then return end
    if o.highlight then o.highlight.Enabled=false end
    o.chamsEnabled=false
    if o.highlightVisible then o.highlightVisible.Enabled=false end
    if o.billboard then o.billboard.Visible=false end
    o.billboardEnabled=false
    if o.box then o.box.Visible=false end
    if o.head then o.head.Visible=false end
    if o.snap then o.snap.Visible=false end
    if o.bones then
        for _,line in ipairs(o.bones) do line.Visible=false end
    end
    if o.bonesVisible then
        for _,line in ipairs(o.bonesVisible) do line.Visible=false end
    end
end
function _create_esp(player,character,root)
    if not cm or not g or not g.Parent then return nil end
                local billboard=Instance.new("Frame")
    billboard.Name=X.rname()
    billboard.Size=UDim2.fromOffset(1,1)
    billboard.BackgroundTransparency=1
    billboard.BorderSizePixel=0
    billboard.AnchorPoint=Vector2.new(0.5,0.5)
    billboard.ClipsDescendants=false
    billboard.Visible=false
    billboard.ZIndex=4
    billboard.Parent=X.layer
    local name=Instance.new("TextLabel",billboard)
    name.AnchorPoint=Vector2.new(0.5,1)
    name.Position=UDim2.new(0.5,0,0,-3)
    name.Size=UDim2.fromOffset(150,16)
    name.BackgroundTransparency=1
    name.Font=Enum.Font.Code
    name.TextStrokeTransparency=0.12
    name.TextColor3=Color3.fromRGB(255,255,255)
    name.TextSize=13
    name.ZIndex=6
    name.Text=""
    name.Parent=billboard
    local distance=Instance.new("TextLabel",billboard)
    distance.AnchorPoint=Vector2.new(0.5,0)
    distance.Size=UDim2.fromOffset(170,13)
    distance.BackgroundTransparency=1
    distance.Font=Enum.Font.Code
    distance.TextStrokeTransparency=0.18
    distance.TextColor3=Color3.fromRGB(225,225,225)
    distance.TextSize=11
    distance.ZIndex=6
    distance.Text=""
    distance.Parent=billboard
    local healthBack=Instance.new("Frame",billboard)
    healthBack.AnchorPoint=Vector2.new(1,0)
    healthBack.Position=UDim2.fromOffset(-5,0)
    healthBack.Size=UDim2.fromOffset(4,1)
    healthBack.BorderSizePixel=0
    healthBack.BackgroundColor3=Color3.fromRGB(4,4,4)
    healthBack.BackgroundTransparency=0.08
    healthBack.Visible=false
    local health=Instance.new("Frame",healthBack)
    health.AnchorPoint=Vector2.new(0.5,1)
    health.Position=UDim2.new(0.5,0,1,0)
    health.Size=UDim2.new(0,2,1,0)
    health.BorderSizePixel=0
    health.BackgroundColor3=Color3.fromRGB(75,220,95)
    health.ZIndex=6
    local chip=Instance.new("Frame",billboard)
    chip.AnchorPoint=Vector2.new(0.5,1)
    chip.Position=UDim2.new(0.5,0,0,-2)
    chip.Size=UDim2.fromOffset(104,20)
    chip.BorderSizePixel=0
    chip.BackgroundColor3=Color3.fromRGB(10,10,13)
    chip.BackgroundTransparency=0.45
    chip.Visible=false
    chip.ZIndex=5
    Instance.new("UICorner",chip).CornerRadius=UDim.new(0,6)
    local function detailLine(size)
        local label=Instance.new("TextLabel",billboard)
        label.AnchorPoint=Vector2.new(0.5,0)
        label.Size=UDim2.fromOffset(190,13)
        label.BackgroundTransparency=1
        label.Font=Enum.Font.Code
        label.TextStrokeTransparency=0.18
        label.TextColor3=Color3.fromRGB(225,225,225)
        label.TextSize=size
        label.Text=""
        label.Visible=false
        label.ZIndex=6
        return label
    end
    local ammo=detailLine(10)
    local pen=detailLine(9)
    local kill=detailLine(9)
    local box=Instance.new("Frame")
    box.Name=X.rname();box.BackgroundTransparency=1;box.BorderSizePixel=0
    box.AnchorPoint=Vector2.new(0.5,0.5);box.Visible=false
    box.ZIndex=2;box.Parent=X.layer
    local fill=Instance.new("Frame")
    fill.Name="BoxFill";fill.Size=UDim2.fromScale(1,1)
    fill.BackgroundTransparency=1;fill.BorderSizePixel=0
    fill.ZIndex=1;fill.Parent=box
    local edges={}
    local edgeStrokes={}
    for index=1,8 do
        local edge=Instance.new("Frame",box)
        edge.BorderSizePixel=0;edge.BackgroundColor3=Color3.fromRGB(255,70,70)
        edge.ZIndex=2
        edges[index]=edge
        local stroke=Instance.new("UIStroke",edge)
        stroke.Color=Color3.fromRGB(0,0,0)
        stroke.Thickness=1
        stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
        edgeStrokes[index]=stroke
    end
    local head=Instance.new("Frame")
    head.Name="HeadDot";head.AnchorPoint=Vector2.new(0.5,0.5)
    head.BorderSizePixel=0;head.Visible=false;head.ZIndex=3
    head.Parent=X.layer
    Instance.new("UICorner",head).CornerRadius=UDim.new(1,0)
    return {
        character=character,
        highlight=nil,
        head=head,
        bones={},
        snap=nil,
        billboard=billboard,
        name=name,
        distance=distance,
        healthBack=healthBack,
        health=health,
        box=box,
        fill=fill,
        chip=chip,
        ammo=ammo,
        pen=pen,
        kill=kill,
		detailLabels={ammo,pen,kill},
        edges=edges,
        edgeStrokes=edgeStrokes,
    }
end
_bone_chain={
    {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},
    {"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},
    {"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},
    {"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},
    {"RightLowerLeg","RightFoot"},
}
function _esp_bone_parts(o,character,now)
	if o.boneCharacter~=character or not o.boneParts or
		(o.boneMissing and now>=(o.boneRefreshAt or 0)) then
		local parts=table.create(#_bone_chain)
		local missing=false
		for index,pair in ipairs(_bone_chain) do
			local a=character:FindFirstChild(pair[1])
			local b=character:FindFirstChild(pair[2])
			parts[index]={a,b}
			if not a or not b then missing=true end
		end
		o.boneCharacter=character
		o.boneParts=parts
		o.boneMissing=missing
		o.boneRefreshAt=now+1
	end
	return o.boneParts
end
function _ensure_chams(o,character)
    local h=o.highlight
    local parent=_chams_parent()
    if not h or not h.Parent then
        h=Instance.new("Highlight")
        h.Name=X.rname()
        h.Enabled=false
        h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
        h.Parent=parent
        o.highlight=h
        o.chamsEnabled=false
    elseif h.Parent~=parent then
        h.Parent=parent
    end
    if o.chamsCharacter~=character then
        h.Adornee=character
        o.chamsCharacter=character
    end
    return h
end
function _update_chams(o,character,enabled,color,fillTransparency,outlineTransparency)
    if not enabled then
        if o.highlight and o.chamsEnabled~=false then o.highlight.Enabled=false end
        o.chamsEnabled=false
        return
    end
    local h=_ensure_chams(o,character)
    if o.chamsColor~=color then
        h.FillColor=color
        h.OutlineColor=color
        o.chamsColor=color
    end
    if o.chamsFill~=fillTransparency then
        h.FillTransparency=fillTransparency
        o.chamsFill=fillTransparency
    end
    if o.chamsOutline~=outlineTransparency then
        h.OutlineTransparency=outlineTransparency
        o.chamsOutline=outlineTransparency
    end
    if o.chamsEnabled~=true then h.Enabled=true end
    o.chamsEnabled=true
end
function _draw_extras(o,character,root,color,shown,skeletonShown,skeletonColor,camera,now)
        local head=o.headPart
    if not head or not head.Parent then
        head=character:FindFirstChild("Head")
        o.headPart=head
    end
    if shown and f.esphead and head then
        local screen,visible,depth=X.projectWithCamera(camera,head.Position)
        if screen and visible and depth>0 then
            local size=math.clamp(90/depth,3,14)
            o.head.Size=UDim2.fromOffset(size,size)
            o.head.Position=UDim2.fromOffset(screen.X,screen.Y)
            o.head.BackgroundColor3=color
            o.head.Visible=true
        else
            o.head.Visible=false
        end
    else
        o.head.Visible=false
    end
        if shown and f.espsnap then
        local screen,visible=X.projectWithCamera(camera,root.Position)
        if screen and visible and camera then
            o.snap=o.snap or X.lineGet(X.layer,2)
            o.snap.Visible=true
            X.lineDraw(o.snap,
                Vector2.new(camera.ViewportSize.X*0.5,camera.ViewportSize.Y),
                screen,1,color,0.35)
        elseif o.snap then
            o.snap.Visible=false
        end
    elseif o.snap then
        o.snap.Visible=false
    end
            local used=0
    if skeletonShown and f.espskel then
        local drawColor=skeletonColor or color
		for _,pair in ipairs(_esp_bone_parts(o,character,now)) do
			local a,b=pair[1],pair[2]
			if a and b then
                local pa,va=X.projectWithCamera(camera,a.Position)
                local pb,vb=X.projectWithCamera(camera,b.Position)
                if pa and pb and va and vb then
                    used=used+1
                    local line=o.bones[used]
                    if not line then line=X.lineGet(X.layer,2);o.bones[used]=line end
					line.Visible=true
					local segmentColor=drawColor
					if f.esppartvis and
						(X.visibleTo(a,character) or X.visibleTo(b,character)) then
						segmentColor=X.col(f.espchvisc)
					end
					X.lineDraw(line,pa,pb,1.35,segmentColor,0.16)
                end
            end
        end
    end
    for index=used+1,#o.bones do o.bones[index].Visible=false end
end
X.espFootNames={"LeftFoot","RightFoot","LeftLowerLeg","RightLowerLeg"}
function X.espScreenBounds(camera,character,root,cache)
	if not camera or not character or not root then return nil end
	local head=cache and cache.boundsHead
	if not head or not head.Parent then
		head=character:FindFirstChild("Head")
		if cache then cache.boundsHead=head end
	end
	if not head or not head:IsA("BasePart") then return nil end
	local bottomY=root.Position.Y-math.max(root.Size.Y*1.45,2.7)
	if cache and not cache.boundsFeet then
		cache.boundsFeet={}
		for index,partName in ipairs(X.espFootNames) do
			cache.boundsFeet[index]=character:FindFirstChild(partName)
		end
	end
	for index,partName in ipairs(X.espFootNames) do
		local part=cache and cache.boundsFeet and cache.boundsFeet[index]
		if not part or not part.Parent then
			part=character:FindFirstChild(partName)
			if cache and cache.boundsFeet then cache.boundsFeet[index]=part end
		end
		if part and part:IsA("BasePart") then
			bottomY=math.min(bottomY,part.Position.Y-part.Size.Y*0.5)
		end
	end
	local topWorld=head.Position+Vector3.new(0,head.Size.Y*0.55+0.12,0)
	local bottomWorld=Vector3.new(root.Position.X,bottomY,root.Position.Z)
	local top,_,topDepth=X.projectWithCamera(camera,topWorld)
	local bottom,_,bottomDepth=X.projectWithCamera(camera,bottomWorld)
	if not top or not bottom or (topDepth or 0)<=0.05 or (bottomDepth or 0)<=0.05 then
		return nil
	end
	local topY,bottomYScreen=math.min(top.Y,bottom.Y),math.max(top.Y,bottom.Y)
	local rawHeight=bottomYScreen-topY
	if rawHeight~=rawHeight or rawHeight==math.huge or rawHeight==-math.huge or
		rawHeight<7 then return nil end
	local centerX=(top.X+bottom.X)*0.5
	if centerX~=centerX or centerX==math.huge or centerX==-math.huge then return nil end
	local width=rawHeight*0.46
	local torso=cache and cache.boundsTorso
	if not torso or not torso.Parent then
		torso=character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
		if cache then cache.boundsTorso=torso end
	end
	if torso and torso:IsA("BasePart") then
		local span=math.max(torso.Size.X*0.68,0.85)
		local leftShoulder,_,leftDepth=X.projectWithCamera(camera,
			torso.Position-camera.CFrame.RightVector*span)
		local rightShoulder,_,rightDepth=X.projectWithCamera(camera,
			torso.Position+camera.CFrame.RightVector*span)
		if leftShoulder and rightShoulder and (leftDepth or 0)>0 and
			(rightDepth or 0)>0 then
			width=math.max(width,math.abs(rightShoulder.X-leftShoulder.X))
		end
	end
	local scale=tonumber(f.espboxscale) or 1.16
	if scale~=scale or scale==math.huge or scale==-math.huge then scale=1.16 end
	scale=math.clamp(scale,1,1.5)
	local verticalPad=rawHeight*(scale-1)*0.5
	topY=topY-verticalPad
	bottomYScreen=bottomYScreen+verticalPad
	local height=rawHeight*scale
	if width~=width or width==math.huge or width==-math.huge then
		width=rawHeight*0.46
	end
	width=math.clamp(width*scale,6,math.max(6,height*0.78))
	local left,right=centerX-width*0.5,centerX+width*0.5
	local viewport=camera.ViewportSize
	local intersects=right>=0 and left<=viewport.X and
		bottomYScreen>=0 and topY<=viewport.Y
	return left,topY,right,bottomYScreen,intersects
end
function _de()
	if not f.e then
		if _esp_enabled_last then
			for _,o in pairs(_ec) do _hide_esp(o) end
			_esp_enabled_last=false
		end
		return
	end
	if X.overlaySuppressed then
		for _,o in pairs(_ec) do _hide_esp(o) end
		return
	end
	if not X.taskDue("esp",os.clock(),X.perf.espFrame) then return end
	_esp_enabled_last=true
	for p,o in pairs(_ec) do
		if not p or not p.Parent or not p.Character then
			_destroy_esp(o)
			_ec[p]=nil
		elseif not X.playerCache[p] then
			_hide_esp(o)
		end
	end
	local now=tick()
					local observer=X.observerPlayer()
	if X.playerObserver~=observer then
		X.refreshPlayers(true)
		observer=X.playerObserver or observer
	end
	if observer~=lp and _ec[observer] then _hide_esp(_ec[observer]) end
	local camera=workspace.CurrentCamera or cm
	local origin=camera and camera.CFrame.Position or Vector3.zero
	X.espHue=0
	for _,entry in ipairs(X.plist) do
		local p=entry.player
		X.espHue=(X.espHue or 0)+1
		if p~=observer then
			local ch,hm,rt=entry.character,entry.humanoid,entry.root
			local alive=rt and _esp_player(p,ch,hm,rt)
			if alive then
				if not _ec[p] or _ec[p].character~=ch then
					_destroy_esp(_ec[p])
					_ec[p]=_create_esp(p,ch,rt)
				end
				local o=_ec[p]
				if o then
																								local fr=entry.espFriendly
					local invulnerable=entry.invulnerable==true
					local range=(rt.Position-origin).Magnitude
					local aimed=(X.aimTarget and X.aimTarget.Parent==ch) or
						(X.rageSolution and X.rageSolution.character==ch)
															local rgbOn=f.esprgb or f.espfrgb
					local rgbColor=rgbOn and X.rainbow(X.espHue or 0,now) or nil
					local visibilityStyled=not fr and
						(f.espvis or f.espseen or f.espchvis or f.esppartvis)
					local visibleNow=false
					if visibilityStyled then
						visibleNow=X.visibleCharacter(ch,rt)==true
					end
					local normalColor=X.col(fr and f.espca or
						((f.espseen and visibleNow) and f.espcv or f.espce))
					local color=rgbColor or normalColor
					if f.esptarget and aimed then color=X.col(f.esptargetc) end
					if f.espfrgb and rgbColor then color=rgbColor end
					if invulnerable then color=X.col(f.espinvc) end
															local fade=0
					if f.espfade then
						fade=math.clamp((range/math.max(f.espmax,1))^2,0,0.85)
					end
															local chamsShown=range<=f.espmax
					if fr and not f.espteam then chamsShown=false end
					local shown=chamsShown and (not f.espvis or visibleNow)
					local baseChamsColor=rgbColor or normalColor
					if f.espchvis and visibleNow then
						baseChamsColor=X.col(f.espchvisc)
					end
					if f.esptarget and aimed then baseChamsColor=X.col(f.esptargetc) end
					if f.espfrgb and rgbColor then baseChamsColor=rgbColor end
					if invulnerable then baseChamsColor=X.col(f.espinvc) end
					if o.root~=rt then o.root=rt end
										_update_chams(
						o,ch,
						chamsShown and f.esphl,
						baseChamsColor,
						math.clamp(f.espfill+fade,0,1),
						math.clamp(f.espout+fade,0,1)
					)
															if now>=(o.infoNext or 0) then
						o.infoNext=now+0.1
						o.name.Text=p.DisplayName
						o.name.TextColor3=invulnerable and color or
							(rgbOn and color or X.col(f.espnamec))
						o.name.TextSize=f.esptext
						o.name.TextTransparency=fade
						o.name.Visible=f.espname
						o.chip.Visible=f.espname and f.espchip
						o.chip.BackgroundTransparency=math.clamp(0.45+fade,0,1)
						local health=_health_of(ch,hm)
						local fraction=math.clamp(health/_max_health_of(ch,hm),0,1)
						o.healthFraction=fraction
						o.distance.Text=f.esphpn
							and string.format("%.0fm   %d hp",range/3,math.floor(health))
							or string.format("%.0fm",range/3)
						o.distance.TextColor3=invulnerable and color or
							(rgbOn and color or X.col(f.espdistc))
						o.distance.TextSize=math.max(f.esptext-2,8)
						o.distance.TextTransparency=fade
						o.distance.Visible=f.espdist
						o.health.BackgroundColor3=(f.espfrgb and rgbColor)
							or Color3.fromRGB(255*(1-fraction),255*fraction,0)
						o.healthBack.Visible=f.esphp
					end
										local panelWanted=f.espboxon or f.espname or f.espdist or f.esphp or
						o.ammo.Visible or o.pen.Visible or o.kill.Visible
					local left,topY,right,bottomY,onScreen=nil,nil,nil,nil,false
					if panelWanted then
						left,topY,right,bottomY,onScreen=X.espScreenBounds(camera,ch,rt,o)
					end
					if shown and panelWanted and onScreen then
																					local width=math.max(math.floor(right-left+0.5),6)
							local height=math.max(math.floor(bottomY-topY+0.5),8)
							local centerX,centerY=(left+right)*0.5,(topY+bottomY)*0.5
							o.box.Visible=f.espboxon
							o.box.Position=UDim2.fromOffset(centerX,centerY)
							o.billboard.Position=UDim2.fromOffset(centerX,centerY)
							local layoutChanged=o.panelWidth~=width or o.panelHeight~=height
							if layoutChanged then
								o.box.Size=UDim2.fromOffset(width,height)
								o.billboard.Size=UDim2.fromOffset(width,height)
								o.name.Size=UDim2.fromOffset(math.max(width+56,120),16)
								o.chip.Size=UDim2.fromOffset(math.max(width+22,78),19)
								o.healthBack.Size=UDim2.fromOffset(4,height)
								o.panelWidth=width;o.panelHeight=height
							end
							local healthFraction=o.healthFraction or 1
							if o.healthDrawFraction~=healthFraction then
								o.health.Size=UDim2.new(0,2,healthFraction,0)
								o.healthDrawFraction=healthFraction
							end
							local below=3
							o.distance.Position=UDim2.new(0.5,0,1,below)
							if o.distance.Visible then below=below+13 end
							for _,label in ipairs(o.detailLabels) do
								label.Position=UDim2.new(0.5,0,1,below)
								label.TextTransparency=math.clamp(fade,0,1)
								if label.Visible then below=below+13 end
							end
							local panelVisible=f.espname or f.espdist or f.esphp or
								o.ammo.Visible or o.pen.Visible or o.kill.Visible
							if o.billboardEnabled~=panelVisible then
								o.billboard.Visible=panelVisible
								o.billboardEnabled=panelVisible
							end
														local edgeColour=color
							local weight=math.max(math.floor(f.espthick),1)
							local arm=(f.espbox=="corner")
								and math.max(width*math.clamp(f.espcorner,0.05,0.5),4)
								or 0
							if f.espboxon and o.boxColor~=edgeColour then
								o.fill.BackgroundColor3=edgeColour
								for _,edge in ipairs(o.edges) do edge.BackgroundColor3=edgeColour end
								o.boxColor=edgeColour
							end
							local fillTransparency=math.clamp(f.espboxfill,0,1)
							if f.espboxon and o.boxFill~=fillTransparency then
								o.fill.BackgroundTransparency=fillTransparency
								o.fill.Visible=fillTransparency<1
								o.boxFill=fillTransparency
							end
							local edgeLayoutChanged=o.edgeWidth~=width or
								o.edgeHeight~=height or o.edgeWeight~=weight or o.edgeArm~=arm
							for index,edge in ipairs(o.edges) do
								if f.espboxon and o.boxFade~=fade then
									edge.BackgroundTransparency=fade
									if o.edgeStrokes[index] then
										o.edgeStrokes[index].Transparency=math.clamp(fade+0.08,0,1)
									end
								end
								if edgeLayoutChanged then
									local horizontal=index<=4
									local length=horizontal and
										((arm>0) and arm or width) or ((arm>0) and arm or height)
									if horizontal then
										edge.Size=UDim2.fromOffset(length,weight)
										edge.Position=UDim2.fromOffset(
											(index%2==1) and 0 or (width-length),
											(index<=2) and 0 or (height-weight))
									else
										edge.Size=UDim2.fromOffset(weight,length)
										edge.Position=UDim2.fromOffset(
											(index%2==1) and 0 or (width-weight),
											(index<=6) and 0 or (height-length))
									end
								end
							end
							if edgeLayoutChanged then
								o.edgeWidth=width;o.edgeHeight=height
								o.edgeWeight=weight;o.edgeArm=arm
							end
							if f.espboxon then o.boxFade=fade end
					else
						o.box.Visible=false
						o.billboard.Visible=false
						o.billboardEnabled=false
					end
					_draw_extras(o,ch,rt,color,shown,chamsShown,baseChamsColor,camera,now)
				end
			else
				_hide_esp(_ec[p])
			end
		end
	end
end
function X.finalEspStep()
	local camera=workspace.CurrentCamera or cm
	if not camera then return end
	X.espRenderAttempts=(X.espRenderAttempts or 0)+1
	X.espRenderLastAttempt=os.clock()
	cm=camera
	local observer=X.observerPlayer and X.observerPlayer() or lp
	if X.espProjectionCamera~=camera or X.espProjectionObserver~=observer then
		X.espProjectionCamera=camera
		X.espProjectionObserver=observer
		-- Spectating changes the projection origin only. Rebuild immediately while
		-- refreshPlayers keeps LocalPlayer as the fixed team perspective.
		if X.refreshPlayers then X.refreshPlayers(true) end
	end
	local ok,err=pcall(_de)
	if ok then
		X.espRenderSuccesses=(X.espRenderSuccesses or 0)+1
		X.espRenderLastSuccess=os.clock()
	else
		X.espRenderFailures=(X.espRenderFailures or 0)+1
		X.espRenderLastError=tostring(err)
		X.espRenderLastErrorAt=os.clock()
		local now=os.clock()
		if now>=(X.espFailureLogAt or 0) then
			X.espFailureLogAt=now+2
			X.log("ERROR","ESP render failed: "..tostring(err))
		end
	end
end
function X.rname()
	local pool="abcdefghijklmnopqrstuvwxyz"
	local out=table.create(10)
	for index=1,10 do
		local pick=math.random(1,#pool)
		out[index]=string.sub(pool,pick,pick)
	end
	return table.concat(out)
end
X.tag=X.rname()
X.attrKey=X.rname()
function _rname()
	local pool="abcdefghijklmnopqrstuvwxyz"
	local out=table.create(10)
	for index=1,10 do
		local pick=math.random(1,#pool)
		out[index]=string.sub(pool,pick,pick)
	end
	return table.concat(out)
end
HIDDEN_GUI_CONTAINER=false
g=X.own(Instance.new("ScreenGui"))
g.Name="JavorOverlay";g.ResetOnSpawn=false;g.IgnoreGuiInset=true
g.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
g.DisplayOrder=10000
g.Enabled=not __javorUiHeld()
do
																		local host=lp:WaitForChild("PlayerGui")
	if HIDDEN_GUI_CONTAINER then
		local okHidden,hidden=pcall(function() return gethui() end)
		if okHidden and typeof(hidden)=="Instance" then host=hidden end
	end
	X.nativeGuiHost=host
	g.Parent=host
end
cl={
	bg=Color3.fromRGB(7,11,17),pn=Color3.fromRGB(18,27,39),
	ln=Color3.fromRGB(52,72,96),dm=Color3.fromRGB(139,153,173),
	tx=Color3.fromRGB(234,239,247),ht=Color3.fromRGB(255,255,255),
	wn=Color3.fromRGB(255,190,96),dn=Color3.fromRGB(232,103,112),
	wh=Color3.fromRGB(255,255,255),sf=Color3.fromRGB(28,40,55),
	sh=Color3.fromRGB(24,36,52),ac=Color3.fromRGB(38,135,255),
	ag=Color3.fromRGB(99,173,255),on=Color3.fromRGB(83,207,131),
	of=Color3.fromRGB(58,70,88),tm=Color3.fromRGB(139,153,173),
	vc=Color3.fromRGB(99,173,255),bd=Color3.fromRGB(52,72,96),
}
X.palette={
	green=Color3.fromRGB(59,255,122),lime=Color3.fromRGB(180,255,60),
	cyan=Color3.fromRGB(60,230,255),blue=Color3.fromRGB(70,140,255),
	purple=Color3.fromRGB(170,110,255),pink=Color3.fromRGB(255,110,200),
	red=Color3.fromRGB(255,70,70),orange=Color3.fromRGB(255,150,50),
	yellow=Color3.fromRGB(255,225,80),white=Color3.fromRGB(240,240,240),
	black=Color3.fromRGB(10,10,12),gray=Color3.fromRGB(125,130,140),
	gold=Color3.fromRGB(255,190,55),ice=Color3.fromRGB(165,225,255),
	magenta=Color3.fromRGB(255,55,235),teal=Color3.fromRGB(55,220,190),
}
X.paletteOrder={"green","lime","cyan","teal","blue","purple","magenta","pink",
	"red","orange","yellow","gold","ice","white","gray","black"}
function X.col(name)
	return X.palette[name] or X.palette.green
end
function _mk(class,parent,props)
	local item=Instance.new(class)
	for key,value in pairs(props) do item[key]=value end
	item.Parent=parent
	return item
end
X.mk=_mk
function _glass(frame,radius,alpha,strokeAlpha)
	_mk("UICorner",frame,{CornerRadius=UDim.new(0,math.min(radius or 6,8))})
	local stroke=_mk("UIStroke",frame,{Color=cl.ln,
		Thickness=1,Transparency=0.08,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
	return stroke,nil
end
function _txt(parent,props)
	props.BackgroundTransparency=props.BackgroundTransparency or 1
	props.Font=props.Font or Enum.Font.GothamMedium
	props.TextSize=props.TextSize or 13
	props.TextColor3=props.TextColor3 or cl.dm
	props.TextXAlignment=props.TextXAlignment or Enum.TextXAlignment.Left
	props.BorderSizePixel=0
	return _mk("TextLabel",parent,props)
end
X.txt=_txt
function _pane(parent,props)
	props.BackgroundColor3=props.BackgroundColor3 or cl.pn
	props.BackgroundTransparency=props.BackgroundTransparency or 0
	props.BorderSizePixel=0
	local frame=_mk("Frame",parent,props)
	_glass(frame,12,0.4,0.85)
	return frame
end
hd=_txt(g,{Size=UDim2.fromOffset(360,16),AnchorPoint=Vector2.new(1,0),
	Position=UDim2.new(1,-6,0,4),BackgroundTransparency=0.35,
	BackgroundColor3=cl.bg,TextColor3=cl.dm,TextSize=11,
	TextXAlignment=Enum.TextXAlignment.Right})
X.mark=hd
WW,WH=1004,566
sl=_mk("Frame",g,{Name="JavorWindow",Size=UDim2.fromOffset(WW,WH),
	Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),
	BackgroundColor3=cl.bg,BackgroundTransparency=0,BorderSizePixel=0,
	ClipsDescendants=true})
_glass(sl,10,0,0)
X.window=sl
X.windowSize=Vector2.new(WW,WH)
X.windowScale=_mk("UIScale",sl,{Scale=1})
head=_mk("Frame",sl,{Size=UDim2.new(1,0,0,44),
	BackgroundColor3=Color3.fromRGB(13,20,30),BackgroundTransparency=0,
	BorderSizePixel=0})
_mk("Frame",head,{Size=UDim2.new(1,-32,0,1),Position=UDim2.new(0,16,1,-1),
	BackgroundColor3=cl.ln,BackgroundTransparency=0.25,BorderSizePixel=0})
X.title=_txt(head,{Size=UDim2.fromOffset(220,44),Position=UDim2.fromOffset(22,0),
	Text="Javor",TextColor3=cl.tx,TextSize=19,Font=Enum.Font.GothamBold})
X.titleDot=_mk("Frame",head,{Size=UDim2.fromOffset(7,7),
	Position=UDim2.fromOffset(11,19),BackgroundColor3=cl.ac,BorderSizePixel=0})
_mk("UICorner",X.titleDot,{CornerRadius=UDim.new(1,0)})
X.headCount=_txt(head,{Size=UDim2.fromOffset(160,44),
	Position=UDim2.fromOffset(250,0),Text="nothing running",TextColor3=cl.dm,
	TextSize=13})
X.headStat=_txt(head,{Size=UDim2.fromOffset(164,44),Position=UDim2.fromOffset(416,0),
	Text="fps: --   ping: --ms   --:--:--",TextColor3=cl.dm})
for index,glyph in ipairs({"_","+","x"}) do
	local button=_mk("TextButton",head,{Size=UDim2.fromOffset(30,44),
		Position=UDim2.new(1,-16-(3-index)*32-30,0,0),BackgroundTransparency=1,
		Text=glyph,Font=Enum.Font.GothamMedium,TextSize=15,TextColor3=cl.dm,
		AutoButtonColor=false,BorderSizePixel=0})
	button.MouseEnter:Connect(function() button.TextColor3=cl.ht end)
	button.MouseLeave:Connect(function() button.TextColor3=cl.dm end)
	X["winBtn"..index]=button
end
X.toolButtons={}
function _tool(index,text,color,hint,handler,loud)
	local rest=loud and 0.12 or 0.35
	local button=_mk("TextButton",head,{Size=UDim2.fromOffset(70,24),
		Position=UDim2.new(1,-418+(index-1)*76,0,10),
		BackgroundColor3=loud and color or cl.sf,
		BackgroundTransparency=rest,BorderSizePixel=0,Text=text,
		Font=Enum.Font.GothamBold,TextSize=11,
		TextColor3=loud and cl.bg or color,AutoButtonColor=false})
	_mk("UICorner",button,{CornerRadius=UDim.new(0,8)})
	local scale=_mk("UIScale",button,{Scale=1})
	button.MouseButton1Click:Connect(function()
		scale.Scale=0.92
		a4:Create(scale,TweenInfo.new(0.2,Enum.EasingStyle.Back,
			Enum.EasingDirection.Out),{Scale=1}):Play()
		handler()
	end)
	button.MouseEnter:Connect(function()
		button.BackgroundTransparency=0
		if X.hintBar then X.hint(hint,color) end
	end)
	button.MouseLeave:Connect(function()
		button.BackgroundTransparency=rest
		if X.hintBar then X.hint(nil) end
	end)
	X.toolButtons[index]=button
	return button
end
rb=_tool(1,"UNLOAD",cl.dn,
	"remove the script and give back everything it touched",
	function()
		X.log("WARN","unloading and restoring every touched value...")
		if X.unloadNow then _defer(X.unloadNow) end
	end,true)
_tool(2,"SAVE",cl.tx,"store the current option values for this session",
	function()
		X.saved=X.snapshot()
		X.log("SUCCESS","configuration saved.")
	end)
_tool(3,"LOAD",cl.tx,"restore the values stored with SAVE",
	function()
		if X.restore(X.saved) then X.log("SUCCESS","configuration loaded.")
		else X.log("ERROR","nothing saved in this session yet.") end
	end)
function X.setWindowFolded(folded,instant)
	X.windowFolded=folded==true
	X.windowFoldToken=(X.windowFoldToken or 0)+1
	local token=X.windowFoldToken
	local target=X.windowFolded and UDim2.fromOffset(WW,44)
		or UDim2.fromOffset(WW,WH)
	if not X.windowFolded then
		for _,child in ipairs(sl:GetChildren()) do
			if child~=head and child:IsA("GuiObject") then child.Visible=true end
		end
	end
	local tween=a4:Create(sl,instant and TweenInfo.new(0) or
		TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),
		{Size=target})
	tween:Play()
	if X.winBtn1 then
		X.winBtn1.Text=X.windowFolded and "+" or "_"
		a4:Create(X.winBtn1,TweenInfo.new(0.14,Enum.EasingStyle.Quad),
			{TextColor3=cl.ac}):Play()
	end
	if X.windowFolded then
		_delay(instant and 0 or 0.2,function()
			if token~=X.windowFoldToken or not X.windowFolded then return end
			for _,child in ipairs(sl:GetChildren()) do
				if child~=head and child:IsA("GuiObject") then child.Visible=false end
			end
		end)
	end
end
X.winBtn1.MouseButton1Click:Connect(function()
	X.setWindowFolded(not X.windowFolded)
end)
X.winBtn2.MouseButton1Click:Connect(function()
	sl.AnchorPoint=Vector2.new(0.5,0.5)
	sl.Position=UDim2.fromScale(0.5,0.5)
end)
dg,dgo=false,Vector2.zero
X.windowDragInput=nil
head.InputBegan:Connect(function(i)
	if i.UserInputType~=Enum.UserInputType.MouseButton1 and
		i.UserInputType~=Enum.UserInputType.Touch then return end
	if sl.AnchorPoint~=Vector2.zero then
		local at=sl.AbsolutePosition
		sl.AnchorPoint=Vector2.zero
		sl.Position=UDim2.fromOffset(at.X,at.Y)
	end
	dg=true
	X.windowDragInput=i
	dgo=Vector2.new(i.Position.X,i.Position.Y)
end)
_connect(a3.InputChanged,function(i)
	local mouseMove=i.UserInputType==Enum.UserInputType.MouseMovement
	local touchMove=i.UserInputType==Enum.UserInputType.Touch and
		i==X.windowDragInput
	if not dg or (not mouseMove and not touchMove) then return end
	local at=Vector2.new(i.Position.X,i.Position.Y)
	local moved=at-dgo
	dgo=at
	sl.Position=UDim2.fromOffset(sl.Position.X.Offset+moved.X,
		sl.Position.Y.Offset+moved.Y)
end)
_connect(a3.InputEnded,function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 or
		i==X.windowDragInput then
		dg=false
		X.windowDragInput=nil
	end
end)
function X.findExternalMenuDock()
	local roots={}
	local seen={}
	local function add(root)
		if typeof(root)=="Instance" and not seen[root] then
			seen[root]=true
			roots[#roots+1]=root
		end
	end
	add(lp and lp:FindFirstChildOfClass("PlayerGui"))
	pcall(function() add(game:GetService("CoreGui")) end)
	local hiddenGetter=(_fsenv and _fsenv.gethui) or gethui
	if type(hiddenGetter)=="function" then
		local ok,hiddenRoot=pcall(hiddenGetter)
		if ok then add(hiddenRoot) end
	end
	for _,root in ipairs(roots) do
		local dock=nil
		pcall(function() dock=root:FindFirstChild("JavorControlDock",true) end)
		if dock then return dock end
	end
	return nil
end
function X.externalMenuDock()
	local dock=X.findExternalMenuDock()
	if not dock then return false end
	local enabled=true
	pcall(function()
		if dock:IsA("LayerCollector") then enabled=dock.Enabled~=false end
	end)
	if not enabled then return false end
	local button=nil
	pcall(function() button=dock:FindFirstChild("OpenJavor",true) end)
	return button~=nil and button:IsA("GuiButton") and button.Visible~=false
		and button.Active~=false
end
X.mobileToggle=_mk("TextButton",g,{Name=_rname(),Size=UDim2.fromOffset(62,46),
	Position=UDim2.fromOffset(12,54),BackgroundColor3=cl.ac,
	BackgroundTransparency=0.08,BorderSizePixel=0,Text="MENU",
	Font=Enum.Font.GothamBold,TextSize=12,TextColor3=cl.ht,
	AutoButtonColor=false,ZIndex=120,Visible=_mobile,Active=true})
_mk("UICorner",X.mobileToggle,{CornerRadius=UDim.new(0,12)})
_mk("UIStroke",X.mobileToggle,{Color=cl.ag,Thickness=2,Transparency=0.12})
X.mobileAimButton=_mk("TextButton",g,{Name=_rname(),Size=UDim2.fromOffset(72,72),
	AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-24,0.55,0),
	BackgroundColor3=cl.ac,BackgroundTransparency=0.16,BorderSizePixel=0,
	Text="AIM",Font=Enum.Font.GothamBold,TextSize=14,TextColor3=cl.ht,
	AutoButtonColor=false,ZIndex=120,Visible=false,Active=true})
_mk("UICorner",X.mobileAimButton,{CornerRadius=UDim.new(1,0)})
_mk("UIStroke",X.mobileAimButton,{Color=cl.ag,Thickness=2,Transparency=0.08})
function X.updateMobileControls()
	if not _mobile then return end
	local externalDock=X.externalMenuDock()
	X.mobileToggle.Visible=not externalDock
	X.mobileToggle.Active=not externalDock
	X.mobileToggle.Text=_mv and "CLOSE" or "MENU"
	X.mobileToggle.BackgroundColor3=cl.ac
	X.mobileAimButton.BackgroundColor3=X.mobileAimHeld and cl.on or cl.ac
	X.mobileAimButton.Text=X.mobileAimHeld and "LOCK" or "AIM"
	X.mobileAimButton.Visible=f.ab==true and not _mv
	if not X.mobileAimButton.Visible then
		X.mobileAimHeld=false
		X.mobileAimInput=nil
	end
end
	local mobileToggleDragInput=nil
	local mobileToggleDragStart=nil
	local mobileToggleOrigin=nil
	local mobileToggleMoved=false
_connect(X.mobileToggle.InputBegan,function(input)
	if input.UserInputType~=Enum.UserInputType.Touch and
		input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
	mobileToggleDragInput=input
	mobileToggleDragStart=Vector2.new(input.Position.X,input.Position.Y)
	mobileToggleOrigin=X.mobileToggle.Position
	mobileToggleMoved=false
end)
_connect(a3.InputChanged,function(input)
	if not mobileToggleDragInput or not mobileToggleDragStart or not mobileToggleOrigin then return end
	local touchMove=input==mobileToggleDragInput and
		mobileToggleDragInput.UserInputType==Enum.UserInputType.Touch
	local mouseMove=mobileToggleDragInput.UserInputType==Enum.UserInputType.MouseButton1 and
		input.UserInputType==Enum.UserInputType.MouseMovement
	if not touchMove and not mouseMove then return end
	local delta=Vector2.new(input.Position.X,input.Position.Y)-mobileToggleDragStart
	if delta.Magnitude>=6 then mobileToggleMoved=true end
	if not mobileToggleMoved then return end
	local camera=workspace.CurrentCamera
	local viewport=camera and camera.ViewportSize or Vector2.new(1920,1080)
	local size=X.mobileToggle.AbsoluteSize
	local x=math.clamp(mobileToggleOrigin.X.Offset+delta.X,4,
		math.max(4,viewport.X-size.X-4))
	local y=math.clamp(mobileToggleOrigin.Y.Offset+delta.Y,4,
		math.max(4,viewport.Y-size.Y-4))
	X.mobileToggle.Position=UDim2.fromOffset(x,y)
end)
_connect(a3.InputEnded,function(input)
	if input~=mobileToggleDragInput and not
		(input.UserInputType==Enum.UserInputType.MouseButton1 and mobileToggleDragInput) then
		return
	end
	if mobileToggleMoved then X.mobileToggleLastDragAt=os.clock() end
	mobileToggleDragInput=nil
	mobileToggleDragStart=nil
	mobileToggleOrigin=nil
	mobileToggleMoved=false
end)
_connect(X.mobileToggle.Activated,function()
	if os.clock()-(X.mobileToggleLastDragAt or -math.huge)<0.25 then return end
	if X.toggleMenu then X.toggleMenu() end
	X.updateMobileControls()
end)
X.mobileAimButton.InputBegan:Connect(function(input)
	if input.UserInputType==Enum.UserInputType.Touch or
		input.UserInputType==Enum.UserInputType.MouseButton1 then
		X.mobileAimHeld=true
		X.mobileAimInput=input
		X.updateMobileControls()
	end
end)
_connect(a3.InputEnded,function(input)
	if input==X.mobileAimInput or
		(input.UserInputType==Enum.UserInputType.MouseButton1 and X.mobileAimInput) then
		X.mobileAimHeld=false
		X.mobileAimInput=nil
		X.updateMobileControls()
	end
end)
BODY_Y,BODY_H=44,486
SIDE_W=200
side=_pane(sl,{Size=UDim2.fromOffset(SIDE_W,BODY_H),
	Position=UDim2.fromOffset(12,BODY_Y),BackgroundColor3=Color3.fromRGB(10,16,24),
	BackgroundTransparency=0})
_txt(side,{Size=UDim2.new(1,-20,0,20),Position=UDim2.fromOffset(12,4),
	Text="Sections",TextColor3=cl.dm,TextSize=12})
X.search=_mk("TextBox",side,{Size=UDim2.new(1,-16,0,22),
	Position=UDim2.fromOffset(8,26),BackgroundColor3=cl.bg,
	BackgroundTransparency=0,BorderSizePixel=0,Text="",
	PlaceholderText="search options",PlaceholderColor3=cl.dm,
	Font=Enum.Font.Gotham,TextSize=11,TextColor3=cl.tx,ClearTextOnFocus=false,
	TextXAlignment=Enum.TextXAlignment.Left})
_mk("UIPadding",X.search,{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)})
_mk("UICorner",X.search,{CornerRadius=UDim.new(0,6)})
_mk("UIStroke",X.search,{Color=cl.ln,Transparency=0.2})
X.tabs={}
X.tabHost=_mk("ScrollingFrame",side,{Size=UDim2.new(1,-16,1,-180),
	Position=UDim2.fromOffset(8,56),BackgroundTransparency=1,BorderSizePixel=0,
	ScrollBarThickness=3,ScrollBarImageColor3=cl.ac,ScrollBarImageTransparency=0.4,
	CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,
	ScrollingDirection=Enum.ScrollingDirection.Y,ClipsDescendants=true})
_mk("UIListLayout",X.tabHost,{Padding=UDim.new(0,4),
	SortOrder=Enum.SortOrder.LayoutOrder})
brand=_mk("Frame",side,{Size=UDim2.new(1,-16,0,88),
	Position=UDim2.new(0,8,1,-118),BackgroundTransparency=1})
_mk("Frame",brand,{Size=UDim2.new(1,0,0,1),BackgroundColor3=cl.ln,BorderSizePixel=0})
X.avatar=_mk("ImageLabel",brand,{Size=UDim2.fromOffset(38,38),
	Position=UDim2.fromOffset(4,10),BackgroundColor3=cl.bg,
	BackgroundTransparency=0.3,BorderSizePixel=0,
	Image="rbxthumb://type=AvatarHeadShot&id="..tostring(lp.UserId)..
		"&w=48&h=48"})
_mk("UICorner",X.avatar,{CornerRadius=UDim.new(1,0)})
_mk("UIStroke",X.avatar,{Color=cl.ln})
X.profileName=_txt(brand,{Size=UDim2.new(1,-52,0,16),
	Position=UDim2.fromOffset(50,11),Text=lp.DisplayName,TextColor3=cl.tx,
	TextSize=13,Font=Enum.Font.GothamBold,
	TextTruncate=Enum.TextTruncate.AtEnd})
X.profileTag=_txt(brand,{Size=UDim2.new(1,-52,0,14),
	Position=UDim2.fromOffset(50,27),Text="@"..lp.Name,TextColor3=cl.dm,
	TextSize=10,TextTruncate=Enum.TextTruncate.AtEnd})
X.keyDot=_mk("Frame",brand,{Size=UDim2.fromOffset(6,6),
	Position=UDim2.fromOffset(6,57),BackgroundColor3=cl.dm,BorderSizePixel=0})
_mk("UICorner",X.keyDot,{CornerRadius=UDim.new(1,0)})
X.keyState=_txt(brand,{Size=UDim2.new(1,-20,0,14),
	Position=UDim2.fromOffset(18,53),Text="key: --",TextColor3=cl.dm,TextSize=10})
X.keyDays=_txt(brand,{Size=UDim2.new(1,-20,0,14),
	Position=UDim2.fromOffset(18,67),Text="",TextColor3=cl.dm,TextSize=10})
X.reportButton=_mk("TextButton",side,{Size=UDim2.new(1,-16,0,22),
	Position=UDim2.new(0,8,1,-6-22),BackgroundColor3=cl.ac,
	BackgroundTransparency=0.12,BorderSizePixel=0,Text="report a bug",
	Font=Enum.Font.GothamMedium,TextSize=11,
	TextColor3=cl.ht,AutoButtonColor=false})
_mk("UICorner",X.reportButton,{CornerRadius=UDim.new(0,7)})
X.reportFormUrl="https://docs.google.com/forms/d/e/1FAIpQLSeUGqueu48gqXck1TKjvj11v_eGKW_Z9J6UjvPfycGUCnqYlQ/viewform?usp=header"
function X.closeReportNotice()
	if not X.reportNotice then return end
	local notice=X.reportNotice
	X.reportNotice=nil
	local scale=notice:FindFirstChildOfClass("UIScale")
	if scale then
		a4:Create(scale,TweenInfo.new(0.12,Enum.EasingStyle.Quint,
			Enum.EasingDirection.In),{Scale=0.94}):Play()
	end
	_delay(0.12,function()
		if notice then pcall(function() notice:Destroy() end) end
	end)
end
function X.showReportNotice(linkCopied)
	X.closeReportNotice()
	local notice=_mk("Frame",g,{Name=_rname(),Size=UDim2.fromOffset(480,190),
		AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
		BackgroundColor3=cl.pn,BackgroundTransparency=0.02,
		BorderSizePixel=0,ZIndex=96,Active=true})
	X.reportNotice=notice
	_mk("UICorner",notice,{CornerRadius=UDim.new(0,10)})
	_mk("UIStroke",notice,{Color=linkCopied and cl.ac or cl.wn,
		Thickness=2,Transparency=0.04})
	local scale=_mk("UIScale",notice,{Scale=0.92})
	a4:Create(scale,TweenInfo.new(0.22,Enum.EasingStyle.Back,
		Enum.EasingDirection.Out),{Scale=1}):Play()
	_txt(notice,{Size=UDim2.new(1,-52,0,22),Position=UDim2.fromOffset(14,10),
		Text=linkCopied and "Google Forms link copied" or "Clipboard unavailable",
		TextColor3=linkCopied and cl.tx or cl.wn,TextSize=14,
		Font=Enum.Font.GothamBold,ZIndex=98})
	local close=_mk("TextButton",notice,{Size=UDim2.fromOffset(30,30),
		Position=UDim2.new(1,-36,0,5),BackgroundTransparency=1,Text="x",
		TextColor3=cl.dm,TextSize=18,Font=Enum.Font.GothamBold,
		AutoButtonColor=false,BorderSizePixel=0,ZIndex=99})
	close.MouseButton1Click:Connect(X.closeReportNotice)
	X.reportNoticeStatus=_txt(notice,{Size=UDim2.new(1,-28,0,42),
		Position=UDim2.fromOffset(14,36),Text=linkCopied
			and "Paste the link in your browser. Attach work data in the form."
			or "Select the link below manually, then attach work data in the form.",
		TextWrapped=true,TextColor3=cl.dm,TextSize=11,ZIndex=98})
	local link=_mk("TextBox",notice,{Size=UDim2.new(1,-28,0,24),
		Position=UDim2.fromOffset(14,84),BackgroundColor3=cl.bg,
		BackgroundTransparency=0.18,BorderSizePixel=0,Text=X.reportFormUrl,
		ClearTextOnFocus=false,TextEditable=false,Font=Enum.Font.Gotham,
		TextSize=10,TextColor3=cl.ag,TextXAlignment=Enum.TextXAlignment.Left,
		ZIndex=98})
	_mk("UICorner",link,{CornerRadius=UDim.new(0,6)})
	_mk("UIPadding",link,{PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)})
	local dataButton=_mk("TextButton",notice,{Size=UDim2.new(1,-28,0,52),
		Position=UDim2.fromOffset(14,122),BackgroundColor3=cl.ac,
		BackgroundTransparency=0.02,BorderSizePixel=0,Text="COPY WORK DATA OF SCRIPT",
		TextColor3=cl.ht,TextSize=14,Font=Enum.Font.GothamBold,
		AutoButtonColor=false,ZIndex=98})
	_mk("UICorner",dataButton,{CornerRadius=UDim.new(0,7)})
	dataButton.MouseButton1Click:Connect(function()
		dataButton.Text="COLLECTING..."
		dataButton.BackgroundColor3=cl.sf
		local ok=X.copyWorkData and X.copyWorkData()
		dataButton.Text=ok and "WORK DATA COPIED" or "COPY FAILED"
		dataButton.BackgroundColor3=ok and cl.on or cl.dn
		if X.reportNoticeStatus and X.reportNoticeStatus.Parent then
			X.reportNoticeStatus.Text=ok and
				"Diagnostics copied. Paste them into the matching Google Forms field."
				or "Clipboard access failed. Try another executor clipboard API."
		end
	end)
end
function X.openBugReport()
	if X.openCascadeBugReport then return X.openCascadeBugReport() end
	if X.queueBugReportTelemetry then X.queueBugReportTelemetry() end
	local copied=X.copyReportLink and X.copyReportLink() or false
	X.showReportNotice(copied)
end
X.reportButton.MouseButton1Click:Connect(X.openBugReport)
X.reportButton.MouseEnter:Connect(function()
	X.reportButton.BackgroundTransparency=0.2
	X.hint("copy the Google Forms link and prepare diagnostics")
end)
X.reportButton.MouseLeave:Connect(function()
	X.reportButton.BackgroundTransparency=0.12
	X.hint(nil)
end)
X.licence={key=nil,expires=nil,status="unverified"}
function X.keyMask(key)
	if type(key)~="string" or key=="" then return nil end
	return string.sub(key,1,4)..string.rep("*",math.clamp(#key-4,4,10))
end
function X.keyDaysLeft()
	if type(X.licence.expires)~="number" then return nil end
	return math.max(math.ceil((X.licence.expires-os.time())/86400),0)
end
function X.paintProfile(force)
	if not X.keyState then return end
	local now=tick()
	if not force and now<(X.profileNext or 0) then return end
	X.profileNext=now+1
	X.profileName.Text=lp.DisplayName
	X.profileTag.Text="@"..lp.Name
	local masked=X.keyMask(X.licence.key)
	X.keyState.Text=masked and ("key "..masked) or "key not linked"
	local days=X.keyDaysLeft()
	X.keyDays.Text=(masked==nil) and ""
		or (days and ((days==0) and "expired" or (days.." days left"))
			or "no expiry on record")
	local colour=cl.dm
	if X.licence.status=="active" then
		colour=(days~=nil and days<=3) and cl.wn or cl.tx
	elseif X.licence.status=="expired" then
		colour=cl.dn
	end
	X.keyDot.BackgroundColor3=colour
	X.keyState.TextColor3=colour
end
X.paintProfile(true)
CENTER_X=12+SIDE_W+10
CENTER_W=WW-CENTER_X-24
center=_pane(sl,{Size=UDim2.fromOffset(CENTER_W,BODY_H),
	Position=UDim2.fromOffset(CENTER_X,BODY_Y),BackgroundColor3=Color3.fromRGB(15,23,34),
	BackgroundTransparency=0})
X.paneTitle=_txt(center,{Size=UDim2.new(1,-200,0,22),Position=UDim2.fromOffset(12,4),
	Text="Module",TextColor3=cl.tx,TextSize=16,Font=Enum.Font.GothamBold})
X.paneState=_txt(center,{Size=UDim2.fromOffset(180,22),Position=UDim2.new(1,-192,0,4),
	Text="ready",TextColor3=cl.dm,TextSize=12,
	TextXAlignment=Enum.TextXAlignment.Right})
X.paneSub=_txt(center,{Size=UDim2.new(1,-24,0,14),Position=UDim2.fromOffset(12,24),
	Text="",TextColor3=cl.dm,TextSize=10})
_mk("Frame",center,{Size=UDim2.new(1,-24,0,1),Position=UDim2.fromOffset(12,40),
	BackgroundColor3=cl.ln,BackgroundTransparency=0.2,BorderSizePixel=0})
_mk("Frame",center,{Size=UDim2.new(1,-24,0,1),Position=UDim2.new(0,12,1,-26),
	BackgroundColor3=cl.ln,BackgroundTransparency=0.2,BorderSizePixel=0})
X.hintBar=_txt(center,{Size=UDim2.new(1,-24,0,22),Position=UDim2.new(0,12,1,-24),
	Text="",TextColor3=cl.dm,TextSize=11})
X.rowHost=_mk("ScrollingFrame",center,{Size=UDim2.new(1,-16,1,-78),
	Position=UDim2.fromOffset(8,46),BackgroundTransparency=1,BorderSizePixel=0,
	ScrollBarThickness=3,ScrollBarImageColor3=cl.dm,CanvasSize=UDim2.new(),
	AutomaticCanvasSize=Enum.AutomaticSize.Y,
	ScrollingDirection=Enum.ScrollingDirection.Y})
_mk("UIListLayout",X.rowHost,{Padding=UDim.new(0,8),
	SortOrder=Enum.SortOrder.LayoutOrder})
X.bindRows={}
X.optionBindKey={}
X.optionBindDefault={}
X.optionBindButtons={}
X.optionBindMode={}
X.optionBindModeControls={}
X.optionDefs={}
function X.optionBindCaption(key)
	if X.optionBindWaiting==key then return "press" end
	local bound=X.optionBindKey[key]
	if bound==nil or bound=="" then return "bind" end
	return string.upper(bound)
end
function X.validBindName(name)
	if name==nil or name=="" then return true end
	if type(name)~="string" or #name>32 then return false end
	if name=="Unknown" then return false end
	return string.match(name,"^[%w]+$")~=nil
end
function X.setCascadeStructureText(structure,text)
	if structure==nil then return false end
	local target=structure
	if type(structure)=="table" then
		local ok,value=pcall(function() return structure.__instance end)
		if ok and typeof(value)=="Instance" then target=value end
	end
	local ok=pcall(function()
		target.Text=tostring(text or "")
		if target.Visible~=nil then target.Visible=true end
	end)
	return ok
end
function X.flushOptionBinds()
	for key,button in pairs(X.optionBindButtons) do
		if type(button)=="table" and button.Type=="Button" then
			local instance=nil
			pcall(function() instance=button.__instance end)
			if not instance or instance.Parent then
				local label=button.Structures and button.Structures.Label
				X.setCascadeStructureText(label,(X.optionBindWaiting==key) and
					"Press key" or X.optionBindCaption(key))
			end
		elseif button and button.Parent then
			button.Text="["..X.optionBindCaption(key).."]"
			button.TextColor3=(X.optionBindWaiting==key) and cl.ac
				or ((X.optionBindKey[key]=="" or X.optionBindKey[key]==nil)
					and cl.dm or cl.tx)
		end
	end
	for key,control in pairs(X.optionBindModeControls) do
		if type(control)=="table" then
			local mode=X.optionBindMode[key] or "Toggle"
			local label=control.Structures and control.Structures.CurrentTab
			X.setCascadeStructureText(label,mode)
		end
	end
end
function X.paintOptionBinds()
	-- Cascade callbacks can run in a restricted thread without Instance access.
	-- Only mark the UI dirty here; step2 performs the actual Instance writes.
	X.bindPaintPending=true
end
function X.setOptionBindMode(key,mode)
	if mode~="Toggle" and mode~="Hold" and mode~="Always" then mode="Toggle" end
	X.optionBindMode[key]=mode
	local def=X.optionDefs[key]
	if def and def.kind=="bool" and type(f[key])=="boolean" then
		-- Always enters the active state immediately. Hold always starts released.
		-- Toggle preserves the current state, including when leaving Always.
		local wanted=(mode=="Always") and true or ((mode=="Hold") and false or f[key])
		if f[key]~=wanted then
			f[key]=wanted
			X.runtimeCacheUntil=0
			if def.onSet then pcall(def.onSet,wanted) end
		end
	end
	X.paintOptionBinds()
end
function X.usesActivationBind(key)
	if not (X.activationEligible and X.activationEligible[key]) then return false end
	return (X.optionBindKey[key] or "")~="" or X.optionBindMode[key]=="Always"
end
function X.setOptionBind(key,keyName)
	if not X.validBindName(keyName) then keyName="" end
	for other,bound in pairs(X.optionBindKey) do
		if other~=key and bound==keyName and keyName~="" then
			X.optionBindKey[other]=""
		end
	end
	if X.bindKey and keyName~="" then
		for id,bound in pairs(X.bindKey) do
			if bound==keyName then X.bindKey[id]="" end
		end
	end
	X.optionBindKey[key]=keyName
	if keyName~="" and X.menuDefaultSetActive and X.menuDefaultKeys
		and X.menuDefaultKeys[keyName] then
		X.menuDefaultSetActive=false
	end
	X.optionBindWaiting=nil
	X.paintOptionBinds()
	if X.paintBinds then X.paintBinds() end
	X.log("INFO",key.." bind -> "..X.optionBindCaption(key))
end
footer=_mk("Frame",sl,{Size=UDim2.new(1,0,0,26),
	Position=UDim2.new(0,0,1,-26),BackgroundTransparency=1})
_mk("Frame",footer,{Size=UDim2.new(1,-32,0,1),Position=UDim2.fromOffset(16,0),
	BackgroundColor3=cl.ln,BackgroundTransparency=0.78,BorderSizePixel=0})
X.footNote=_txt(footer,{Size=UDim2.new(1,-300,0,26),Position=UDim2.fromOffset(16,0),
	Text="Javor",TextColor3=cl.dm,TextSize=11})
X.footKey=_txt(footer,{Size=UDim2.fromOffset(268,26),
	Position=UDim2.new(1,-284,0,0),Text="",TextColor3=cl.ac,TextSize=12,
	Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Right})
ub=_mk("TextButton",footer,{Size=UDim2.fromOffset(0,0),
	BackgroundTransparency=1,Text="",Visible=false})
X.logLines={}
X.telemetryEvents={}
X.logHold=2.5
function X.log(kind,message)
	local line=string.format("[%s] [%s] %s",os.date("%H:%M:%S"),kind,message)
	table.insert(X.logLines,{kind=kind,text=line,at=tick()})
	if #X.logLines>60 then table.remove(X.logLines,1) end
	table.insert(X.telemetryEvents,{kind=tostring(kind),message=tostring(message),
		elapsed=math.floor((tick()-X.startedAt)*1000+0.5)/1000})
	if #X.telemetryEvents>X.perf.eventLog then table.remove(X.telemetryEvents,1) end
	X.logShownAt=tick()
	if X.footNote then
		X.footNote.Text=line
		X.footNote.TextColor3=(kind=="SUCCESS" and cl.tx)
			or (kind=="WARN" and cl.wn) or (kind=="ERROR" and cl.dn) or cl.dm
	end
	if X.footerTask then
		_delayed_tasks[X.footerTask]=nil
		pcall(task.cancel,X.footerTask)
	end
	X.footerTask=_delay(X.logHold,function()
		X.footerTask=nil
		X.logShownAt=nil
		if X.footNote and X.footNote.Parent then
			X.footNote.Text="Javor"
			X.footNote.TextColor3=cl.dm
		end
	end)
			if X.logFeed and X.logFeed.Parent and X.logFeed.Visible then
		X.fillLogFeed(X.logFeed)
	end
end
X.logColours={SUCCESS="tx",WARN="wn",ERROR="dn"}
function X.fillLogFeed(body)
	X.logFeed=body
	for _,child in ipairs(body:GetChildren()) do
		if child:IsA("GuiObject") then child:Destroy() end
	end
	if #X.logLines==0 then
		X.txt(body,{Size=UDim2.new(1,-8,0,18),Text="nothing logged yet",
			TextColor3=cl.dm,TextSize=11,LayoutOrder=1})
		return
	end
	local first=math.max(1,#X.logLines-24)
	for index=#X.logLines,first,-1 do
		local entry=X.logLines[index]
		X.txt(body,{Size=UDim2.new(1,-8,0,15),Text=entry.text,TextSize=11,
			TextColor3=cl[X.logColours[entry.kind] or "dm"],
			LayoutOrder=#X.logLines-index+1})
	end
end
_toggle_refreshers={}
X.defaults={}
X.dynRows={}
X.active=nil
X.collapsed={["config/messages"]=true}
function _values(def)
	if def.kind=="bool" then return {false,true} end
	if def.kind=="color" then return X.paletteOrder end
	if def.kind=="num" then
		local list={}
		local step=def.step or 1
		for value=def.min,def.max+1e-6,step do
			table.insert(list,math.floor(value*1000+0.5)/1000)
		end
		return list
	end
	return def.values or {}
end
function _display(def,value)
	if def.kind=="bool" then return value and "true" or "false" end
	if def.kind=="num" then
		local text=(def.step and def.step<1) and string.format("%.2f",value)
			or tostring(math.floor(value+0.5))
		return text..(def.unit or "")
	end
	return tostring(value)..(def.unit or "")
end
function _shift(def,direction)
	local list=_values(def)
	if #list==0 then return end
	local current=f[def.key]
	local index=1
	for position,value in ipairs(list) do
		if value==current then index=position end
	end
	index=((index-1+direction)%#list)+1
	f[def.key]=list[index]
	if def.onSet then pcall(def.onSet,f[def.key]) end
end
function X.hint(text,color)
	X.hintBar.Text=text or
		"pick a section on the left; drag numbers, use arrows or click a value "..
		"to choose directly"
	X.hintBar.TextColor3=color or cl.dm
end
function X.closeChoiceMenu()
	if X.choiceMenu then pcall(function() X.choiceMenu:Destroy() end) end
	X.choiceMenu=nil
	X.choiceMenuAnchor=nil
end
function X.openChoiceMenu(def,anchor,refresh)
	if X.choiceMenu and X.choiceMenuAnchor==anchor then
		X.closeChoiceMenu()
		X.choiceMenuAnchor=nil
		return
	end
	X.closeChoiceMenu()
	X.choiceMenuAnchor=anchor
	local dynamic=def.kind=="dyn"
	local list=dynamic and (def.options and def.options() or {}) or _values(def)
	if #list==0 then return end
	local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
		or Vector2.new(1280,720)
	local width=196
	local height=math.min(34+#list*28,286)
	local at=anchor.AbsolutePosition
	local size=anchor.AbsoluteSize
	local x=math.clamp(at.X+size.X-width,8,math.max(viewport.X-width-8,8))
	local y=at.Y+size.Y+5
	if y+height>viewport.Y-8 then y=math.max(8,at.Y-height-5) end
	local popup=X.mk("Frame",g,{Name=X.rname(),Size=UDim2.fromOffset(width,height),
		Position=UDim2.fromOffset(x,y),BackgroundColor3=cl.pn,
		BackgroundTransparency=0.02,BorderSizePixel=0,ZIndex=90,Active=true})
	X.choiceMenu=popup
	X.mk("UICorner",popup,{CornerRadius=UDim.new(0,9)})
	X.mk("UIStroke",popup,{Color=cl.ac,Thickness=2,Transparency=0.08})
	X.txt(popup,{Size=UDim2.new(1,-38,0,28),Position=UDim2.fromOffset(10,2),
		Text=def.label,TextColor3=cl.tx,TextSize=11,Font=Enum.Font.GothamBold,
		ZIndex=92})
	local close=X.mk("TextButton",popup,{Size=UDim2.fromOffset(28,28),
		Position=UDim2.new(1,-30,0,2),BackgroundTransparency=1,Text="x",
		TextColor3=cl.dm,TextSize=18,Font=Enum.Font.GothamBold,
		AutoButtonColor=false,BorderSizePixel=0,ZIndex=93})
	close.MouseButton1Click:Connect(X.closeChoiceMenu)
	local body=X.mk("ScrollingFrame",popup,{Size=UDim2.new(1,-8,1,-34),
		Position=UDim2.fromOffset(4,31),BackgroundTransparency=1,BorderSizePixel=0,
		ScrollBarThickness=3,ScrollBarImageColor3=cl.ac,
		AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ZIndex=91})
	X.mk("UIListLayout",body,{Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder})
	for index,choice in ipairs(list) do
		local current=dynamic and (def.get and def.get() or nil) or f[def.key]
		local selected=choice==current
		local button=X.mk("TextButton",body,{Size=UDim2.new(1,-5,0,25),
			BackgroundColor3=selected and cl.ac or cl.sf,
			BackgroundTransparency=selected and 0.04 or 0.28,BorderSizePixel=0,
			Text=tostring(choice),TextColor3=selected and cl.ht or cl.tx,
			TextSize=11,Font=selected and Enum.Font.GothamBold or Enum.Font.Gotham,
			AutoButtonColor=false,ZIndex=92,LayoutOrder=index})
		X.mk("UICorner",button,{CornerRadius=UDim.new(0,6)})
		if def.kind=="color" then
			local swatch=X.mk("Frame",button,{Size=UDim2.fromOffset(15,15),
				Position=UDim2.fromOffset(7,5),BackgroundColor3=X.col(choice),
				BorderSizePixel=0,ZIndex=93})
			X.mk("UICorner",swatch,{CornerRadius=UDim.new(1,0)})
		elseif def.themePreview then
			local theme=X.themes and X.themes[choice]
			if theme then
				button.BackgroundTransparency=selected and 0 or 0.12
				X.mk("UIGradient",button,{Color=ColorSequence.new(theme.ac,theme.ag)})
			end
		end
		button.MouseButton1Click:Connect(function()
			X.closeChoiceMenu()
			if dynamic then
				if def.set then pcall(def.set,choice) end
			else
				f[def.key]=choice
				if def.onSet then pcall(def.onSet,choice) end
			end
			if refresh then pcall(refresh) end
		end)
	end
end
function X.buildRow(def,parent,order)
	local row=X.mk("Frame",parent,{Size=UDim2.new(1,0,0,38),
		BackgroundColor3=cl.sf,BackgroundTransparency=0.55,BorderSizePixel=0,
		LayoutOrder=order})
	X.mk("UICorner",row,{CornerRadius=UDim.new(0,5)})
	local label=X.txt(row,{Size=UDim2.fromOffset(190,38),
		Position=UDim2.fromOffset(12,0),Text=def.label,TextColor3=cl.tx,
		TextSize=13})
	local value=X.txt(row,{Size=UDim2.fromOffset(96,34),
		Position=UDim2.new(1,-108,0,0),TextColor3=cl.ag,TextSize=13,
		Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Right})
	local hover=X.mk("TextButton",row,{Size=UDim2.new(1,0,1,0),
		BackgroundTransparency=1,Text="",AutoButtonColor=false,BorderSizePixel=0,
		ZIndex=0})
	hover.MouseEnter:Connect(function()
		row.BackgroundTransparency=0.18
		X.hint(def.hint or def.label)
	end)
	hover.MouseLeave:Connect(function()
		row.BackgroundTransparency=0.55
		X.hint(nil)
	end)
	local refresh
	if def.kind=="dyn" then
								local left=X.mk("TextButton",row,{Size=UDim2.fromOffset(22,24),
			Position=UDim2.new(1,-176,0.5,-12),BackgroundTransparency=1,
			Text="<",Font=Enum.Font.GothamBold,TextSize=14,
			TextColor3=cl.dm,AutoButtonColor=false,BorderSizePixel=0})
		local right=X.mk("TextButton",row,{Size=UDim2.fromOffset(22,24),
			Position=UDim2.new(1,-30,0.5,-12),BackgroundTransparency=1,
			Text=">",Font=Enum.Font.GothamBold,TextSize=14,
			TextColor3=cl.dm,AutoButtonColor=false,BorderSizePixel=0})
		local chip=X.mk("TextButton",row,{Size=UDim2.fromOffset(124,24),
			Position=UDim2.new(1,-152,0.5,-12),BackgroundColor3=cl.bg,
			BackgroundTransparency=0.35,BorderSizePixel=0,Text="",
			AutoButtonColor=false})
		X.mk("UICorner",chip,{CornerRadius=UDim.new(0,7)})
		value.Size=UDim2.fromScale(1,1)
		value.Position=UDim2.new()
		value.TextXAlignment=Enum.TextXAlignment.Center
		value.TextSize=12
		value.ZIndex=2
		value.Parent=chip
		local counter=X.txt(row,{Size=UDim2.fromOffset(150,14),
			Position=UDim2.fromOffset(200,10),TextColor3=cl.dm,TextSize=10})
		local function step(direction)
			local list=def.options and def.options() or nil
			if not list or #list==0 then return end
			local current=def.get and def.get() or nil
			local index=1
			for position,entry in ipairs(list) do
				if entry==current then index=position end
			end
			index=((index-1+direction)%#list)+1
			if def.set then def.set(list[index]) end
			refresh()
		end
		left.MouseButton1Click:Connect(function() step(-1) end)
		right.MouseButton1Click:Connect(function() step(1) end)
		chip.MouseButton1Click:Connect(function() X.openChoiceMenu(def,chip,refresh) end)
		for _,button in ipairs({left,chip,right}) do
			button.MouseEnter:Connect(function()
				if button~=chip then button.TextColor3=cl.ac end
				chip.BackgroundTransparency=button==chip and 0.1 or chip.BackgroundTransparency
				row.BackgroundTransparency=0.18
				X.hint(button==chip and "click to choose directly" or (def.hint or def.label))
			end)
			button.MouseLeave:Connect(function()
				if button~=chip then button.TextColor3=cl.dm end
				if button==chip then chip.BackgroundTransparency=0.35 end
				row.BackgroundTransparency=0.55
				X.hint(nil)
			end)
		end
		refresh=function()
			local list=def.options and def.options() or nil
			local current=def.get and def.get() or nil
			if not list or #list==0 then
				value.Text=def.empty or "nothing here"
				value.TextColor3=cl.dm
				counter.Text=""
				return
			end
			local index=0
			for position,entry in ipairs(list) do
				if entry==current then index=position end
			end
			value.Text=tostring(current or list[1])
			value.TextColor3=cl.ag
			counter.Text=(index>0) and string.format("%d of %d",index,#list)
				or string.format("%d available",#list)
		end
		X.dynRows[#X.dynRows+1]=refresh
	elseif def.kind=="action" then
				local bind=X.mk("TextButton",row,{Size=UDim2.fromOffset(50,24),
			Position=UDim2.new(1,-146,0.5,-12),BackgroundColor3=cl.bg,
			BackgroundTransparency=0.35,BorderSizePixel=0,Text="",
			Font=Enum.Font.Gotham,TextSize=9,TextColor3=cl.dm,
			AutoButtonColor=false,ZIndex=4})
		X.mk("UICorner",bind,{CornerRadius=UDim.new(0,7)})
		X.mk("UIStroke",bind,{Color=cl.ln,Transparency=0.25})
		X.optionBindButtons[def.key]=bind
		bind.MouseButton1Click:Connect(function()
			X.bindWaiting=nil
			X.optionBindWaiting=(X.optionBindWaiting==def.key) and nil or def.key
			X.paintOptionBinds()
			if X.paintBinds then X.paintBinds() end
			if X.search then pcall(function() X.search:ReleaseFocus() end) end
		end)
		bind.MouseEnter:Connect(function()
			bind.BackgroundTransparency=0.1
			X.hint("click, then press any keyboard or mouse button")
		end)
		bind.MouseLeave:Connect(function() bind.BackgroundTransparency=0.35 end)
		local chip=X.mk("TextButton",row,{Size=UDim2.fromOffset(82,24),
			Position=UDim2.new(1,-90,0.5,-12),BackgroundColor3=cl.sf,
			BackgroundTransparency=0.3,BorderSizePixel=0,Text=def.action or "run",
			Font=Enum.Font.GothamBold,TextSize=10,TextColor3=cl.ag,
			AutoButtonColor=false})
		X.mk("UICorner",chip,{CornerRadius=UDim.new(0,7)})
		value.Visible=false
		chip.MouseButton1Click:Connect(function()
			if def.run then pcall(def.run) end
		end)
		chip.MouseEnter:Connect(function()
			chip.BackgroundTransparency=0.1
			X.hint(def.hint or def.label)
		end)
		chip.MouseLeave:Connect(function()
			chip.BackgroundTransparency=0.3
			X.hint(nil)
		end)
		refresh=function()
			bind.Text="["..X.optionBindCaption(def.key).."]"
			bind.TextColor3=(X.optionBindWaiting==def.key) and cl.ac
				or ((X.optionBindKey[def.key]=="" or X.optionBindKey[def.key]==nil)
					and cl.dm or cl.tx)
		end
	elseif def.kind=="num" then
										local span=math.max(def.max-def.min,1e-6)
		local track=X.mk("Frame",row,{Size=UDim2.new(1,-330,0,6),
			Position=UDim2.fromOffset(206,14),BackgroundColor3=cl.bg,
			BackgroundTransparency=0.25,BorderSizePixel=0})
		X.mk("UICorner",track,{CornerRadius=UDim.new(1,0)})
		local fill=X.mk("Frame",track,{Size=UDim2.fromScale(0,1),
			BackgroundColor3=cl.ac,BorderSizePixel=0})
		X.mk("UICorner",fill,{CornerRadius=UDim.new(1,0)})
		local knob=X.mk("Frame",track,{Size=UDim2.fromOffset(14,14),
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),
			BackgroundColor3=cl.ht,BorderSizePixel=0,ZIndex=2})
		X.mk("UICorner",knob,{CornerRadius=UDim.new(1,0)})
		X.mk("UIStroke",knob,{Color=cl.ac,Thickness=2,Transparency=0.25})
		local function place()
			local alpha=math.clamp((f[def.key]-def.min)/span,0,1)
			fill.Size=UDim2.fromScale(alpha,1)
			knob.Position=UDim2.new(alpha,0,0.5,0)
		end
		local function setFromX(x)
			local left=track.AbsolutePosition.X
			local width=math.max(track.AbsoluteSize.X,1)
			local alpha=math.clamp((x-left)/width,0,1)
			local raw=def.min+alpha*span
			local step=def.step or 1
			local snapped=def.min+math.floor((raw-def.min)/step+0.5)*step
			snapped=math.clamp(snapped,def.min,def.max)
						snapped=math.floor(snapped*10000+0.5)/10000
			if f[def.key]~=snapped then
				f[def.key]=snapped
				if def.onSet then pcall(def.onSet,snapped) end
			end
			refresh()
		end
		local dragging=false
		local dragInput=nil
		local grab=X.mk("TextButton",row,{Size=UDim2.new(1,-318,0,26),
			Position=UDim2.fromOffset(198,4),BackgroundTransparency=1,Text="",
			AutoButtonColor=false,BorderSizePixel=0})
		grab.InputBegan:Connect(function(input)
			if input.UserInputType==Enum.UserInputType.MouseButton1 or
				input.UserInputType==Enum.UserInputType.Touch then
				dragging=true
				dragInput=input
				knob.Size=UDim2.fromOffset(17,17)
				setFromX(input.Position.X)
			end
		end)
		_connect(a3.InputChanged,function(input)
			local mouseMove=input.UserInputType==Enum.UserInputType.MouseMovement
			local touchMove=input.UserInputType==Enum.UserInputType.Touch and
				input==dragInput
			if dragging and (mouseMove or touchMove) then
				setFromX(input.Position.X)
			end
		end)
		_connect(a3.InputEnded,function(input)
			if dragging and (input.UserInputType==Enum.UserInputType.MouseButton1 or
				input==dragInput) then
				dragging=false
				dragInput=nil
				knob.Size=UDim2.fromOffset(14,14)
			end
		end)
		refresh=function()
			value.Text=_display(def,f[def.key])
			place()
		end
	elseif def.kind=="bool" then
		local bind=X.mk("TextButton",row,{Size=UDim2.fromOffset(50,24),
			Position=UDim2.new(1,-158,0.5,-12),BackgroundColor3=cl.bg,
			BackgroundTransparency=0.35,BorderSizePixel=0,Text="",
			Font=Enum.Font.Gotham,TextSize=9,TextColor3=cl.dm,
			AutoButtonColor=false,ZIndex=4})
		X.mk("UICorner",bind,{CornerRadius=UDim.new(0,7)})
		X.mk("UIStroke",bind,{Color=cl.ln,Transparency=0.25})
		X.optionBindButtons[def.key]=bind
		bind.MouseButton1Click:Connect(function()
			X.bindWaiting=nil
			X.optionBindWaiting=(X.optionBindWaiting==def.key) and nil or def.key
			X.paintOptionBinds()
			if X.paintBinds then X.paintBinds() end
			if X.search then pcall(function() X.search:ReleaseFocus() end) end
			if X.optionBindWaiting then
				X.hint("press a key for "..def.label..", escape cancels, backspace clears")
			end
		end)
		bind.MouseEnter:Connect(function()
			bind.BackgroundTransparency=0.1
			X.hint("click, then press any keyboard or mouse button")
		end)
		bind.MouseLeave:Connect(function()
			bind.BackgroundTransparency=0.35
			X.hint(nil)
		end)
		local pill=X.mk("Frame",row,{Size=UDim2.fromOffset(92,24),
			Position=UDim2.new(1,-100,0.5,-12),BackgroundColor3=cl.of,
			BackgroundTransparency=0.3,BorderSizePixel=0,ZIndex=2})
		X.mk("UICorner",pill,{CornerRadius=UDim.new(1,0)})
		local state=X.txt(pill,{Size=UDim2.new(1,-28,1,0),
			Position=UDim2.fromOffset(25,0),Text="OFF",TextColor3=cl.dm,
			TextSize=10,Font=Enum.Font.GothamBold,
			TextXAlignment=Enum.TextXAlignment.Center,ZIndex=3})
		local knob=X.mk("Frame",pill,{Size=UDim2.fromOffset(18,18),
			Position=UDim2.fromOffset(3,3),BackgroundColor3=cl.ht,
			BorderSizePixel=0,ZIndex=4})
		X.mk("UICorner",knob,{CornerRadius=UDim.new(1,0)})
		value.Visible=false
		local function toggle()
			f[def.key]=not f[def.key]
			if def.onSet then pcall(def.onSet,f[def.key]) end
			refresh()
			if f.uilog then
				X.log("INFO",def.key.." = ".._display(def,f[def.key]))
			end
		end
		local labelClick=X.mk("TextButton",row,{Size=UDim2.fromOffset(180,38),
			BackgroundTransparency=1,Text="",AutoButtonColor=false,
			BorderSizePixel=0,ZIndex=2})
		local pillClick=X.mk("TextButton",pill,{Size=UDim2.fromScale(1,1),
			BackgroundTransparency=1,Text="",AutoButtonColor=false,
			BorderSizePixel=0,ZIndex=5})
		labelClick.MouseButton1Click:Connect(toggle)
		pillClick.MouseButton1Click:Connect(toggle)
		for _,click in ipairs({labelClick,pillClick}) do
		click.MouseEnter:Connect(function()
			row.BackgroundTransparency=0.18
			X.hint(def.hint or def.label)
		end)
		click.MouseLeave:Connect(function()
			row.BackgroundTransparency=0.55
			X.hint(nil)
		end)
		end
		refresh=function()
			local on=f[def.key]==true
			bind.Text="["..X.optionBindCaption(def.key).."]"
			bind.TextColor3=(X.optionBindWaiting==def.key) and cl.ac
				or ((X.optionBindKey[def.key]=="" or X.optionBindKey[def.key]==nil)
					and cl.dm or cl.tx)
			a4:Create(pill,TweenInfo.new(0.14,Enum.EasingStyle.Quint),
				{BackgroundColor3=on and cl.ac or cl.of,
				BackgroundTransparency=on and 0.05 or 0.3}):Play()
			a4:Create(knob,TweenInfo.new(0.14,Enum.EasingStyle.Quint),
				{Position=on and UDim2.fromOffset(71,3) or UDim2.fromOffset(3,3)}):Play()
			state.Text=on and "ON" or "OFF"
			state.Position=on and UDim2.fromOffset(5,0) or UDim2.fromOffset(25,0)
			state.TextColor3=on and cl.ht or cl.dm
		end
	else
				local left=X.mk("TextButton",row,{Size=UDim2.fromOffset(24,24),
			Position=UDim2.new(1,-184,0.5,-12),BackgroundColor3=cl.sf,
			BackgroundTransparency=0.28,BorderSizePixel=0,Text="<",
			TextColor3=cl.ag,TextSize=14,Font=Enum.Font.GothamBold,
			AutoButtonColor=false,ZIndex=3})
		local chip=X.mk("TextButton",row,{Size=UDim2.fromOffset(124,24),
			Position=UDim2.new(1,-156,0.5,-12),BackgroundColor3=cl.bg,
			BackgroundTransparency=0.35,BorderSizePixel=0,Text="",
			AutoButtonColor=false,ZIndex=3})
		local right=X.mk("TextButton",row,{Size=UDim2.fromOffset(24,24),
			Position=UDim2.new(1,-28,0.5,-12),BackgroundColor3=cl.sf,
			BackgroundTransparency=0.28,BorderSizePixel=0,Text=">",
			TextColor3=cl.ag,TextSize=14,Font=Enum.Font.GothamBold,
			AutoButtonColor=false,ZIndex=3})
		for _,control in ipairs({left,chip,right}) do
			X.mk("UICorner",control,{CornerRadius=UDim.new(0,7)})
		end
		local swatch,themeGradient,themeStroke
		if def.kind=="color" then
			swatch=X.mk("Frame",chip,{Size=UDim2.fromOffset(12,12),
				Position=UDim2.fromOffset(8,6),BorderSizePixel=0})
			X.mk("UICorner",swatch,{CornerRadius=UDim.new(1,0)})
		elseif def.themePreview then
			chip.BackgroundTransparency=0
			themeGradient=X.mk("UIGradient",chip,{Rotation=0})
			themeStroke=X.mk("UIStroke",chip,{Color=cl.ag,Thickness=2,Transparency=0.05})
		end
		value.Size=def.kind=="color" and UDim2.new(1,-25,1,0) or UDim2.fromScale(1,1)
		value.Position=def.kind=="color" and UDim2.fromOffset(22,0) or UDim2.new()
		value.TextXAlignment=Enum.TextXAlignment.Center
		value.ZIndex=5
		value.Parent=chip
		left.MouseButton1Click:Connect(function()
			_shift(def,-1);pcall(refresh)
			if f.uilog then
				X.log("INFO",def.key.." = ".._display(def,f[def.key]))
			end
		end)
		right.MouseButton1Click:Connect(function()
			_shift(def,1);pcall(refresh)
			if f.uilog then
				X.log("INFO",def.key.." = ".._display(def,f[def.key]))
			end
		end)
		chip.MouseButton1Click:Connect(function() X.openChoiceMenu(def,chip,refresh) end)
		for _,control in ipairs({left,chip,right}) do
			control.MouseEnter:Connect(function()
				control.BackgroundTransparency=0.08
				row.BackgroundTransparency=0.18
				X.hint(control==chip and "click to choose directly" or (def.hint or def.label))
			end)
			control.MouseLeave:Connect(function()
				control.BackgroundTransparency=(control==chip) and 0.35 or 0.28
				row.BackgroundTransparency=0.55
				X.hint(nil)
			end)
		end
		refresh=function()
			value.Text=_display(def,f[def.key])
			if swatch then
				swatch.BackgroundColor3=X.col(f[def.key])
				value.TextColor3=X.col(f[def.key])
			elseif themeGradient then
				local theme=X.themes and X.themes[f[def.key]] or nil
				local one=theme and theme.ac or cl.ac
				local two=theme and theme.ag or cl.ag
				themeGradient.Color=ColorSequence.new({
					ColorSequenceKeypoint.new(0,one),
					ColorSequenceKeypoint.new(1,two)})
				themeStroke.Color=two
				local bright=(one.R+one.G+one.B+two.R+two.G+two.B)>3.2
				value.TextColor3=bright and cl.bg or Color3.fromRGB(255,255,255)
				value.TextStrokeTransparency=bright and 1 or 0.72
			end
		end
	end
		local base=refresh
	refresh=function()
		base()
		if def.kind=="action" or def.kind=="dyn" then return end
		local value=f[def.key]
		local live=(value==true) or
			(type(value)=="string" and value~="Off" and X.defaults[def.key]=="Off")
		label.TextColor3=live and cl.ag or cl.tx
	end
	refresh()
	if def.kind=="bool" then _toggle_refreshers[def.key]=refresh end
		if def.kind=="action" or def.kind=="dyn" then return refresh end
	local reset=X.mk("TextButton",row,{Size=UDim2.fromOffset(24,38),
		Position=UDim2.fromOffset(180,0),BackgroundTransparency=1,Text="<<",
		Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=cl.ln,
		AutoButtonColor=false,BorderSizePixel=0})
	reset.MouseButton1Click:Connect(function()
		f[def.key]=X.defaults[def.key]
		if def.onSet then pcall(def.onSet,f[def.key]) end
		refresh()
		X.log("INFO",def.key.." reset to ".._display(def,f[def.key]))
	end)
	reset.MouseEnter:Connect(function()
		reset.TextColor3=cl.ac
		X.hint("restore "..def.key.." to its default value")
	end)
	reset.MouseLeave:Connect(function()
		reset.TextColor3=cl.ln
		X.hint(nil)
	end)
	return refresh
end
function X.rowMatches(def,needle)
	if needle=="" then return true end
	local name=string.lower(tostring(def.key or "").." "..tostring(def.label or ""))
	if string.find(name,needle,1,true) then return true end
				if #needle<4 then return false end
	return string.find(string.lower(tostring(def.hint or "")),needle,1,true)~=nil
end
function X.moduleMatches(module,needle)
	if needle=="" then return 0 end
	local moduleText=string.lower(tostring(module.id or "").." "..
		tostring(module.label or "").." "..tostring(module.tag or "").." "..
		tostring(module.blurb or ""))
	local wholeModule=string.find(moduleText,needle,1,true)~=nil
	local count=0
	for _,group in ipairs(module.groups) do
		local whole=wholeModule or
			string.find(string.lower(tostring(group.title).." "..
				tostring(group.hint or "").." "..tostring(group.note or "")),needle,1,true)~=nil
		for _,def in ipairs(group.rows or {}) do
			if whole or X.rowMatches(def,needle) then count=count+1 end
		end
	end
	return count
end
function X.buildCard(moduleId,group,order,needle)
	needle=needle or ""
			if needle~="" and string.find(string.lower(group.title),needle,1,true) then
		needle=""
	end
			local keep={}
	for _,def in ipairs(group.rows or {}) do
		if X.rowMatches(def,needle) then keep[#keep+1]=def end
	end
	if group.custom then
		if needle~="" then return false end
	elseif #keep==0 then
		return false
	end
	local key=moduleId.."/"..group.title
	local folded=X.collapsed[key]==true
	local card=X.mk("Frame",X.rowHost,{Size=UDim2.new(1,-4,0,30),
		BackgroundColor3=cl.pn,BackgroundTransparency=0,BorderSizePixel=0,
		LayoutOrder=order,AutomaticSize=Enum.AutomaticSize.Y})
	X.mk("UICorner",card,{CornerRadius=UDim.new(0,6)})
	X.mk("UIStroke",card,{Color=cl.ln,Transparency=0.08})
	X.mk("UIListLayout",card,{Padding=UDim.new(0,1),
		SortOrder=Enum.SortOrder.LayoutOrder})
	local head=X.mk("Frame",card,{Size=UDim2.new(1,0,0,26),
		BackgroundColor3=cl.sh,BackgroundTransparency=0,BorderSizePixel=0,
		LayoutOrder=0})
	local mark=X.txt(head,{Size=UDim2.fromOffset(26,26),
		Position=UDim2.fromOffset(8,0),Text=folded and "[+]" or "[-]",
		TextColor3=cl.tx,TextSize=12})
	X.txt(head,{Size=UDim2.new(1,-140,0,26),Position=UDim2.fromOffset(34,0),
		Text=string.upper(group.title),TextColor3=cl.tx,TextSize=12})
	local counter=X.txt(head,{Size=UDim2.fromOffset(92,26),
		Position=UDim2.new(1,-100,0,0),TextColor3=cl.dm,TextSize=11,
		TextXAlignment=Enum.TextXAlignment.Right})
	local body=X.mk("Frame",card,{Size=UDim2.new(1,-8,0,0),BackgroundTransparency=1,
		AutomaticSize=Enum.AutomaticSize.Y,Visible=not folded,ClipsDescendants=true,
		LayoutOrder=1})
	local bodyLayout=X.mk("UIListLayout",body,{Padding=UDim.new(0,3),
		SortOrder=Enum.SortOrder.LayoutOrder})
	X.mk("UIPadding",body,{PaddingTop=UDim.new(0,3),PaddingBottom=UDim.new(0,4),
		PaddingLeft=UDim.new(0,4)})
	if group.custom then
		group.custom(body)
		counter.Text=""
	else
		local total,active=0,0
		for index,def in ipairs(keep) do
			X.buildRow(def,body,index)
			if type(f[def.key])=="boolean" then
				total=total+1
				if f[def.key] then active=active+1 end
			end
		end
		counter.Text=(total>0) and string.format("%d/%d on",active,total)
			or (#keep.." opts")
		counter.TextColor3=(active>0) and cl.tx or cl.dm
	end
	local bodyHeight=0
	_defer(function()
		if not body.Parent then return end
		bodyHeight=math.max(body.AbsoluteSize.Y,bodyLayout.AbsoluteContentSize.Y+7)
		body.AutomaticSize=Enum.AutomaticSize.None
		body.Size=folded and UDim2.new(1,-8,0,0)
			or UDim2.new(1,-8,0,bodyHeight)
		body.Visible=not folded
	end)
	local button=X.mk("TextButton",head,{Size=UDim2.new(1,0,1,0),
		BackgroundTransparency=1,Text="",AutoButtonColor=false,BorderSizePixel=0})
	button.MouseButton1Click:Connect(function()
		local willFold=not folded
		folded=willFold
		X.collapsed[key]=willFold
		bodyHeight=math.max(bodyHeight,body.AbsoluteSize.Y,
			bodyLayout.AbsoluteContentSize.Y+7)
		body.AutomaticSize=Enum.AutomaticSize.None
		body.Visible=true
		if not willFold then body.Size=UDim2.new(1,-8,0,0) end
		local target=willFold and 0 or bodyHeight
		a4:Create(body,TweenInfo.new(0.2,Enum.EasingStyle.Quint,
			Enum.EasingDirection.Out),{Size=UDim2.new(1,-8,0,target)}):Play()
		a4:Create(mark,TweenInfo.new(0.08,Enum.EasingStyle.Quad),
			{TextTransparency=1,Rotation=willFold and -8 or 8}):Play()
		_delay(0.08,function()
			if not mark.Parent then return end
			mark.Text=willFold and "[+]" or "[-]"
			mark.Rotation=willFold and 8 or -8
			a4:Create(mark,TweenInfo.new(0.12,Enum.EasingStyle.Back,
				Enum.EasingDirection.Out),{TextTransparency=0,Rotation=0}):Play()
		end)
		if willFold then
			_delay(0.2,function()
				if body.Parent and folded then body.Visible=false end
			end)
		end
	end)
	button.MouseEnter:Connect(function()
		a4:Create(head,TweenInfo.new(0.12,Enum.EasingStyle.Quad),
			{BackgroundColor3=Color3.fromRGB(22,33,46)}):Play()
		X.hint(group.hint or ("group: "..group.title))
	end)
	button.MouseLeave:Connect(function()
		a4:Create(head,TweenInfo.new(0.12,Enum.EasingStyle.Quad),
			{BackgroundColor3=cl.sh}):Play()
		X.hint(nil)
	end)
	return true
end
function X.moduleById(id)
	for _,entry in ipairs(X.modules) do
		if entry.id==id then return entry end
	end
	return nil
end
function X.reopen()
	if X.cascadeApp and X.cascadeSync then
		_defer(X.cascadeSync)
		return
	end
	if X.reopenQueued then return end
	X.reopenQueued=true
	_defer(function()
		X.reopenQueued=false
		local active=X.active
		if active then X.openModule(active) end
	end)
end
function X.openModule(id)
			X.closeChoiceMenu()
	X.keyHost=nil
	X.logFeed=nil
	X.reportBox=nil
	table.clear(X.bindRows)
				local keep=(X.active==id) and X.rowHost.CanvasPosition or nil
	X.active=id
	table.clear(_toggle_refreshers)
	table.clear(X.dynRows)
	table.clear(X.optionBindButtons)
	for _,child in ipairs(X.rowHost:GetChildren()) do
		if not child:IsA("UIListLayout") then child:Destroy() end
	end
	local module=X.moduleById(id)
	if not module then return end
	X.paneTitle.Text=module.label:sub(1,1):upper()..module.label:sub(2)
	X.paneSub.Text=module.blurb or ""
	local needle=string.lower(X.search and X.search.Text or "")
	local shown=0
	for order,group in ipairs(module.groups) do
		if X.buildCard(id,group,order,needle) then shown=shown+1 end
	end
	if shown==0 then
		X.txt(X.rowHost,{Size=UDim2.new(1,0,0,40),LayoutOrder=1,
			Text=(needle=="") and "nothing in this section"
				or ("nothing matches \""..needle.."\""),
			TextColor3=cl.dm,TextSize=12,
			TextXAlignment=Enum.TextXAlignment.Center})
	end
	for _,tab in pairs(X.tabs) do
		tab.set(tab.id==id)
	end
	if keep then
				_defer(function()
			if not X.rowHost.Parent or X.active~=id then return end
									local reach=math.max(X.rowHost.AbsoluteCanvasSize.Y
				-X.rowHost.AbsoluteWindowSize.Y,0)
			X.rowHost.CanvasPosition=Vector2.new(0,math.clamp(keep.Y,0,reach))
		end)
	else
		X.rowHost.CanvasPosition=Vector2.zero
	end
	X.hint(nil)
end
X.tabThemes={
	{title="aim",ids={"aimbot","trigger","rage","weapon"}},
	{title="vision",ids={"esp","radar","entities","nades"}},
	{title="motion",ids={"movement","camera"}},
	{title="looks",ids={"skins","effects","studio"}},
	{title="system",ids={"config"}},
}
X.tabHidden={}
function X.themedOrder()
	local seen,out={},{}
	for id in pairs(X.tabHidden) do seen[id]=true end
	for _,theme in ipairs(X.tabThemes) do
		local members={}
		for _,id in ipairs(theme.ids) do
			local module=X.moduleById(id)
			if module then members[#members+1]=module;seen[id]=true end
		end
		if #members>0 then out[#out+1]={title=theme.title,members=members} end
	end
	local rest={}
	for _,module in ipairs(X.modules) do
		if not seen[module.id] then rest[#rest+1]=module end
	end
	if #rest>0 then out[#out+1]={title="other",members=rest} end
	return out
end
X.tabOrder=0
function X.tabHeading(title)
	X.tabOrder=X.tabOrder+1
	local heading=X.mk("Frame",X.tabHost,{Size=UDim2.new(1,0,0,28),
		BackgroundTransparency=1,LayoutOrder=X.tabOrder})
	X.txt(heading,{Size=UDim2.new(1,-16,0,16),Position=UDim2.fromOffset(6,10),
		Text=string.upper(title),TextColor3=cl.ac,TextSize=11,
		Font=Enum.Font.GothamBold})
	X.mk("Frame",heading,{Size=UDim2.new(1,-12,0,1),
		Position=UDim2.new(0,6,1,-2),BackgroundColor3=cl.ac,
		BackgroundTransparency=0.72,BorderSizePixel=0})
	return heading
end
function X.tabButton(module)
	X.tabOrder=X.tabOrder+1
	local button=X.mk("TextButton",X.tabHost,{Size=UDim2.new(1,0,0,34),
		BackgroundColor3=cl.ac,BackgroundTransparency=1,
		BorderSizePixel=0,Text="",AutoButtonColor=false,LayoutOrder=X.tabOrder})
	X.mk("UICorner",button,{CornerRadius=UDim.new(0,6)})
	local label=X.txt(button,{Size=UDim2.new(1,-52,0,18),
		Position=UDim2.fromOffset(12,1),Text="> "..module.label,
		TextColor3=cl.tx,TextSize=14})
	local sub=X.txt(button,{Size=UDim2.new(1,-52,0,12),
		Position=UDim2.fromOffset(20,17),Text=module.tag or "",
		TextColor3=cl.dm,TextSize=9})
	local badge=X.txt(button,{Size=UDim2.fromOffset(40,34),
		Position=UDim2.new(1,-46,0,0),Text="[0]",TextColor3=cl.dm,TextSize=11})
	local entry={id=module.id,badge=badge,sub=sub}
	function entry.set(selected)
		a4:Create(button,TweenInfo.new(0.16,Enum.EasingStyle.Quad),
			{BackgroundTransparency=selected and 0.12 or 1,
			BackgroundColor3=cl.ac}):Play()
		a4:Create(label,TweenInfo.new(0.16,Enum.EasingStyle.Quad),
			{TextColor3=selected and cl.ht or cl.tx}):Play()
		a4:Create(sub,TweenInfo.new(0.16,Enum.EasingStyle.Quad),
			{TextColor3=selected and Color3.fromRGB(205,228,255) or cl.dm}):Play()
		a4:Create(badge,TweenInfo.new(0.16,Enum.EasingStyle.Quad),
			{TextColor3=selected and cl.ht or cl.dm}):Play()
	end
	entry.set(false)
	local scale=X.mk("UIScale",button,{Scale=1})
	button.MouseButton1Click:Connect(function()
		scale.Scale=0.96
		a4:Create(scale,TweenInfo.new(0.18,Enum.EasingStyle.Back,
			Enum.EasingDirection.Out),{Scale=1}):Play()
		X.openModule(module.id)
	end)
	button.MouseEnter:Connect(function()
		if X.active~=module.id then
			button.BackgroundColor3=cl.sf
			button.BackgroundTransparency=0
		end
		X.hint(module.blurb or module.label)
	end)
	button.MouseLeave:Connect(function()
		if X.active~=module.id then
			button.BackgroundColor3=cl.ac
			button.BackgroundTransparency=1
		end
		X.hint(nil)
	end)
	X.tabs[module.id]=entry
	return entry
end
function X.tabHits(module)
	local needle=string.lower(X.search and X.search.Text or "")
	if needle=="" then return nil end
	return X.moduleMatches(module,needle)
end
function X.buildTabs()
			for _,child in ipairs(X.tabHost:GetChildren()) do
		if child:IsA("GuiObject") then child:Destroy() end
	end
	table.clear(X.tabs)
	X.tabOrder=0
	for _,theme in ipairs(X.themedOrder()) do
		local live={}
		for _,module in ipairs(theme.members) do
			local hits=X.tabHits(module)
			if hits==nil or hits>0 then live[#live+1]=module end
		end
		if #live>0 then
			X.tabHeading(theme.title)
			for _,module in ipairs(live) do X.tabButton(module) end
		end
	end
end
f.rdr=false;f.rdz=140
f.tb=false;f.tbd=60
f.ab=false;f.abf=24;f.abs=0.55;f.abb="Head";f.abk="RMB";f.abr=true
f.gp=false
f.be=false;f.di=false;f.ea=false
f.nf=false;f.nsm=false;f.nmo=false
f.bt=false;f.fx=false
f.hf=70
f.wb=false;f.wbt=12
f.oi=false;f.ej=false
f.aam="Spin";f.aap="Off"
function _xg(k)
	return f[k]==true
end
function X.runtimeKinematics()
	if X.runtimeKinematicsModule==nil or (X.runtimeKinematicsModule==false and
		tick()>=(X.runtimeKinematicsRetryAt or 0)) then
		local module=_child(_ns(),"Movement","RuntimeKinematics")
		local ok,value=M.safeRequire(module)
		X.runtimeKinematicsModule=(ok and type(value)=="table") and value or false
		if not X.runtimeKinematicsModule then X.runtimeKinematicsRetryAt=tick()+1 end
	end
	return X.runtimeKinematicsModule or nil
end
function X.velocityFunction()
	if X.velFn==nil or (X.velFn==false and tick()>=(X.velFnRetryAt or 0)) then
		local module=_child(_ns(),"Components","Common","GetCharacterVelocity")
		local ok,value=M.safeRequire(module)
		X.velFn=(ok and type(value)=="function") and value or false
		if not X.velFn then X.velFnRetryAt=tick()+1 end
	end
	return X.velFn or nil
end
function X.currentCharacterController()
	if X.localCharacterApi==nil or (X.localCharacterApi==false and
		tick()>=(X.localCharacterRetryAt or 0)) then
		local module=_child(_ns(),"Controllers","CharacterController","LocalCharacter")
		local ok,value=M.safeRequire(module)
		X.localCharacterApi=(ok and type(value)=="table") and value or false
		if not X.localCharacterApi then X.localCharacterRetryAt=tick()+1 end
	end
	local api=X.localCharacterApi
	if api and type(api.getCurrentCharacter)=="function" then
		local ok,controller=pcall(api.getCurrentCharacter)
		if ok and type(controller)=="table" and controller.IsDestroyed~=true then
			X.charSelf=controller
			return controller
		end
	end
	return nil
end
function X.movementState(character)
	local controller=X.charSelf
	if type(controller)~="table" or controller.IsDestroyed==true or
		(character and controller.Character and controller.Character~=character) then
		controller=X.currentCharacterController()
	end
	if type(controller)~="table" or type(controller.MovementState)~="table" then
		return nil,nil
	end
	if character and controller.Character and controller.Character~=character then
		return nil,nil
	end
	if controller.IsDestroyed==true then return nil,nil end
	return controller,controller.MovementState
end
function X.fakeLagInterval()
	local base=math.clamp(tonumber(f.fldelay) or 110,20,260)/1000
	if f.flmode=="Jitter" then
		return base*(0.58+math.random()*0.84)
	end
	if f.flmode=="Adaptive" then
		local _,state=X.movementState(lp.Character)
		local velocity=state and state.Velocity
		local speed=typeof(velocity)=="Vector3" and
			Vector3.new(velocity.X,0,velocity.Z).Magnitude or 0
		if speed<1 then return base*0.42 end
		if state and state.OnGround==false then return math.min(base*1.18,0.26) end
	end
	return base
end
function X.flushFakeLag(reason)
	local queue=X.fakeLagQueue
	local original=X.fakeLagOriginal
	if X.fakeLagFlushing then return false end
	X.fakeLagFlushing=true
	local failed,sent=false,false
	if type(queue)=="table" and #queue>0 and type(original)=="function" then
		for index=1,#queue do
			local packet=queue[index]
			local ok=pcall(original,table.unpack(packet,1,packet.n))
			if not ok then failed=true end
		end
		table.clear(queue)
		sent=true
	end
	if X.fakeLagV2Choked and type(X.fakeLagV2Original)=="function" and
		type(X.fakeLagV2Runtime)=="table" then
		local ok=pcall(X.fakeLagV2Original,X.fakeLagV2Runtime,true)
		if not ok then failed=true end
		X.fakeLagV2Choked=false
		sent=true
	end
	X.fakeLagFlushing=false
	if sent then
		X.fakeLagLastRelease=tick()
		X.fakeLagNext=X.fakeLagLastRelease+X.fakeLagInterval()
	end
	if failed and reason~="unload" then
		X.log("WARN","fake lag release missed a movement frame")
	end
	return sent and not failed
end
function X.installFakeLagShotHook()
	if X.fakeLagShotHooked then return true end
	local module=_child(_ns(),"Components","Weapon","Classes","Weapon")
	local ok,class=M.safeRequire(module)
	if not ok or type(class)~="table" or type(class.shoot)~="function" then
		return false
	end
	local hooked,_,_,_,restore=_hook_method(class,"shoot",
		function(original,weapon,...)
			if f.fl and f.flshot then X.flushFakeLag("shot") end
			return original(weapon,...)
		end)
	X.fakeLagShotHooked=hooked==true
	if restore then M.hookRestores[#M.hookRestores+1]=restore end
	return X.fakeLagShotHooked
end
function X.installFakeLagLegacy()
	if X.fakeLagLegacyHooked then return true end
	local module=_child(_ns(),"Database","Security","Remotes")
	local ok,remotes=M.safeRequire(module)
	local movement=ok and type(remotes)=="table" and remotes.Movement
	local remote=type(movement)=="table" and movement.Input
	if type(remote)~="table" or type(remote.Send)~="function" then return false end
	X.fakeLagQueue=X.fakeLagQueue or {}
	local hooked,_,_,_,restore=_hook_method(remote,"Send",function(original,...)
		X.fakeLagOriginal=original
		if X.fakeLagFlushing then return original(...) end
		if not _on or not f.fl or (X.blocked and X.blocked()) then
			X.flushFakeLag("passthrough")
			return original(...)
		end
		local now=tick()
		if not X.fakeLagNext then X.fakeLagNext=now+X.fakeLagInterval() end
		X.fakeLagQueue[#X.fakeLagQueue+1]=table.pack(...)
		if now>=X.fakeLagNext or #X.fakeLagQueue>=24 then
			X.flushFakeLag("cycle")
		end
		return nil
	end)
	X.fakeLagLegacyHooked=hooked==true
	if restore then M.hookRestores[#M.hookRestores+1]=restore end
	return X.fakeLagLegacyHooked
end
function X.installFakeLagV2()
	if X.fakeLagV2Hooked then return true end
	local module=_child(_ns(),"MovementV2","Client","Runtime")
	local ok,runtime=M.safeRequire(module)
	if not ok or type(runtime)~="table" or
		type(runtime._sendDueCommands)~="function" then return false end
	local hooked,_,_,_,restore=_hook_method(runtime,"_sendDueCommands",
		function(original,self,force,...)
			X.fakeLagV2Original=original
			X.fakeLagV2Runtime=self
			if X.fakeLagFlushing or not _on or not f.fl or force==true or
				(X.blocked and X.blocked()) then
				X.fakeLagV2Choked=false
				return original(self,force,...)
			end
			local now=tick()
			if not X.fakeLagNext then X.fakeLagNext=now+X.fakeLagInterval() end
			local pending=0
			if type(self)=="table" and type(self._commandStream)=="table" and
				type(self._commandStream.pendingNewCommandCount)=="function" then
				local read,value=pcall(self._commandStream.pendingNewCommandCount,
					self._commandStream)
				if read then pending=tonumber(value) or 0 end
			end
			if now>=X.fakeLagNext or pending>=24 then
				X.fakeLagV2Choked=false
				X.fakeLagLastRelease=now
				X.fakeLagNext=now+X.fakeLagInterval()
				return original(self,force,...)
			end
			X.fakeLagV2Choked=pending>0
			return nil
		end)
	X.fakeLagV2Hooked=hooked==true
	if restore then M.hookRestores[#M.hookRestores+1]=restore end
	return X.fakeLagV2Hooked
end
function X.installFakeLag()
	if X.fakeLagHooked then return true end
	local modern=X.installFakeLagV2()
	local legacy=X.installFakeLagLegacy()
	X.fakeLagHooked=modern or legacy
	if X.fakeLagHooked then
		X.installFakeLagShotHook()
		X.log("SUCCESS",modern and "fake lag attached to MovementV2 CommandStream"
			or "fake lag attached to legacy Movement.Input")
	end
	return X.fakeLagHooked
end
function X.stepFakeLag()
	if f.fl then
		if not X.fakeLagHooked and tick()>=(X.fakeLagRetryAt or 0) then
			X.fakeLagRetryAt=tick()+1
			X.installFakeLag()
		end
		if f.flshot and not X.fakeLagShotHooked then X.installFakeLagShotHook() end
	elseif (X.fakeLagQueue and #X.fakeLagQueue>0) or X.fakeLagV2Choked then
		X.flushFakeLag("disabled")
		X.fakeLagNext=nil
	end
end
function X.velocityOf(character,root)
	local _,state=X.movementState(character)
	if state and typeof(state.Velocity)=="Vector3" then return state.Velocity end
	local getter=X.velocityFunction()
	if getter and character then
		local ok,value=pcall(getter,character)
		if ok and typeof(value)=="Vector3" then return value end
	end
	if root then
		M.movementReadInternal=true
		local value=root.AssemblyLinearVelocity
		M.movementReadInternal=false
		return value
	end
	return Vector3.zero
end
function X.writeLocalVelocity(root,velocity,onGround)
	if typeof(velocity)~="Vector3" then return false end
	local character=lp.Character
	local controller,state=X.movementState(character)
	if state then
		state.Velocity=velocity
		if onGround~=nil then state.OnGround=onGround==true end
		local runtime=X.runtimeKinematics()
		if runtime and type(runtime.write)=="function" then
			pcall(runtime.write,character,velocity,state.OnGround==true)
		end
		return true
	end
	if root then
		root.AssemblyLinearVelocity=velocity
		return true
	end
	return false
end
function X.shiftLocalMovement(root,delta)
	if typeof(delta)~="Vector3" or delta.Magnitude<=0 then return false end
	local controller,state=X.movementState(lp.Character)
	if not state or typeof(state.Position)~="Vector3" then return false end
	state.Position=state.Position+delta
	for _,key in ipairs({"MovementPreviousRootPosition","MovementCurrentRootPosition"}) do
		local value=controller[key]
		if typeof(value)=="Vector3" then controller[key]=value+delta end
	end
	if root then
		local rotation=root.CFrame-root.Position
		root.CFrame=CFrame.new(root.Position+delta)*rotation
	end
	return true
end
function X.movementBackendWanted()
	return _xg("sp") or _xg("nc") or f.fly or f.hover or
		_xg("spider") or _xg("ij") or f.bh or _xg("aa") or
		f.heavyfast or X.freecamOn==true or
		(f.tp and f.tpfree and X.tpOrbitOwned==true)
end
function X.commandWorldDirection(command)
	if type(command)~="table" or typeof(command.MoveVector)~="Vector2" then
		return Vector3.zero
	end
	local yaw=tonumber(command.LookYaw) or 0
	local s,c=math.sin(yaw),math.cos(yaw)
	local x,y=command.MoveVector.X,command.MoveVector.Y
	local world=Vector3.new(c*x+s*y,0,-s*x+c*y)
	return world.Magnitude>1 and world.Unit or world
end
function X.mv2CommandWorldDirection(command)
	if type(command)~="table" or typeof(command.Move)~="Vector2" then
		return Vector3.zero
	end
	local yaw=tonumber(command.LookYaw) or 0
	local s,c=math.sin(yaw),math.cos(yaw)
	local x,y=command.Move.X,command.Move.Y
	local world=Vector3.new(c*x+s*y,0,-s*x+c*y)
	return world.Magnitude>1 and world.Unit or world
end
function X.preserveMv2CommandWorldDirection(command,newYaw)
	local world=X.mv2CommandWorldDirection(command)
	local s,c=math.sin(newYaw),math.cos(newYaw)
	command.Move=Vector2.new(
		math.clamp(c*world.X-s*world.Z,-1,1),
		math.clamp(s*world.X+c*world.Z,-1,1))
	command.LookYaw=(newYaw+math.pi)%math.tau-math.pi
end
function X.setMv2CommandWorldDirection(command,world)
	if type(command)~="table" or typeof(world)~="Vector3" or
		world.Magnitude<=0.001 then return false end
	local yaw=tonumber(command.LookYaw) or 0
	local s,c=math.sin(yaw),math.cos(yaw)
	world=Vector3.new(world.X,0,world.Z).Unit
	command.Move=Vector2.new(
		math.clamp(c*world.X-s*world.Z,-1,1),
		math.clamp(s*world.X+c*world.Z,-1,1))
	return true
end
function X.setCommandWorldDirection(command,world)
	if type(command)~="table" or typeof(world)~="Vector3" or
		world.Magnitude<=0.001 then return false end
	local yaw=tonumber(command.LookYaw) or 0
	local s,c=math.sin(yaw),math.cos(yaw)
	world=Vector3.new(world.X,0,world.Z).Unit
	command.MoveVector=Vector2.new(
		math.clamp(c*world.X-s*world.Z,-1,1),
		math.clamp(s*world.X+c*world.Z,-1,1))
	return true
end
function X.preserveCommandWorldDirection(command,newYaw)
	local world=X.commandWorldDirection(command)
	local s,c=math.sin(newYaw),math.cos(newYaw)
	command.MoveVector=Vector2.new(
		math.clamp(c*world.X-s*world.Z,-1,1),
		math.clamp(s*world.X+c*world.Z,-1,1))
	command.LookYaw=(newYaw+math.pi)%math.tau-math.pi
end
function X.armMovementV2Input(runtime,buttons)
	if type(runtime)~="table" or type(buttons)~="table" or
		type(buttons.with)~="function" or type(buttons.has)~="function" then
		return false
	end
	local options=runtime._options
	if type(options)~="table" or type(options.SampleInput)~="function" then
		return false
	end
	if X.mv2InputRuntime==runtime and options.SampleInput==X.mv2InputWrapper then
		return true
	end
	local originalOptions=options
	local original=options.SampleInput
	local wrapper
	wrapper=function(context)
		local result=table.pack(original(context))
		local command=result[1]
		if type(command)=="table" and _on and X.runtimeActive() then
			local blocked=X.blocked and X.blocked()
			local orbitYaw=(not blocked and f.tp and f.tpfree and X.tpOrbitOwned and
				not _xg("aa") and typeof(X.tpOrbitBodyYaw)=="number") and
				X.tpOrbitBodyYaw or nil
			local held=not blocked and f.bh and not a3:GetFocusedTextBox() and
				X.jumpInputHeld()
			X.bhAutoHeld=held==true
			if not held and X.resetBhopAutoStrafe then X.resetBhopAutoStrafe() end
			local state=type(context)=="table" and context.State or nil
			local needsPatch=X.freecamOn or orbitYaw~=nil or (not blocked and
				(held or f.heavyfast or
					(_xg("aa") and typeof(X.aaYaw)=="number")))
			if not needsPatch then return table.unpack(result,1,result.n) end
			local patched=table.clone(command)
			if X.freecamOn then
				patched.Move=Vector2.zero
				if type(patched.Buttons)=="number" and type(buttons.Jump)=="number" then
					patched.Buttons=buttons.with(patched.Buttons,buttons.Jump,false)
				end
			elseif not blocked then
				if f.heavyfast then patched.BaseMoveSpeed=18.75 end
				if held and f.bhstrafe then
					X.setMv2CommandWorldDirection(patched,X.bhopAutoStrafeDirection(state))
				end
				if held and type(patched.Buttons)=="number" and
					type(buttons.Jump)=="number" then
					local previous=type(state)=="table" and
						type(state.PreviousButtons)=="number" and state.PreviousButtons or 0
															local edge=not buttons.has(previous,buttons.Jump)
					patched.Buttons=buttons.with(patched.Buttons,buttons.Jump,edge)
				end
				if _xg("aa") and typeof(X.aaYaw)=="number" then
					X.preserveMv2CommandWorldDirection(patched,X.aaYaw)
					if typeof(X.aaHeadPitch)=="number" then
						patched.VerticalLook=math.clamp(-math.sin(X.aaHeadPitch),-1,1)
					end
				elseif orbitYaw~=nil then
					X.preserveMv2CommandWorldDirection(patched,orbitYaw)
				end
			end
			result[1]=patched
		end
		return table.unpack(result,1,result.n)
	end
	local replacedOptions=false
	local ok=pcall(function() options.SampleInput=wrapper end)
	if not ok or options.SampleInput~=wrapper then
		local cloned=table.clone(originalOptions)
		ok=pcall(function()
			cloned.SampleInput=wrapper
			runtime._options=cloned
		end)
		options=cloned
		if not ok or runtime._options~=options then return false end
		replacedOptions=true
	end
	X.mv2InputRuntime=runtime
	X.mv2InputOriginal=original
	X.mv2InputWrapper=wrapper
	M.hookRestores[#M.hookRestores+1]=function()
		if replacedOptions then
			if runtime._options==options then runtime._options=originalOptions end
		elseif options.SampleInput==wrapper then
			options.SampleInput=original
		end
		if X.mv2InputRuntime==runtime then
			X.mv2InputRuntime=nil;X.mv2InputOriginal=nil;X.mv2InputWrapper=nil
		end
	end
	return true
end
function X.clearMovementTrace(startPosition,endPosition)
	return {startPos=startPosition,endPos=endPosition,fraction=1,
		startSolid=false,allSolid=false,normal=Vector3.new(0,1,0),planeNum=0}
end
X.ncMv2Queries=setmetatable({}, {__mode="k"})
function X.movementV2NoclipQuery(query)
	if type(query)~="table" then return nil end
	local cached=X.ncMv2Queries[query]
	if cached then return cached end
	local ok,proxy=pcall(table.clone,query)
	if not ok or type(proxy)~="table" then return nil end
	local clear=function()
		return {Normal=Vector3.new(0,1,0),StartSolid=false,
			Fraction=1,AllSolid=false}
	end
	local installed=pcall(function()
		proxy.Sweep=clear
		proxy.SweepWithFloorSupport=clear
		proxy.SweepDetailed=function() return nil end
		proxy.SweepWithFloorSupportDetailed=function() return nil end
		proxy.IsClear=function() return true end
		proxy.CanMove=function() return true end
		proxy.FindLadder=function() return nil end
	end)
	if not installed then return nil end
	X.ncMv2Queries[query]=proxy
	return proxy
end
function X.movementV2NoclipContext(context)
	if type(context)~="table" or type(context.Composed)~="table" then
		return context
	end
	local query=X.movementV2NoclipQuery(context.Composed.Query)
	if not query then return context end
	local ok,copy=pcall(function()
		local clonedContext=table.clone(context)
		local composed=table.clone(context.Composed)
		composed.Query=query
		composed.CanOccupyAtEnd=function() return true end
		clonedContext.Composed=composed
		return clonedContext
	end)
	if not ok or type(copy)~="table" then return context end
	return copy
end
function X.simulatedFlyVelocity()
	if not f.fly or not X.flyKeyDown or not X.flyKeyDown() then return nil end
	if a3:GetFocusedTextBox() then return nil end
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	local move=Vector3.zero
	local cf=camera.CFrame
	if a3:IsKeyDown(Enum.KeyCode.W) then move=move+cf.LookVector end
	if a3:IsKeyDown(Enum.KeyCode.S) then move=move-cf.LookVector end
	if a3:IsKeyDown(Enum.KeyCode.D) then move=move+cf.RightVector end
	if a3:IsKeyDown(Enum.KeyCode.A) then move=move-cf.RightVector end
	if move.Magnitude<=0.01 then return nil end
	return move.Unit*math.max(tonumber(f.flyspeed) or 60,1)
end
function X.liveMovementDirection()
	if a3:GetFocusedTextBox() then return Vector3.zero end
	local x=(a3:IsKeyDown(Enum.KeyCode.D) and 1 or 0)-
		(a3:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
	local z=(a3:IsKeyDown(Enum.KeyCode.W) and 1 or 0)-
		(a3:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
	local camera=workspace.CurrentCamera
	if (x==0 and z==0) or not camera then return Vector3.zero end
	local look=Vector3.new(camera.CFrame.LookVector.X,0,camera.CFrame.LookVector.Z)
	local right=Vector3.new(camera.CFrame.RightVector.X,0,camera.CFrame.RightVector.Z)
	if look.Magnitude<0.001 or right.Magnitude<0.001 then return Vector3.zero end
	local direction=look.Unit*z+right.Unit*x
	return direction.Magnitude>0 and direction.Unit or Vector3.zero
end
function X.resetBhopAutoStrafe()
	-- Stateless by design: direction remains the game's ordinary camera-relative
	-- input, so enabling auto-strafe cannot leave steering history behind.
end
function X.bhopAutoStrafeDirection(_state)
	-- Do not manufacture alternating A/D input. Preserve normal mouse steering
	-- and WASD exactly; applyBhopAutoAcceleration supplies only the missing air
	-- acceleration on top of that direction.
	return X.liveMovementDirection()
end
function X.applyBhopAutoAcceleration(previous,nextState,dt,direction)
	if not f.bh or not f.bhstrafe or X.bhAutoHeld~=true or
		type(previous)~="table" or type(nextState)~="table" or
		typeof(nextState.Velocity)~="Vector3" or typeof(direction)~="Vector3" or
		direction.Magnitude<=0.001 then
		return nextState
	end
	-- Ground acceleration stays authoritative. In the air, preserve momentum,
	-- steer it toward the camera/WASD wish direction and add speed progressively.
	if previous.OnGround==true and nextState.OnGround==true then return nextState end
	dt=math.clamp(tonumber(dt) or 0,0,0.05)
	if dt<=0 then return nextState end
	local velocity=nextState.Velocity
	local horizontal=Vector3.new(velocity.X,0,velocity.Z)
	local speed=horizontal.Magnitude
	local cap=math.clamp(tonumber(f.bhcap) or 24,10,40)
	local acceleration=math.clamp(tonumber(f.bhairaccel) or 12,1,30)
	local wish=Vector3.new(direction.X,0,direction.Z)
	if wish.Magnitude<=0.001 then return nextState end
	wish=wish.Unit
	local heading=wish
	if speed>0.05 then
		local steer=1-math.exp(-math.min(acceleration,16)*dt*0.55)
		local mixed=horizontal.Unit:Lerp(wish,math.clamp(steer,0,1))
		if mixed.Magnitude>0.001 then heading=mixed.Unit end
	end
	local gain=math.min(math.max(cap-speed,0),acceleration*dt*0.55)
	-- A server impulse, slope or landing can legitimately put us above the
	-- configured acceleration cap. The cap stops further acceleration; it must
	-- not become an artificial brake while the player changes direction.
	local nextSpeed=speed>=cap and speed or math.min(speed+gain,cap)
	local nextHorizontal=heading*nextSpeed
	nextState.Velocity=Vector3.new(nextHorizontal.X,velocity.Y,nextHorizontal.Z)
	return nextState
end
function X.simulatedSpiderVelocity(root)
	if not _xg("spider") or not X.spiderKeyDown or not X.spiderKeyDown() or
		not root then return nil end
	local direction=X.liveMovementDirection()
	if direction.Magnitude<=0.01 then return nil end
	local params=X.motionCastParams()
	local hit=workspace:Raycast(root.Position,
		direction*math.clamp(tonumber(f.spiderreach) or 4,1,8),params)
	if not hit or math.abs(hit.Normal.Y)>0.5 then return nil end
	local rise=math.max(tonumber(f.spiderspeed) or 28,1)
	if not a3:GetFocusedTextBox() and
		a3:IsKeyDown(Enum.KeyCode.LeftControl) then rise=-rise end
	return Vector3.new((-hit.Normal*4).X,rise,(-hit.Normal*4).Z)
end
function X.patchSimulationResult(previous,command,dt,nextState,config)
	if type(previous)~="table" or type(nextState)~="table" or
		typeof(previous.Position)~="Vector3" or typeof(dt)~="number" or
		type(command)~="table" then return nextState end
	local root=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
	local blocked=X.blocked and X.blocked()
	local flyVelocity=(not blocked) and X.simulatedFlyVelocity() or nil
	local spiderVelocity=(not flyVelocity and not blocked) and
		X.simulatedSpiderVelocity(root) or nil
	if flyVelocity then
		nextState.Position=previous.Position+flyVelocity*dt
		nextState.Velocity=flyVelocity
		nextState.OnGround=false
		nextState.GroundSupportIsDynamicPlayer=false
		nextState.MovementType="Walking"
	elseif spiderVelocity then
		nextState.Position=previous.Position+spiderVelocity*dt
		nextState.Velocity=spiderVelocity
		nextState.OnGround=false
		nextState.GroundSupportIsDynamicPlayer=false
	elseif f.hover and not blocked then
		local velocity=nextState.Velocity
		nextState.Position=Vector3.new(nextState.Position.X,previous.Position.Y,
			nextState.Position.Z)
		nextState.Velocity=Vector3.new(velocity.X,0,velocity.Z)
		nextState.OnGround=false
	elseif _xg("nc") and f.ncfloat and not blocked then
		local rise=0
		if not a3:GetFocusedTextBox() then
			if a3:IsKeyDown(Enum.KeyCode.Space) then rise=rise+1 end
			if a3:IsKeyDown(Enum.KeyCode.LeftControl) then rise=rise-1 end
		end
		local velocity=nextState.Velocity
		local vertical=rise*math.max(tonumber(f.ncspeed) or 24,1)
		nextState.Position=Vector3.new(nextState.Position.X,
			previous.Position.Y+vertical*dt,nextState.Position.Z)
		nextState.Velocity=Vector3.new(velocity.X,vertical,velocity.Z)
		nextState.OnGround=false
	end
	X.applyBhopAutoAcceleration(previous,nextState,dt,
		X.commandWorldDirection(command))
	if X.ijPending then
		X.ijPending=false
		if _xg("ij") and not blocked then
			local velocity=nextState.Velocity
			nextState.Velocity=Vector3.new(velocity.X,
				math.max(tonumber(f.ijpower) or 42,5),velocity.Z)
			nextState.OnGround=false
			nextState.GroundSupportIsDynamicPlayer=false
			nextState.JumpHeld=true
		end
	end
	return nextState
end
function X.installMovementV2Runtime()
	if X.mv2Hooked then return true end
	local module=_child(_ns(),"MovementV2","Client","Runtime")
	local simulationModule=_child(_ns(),"MovementV2","Simulation")
	local buttonsModule=_child(_ns(),"MovementV2","Buttons")
	if not module then return false end
	local ok,runtime=M.safeRequire(module)
	local okSimulation,simulation=M.safeRequire(simulationModule)
	local okButtons,buttons=M.safeRequire(buttonsModule)
	if not ok or type(runtime)~="table" or type(runtime._simulate)~="function" or
		not okSimulation or type(simulation)~="table" or not okButtons or
		type(buttons)~="table" then
		return false
	end
	if not M.registerModule(module,runtime) then return false end
				if type(runtime._stepPrediction)=="function" and not X.mv2PredictionHooked then
		local predictionHooked,_,_,_,predictionRestore=_hook_method(runtime,
			"_stepPrediction",function(original,self,...)
				X.armMovementV2Input(self,buttons)
				return original(self,...)
			end)
		if predictionHooked then
			X.mv2PredictionHooked=true
			if predictionRestore then
				M.hookRestores[#M.hookRestores+1]=predictionRestore
			end
		end
	end
	local hooked,_,_,_,restore=_hook_method(runtime,"_simulate",
		function(original,self,state,support,command,context,trace)
			X.armMovementV2Input(self,buttons)
			local blocked=X.blocked and X.blocked()
			local root=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
			local flyVelocity=(not blocked) and X.simulatedFlyVelocity() or nil
			local spiderVelocity=(not flyVelocity and not blocked) and
				X.simulatedSpiderVelocity(root) or nil
			if type(state)=="table" then
				if X.freecamOn then
					state.BaseMoveSpeed=0
				elseif not blocked and _xg("sp") then
					state.BaseMoveSpeed=math.max(tonumber(f.sv) or 18.75,1)
				elseif not blocked and f.heavyfast then
															state.BaseMoveSpeed=18.75
				end
			end
			local simulationContext=context
			if _xg("nc") and not blocked then
				simulationContext=X.movementV2NoclipContext(context)
			end
			local result=table.pack(original(self,state,support,command,
				simulationContext,trace))
			local nextState=result[1]
			local events=result[3]
			local dt=type(self)=="table" and type(self._config)=="table" and
				tonumber(self._config.StepSeconds) or (1/128)
			if type(nextState)=="table" then
				X.applyBhopAutoAcceleration(state,nextState,dt,
					X.mv2CommandWorldDirection(command))
				if flyVelocity and type(state)=="table" and
					typeof(state.Position)=="Vector3" then
					nextState.Position=state.Position+flyVelocity*dt
					nextState.Velocity=flyVelocity
					nextState.OnGround=false
					if simulation.State and type(simulation.State.noneSupport)=="function" then
						result[2]=simulation.State.noneSupport()
					end
				elseif spiderVelocity and type(state)=="table" and
					typeof(state.Position)=="Vector3" then
					nextState.Position=state.Position+spiderVelocity*dt
					nextState.Velocity=spiderVelocity
					nextState.OnGround=false
					if simulation.State and type(simulation.State.noneSupport)=="function" then
						result[2]=simulation.State.noneSupport()
					end
				elseif f.hover and not blocked and type(state)=="table" and
					typeof(state.Position)=="Vector3" then
					local velocity=typeof(nextState.Velocity)=="Vector3" and
						nextState.Velocity or Vector3.zero
					nextState.Position=Vector3.new(nextState.Position.X,state.Position.Y,
						nextState.Position.Z)
					nextState.Velocity=Vector3.new(velocity.X,0,velocity.Z)
					nextState.OnGround=false
					if simulation.State and type(simulation.State.noneSupport)=="function" then
						result[2]=simulation.State.noneSupport()
					end
				elseif _xg("nc") and not blocked and
					type(state)=="table" and typeof(state.Position)=="Vector3" and
					typeof(dt)=="number" then
					local direction=X.mv2CommandWorldDirection(command)
					local speed=math.max(tonumber(state.BaseMoveSpeed) or
						(_xg("sp") and tonumber(f.sv)) or 18.75,1)
					local position=nextState.Position
					local velocity=typeof(nextState.Velocity)=="Vector3" and
						nextState.Velocity or Vector3.zero
					if direction.Magnitude>0.001 then
						local horizontal=direction*speed
						position=Vector3.new(state.Position.X+horizontal.X*dt,
							position.Y,state.Position.Z+horizontal.Z*dt)
						velocity=Vector3.new(horizontal.X,velocity.Y,horizontal.Z)
					end
					if f.ncfloat then
						local rise=0
						if not a3:GetFocusedTextBox() then
							if a3:IsKeyDown(Enum.KeyCode.Space) then rise=rise+1 end
							if a3:IsKeyDown(Enum.KeyCode.LeftControl) then rise=rise-1 end
						end
						local vertical=rise*math.max(tonumber(f.ncspeed) or 24,1)
						position=Vector3.new(position.X,state.Position.Y+vertical*dt,
							position.Z)
						velocity=Vector3.new(velocity.X,vertical,velocity.Z)
						nextState.OnGround=false
						if simulation.State and type(simulation.State.noneSupport)=="function" then
							result[2]=simulation.State.noneSupport()
						end
					end
					nextState.Position=position
					nextState.Velocity=velocity
					if type(events)=="table" then
						events.Blocked=false;events.StartSolid=false
					end
				end
				if X.ijPending then
					X.ijPending=false
					if _xg("ij") and not blocked then
						local velocity=typeof(nextState.Velocity)=="Vector3" and
							nextState.Velocity or Vector3.zero
						nextState.Velocity=Vector3.new(velocity.X,
							math.max(tonumber(f.ijpower) or 19.5,5),velocity.Z)
						nextState.OnGround=false
						if simulation.State and type(simulation.State.noneSupport)=="function" then
							result[2]=simulation.State.noneSupport()
						end
					end
				end
			end
			return table.unpack(result,1,result.n)
		end)
	if not hooked then return false end
	if restore then M.hookRestores[#M.hookRestores+1]=restore end
	X.mv2Hooked=true
	X.simHooked=true
	X.simHookMode="MovementV2"
	_hk_speed=true
	X.log("SUCCESS","movement attached inside MovementV2 local owner runtime")
	return true
end
function X.installLegacyMovementRuntime()
	if X.legacySimHooked then return true end
	local simulatorModule=_child(_ns(),"Movement","Simulator")
	local worldModule=_child(_ns(),"Movement","CollisionWorld")
	local okSimulator,simulator=M.safeRequire(simulatorModule)
	local okWorld,worldClass=M.safeRequire(worldModule)
	if not okSimulator or type(simulator)~="table" or
		type(simulator.step)~="function" then return false end
	if okWorld and type(worldClass)=="table" then
		for _,method in ipairs({"_sweepInternal","FloorSupportSweep","PointTest"}) do
			local methodName=method
			if type(worldClass[methodName])=="function" then
				local hooked,_,_,_,restore=_hook_method(worldClass,methodName,
					function(original,self,startPosition,endPosition,...)
						local controller=X.charSelf
						if X.inLocalSimulator and _xg("nc") and
							type(controller)=="table" and
							self==controller.MovementCollisionWorld then
							local finish=(methodName=="PointTest") and startPosition or endPosition
							return X.clearMovementTrace(startPosition,finish)
						end
						return original(self,startPosition,endPosition,...)
					end)
				if restore then M.hookRestores[#M.hookRestores+1]=restore end
				if hooked then X.collisionHooks=(X.collisionHooks or 0)+1 end
			end
		end
	end
	local hooked,_,_,_,restore=_hook_method(simulator,"step",
		function(original,state,command,dt,world,config,diagnostics)
			local controller=X.currentCharacterController()
			local localCharacter=lp.Character
			local localStep=_on and X.runtimeActive and X.runtimeActive() and
				localCharacter~=nil and type(controller)=="table" and
				controller.Character==localCharacter and
				(controller.MovementCollisionWorld==nil or
					world==controller.MovementCollisionWorld)
			if not localStep then
				return original(state,command,dt,world,config,diagnostics)
			end
									local activeConfig=config
			if type(command)=="table" then
				if X.freecamOn then
					command.MoveVector=Vector2.zero
					command.BaseMoveSpeed=0
					command.Jump=false
				elseif not (X.blocked and X.blocked()) then
					local bhHeld=f.bh and not a3:GetFocusedTextBox() and
						X.jumpInputHeld()
					X.bhAutoHeld=bhHeld==true
					if not bhHeld and X.resetBhopAutoStrafe then X.resetBhopAutoStrafe() end
					if bhHeld then
											command.Jump=state.JumpHeld~=true
						if f.bhstrafe then
							X.setCommandWorldDirection(command,X.bhopAutoStrafeDirection(state))
						end
					end
				if _xg("sp") then
					local target=math.max(tonumber(f.sv) or 18.75,0)
					command.BaseMoveSpeed=target
					if type(config)=="table" and target>(config.MaxBaseMoveSpeed or 0) then
						activeConfig=table.clone(config)
						activeConfig.MaxBaseMoveSpeed=target
						activeConfig.MaxSpeed=math.max(target,activeConfig.MaxSpeed or 0)
						activeConfig.MaxVelocity=math.max(target*4,
							activeConfig.MaxVelocity or 0)
					end
				elseif f.heavyfast then
					command.BaseMoveSpeed=18.75
				end
				if _xg("aa") and typeof(X.aaYaw)=="number" then
					X.preserveCommandWorldDirection(command,X.aaYaw)
					if typeof(X.aaHeadPitch)=="number" then
						command.VerticalLook=math.clamp(-math.sin(X.aaHeadPitch),-1,1)
					end
				elseif f.tp and f.tpfree and X.tpOrbitOwned and
					typeof(X.tpOrbitBodyYaw)=="number" then
					X.preserveCommandWorldDirection(command,X.tpOrbitBodyYaw)
				end
				end
			end
			X.inLocalSimulator=true
			local result=table.pack(pcall(original,state,command,dt,world,
				activeConfig,diagnostics))
			X.inLocalSimulator=false
			if not result[1] then error(result[2],0) end
			result[2]=X.patchSimulationResult(state,command,dt,result[2],activeConfig)
			return table.unpack(result,2,result.n)
		end)
	if not hooked then return false end
	if restore then M.hookRestores[#M.hookRestores+1]=restore end
	X.legacySimHooked=true
	X.simHooked=true
	X.simHookMode=X.mv2Hooked and "dual" or "prediction"
	_hk_speed=true
	X.log("SUCCESS","movement attached inside Simulator.step (prediction + collision world)")
	return true
end
function X.installMovementRuntime()
	local modern=X.mv2Hooked or X.installMovementV2Runtime()
	-- MovementV2 owns the local player runtime. Installing the shared legacy
	-- Simulator hook as well lets spectator/remote prediction enter the same
	-- wrapper after LocalPlayer.Character is removed.
	local legacy=false
	if not modern then legacy=X.legacySimHooked or X.installLegacyMovementRuntime() end
	X.simHooked=modern or legacy
	if modern then
		X.simHookMode="MovementV2"
	elseif legacy then
		X.simHookMode="prediction"
	end
	_hk_speed=X.simHooked==true
	return X.simHooked==true
end
function _xrec()
	local store={}
	local api={store=store}
															function api.set(instance,prop,value)
		if typeof(instance)~="Instance" then return end
		local record=store[instance]
		if not record then record={};store[instance]=record end
		M.appearanceReadInternal=true
		local ok,current=pcall(function() return instance[prop] end)
		M.appearanceReadInternal=false
		if record[prop]==nil then
			if not ok then return end
			record[prop]=current
		end
		if ok and current==value then return end
		pcall(function() instance[prop]=value end)
	end
	function api.empty() return next(store)==nil end
	function api.has(instance) return store[instance]~=nil end
	function api.remember(instance,prop,value)
		if typeof(instance)~="Instance" then return end
		local record=store[instance]
		if not record then record={};store[instance]=record end
		record[prop]=value
	end
					function api.revert(instance,prop)
		local record=store[instance]
		if not record or record[prop]==nil then return end
		if instance.Parent then
			local value=record[prop]
			pcall(function() instance[prop]=value end)
		end
		record[prop]=nil
		if next(record)==nil then store[instance]=nil end
	end
	function api.restore()
		for instance,record in pairs(store) do
			for prop,value in pairs(record) do
				if instance.Parent then
					pcall(function() instance[prop]=value end)
				end
			end
		end
		table.clear(store)
	end
	return api
end
X.visRec=_xrec()
X.skinRec=_xrec()
X.worldRec=_xrec()
X.matRec=_xrec()
X.coverRec=_xrec()
X.knifeRec=_xrec()
M.appearanceReadMasks={X.skinRec.store,X.coverRec.store,
	X.knifeRec.store}
M.appearanceProps={Material=true,Color=true,Reflectance=true,Transparency=true,
	ColorMap=true,NormalMap=true,MetalnessMap=true,RoughnessMap=true,
	AlphaMode=true}
X.frame=0
X.plist={}
X.allPlayers={}
X.allPlayerSet={}
X.playerCache={}
X.friendlyCache={}
X.playerNext=0
X.playerScan=0
function X.trackPlayer(player)
	if not player or X.allPlayerSet[player] then return end
	X.allPlayerSet[player]=true
	X.allPlayers[#X.allPlayers+1]=player
	X.playerNext=0
end
function X.untrackPlayer(player)
	if not X.allPlayerSet[player] then return end
	X.allPlayerSet[player]=nil
	local index=table.find(X.allPlayers,player)
	if index then table.remove(X.allPlayers,index) end
	X.playerCache[player]=nil
	X.friendlyCache[player]=nil
	X.playerNext=0
	if X.observerCachedPlayer==player and X.invalidateObserver then
		X.invalidateObserver()
	end
end
_connect(a1.PlayerAdded,X.trackPlayer)
_connect(a1.PlayerRemoving,X.untrackPlayer)
for _,player in ipairs(a1:GetPlayers()) do X.trackPlayer(player) end
X.rayParams=RaycastParams.new()
X.rayParams.FilterType=Enum.RaycastFilterType.Exclude
X.rayIgnore={}
X.nadeParams=RaycastParams.new()
X.nadeParams.FilterType=Enum.RaycastFilterType.Exclude
X.nadeParams.RespectCanCollide=false
X.nadeParams.IgnoreWater=true
X.nadeIgnore={}
X.penParams=RaycastParams.new()
X.penParams.FilterType=Enum.RaycastFilterType.Exclude
X.penIgnore={}
X.penBackParams=RaycastParams.new()
X.penBackParams.FilterType=Enum.RaycastFilterType.Include
X.penBackInclude={}
X.motionParams=RaycastParams.new()
X.motionParams.FilterType=Enum.RaycastFilterType.Exclude
X.motionParams.IgnoreWater=true
X.motionParams.RespectCanCollide=false
X.motionIgnore={}
X.rageRayParams=RaycastParams.new()
X.rageRayParams.FilterType=Enum.RaycastFilterType.Exclude
X.rageRayParams.IgnoreWater=true
X.rageBackParams=RaycastParams.new()
X.rageBackParams.FilterType=Enum.RaycastFilterType.Include
X.rageBackInclude={}
X.throughRayParams=RaycastParams.new()
X.throughRayParams.FilterType=Enum.RaycastFilterType.Exclude
X.throughRayParams.IgnoreWater=true
X.throughBackParams=RaycastParams.new()
X.throughBackParams.FilterType=Enum.RaycastFilterType.Include
X.throughBackInclude={}
function X.motionCastParams()
	table.clear(X.motionIgnore)
	local character=lp.Character
	local camera=workspace.CurrentCamera
	if character then X.motionIgnore[#X.motionIgnore+1]=character end
	if camera then X.motionIgnore[#X.motionIgnore+1]=camera end
	if X.fxHost then X.motionIgnore[#X.motionIgnore+1]=X.fxHost end
	X.motionParams.FilterDescendantsInstances=X.motionIgnore
	return X.motionParams
end
X.simPoints={}
X.arcNext=0
function X.spectateNow()
	if X.spectateModule==nil or (X.spectateModule==false and
		tick()>=(X.spectateModuleRetryAt or 0)) then
		local root=_ns()
		local controllers=root and root:FindFirstChild("Controllers")
		local module=controllers and controllers:FindFirstChild("SpectateController")
		local ok,value=pcall(require,module)
		X.spectateModule=(ok and type(value)=="table") and value or false
		if not X.spectateModule then X.spectateModuleRetryAt=tick()+1 end
	end
	if not X.spectateModule then return nil end
	if type(X.spectateModule.GetCurrentSpectateInstance)~="function" then return nil end
	local ok,instance=pcall(X.spectateModule.GetCurrentSpectateInstance)
	if not ok or type(instance)~="table" then return nil end
	return instance
end
function X.cacheObserver(player,character,now)
	X.observerStamp=X.frame
	X.observerCachedPlayer=player or lp
	X.observerCachedCharacter=character or X.observerCachedPlayer.Character
	X.observerResolveAt=(now or tick())+0.1
	X.observerDirty=false
	return X.observerCachedPlayer,X.observerCachedCharacter
end
function X.invalidateObserver()
	X.observerDirty=true
	X.observerResolveAt=0
	X.observerStamp=-1
end
function X.bindObserverCamera(camera)
	if X.observerCameraConn then
		pcall(function() X.observerCameraConn:Disconnect() end)
		X.observerCameraConn=nil
	end
	X.observerCamera=camera
	if camera then
		X.observerCameraConn=_connect(
			camera:GetPropertyChangedSignal("CameraSubject"),X.invalidateObserver)
	end
	X.invalidateObserver()
end
_connect(workspace:GetPropertyChangedSignal("CurrentCamera"),function()
	X.bindObserverCamera(workspace.CurrentCamera)
end)
_connect(lp:GetAttributeChangedSignal("IsSpectating"),X.invalidateObserver)
_connect(lp:GetAttributeChangedSignal("Dead"),X.invalidateObserver)
X.bindObserverCamera(workspace.CurrentCamera)
function X.observerPlayer()
	if X.observerStamp==X.frame and X.observerCachedPlayer then
		return X.observerCachedPlayer,X.observerCachedCharacter
	end
	local now=tick()
	if not X.observerDirty and now<(X.observerResolveAt or 0) and
		X.observerCachedPlayer and X.observerCachedPlayer.Parent then
		X.observerStamp=X.frame
		return X.observerCachedPlayer,X.observerCachedCharacter
	end
	local watched=X.spectateNow()
	if watched then
		-- Some Signal implementations throw from __index for unknown members. A
		-- malformed/transition value from SpectateController must not abort the
		-- complete render pass just because it is table-shaped.
		local okPlayer,player=pcall(function() return watched.Player end)
		local okCharacter,character=pcall(function() return watched.Character end)
		if not okPlayer then player=nil end
		if not okCharacter then character=nil end
		if typeof(player)=="Instance" and player:IsA("Player") and player~=lp then
			return X.cacheObserver(player,character or player.Character,now)
		end
	end
	local controller=X.spectateModule
	if controller and type(controller.GetPlayer)=="function" then
		local ok,player=pcall(controller.GetPlayer)
		if ok and typeof(player)=="Instance" and player:IsA("Player") and player~=lp then
			return X.cacheObserver(player,player.Character,now)
		end
	end
	local camera=workspace.CurrentCamera
	local subject=camera and camera.CameraSubject
	local character=nil
	if typeof(subject)=="Instance" then
		if subject:IsA("Humanoid") then
			character=subject.Parent
		elseif subject:IsA("BasePart") then
			character=subject:FindFirstAncestorOfClass("Model")
		else
			character=subject:FindFirstAncestorOfClass("Model")
		end
	end
	local player=character and a1:GetPlayerFromCharacter(character)
	if not player and character then
		-- BloxStrike's spectate subject is frequently a Workspace.Debris render
		-- proxy, so Players:GetPlayerFromCharacter intentionally returns nil.
		local candidate=a1:FindFirstChild(character.Name)
		if candidate and candidate:IsA("Player") then player=candidate end
	end
	if player and player~=lp then
		return X.cacheObserver(player,character,now)
	else
		local cached=X.observerCachedPlayer
		local spectating=lp:GetAttribute("IsSpectating")==true or
			lp:GetAttribute("Dead")==true or X.specDead==true
		if spectating and cached and cached~=lp and cached.Parent then
			return X.cacheObserver(cached,X.observerCachedCharacter or
				cached.Character,now)
		else
			return X.cacheObserver(lp,lp.Character,now)
		end
	end
end
function X.ownView()
	return X.observerPlayer()==lp
end
function X.spectatorStreamingActive()
	local observer=X.observerPlayer()
	local side=tostring(lp:GetAttribute("Team") or
		(lp.Team and lp.Team.Name) or ""):lower()
	return observer~=lp or lp:GetAttribute("IsSpectating")==true or
		lp:GetAttribute("Dead")==true or
		side:find("spectat",1,true)~=nil or side:find("observ",1,true)~=nil
end
X.playerRenderCharacters=setmetatable({},{__mode="k"})
function X.renderCharacterScore(model,player,preferred)
	if typeof(model)~="Instance" or not model:IsA("Model") or
		not model:IsDescendantOf(workspace) then return -math.huge end
	local root=model:FindFirstChild("HumanoidRootPart")
	if not root or not root:IsA("BasePart") then return -math.huge end
	local name=string.lower(model.Name)
	if string.sub(name,1,18)=="__preparedragdoll_" or
		string.sub(name,-7)=="_weapon" or model:GetAttribute("Dead")==true or
		model:GetAttribute("Ragdolled")==true or model:GetAttribute("IsRagdoll")==true then
		return -math.huge
	end
	local score=0
	if model==preferred then score=score+8 end
	if model==player.Character then score=score+2 end
	if model.Name==player.Name then score=score+4 end
	if model.Parent and model.Parent.Name=="Debris" then score=score+4 end
	if root.Anchored then score=score-4 else score=score+8 end
	if model:FindFirstChildOfClass("AnimationController") or
		model:FindFirstChild("WeaponModel") then score=score+4 end
	local visible,hidden,scanned=0,0,0
	for _,part in ipairs(model:GetDescendants()) do
		if part:IsA("BasePart") then
			scanned=scanned+1
			if part.Transparency<0.98 and part.LocalTransparencyModifier<0.98 then
				visible=visible+1
			elseif part.LocalTransparencyModifier>=0.98 then
				hidden=hidden+1
			end
			if scanned>=64 then break end
		end
	end
	return score+math.min(visible,24)*1.5-math.min(hidden,24)*0.2
end
function X.refreshRenderCharacters(observer,observedCharacter)
	local map=X.playerRenderCharacters
	table.clear(map)
	if observer==lp then return end
	local candidates={}
	local debris=workspace:FindFirstChild("Debris")
	if debris then
		for _,model in ipairs(debris:GetChildren()) do
			if model:IsA("Model") then
				local player=a1:FindFirstChild(model.Name)
				if player and player:IsA("Player") then
					local old=candidates[player]
					if not old or X.renderCharacterScore(model,player,
						player==observer and observedCharacter or nil)>
						X.renderCharacterScore(old,player,
							player==observer and observedCharacter or nil) then
						candidates[player]=model
					end
				end
			end
		end
	end
	for _,player in ipairs(X.allPlayers) do
		local preferred=(player==observer and observedCharacter) or player.Character
		local candidate=candidates[player]
		if candidate and X.renderCharacterScore(candidate,player,preferred)>
			X.renderCharacterScore(preferred,player,preferred) then
			map[player]=candidate
		elseif preferred then
			map[player]=preferred
		end
	end
end
function X.characterForPlayer(player,preferred)
	local resolved=X.playerRenderCharacters[player]
	if resolved and resolved.Parent and resolved:IsDescendantOf(workspace) then
		return resolved
	end
	return preferred or (player and player.Character)
end
function X.stepSpectatorStreaming()
	if not workspace.StreamingEnabled or not X.spectatorStreamingActive() then
		X.spectatorStreamLast=nil
		X.spectatorStreamForceAt=nil
		return
	end
	local camera=workspace.CurrentCamera
	if not camera or X.spectatorStreamBusy then return end
	local position=camera.CFrame.Position
	local now=os.clock()
	local last=X.spectatorStreamLast
	local moved=not last or (position-last).Magnitude>=48
	local forceDue=now>=(X.spectatorStreamForceAt or 0)
	if not moved and not forceDue then return end
	if now<(X.spectatorStreamNext or 0) then return end
	X.spectatorStreamNext=now+0.75
	X.spectatorStreamForceAt=now+2
	X.spectatorStreamLast=position
	X.spectatorStreamBusy=true
	_spawn(function()
		local ok,err=pcall(lp.RequestStreamAroundAsync,lp,position,1)
		X.spectatorStreamBusy=false
		if not ok and not X.spectatorStreamFailed then
			X.spectatorStreamFailed=true
			X.log("WARN","spectator streaming request failed: "..tostring(err))
		end
	end)
end
function X.castParams()
	table.clear(X.rayIgnore)
	local character=lp.Character
	local camera=workspace.CurrentCamera
	if character then X.rayIgnore[#X.rayIgnore+1]=character end
	local observer,observed=X.observerPlayer()
	observed=X.characterForPlayer(observer,observed)
	if observed and observed~=character then
		X.rayIgnore[#X.rayIgnore+1]=observed
	end
	if camera then X.rayIgnore[#X.rayIgnore+1]=camera end
	X.rayParams.FilterDescendantsInstances=X.rayIgnore
	return X.rayParams
end
function _xchar(player)
	local character=player and player.Character
	if not character then return nil end
	local humanoid=character:FindFirstChildOfClass("Humanoid")
	local root=character:FindFirstChild("HumanoidRootPart")
			if not root or not root:IsA("BasePart") then return nil end
	if not _combat_player(player,character,humanoid,root) then return nil end
	return character,humanoid,root
end
function _xbone(character,mode)
	if mode=="Torso" then
		return character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
			or character:FindFirstChild("HumanoidRootPart")
	elseif mode=="Neck" then
		return character:FindFirstChild("UpperTorso") or character:FindFirstChild("Head")
			or character:FindFirstChild("HumanoidRootPart")
	elseif mode=="Root" then
		return character:FindFirstChild("HumanoidRootPart")
	elseif mode=="Nearest" then
		local camera=workspace.CurrentCamera
		local origin=camera and camera.CFrame.Position or Vector3.zero
		local best,bestDistance=nil,math.huge
		for _,item in ipairs(character:GetChildren()) do
			if item:IsA("BasePart") then
				local distance=(item.Position-origin).Magnitude
				if distance<bestDistance then best,bestDistance=item,distance end
			end
		end
		return best or character:FindFirstChild("HumanoidRootPart")
	end
	return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
end
function _xproject_with(camera,position)
	if not camera then return nil,false,0 end
	if X and X.espProjectionObserver and X.espProjectionObserver~=lp then
		local viewport=camera.ViewportSize
		local relative=camera.CFrame:PointToObjectSpace(position)
		local depth=-relative.Z
		if depth<=0.001 then return Vector2.new(-1,-1),false,depth end
		local fov=math.clamp(tonumber(camera.FieldOfView) or 70,1,179)
		local focal=(viewport.Y*0.5)/math.tan(math.rad(fov*0.5))
		local x=viewport.X*0.5+(relative.X/depth)*focal
		local y=viewport.Y*0.5-(relative.Y/depth)*focal
		local visible=x>=0 and x<=viewport.X and y>=0 and y<=viewport.Y
		return Vector2.new(x,y),visible,depth
	end
	local point,visible=camera:WorldToViewportPoint(position)
	return Vector2.new(point.X,point.Y),(visible and point.Z>0),point.Z
end
function _xproject(position)
	return _xproject_with(cm or workspace.CurrentCamera,position)
end
X.project=_xproject
X.projectWithCamera=_xproject_with
function X.screenConeRadius(camera,halfAngle,margin)
	local viewport=camera.ViewportSize
	local degrees=math.clamp(tonumber(halfAngle) or 30,0.1,89)
	local cameraHalf=math.clamp((tonumber(camera.FieldOfView) or 70)*0.5,0.1,89)
	local radius=math.tan(math.rad(degrees))/math.tan(math.rad(cameraHalf))*(viewport.Y*0.5)
	local edge=math.max(math.min(viewport.X,viewport.Y)*0.5-(tonumber(margin) or 0),6)
	return math.clamp(radius,6,edge)
end
X.linePool={}
function _xline_get(parent,zindex)
	local frame=table.remove(X.linePool)
	if not frame then
		frame=Instance.new("Frame")
		frame.BorderSizePixel=0
		frame.AnchorPoint=Vector2.new(0.5,0.5)
	end
	frame.ZIndex=zindex or 3
	frame.Visible=true
	frame.Parent=parent
	return frame
end
function _xline_put(frame)
	if not frame then return end
	frame.Visible=false
	frame.Parent=nil
	if #X.linePool<X.perf.linePool then table.insert(X.linePool,frame) end
end
function _xline_draw(frame,a,b,thickness,color,transparency)
	local delta=b-a
	frame.Size=UDim2.fromOffset(math.max(delta.Magnitude,1),thickness or 2)
	frame.Position=UDim2.fromOffset((a.X+b.X)*0.5,(a.Y+b.Y)*0.5)
	frame.Rotation=math.deg(math.atan2(delta.Y,delta.X))
	frame.BackgroundColor3=color
	frame.BackgroundTransparency=transparency or 0
end
X.lineGet=_xline_get
X.linePut=_xline_put
X.lineDraw=_xline_draw
X.docks={}
function X.dock(frame,corner)
	X.docks[#X.docks+1]={frame=frame,corner=corner,free=false}
	return frame
end
function X.dragPanel(grip,frame)
	local dragging,last=false,Vector2.zero
	local dragInput=nil
	local function inside(x,y)
		local at=frame.AbsolutePosition
		local size=frame.AbsoluteSize
		return x>=at.X and x<=at.X+size.X and y>=at.Y and y<=at.Y+size.Y
	end
	_connect(a3.InputBegan,function(input,processed)
		if input.UserInputType~=Enum.UserInputType.MouseButton1 and
			input.UserInputType~=Enum.UserInputType.Touch then return end
										if not frame.Visible or not X.menuOpen() then return end
		if not inside(input.Position.X,input.Position.Y) then return end
								local window=X.window
		if window and window.Visible then
			local at=window.AbsolutePosition
			local size=window.AbsoluteSize
			if input.Position.X>=at.X and input.Position.X<=at.X+size.X
				and input.Position.Y>=at.Y and input.Position.Y<=at.Y+size.Y then
				return
			end
		end
		dragging=true
		dragInput=input
		if frame==X.radar then
			X.radarUserMoved=true
			X.radarAutoPlaced=false
			X.radarNativeObject=nil
		end
		X.dockFree(frame)
		local at=frame.AbsolutePosition
		frame.AnchorPoint=Vector2.zero
		frame.Position=UDim2.fromOffset(at.X,at.Y)
		last=Vector2.new(input.Position.X,input.Position.Y)
	end)
	_connect(a3.InputChanged,function(input)
		local mouseMove=input.UserInputType==Enum.UserInputType.MouseMovement
		local touchMove=input.UserInputType==Enum.UserInputType.Touch and
			input==dragInput
		if not dragging or (not mouseMove and not touchMove) then
			return
		end
		local at=Vector2.new(input.Position.X,input.Position.Y)
		local moved=at-last
		last=at
		local nx=frame.Position.X.Offset+moved.X
		local ny=frame.Position.Y.Offset+moved.Y
				local parentSize=(frame.Parent and frame.Parent.AbsoluteSize) or Vector2.new(0,0)
		if parentSize.X>0 and parentSize.Y>0 then
			local keep=18
			nx=math.clamp(nx,-frame.AbsoluteSize.X+keep,parentSize.X-keep)
			ny=math.clamp(ny,0,parentSize.Y-keep)
		end
		frame.Position=UDim2.fromOffset(nx,ny)
	end)
	_connect(a3.InputEnded,function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input==dragInput then
			dragging=false
			dragInput=nil
		end
	end)
		if grip and grip:IsA("GuiObject") then
		grip.MouseEnter:Connect(function()
			if X.menuOpen() then X.hint("drag this panel from anywhere on it") end
		end)
		grip.MouseLeave:Connect(function() X.hint(nil) end)
	end
end
function X.dockFree(frame)
	for _,entry in ipairs(X.docks) do
		if entry.frame==frame then entry.free=true end
	end
end
function X.layoutPanels()
	local now=tick()
	if now<(X.layoutNext or 0) then return end
	X.layoutNext=now+X.backgroundInterval(X.perf.layout)
	local margin=18
	local gap=12
	local top=X.panelTop
	if not top then top={};X.panelTop=top end
	top["top-left"]=margin+26;top["top-right"]=margin+26
	top["bottom-left"]=margin;top["bottom-right"]=margin
	for _,entry in ipairs(X.docks) do
		local frame=entry.frame
		if frame and frame.Parent and frame.Visible and not entry.free then
			local height=frame.AbsoluteSize.Y
			local width=frame.AbsoluteSize.X
			local corner=entry.corner
			local target
			if corner=="top-left" then
				target=UDim2.fromOffset(margin,top[corner])
				top[corner]=top[corner]+height+gap
			elseif corner=="top-right" then
				target=UDim2.new(1,-margin-width,0,top[corner])
				top[corner]=top[corner]+height+gap
			elseif corner=="bottom-left" then
				target=UDim2.new(0,margin,1,-top[corner]-height)
				top[corner]=top[corner]+height+gap
			else
				target=UDim2.new(1,-margin-width,1,-top[corner]-height)
				top[corner]=top[corner]+height+gap
			end
			if target and frame.Position~=target then frame.Position=target end
		end
	end
end
X.layer=X.mk("Frame",g,{Name=_rname(),Size=UDim2.fromScale(1,1),
	BackgroundTransparency=1,ZIndex=2})
X.layoutPreviewHost=X.mk("Frame",g,{Name=_rname(),Size=UDim2.fromScale(1,1),
	BackgroundTransparency=1,ZIndex=20,Visible=false})
X.radar=X.dock(X.mk("Frame",X.layer,{Name=X.rname(),Size=UDim2.fromOffset(230,230),
	Position=UDim2.fromOffset(18,44),BackgroundColor3=cl.bg,
	BackgroundTransparency=0.2,BorderSizePixel=0,Visible=false,ZIndex=3,
	ClipsDescendants=true,Active=true}),"top-left")
X.mk("UIStroke",X.radar,{Color=cl.ln})
X.radarGrip=X.mk("TextButton",X.radar,{Size=UDim2.new(1,0,0,14),
	BackgroundColor3=cl.sh,BackgroundTransparency=0.45,BorderSizePixel=0,
	Text="... drag",Font=Enum.Font.GothamMedium,TextSize=9,
	TextColor3=cl.dm,AutoButtonColor=false,ZIndex=7})
X.dragPanel(X.radarGrip,X.radar)
for _,size in ipairs({UDim2.new(1,-16,0,1),UDim2.new(0,1,1,-16)}) do
	X.mk("Frame",X.radar,{Size=size,Position=UDim2.fromScale(0.5,0.5),
		AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=cl.ln,
		BackgroundTransparency=0.5,BorderSizePixel=0,ZIndex=3})
end
X.radarRing=X.mk("Frame",X.radar,{Size=UDim2.fromScale(0.5,0.5),
	Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
	BackgroundTransparency=1,ZIndex=3})
X.mk("UIStroke",X.radarRing,{Color=cl.ln,Transparency=0.6})
X.noiseRing=X.mk("Frame",X.radar,{Size=UDim2.fromOffset(0,0),
	Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
	BackgroundTransparency=1,BorderSizePixel=0,ZIndex=3,Visible=false})
X.mk("UICorner",X.noiseRing,{CornerRadius=UDim.new(1,0)})
X.noiseRingEdge=X.mk("UIStroke",X.noiseRing,{Color=cl.wn,Transparency=0.35})
X.noiseLabel=X.txt(X.radar,{Size=UDim2.new(1,-8,0,12),
	Position=UDim2.new(0,4,1,-14),TextColor3=cl.wn,TextSize=9,ZIndex=5,
	TextXAlignment=Enum.TextXAlignment.Center,Visible=false})
X.radarCone={}
for index=1,2 do
	X.radarCone[index]=X.mk("Frame",X.radar,{AnchorPoint=Vector2.new(0.5,0.5),
		BackgroundColor3=cl.tx,BackgroundTransparency=0.5,BorderSizePixel=0,
		ZIndex=4,Size=UDim2.fromOffset(60,1)})
end
X.radarSelf=X.mk("Frame",X.radar,{Size=UDim2.fromOffset(5,5),
	Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
	BackgroundColor3=cl.wh,BorderSizePixel=0,ZIndex=6})
X.radarLabel=X.txt(X.radar,{Size=UDim2.new(1,0,0,12),Position=UDim2.new(0,0,1,-13),
	TextColor3=cl.dm,TextSize=9,ZIndex=5,
	TextXAlignment=Enum.TextXAlignment.Center})
function X.guiObjectShown(item)
	local current=item
	while current do
		if current:IsA("GuiObject") and not current.Visible then return false end
		if current:IsA("ScreenGui") and not current.Enabled then return false end
		current=current.Parent
	end
	return true
end
function X.findNativeRadar()
	local playerGui=lp:FindFirstChildOfClass("PlayerGui")
	local camera=workspace.CurrentCamera
	if not playerGui or not camera then return nil end
	local viewport=camera.ViewportSize
	local best,bestScore=nil,-math.huge
	for _,item in ipairs(playerGui:GetDescendants()) do
		if item:IsA("GuiObject") and not item:IsDescendantOf(g) and
			X.guiObjectShown(item) then
			local size=item.AbsoluteSize
			local position=item.AbsolutePosition
			local shortest=math.min(size.X,size.Y)
			local longest=math.max(size.X,size.Y)
			if shortest>=100 and longest<=420 and longest/shortest<=1.45 and
				position.X<viewport.X*0.48 and position.Y<viewport.Y*0.48 then
				local lower=string.lower(item.Name)
				local full=""
				pcall(function() full=string.lower(item:GetFullName()) end)
				local named=string.find(lower,"radar",1,true) or
					string.find(lower,"minimap",1,true) or
					string.find(lower,"mini_map",1,true) or
					string.find(full,"radar",1,true) or
					string.find(full,"minimap",1,true)
				local mapLike=named or item:IsA("ViewportFrame")
				if mapLike then
					local square=1-math.abs(size.X-size.Y)/math.max(longest,1)
					local score=(named and 100 or 0)+(item:IsA("ViewportFrame") and 35 or 0)+
						square*30-position.X/viewport.X*8-position.Y/viewport.Y*5
					if score>bestScore then best,bestScore=item,score end
				end
			end
		end
	end
	return best
end
function X.placeRadarOverNative()
	if X.radarPositionRestored or X.radarUserMoved then return true end
	local now=os.clock()
	if now<(X.radarNativeRetry or 0) then return false end
	X.radarNativeRetry=now+0.75
	local native=X.radarAutoPlaced and X.radarNativeObject or X.findNativeRadar()
	if native and (not native.Parent or not X.guiObjectShown(native)) then
		X.radarAutoPlaced=false
		X.radarNativeObject=nil
		native=X.findNativeRadar()
	end
	if not native then return false end
	local position=native.AbsolutePosition
	local size=native.AbsoluteSize
	local layerPosition=X.layer.AbsolutePosition
	local diameter=math.clamp(math.floor(math.min(size.X,size.Y)+0.5),140,260)
	local nativeCenter=position+size*0.5
	f.rdsize=diameter
	X.radar.AnchorPoint=Vector2.zero
	X.radar.Size=UDim2.fromOffset(diameter,diameter)
	X.radar.Position=UDim2.fromOffset(
		math.floor(nativeCenter.X-layerPosition.X-diameter*0.5+0.5),
		math.floor(nativeCenter.Y-layerPosition.Y-diameter*0.5+0.5))
	X.dockFree(X.radar)
	X.radarNativeObject=native
	X.radarAutoPlaced=true
	return true
end
X.dots={}
X.arrows={}
function X.dot(player)
	local dot=X.dots[player]
	if dot and dot.Parent then return dot end
	dot=X.mk("Frame",X.radar,{Size=UDim2.fromOffset(7,7),
		AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,ZIndex=5})
	X.mk("UIStroke",dot,{Color=Color3.new(0,0,0),Transparency=0.35,Thickness=1})
	X.dots[player]=dot
	return dot
end
function X.arrow(player)
	local mark=X.arrows[player]
	if mark and mark.Parent then return mark end
	mark=X.txt(X.layer,{Size=UDim2.fromOffset(38,38),
		AnchorPoint=Vector2.new(0.5,0.5),TextSize=31,Text="^",ZIndex=6,
		Font=Enum.Font.GothamBold,TextStrokeTransparency=0.18,
		TextXAlignment=Enum.TextXAlignment.Center})
	X.arrows[player]=mark
	return mark
end
function X.hideRadar()
	for _,dot in pairs(X.dots) do dot.Visible=false end
	for _,mark in pairs(X.arrows) do mark.Visible=false end
end
X.noiseFallback={Footstep=48,Jump=40,Landing=60}
function X.audioTable(name)
	X.audioCache=X.audioCache or {}
	X.audioRetryAt=X.audioRetryAt or {}
	if X.audioCache[name]==nil or (X.audioCache[name]==false and
		tick()>=(X.audioRetryAt[name] or 0)) then
		local module=_child(_ns(),"Database","Audio",name)
		local ok,value=M.safeRequire(module)
		X.audioCache[name]=(ok and type(value)=="table") and value or false
		if not X.audioCache[name] then X.audioRetryAt[name]=tick()+2 end
	end
	return X.audioCache[name] or nil
end
function X.rollOff(table_,key,fallback)
	local entry=table_ and table_[key]
	local properties=type(entry)=="table" and entry.Properties or nil
	local reach=type(properties)=="table" and properties.RollOffMaxDistance or nil
	return tonumber(reach) or fallback
end
function X.floorMaterialName(root)
	local params=X.motionCastParams()
	local hit=workspace:Raycast(root.Position,Vector3.new(0,-3.1,0),params)
	return hit and hit.Material.Name or "Concrete"
end
function X.noiseNow(player,humanoid,root)
	local proxyAlive=root and player and X.playerRenderCharacters[player]==root.Parent and
		player:GetAttribute("Dead")~=true and root.Parent:GetAttribute("Dead")~=true
	if not root or (not proxyAlive and not _character_alive(root.Parent,humanoid)) then
		return 0,"silent"
	end
	player=player or lp
	local crouched=player:GetAttribute("IsCrouching")==true
	local half=crouched and 0.5 or 1
	local character=root.Parent
	local velocity=X.velocityOf(character,root)
	local _,state=X.movementState(character)
	local airborne
	if state then
		airborne=state.OnGround~=true
	elseif humanoid then
		airborne=humanoid.FloorMaterial==Enum.Material.Air
	else
		airborne=not X.groundUnder(root)
	end
	if airborne then
				if velocity.Y<=0 then
			local reach=X.rollOff(X.audioTable("Character"),"Fall Damage",
				X.noiseFallback.Landing)
			return reach*half,"landing"
		end
						return X.noiseFallback.Jump*half,"jump"
	end
	if Vector3.new(velocity.X,0,velocity.Z).Magnitude<1 then return 0,"still" end
	local reach=X.rollOff(X.audioTable("FloorSounds"),
		X.floorMaterialName(root),X.noiseFallback.Footstep)
	return reach*half,(crouched and "steps: crouched" or "steps")
end
function X.stepNoiseRing(range,cx)
			if not _xg("rdnoise") then
								X.noiseRing.Visible=false
		X.noiseLabel.Visible=false
		return
	end
	local observer,observedCharacter=X.observerPlayer()
	local character=X.characterForPlayer(observer,observedCharacter)
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	local root=character and character:FindFirstChild("HumanoidRootPart")
	local reach,label=X.noiseNow(observer,humanoid,root)
	if reach<=0 then
		X.noiseRing.Visible=false
		X.noiseLabel.Visible=true
		X.noiseLabel.Text=label
		X.noiseLabel.TextColor3=cl.dm
		return
	end
			local pixels=math.min(reach/range,1)*cx
	X.noiseRing.Size=UDim2.fromOffset(pixels*2,pixels*2)
	X.noiseRing.Visible=true
	X.noiseRingEdge.Color=X.col(f.rdnoisecol)
	X.noiseLabel.Visible=true
	X.noiseLabel.Text=label.."  "..math.floor(reach+0.5).." st"
	X.noiseLabel.TextColor3=X.col(f.rdnoisecol)
end
function X.stepRadar()
	local radarOn=_xg("rdr")
	local arrowsOn=_xg("oi")
	if radarOn then X.placeRadarOverNative() end
	X.radar.Visible=radarOn
	X.radar.BackgroundTransparency=f.rdalpha
	if X.radar.Size.X.Offset~=f.rdsize then
		X.radar.Size=UDim2.fromOffset(f.rdsize,f.rdsize)
	end
	if not radarOn and not arrowsOn then
		X.noiseRing.Visible=false
		X.noiseLabel.Visible=false
		X.hideRadar()
		return
	end
	local camera=workspace.CurrentCamera
	local observer,observedCharacter=X.observerPlayer()
	local observerCharacter=X.characterForPlayer(observer,observedCharacter)
	local root=observerCharacter and observerCharacter:FindFirstChild("HumanoidRootPart")
	if not camera or not root then X.hideRadar();return end
					X.hideRadar()
	if observer~=lp then
		local dot=X.dots[observer]
		local arrow=X.arrows[observer]
		if dot then dot.Visible=false end
		if arrow then arrow.Visible=false end
	end
	local origin=root.Position
	local look=camera.CFrame.LookVector
	local forward=Vector3.new(look.X,0,look.Z)
	if forward.Magnitude<0.001 then forward=Vector3.new(0,0,-1) end
	forward=forward.Unit
	local right=Vector3.new(-forward.Z,0,forward.X)
	local range=math.max(tonumber(f.rdz) or 140,20)
	local box=X.radar.AbsoluteSize
	local cx,cy=box.X*0.5,box.Y*0.5
	X.stepNoiseRing(range,cx)
	local half=math.max(math.min(cx,cy)-9,10)
	if radarOn then
		X.radarLabel.Text=range.." studs"
		for _,line in ipairs(X.radarCone) do line.Visible=f.rdcone end
		local halfFov=math.rad(math.clamp(camera.FieldOfView,20,120)*0.5)
		for index,line in ipairs(X.radarCone) do
			local angle=(index==1 and -halfFov or halfFov)
			local dx,dy=math.sin(angle),-math.cos(angle)
			line.Size=UDim2.fromOffset(half,1)
			line.Position=UDim2.fromOffset(cx+dx*half*0.5,cy+dy*half*0.5)
			line.Rotation=math.deg(math.atan2(dy,dx))
		end
	end
	local viewport=camera.ViewportSize
	local center=Vector2.new(viewport.X*0.5,viewport.Y*0.5)
			local arrowHalfAngle=f.ab and math.clamp(tonumber(f.abf) or 30,1,179) or 30
	local arrowSize=math.clamp(tonumber(f.oisize) or 38,32,72)
	local arrowRadius=X.screenConeRadius(camera,arrowHalfAngle,arrowSize*0.7)
	for _,entry in ipairs(X.plist) do
		do
			local player=entry.player
			local character=entry.character
			local dot=X.dots[player]
			local mark=X.arrows[player]
			if character and entry.root and
				_combat_player(player,character,entry.humanoid,entry.root) then
				local friendly=entry.espFriendly
				local color=X.col(friendly and f.espca or f.espce)
				local position=entry.root.Position
				if radarOn then
					dot=X.dot(player)
					local rel=position-origin
					local px=rel:Dot(right)/range*half
					local py=-rel:Dot(forward)/range*half
					local distance=math.sqrt(px*px+py*py)
					local clipped=distance>half
					if clipped and distance>0 then
						px,py=px*half/distance,py*half/distance
					end
					dot.Position=UDim2.fromOffset(cx+px,cy+py)
					dot.BackgroundColor3=color
					local size=math.max(f.rddot,3)
					dot.Size=clipped and UDim2.fromOffset(size-3,size-3)
						or UDim2.fromOffset(size,size)
															local height=rel.Y
					dot.BackgroundTransparency=(height>6 and 0.3) or
						(height<-6 and 0.5) or 0
					dot.Visible=f.rdally or not friendly
				elseif dot then
					dot.Visible=false
				end
					if arrowsOn and not friendly then
						mark=X.arrow(player)
						local screen,_,depth=X.projectWithCamera(camera,position)
						local targetDelta=position-camera.CFrame.Position
						local targetAngle=targetDelta.Magnitude>0.001 and math.acos(math.clamp(
							targetDelta.Unit:Dot(camera.CFrame.LookVector),-1,1)) or 0
																								if (depth or 0)>0 and targetAngle<=math.rad(arrowHalfAngle) then
							mark.Visible=false
						else
																												local offset=screen and (screen-center) or Vector2.zero
							if (depth or -1)<=0 then offset=-offset end
																																			local magnitude=offset.Magnitude
							if magnitude~=magnitude or magnitude<0.5 or magnitude>10000000 then
								local local3=camera.CFrame:PointToObjectSpace(position)
								local x,y=local3.X,-local3.Y
								if local3.Z>0 then x,y=-x,-y end
								offset=Vector2.new(x,y)
								magnitude=offset.Magnitude
							end
							if magnitude~=magnitude or magnitude<0.001 then
								offset=Vector2.new(0,1)
								magnitude=1
							end
							local direction=offset/magnitude
							local at=center+direction*arrowRadius
							mark.Size=UDim2.fromOffset(arrowSize,arrowSize)
							mark.TextSize=math.floor(arrowSize*0.82)
							mark.Position=UDim2.fromOffset(at.X,at.Y)
							mark.Rotation=math.deg(math.atan2(direction.Y,direction.X))+90
							mark.TextColor3=color
							mark.Visible=true
						end
				elseif mark then
					mark.Visible=false
				end
			else
				if dot then dot.Visible=false end
				if mark then mark.Visible=false end
			end
		end
	end
	for player,dot in pairs(X.dots) do
		if not player.Parent then dot:Destroy();X.dots[player]=nil end
	end
	for player,mark in pairs(X.arrows) do
		if not player.Parent then mark:Destroy();X.arrows[player]=nil end
	end
end
X.rageRing=X.mk("Frame",X.layer,{Name=X.rname(),
	AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Visible=false,
	ZIndex=2})
X.mk("UICorner",X.rageRing,{CornerRadius=UDim.new(1,0)})
X.rageRingEdge=X.mk("UIStroke",X.rageRing,{Color=cl.ag,Transparency=0.4,
	Thickness=1})
X.aimRing=X.mk("Frame",X.layer,{Name=X.rname(),AnchorPoint=Vector2.new(0.5,0.5),
	BackgroundTransparency=1,Visible=false,ZIndex=2})
X.mk("UICorner",X.aimRing,{CornerRadius=UDim.new(1,0)})
X.aimRingEdge=X.mk("UIStroke",X.aimRing,{Color=cl.tx,Transparency=0.45,Thickness=1})
X.spreadRing=X.mk("Frame",X.layer,{Name=X.rname(),
	AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Visible=false,
	ZIndex=2})
X.mk("UICorner",X.spreadRing,{CornerRadius=UDim.new(1,0)})
X.spreadRingEdge=X.mk("UIStroke",X.spreadRing,{Color=cl.dm,Transparency=0.35,
	Thickness=1})
X.ehRing=X.mk("Frame",X.layer,{Name="HitboxReach",
	AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Visible=false,
	ZIndex=5})
X.mk("UICorner",X.ehRing,{CornerRadius=UDim.new(1,0)})
X.ehRingEdge=X.mk("UIStroke",X.ehRing,{Color=Color3.fromRGB(120,200,255),
	Thickness=1,Transparency=0.25})
X.ehLabel=X.txt(X.layer,{Size=UDim2.fromOffset(120,14),
	AnchorPoint=Vector2.new(0.5,0.5),TextSize=10,TextStrokeTransparency=0.45,
	Visible=false,ZIndex=6,TextXAlignment=Enum.TextXAlignment.Center})
X.rageMark=X.mk("Frame",X.layer,{Name=X.rname(),Size=UDim2.fromOffset(14,14),
	AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Visible=false,
	ZIndex=6})
X.mk("UICorner",X.rageMark,{CornerRadius=UDim.new(1,0)})
X.rageMarkEdge=X.mk("UIStroke",X.rageMark,{Color=cl.tx,Thickness=2})
function X.makeMarkerSet(z)
	local set={arms={}}
	for index=1,4 do
		set.arms[index]=X.mk("Frame",X.layer,{AnchorPoint=Vector2.new(0.5,0.5),
			Size=UDim2.fromOffset(9,2),BackgroundColor3=Color3.fromRGB(255,225,80),
			BorderSizePixel=0,ZIndex=z or 7,Visible=false})
	end
	set.ring=X.mk("Frame",X.layer,{AnchorPoint=Vector2.new(0.5,0.5),
		Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,Visible=false,ZIndex=z or 7})
	X.mk("UICorner",set.ring,{CornerRadius=UDim.new(1,0)})
	set.ringStroke=X.mk("UIStroke",set.ring,{Thickness=2,Color=Color3.new(1,1,1)})
	set.dot=X.mk("Frame",X.layer,{AnchorPoint=Vector2.new(0.5,0.5),
		Size=UDim2.fromOffset(4,4),BorderSizePixel=0,Visible=false,ZIndex=z or 7})
	X.mk("UICorner",set.dot,{CornerRadius=UDim.new(1,0)})
	return set
end
X.screenMarker=X.makeMarkerSet(7)
X.worldMarker=X.makeMarkerSet(7)
X.marker=X.screenMarker.arms
X.numbers={}
X.health={}
X.tracers={}
X.tracerPending={}
X.confirmedHits={}
X.impactSeen={}
X.headshotPlayed={}
X.lastShot=0
X.markerUntil=0
X.markerStart=0
X.markerKind="body"
X.markerWorldPosition=nil
X.triggerNext=0
X.triggerHot=false
X.aimTarget=nil
X.fireMode=nil
function X.centerRay(distance)
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	local fireCf=(X.fireCFrame and X.fireCFrame()) or camera.CFrame
	local ray={Origin=fireCf.Position,Direction=fireCf.LookVector}
	local result=workspace:Raycast(ray.Origin,ray.Direction*(distance or 1500),
		X.castParams())
	return result,ray
end
function X.playerFromHit(instance)
	if not instance then return nil end
	local model=instance:FindFirstAncestorOfClass("Model")
	while model do
		local player=a1:GetPlayerFromCharacter(model)
		if player then return player end
		for candidate,resolved in pairs(X.playerRenderCharacters or {}) do
			if resolved==model or instance:IsDescendantOf(resolved) then
				return candidate
			end
		end
		model=model:FindFirstAncestorOfClass("Model")
	end
	return nil
end
function X.visiblePoint(position,character)
	local camera=workspace.CurrentCamera
	if not camera then return false end
	local fireCf=(X.fireCFrame and X.fireCFrame()) or camera.CFrame
	local origin=fireCf.Position
	local result=workspace:Raycast(origin,position-origin,X.castParams())
	if not result then return true end
	return result.Instance:IsDescendantOf(character)
end
function X.visibleTo(part,character)
	return part and X.visiblePoint(part.Position,character) or false
end
X.visibilityPartNames={
	"Head","UpperTorso","Torso","LowerTorso","HumanoidRootPart",
	"LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm",
	"LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg",
}
X.visibilitySampleScales={
	Vector3.zero,Vector3.new(0,0.42,0),Vector3.new(0,-0.42,0),
	Vector3.new(0.42,0,0),Vector3.new(-0.42,0,0),
}
X.visibilityCache=setmetatable({},{__mode="k"})
function X.visiblePartPoint(part,character,detailed)
	if not part or not part:IsA("BasePart") or not part:IsDescendantOf(character) then
		return false,nil
	end
	-- The centre catches ordinary exposure. The extra surface samples matter when
	-- only the crown or one side of a body part peeks around cover.
	local size=part.Size
	local sampleCount=detailed and #X.visibilitySampleScales or 1
	for index=1,sampleCount do
		local scale=X.visibilitySampleScales[index]
		local offset=Vector3.new(size.X*scale.X,size.Y*scale.Y,size.Z*scale.Z)
		local point=part.CFrame:PointToWorldSpace(offset)
		if X.visiblePoint(point,character) then return true,point end
	end
	return false,nil
end
function X.visibleCharacter(character,preferred)
	if not character or not character.Parent then return false,nil,nil end
	local cached=X.visibilityCache[character]
	if cached and cached.frame==X.frame and (not preferred or cached.preferred==preferred) then
		return cached.visible,cached.part,cached.point
	end
	local checked={}
	local function test(part,detailed)
		if not part or checked[part] then return false end
		checked[part]=true
		local visible,point=X.visiblePartPoint(part,character,detailed)
		if visible then return true,part,point end
		return false
	end
	local visible,part,point=test(preferred,true)
	if not visible then
		for _,name in ipairs(X.visibilityPartNames) do
			visible,part,point=test(character:FindFirstChild(name),name=="Head")
			if visible then break end
		end
	end
	X.visibilityCache[character]={frame=X.frame,preferred=preferred,
		visible=visible==true,part=part,point=point}
	return visible==true,part,point
end
X.shotLog={}
function X.fireCooldownBypass()
	-- Identical priority in every preset: ignore rate -> fast fire -> native.
	-- HvH itself must never keep cooldown bypass enabled behind both switches.
	return f.rfloud==true or f.rf==true
end
function X.weaponFireProfile(weapon)
	local properties=type(weapon)=="table" and weapon.Properties or nil
	if type(properties)~="table" then return nil,true end
	local modes=type(properties.FireModes)=="table" and properties.FireModes or nil
	local primary=type(modes)=="table" and modes.Primary or nil
	local rate=nil
	local automatic=nil
	local function absorb(source)
		if type(source)~="table" then return end
		if rate==nil then
			rate=tonumber(source.FireRate or source.RateOfFire or source.RPM or source.RoundsPerMinute)
		end
		if automatic==nil then
			local auto=source.Automatic
			if auto==nil then auto=source.IsAutomatic end
			if auto~=nil then
				automatic=auto==true
			else
				local mode=source.FireMode or source.Mode or source.Name
				if type(mode)=="string" then
					mode=string.lower(mode)
					if string.find(mode,"auto",1,true) then automatic=true end
					if string.find(mode,"semi",1,true) or string.find(mode,"single",1,true) then automatic=false end
				end
			end
		end
	end
	absorb(primary)
	absorb(properties)
	local hz=nil
	if rate and rate>0 then
		if rate<=1.5 then
			hz=1/rate
		elseif rate<=30 then
			hz=rate
		else
			hz=rate/60
		end
	end
	if automatic==nil then automatic=true end
	return hz,automatic
end
function X.fireCeiling(weapon)
	if f.rfloud==true then return 20,false end
	if f.rf~=true then return 120,false end
	local nativeHz,automatic=X.weaponFireProfile(weapon)
	local target=nativeHz and (nativeHz*1.75) or (automatic and 16 or 12)
	local floor=automatic and 12 or 10
	return math.clamp(target,floor,18),not automatic
end
function X.shotAllowed(weapon)
	local now=os.clock()
	local log=X.shotLog
	for index=#log,1,-1 do
		if now-log[index]>1 then table.remove(log,index) end
	end
	local ignoreRate=f.rfloud==true
	local fastFire=not ignoreRate and f.rf==true
	local ceiling,human=X.fireCeiling(weapon)
	if (f.rf or f.rfloud) and f.uilog then
		local said=X.rateSaid
		local name=type(weapon)=="table" and tostring(weapon.Identifier or "?") or "?"
		if said~=name then
			X.rateSaid=name
			X.log("INFO","fire ceiling "..string.format("%.1f",ceiling)..
				"/s"..(human and " (click weapon)" or " (automatic)"))
		end
	end
	if #log>=ceiling then return false end
	if (ignoreRate or fastFire) and #log>0 then
		local gap=1/math.max(ceiling,1)
		local spread=ignoreRate and 0.03 or (human and 0.08 or 0.05)
		local wanted=gap*(1+(math.random()*spread))
		if now-log[#log]<wanted then return false end
	end
	if type(weapon)=="table" and not X.fireCooldownBypass() then
		local due=weapon.NextShotDue
		if due and now<due then return false end
	end
	return true
end
function X.clearCooldown(weapon)
	if not X.fireCooldownBypass() or type(weapon)~="table" then return end
	weapon.NextShotDue=nil
	weapon.IsShooting=false
	if f.hvh then weapon.IsBurstShooting=false end
	if weapon.AlternativeSwitchTick then weapon.AlternativeSwitchTick=0 end
end
function X.liveModules()
	local out={}
	for _,key in ipairs(X.masters) do
		if f[key]==true then out[#out+1]=key end
	end
	return out
end
function X.recentShots(window)
	local now=os.clock()
	local count=0
	for index=#X.shotLog,1,-1 do
		if now-X.shotLog[index]>window then break end
		count=count+1
	end
	return count
end
function X.stepWeaponWatch(character,humanoid)
			if not X.weaponBound and X.weapon==nil then return end
	local alive=_character_alive(character,humanoid)
	if not alive then
		X.hadWeapon=false
		X.lostAt=nil
		return
	end
	if f.knife and X.knifeInCamera and X.knifeInCamera() then
		X.hadWeapon=false
		X.lostAt=nil
		X.lostSaid=false
		return
	end
	local weapon=X.weapon
	local held=type(weapon)=="table" and weapon.IsEquipped==true
		and weapon.IsDestroyed~=true
	if held then
		X.hadWeapon=true
		X.lostAt=nil
		X.lostSaid=false
		return
	end
	if not X.hadWeapon then return end
			local now=tick()
	if not X.lostAt then X.lostAt=now;return end
	if now-X.lostAt<0.75 or X.lostSaid then return end
	X.lostSaid=true
	local modules=X.liveModules()
	X.log("WARN","weapon gone while alive after "..X.recentShots(3)..
		" shots in 3s; live: "..(#modules>0 and table.concat(modules,",")
			or "nothing"))
end
function X.noteShot(identity)
	if identity~=nil and identity==X.lastShotIdentity then return false end
	X.lastShotIdentity=identity
	X.shotLog[#X.shotLog+1]=os.clock()
	X.stat.shots=X.stat.shots+1
						X.lastShot=tick()
	return true
end
X.cursorKey=X.tag..".menu"
function X.menuOpen()
	if __javorUiHeld() then return false end
	if X.cascadeWindow then
		return _mv==true and X.cascadeWindow.Visible~=false and
			X.cascadeWindow.Minimized~=true
	end
	return X.window~=nil and X.window.Visible==true
		and X.windowFolded~=true
end
function X.gameMenuOpen()
	local now=os.clock()
	if now<(X.gameMenuProbeUntil or 0) then return X.gameMenuProbeResult==true end
	X.gameMenuProbeUntil=now+0.08
	-- No buy/shop attribute is accepted here. In BloxStrike these values can
	-- describe purchase-zone availability and remain true after the panel closes,
	-- which used to sink LMB until the player physically left the zone.
	local guiService=game:GetService("GuiService")
	local okRobloxMenu,robloxMenu=pcall(function() return guiService.MenuIsOpen end)
	if okRobloxMenu and robloxMenu==true then
		X.gameMenuProbeResult=true
		return true
	end
	local playerGui=lp:FindFirstChildOfClass("PlayerGui")
	-- Detect the actually visible interactive layer rather than replicated zone
	-- or loadout attributes. This keeps Deathmatch spawn cards and buy menus
	-- distinguishable by what is really consuming input on this client.
	if playerGui then
		local function visibleInTree(item)
			local node=item
			while node and node~=playerGui do
				if node:IsA("ScreenGui") and node.Enabled==false then return false end
				if node:IsA("GuiObject") then
					if node.Visible==false then return false end
					if node:IsA("CanvasGroup") and node.GroupTransparency>=0.98 then
						return false
					end
				end
				node=node.Parent
			end
			if node~=playerGui then return false end
			if item:IsA("GuiObject") then
				local size=item.AbsoluteSize
				if size.X<4 or size.Y<4 then return false end
				local position=item.AbsolutePosition
				local camera=workspace.CurrentCamera
				local viewport=camera and camera.ViewportSize or Vector2.new(1920,1080)
				if position.X+size.X<=0 or position.Y+size.Y<=0 or
					position.X>=viewport.X or position.Y>=viewport.Y then return false end
			end
			return true
		end
		local function interactiveMenuOpen(root)
			if not visibleInTree(root) then return false end
			local camera=workspace.CurrentCamera
			local viewport=camera and camera.ViewportSize or Vector2.new(1920,1080)
			local viewportArea=math.max(viewport.X*viewport.Y,1)
			local controls=0
			local largestArea=0
			local scanned=0
			local function inspect(item)
				if scanned>=320 or not item:IsA("GuiObject") or not visibleInTree(item) then
					return
				end
				scanned=scanned+1
				local size=item.AbsoluteSize
				largestArea=math.max(largestArea,math.max(size.X,0)*math.max(size.Y,0))
				if item:IsA("GuiButton") or item:IsA("TextBox") then
					controls=controls+1
				end
			end
			inspect(root)
			for _,item in ipairs(root:GetDescendants()) do
				inspect(item)
				if controls>=2 and largestArea>=viewportArea*0.035 then break end
				if scanned>=320 then break end
			end
			-- A zone hint can stay mounted and visible, but it is not a menu: it
			-- normally has zero/one control and occupies only a small HUD rectangle.
			return controls>=2 and largestArea>=viewportArea*0.035
		end
		if not X.gameMenuCandidates or now>=(X.gameMenuCandidateRefresh or 0) then
			X.gameMenuCandidateRefresh=now+0.75
			X.gameMenuCandidates={}
			for _,item in ipairs(playerGui:GetDescendants()) do
				local compact=string.lower(item.Name):gsub("[^%w]","")
				-- Releases have used BuyMenu, WeaponShop and nested *Frame names.
				-- The size/control test below rejects small buy-zone HUD hints, so match
				-- the semantic root broadly instead of depending on one UI revision.
				if (compact:find("buy",1,true) or compact:find("shop",1,true)) and
					(item:IsA("ScreenGui") or item:IsA("Frame") or
						item:IsA("CanvasGroup") or item:IsA("ScrollingFrame")) then
					X.gameMenuCandidates[#X.gameMenuCandidates+1]=item
				end
			end
		end
		for _,item in ipairs(X.gameMenuCandidates) do
			if item.Parent and interactiveMenuOpen(item) then
				X.gameMenuProbeResult=true
				return true
			end
		end
	end
	X.gameMenuProbeResult=false
	return false
end
function X.blocked()
	return X.menuOpen() or X.gameMenuOpen() or a3:GetFocusedTextBox()~=nil
end
function X.getCameraController()
	if X.menuCameraController then return X.menuCameraController end
	local module=_child(_ns(),"Controllers","CameraController")
	if not module then return nil end
	local ok,controller=M.safeRequire(module)
	if ok and type(controller)=="table" then
		X.menuCameraController=controller
		return controller
	end
	return nil
end
function X.setCursor(want)
	want=want and true or false
	if want and X.cursorHeld~=true and X.cursorOriginal==nil then
		local original={}
		pcall(function() original.icon=a3.MouseIconEnabled end)
		pcall(function() original.behavior=a3.MouseBehavior end)
		X.cursorOriginal=original
	end
	if X.cursorHeld==want and not (not want and X.cursorOriginal) then
						if want then pcall(function() a3.MouseIconEnabled=true end) end
		return
	end
	X.cursorHeld=want
	local controller=X.getCameraController()
	if controller and type(controller.setForceLockOverride)=="function" then
		pcall(controller.setForceLockOverride,X.cursorKey,want)
	elseif want then
				pcall(function()
			a3.MouseIconEnabled=true
			a3.MouseBehavior=Enum.MouseBehavior.Default
		end)
	end
	if want then pcall(function() a3.MouseIconEnabled=true end) end
	if not want and X.cursorOriginal then
		local original=X.cursorOriginal
		X.cursorOriginal=nil
		pcall(function()
			if original.icon~=nil then a3.MouseIconEnabled=original.icon end
			if original.behavior~=nil then a3.MouseBehavior=original.behavior end
		end)
	end
end
function X.getMenuInputController()
	if X.menuInputController then return X.menuInputController end
	local module=_child(_ns(),"Controllers","InputController")
	if not module or not module:IsA("ModuleScript") then return nil end
	local ok,controller=M.safeRequire(module)
	if ok and type(controller)=="table" then
		X.menuInputController=controller
		return controller
	end
	return nil
end
function X.setNativeInputBlock(want)
	want=want and true or false
	if X.nativeInputHeld==want then return end
	X.nativeInputHeld=want
	if not X.contextService then
		local ok,service=pcall(game.GetService,game,"ContextActionService")
		X.contextService=ok and service or nil
	end
	local cas=X.contextService
	local clickAction=X.tag..".menu_click_sink"
	if want then
		if cas then
			pcall(function()
				cas:BindActionAtPriority(clickAction,function()
					return Enum.ContextActionResult.Sink
				end,false,Enum.ContextActionPriority.High.Value+1000,
					Enum.UserInputType.MouseButton1)
			end)
		end
	else
		if cas then pcall(function() cas:UnbindAction(clickAction) end) end
	end
end
function X.holdGameKeys(want)
	X.keysHeld=false
	X.keysWere=nil
end
function X.holdMovement(want)
	X.moveHeld=false
end
function X.setGameInput(enabled)
	X.gameInput=enabled and true or false
end
function X.setGameplayInputBlock(want)
	want=want and true or false
	local controller=X.getMenuInputController()
	if want then
		if controller and type(controller.disableGroup)=="function" and
			not X.menuGameplayDisabled then
			local ok=pcall(controller.disableGroup,"Gameplay")
			X.menuGameplayDisabled=ok==true
		end
	elseif X.menuGameplayDisabled then
		if controller and type(controller.enableGroup)=="function" then
			pcall(controller.enableGroup,"Gameplay")
		end
		X.menuGameplayDisabled=false
	end
end
function X.sinkWheel(want)
	want=want and true or false
	local changed=X.wheelHeld~=want
	X.wheelHeld=want
	if not changed then return end
	if not X.contextService then
		local ok,service=pcall(game.GetService,game,"ContextActionService")
		X.contextService=ok and service or nil
	end
	local cas=X.contextService
	if not cas then return end
	local action=X.tag..".menu_wheel_sink"
	if want then
		pcall(function()
			cas:BindActionAtPriority(action,function()
				return Enum.ContextActionResult.Sink
			end,false,Enum.ContextActionPriority.High.Value+1001,
				Enum.UserInputType.MouseWheel)
		end)
	else
		pcall(function() cas:UnbindAction(action) end)
	end
end
function X.releaseInterfaceInput()
	local cas=X.contextService
	if not cas then
		local ok,service=pcall(game.GetService,game,"ContextActionService")
		cas=ok and service or nil
		X.contextService=cas
	end
	if cas then
		pcall(function() cas:UnbindAction(X.tag..".menu_click_sink") end)
		pcall(function() cas:UnbindAction(X.tag..".menu_wheel_sink") end)
	end
	X.nativeInputHeld=false
	X.wheelHeld=false
	if X.menuGameplayDisabled then
		local controller=X.getMenuInputController()
		if controller and type(controller.enableGroup)=="function" then
			pcall(controller.enableGroup,"Gameplay")
		end
		X.menuGameplayDisabled=false
	end
	local cameraController=X.getCameraController()
	if cameraController and type(cameraController.setForceLockOverride)=="function" then
		pcall(cameraController.setForceLockOverride,X.cursorKey,false)
	end
	X.cursorHeld=true
	X.setCursor(false)
end
function X.stepCursor()
	local open=X.menuOpen()
	local gameMenu=X.gameMenuOpen()
	X.setCursor(open)
	-- Sink the weapon action for either interface without disabling the native
	-- Gameplay group; buy-menu buttons and their close action remain usable.
	X.setNativeInputBlock(open or gameMenu)
	-- BloxStrike's weapon controller consumes its own Gameplay input group and
	-- can bypass a ContextActionService LMB sink. Disable that group only for the
	-- Javor interface; native buy/shop menus use the same group for close actions.
	X.setGameplayInputBlock(open)
	X.sinkWheel(open or gameMenu)
	if gameMenu then
		X.holdUntil=nil
		X.releaseTrigger(true)
	end
end
function X.pullTrigger()
	if X.blocked() then return false end
	if X.autoDefuseHolding or lp:GetAttribute("IsLocallyDefusingBomb")==true then
		-- Once an automatic defuse owns Use, firing must not cancel it every frame
		-- (HvH silent fire otherwise makes auto-defuse impossible).
		return false
	end
	local localCharacter=lp.Character
	local localHumanoid=localCharacter and localCharacter:FindFirstChildOfClass("Humanoid")
	local localRoot=localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
	-- Local firing readiness is not target validity. In Deathmatch the native
	-- Vulnerable choice can become effective before the replicated invulnerability
	-- attribute is cleared; using _combat_player here created a client-only lock.
	local warming=tick()<(X.roundFireWarmUntil or 0)
	if (not _combat_team(lp) and not warming) or
		(lp:GetAttribute("IsSpectating")==true and not warming) or
		(lp:GetAttribute("Dead")==true and not warming) or
		not _character_alive(localCharacter,localHumanoid,localRoot) then return false end
	if not X.weaponBound then
		local now=tick()
		if now>=(X.weaponRetry or 0) then
			local warming=now<(X.roundFireWarmUntil or 0)
			X.weaponRetry=now+(warming and 0.02 or 0.2)
			if X.installWeapon() then
				X.log("SUCCESS","inventory signal bound; trigger is live.")
			end
		end
	end
	local weapon=X.weapon
	if type(weapon)~="table" or weapon.IsDestroyed==true or weapon.IsEquipped~=true then
		X.refreshWeapon()
		weapon=X.weapon
	end
	if type(weapon)~="table" then
		if not X.firePlaint then
			X.firePlaint=true
			X.log("WARN","no equipped weapon observed - switch a slot once.")
		end
		return false
	end
	local properties=weapon.Properties
	if type(properties)~="table" or properties.Class~="Weapon" then return false end
	if weapon.IsDestroyed==true or weapon.IsEquipped==false then return false end
	if (weapon.Rounds or 1)<=0 then
		if not weapon.IsReloading and type(weapon.reload)=="function" then
			pcall(weapon.reload,weapon)
		end
		return false
	end
	-- Spawn/equip replication can leave IsReloading true for several frames even
	-- though the fresh weapon already has rounds. Clear only in the bounded round
	-- warm-up window; a genuine mid-round reload remains authoritative.
	local staleReload=weapon.IsReloading and
		(weapon.CurrentReloadIdentity==nil) and
		((tonumber(weapon.ReloadStartTick) or 0)<=0)
	if warming and staleReload and (tonumber(weapon.Rounds) or 0)>0 then
		weapon.IsReloading=false
		weapon.CurrentReloadIdentity=nil
	end
	if weapon.IsReloading or weapon.IsAdjustingSuppressor or weapon.IsChargeFiring then
		return false
	end
	X.clearCooldown(weapon)
						if weapon.IsBurstShooting and not X.fireCooldownBypass() then return false end
	if weapon.IsShooting and not X.fireCooldownBypass() then return false end
	if not X.shotAllowed(weapon) then return false end
				local due=weapon.NextShotDue
	if due and os.clock()<due and not X.fireCooldownBypass() then return false end
	local beforeSeq=weapon.ShotSeq
	local beforeRounds=weapon.Rounds
	local ok=pcall(function() weapon:shoot() end)
	local fired=ok and (weapon.ShotSeq~=beforeSeq or
		(type(beforeRounds)=="number" and type(weapon.Rounds)=="number" and
			weapon.Rounds<beforeRounds))
	if fired then
		X.noteShot(tostring(weapon)..":"..tostring(weapon.ShotSeq or beforeSeq or 0))
	end
	return fired
end
function X.releaseTrigger(force)
	local weapon=X.weapon
	if type(weapon)=="table" and weapon.IsFireHeld and (force or not _sh) then
		weapon.IsFireHeld=false
	end
end
function X.resumeNativeHeldFire()
	-- HvH used to force IsFireHeld false every frame. Fast-fire then hid the
	-- damage by calling shoot() itself, but with both rate switches disabled the
	-- game's automatic loop had no held state left to continue from. Re-arm the
	-- exact native state only while the physical button is held; cooldown and
	-- IsShooting remain owned by the weapon.
	if not _sh or X.blocked() or X.fireCooldownBypass() then return false end
	local weapon=X.weapon
	if type(weapon)~="table" or weapon.IsDestroyed==true or
		weapon.IsEquipped~=true then
		X.refreshWeapon()
		weapon=X.weapon
	end
	if type(weapon)~="table" or weapon.IsDestroyed==true or
		weapon.IsEquipped~=true then return false end
	local wasHeld=weapon.IsFireHeld==true
	if not wasHeld then weapon.IsFireHeld=true end
	-- Setting IsFireHeld is enough for an in-flight automatic shot: its native
	-- completion path observes the flag. If no shot owns that path, start one
	-- once at the weapon's own cadence, exactly like the game's Fire action.
	local due=tonumber(weapon.NextShotDue)
	if not wasHeld and weapon.IsShooting~=true and weapon.IsBurstShooting~=true and
		(not due or os.clock()>=due) and type(weapon.shoot)=="function" then
		pcall(weapon.shoot,weapon)
	end
	return true
end
function X.stepTrigger()
	X.triggerHot=false
	if X.blocked() then
		X.holdUntil=nil
		X.releaseTrigger(true)
		return
	end
	if X.holdUntil and tick()>X.holdUntil then
		X.holdUntil=nil
		X.releaseTrigger()
	end
	if not _xg("tb") then return end
	local result,ray=X.centerRay(math.max(f.tbmax,10))
	if not result then return end
	local origin=ray and ray.Origin or Vector3.zero
	if (result.Position-origin).Magnitude>f.tbmax then return end
	local player=X.playerFromHit(result.Instance)
	local observer=X.observerPlayer()
	if not player or player==lp or player==observer or te(lp,player) then return end
	local character=X.characterForPlayer(player,_xchar(player))
	if not character then return end
	if not X.visibleTo(result.Instance,character) then return end
	X.triggerHot=true
	local now=tick()
	if now<X.triggerNext then return end
									local base=math.max((tonumber(f.tbd) or 60)/1000,0.02)
	X.triggerNext=now+base*(0.8+math.random()*0.55)
	X.pullTrigger()
end
function X.aimKeyDown()
	if X.blocked() then return false end
	if X.usesActivationBind("ab") then return f.ab==true end
	local key=f.abk
	if key=="Always" then return true end
	if _mobile then return X.mobileAimHeld==true end
	if key=="LMB" then return _sh end
	if key=="Alt" then return a3:IsKeyDown(Enum.KeyCode.LeftAlt) end
	return a3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
end
function X.refreshPlayers(force)
	local list=X.plist
	local now=tick()
	local observer,observedCharacter=X.observerPlayer()
	if not force and now<X.playerNext and X.playerObserver==observer and
		X.playerObserverCharacter==observedCharacter then return list end
	X.playerObserver=observer
	X.playerObserverCharacter=observedCharacter
	X.refreshRenderCharacters(observer,observedCharacter)
	local interval=f.hvh and 0 or X.perf.playerScan
	X.playerNext=now+X.backgroundInterval(interval)
	X.playerScan=X.playerScan+1
	local stamp=X.playerScan
	table.clear(list)
	local players=X.allPlayers
	for _,player in ipairs(players) do
		if player~=lp and player~=observer then
			local friendly=te(lp,player)
			X.friendlyCache[player]=friendly
			local character=X.characterForPlayer(player,player.Character)
			local humanoid=character and character:FindFirstChildOfClass("Humanoid")
			if not humanoid and character~=player.Character and player.Character then
				humanoid=player.Character:FindFirstChildOfClass("Humanoid")
			end
			local root=character and character:FindFirstChild("HumanoidRootPart")
			if root and _esp_player(player,character,humanoid,root) then
				local entry=X.playerCache[player]
				if not entry then entry={player=player};X.playerCache[player]=entry end
				entry.character=character;entry.humanoid=humanoid;entry.root=root
				entry.friendly=friendly
				-- Spectating changes the camera origin, never LocalPlayer's team.
				-- ESP and radar keep the local allegiance while viewing either side.
				entry.espFriendly=friendly
				entry.invulnerable=_invulnerable(player,character)
				entry.stamp=stamp
				list[#list+1]=entry
			end
		elseif player~=lp then
			X.friendlyCache[player]=te(lp,player)
		end
	end
	for player,entry in pairs(X.playerCache) do
		if not player.Parent or entry.stamp~=stamp then
			X.playerCache[player]=nil
			if not player.Parent then X.friendlyCache[player]=nil end
		end
	end
	return list
end
function X.pickTarget()
			if X.pickStamp==X.frame then return X.pickBest,X.pickAngle end
	X.pickStamp=X.frame
	X.pickBest,X.pickAngle,X.pickPoint=nil,0,nil
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	local origin=camera.CFrame.Position
	local look=camera.CFrame.LookVector
	local limit=math.rad(math.clamp(tonumber(f.abf) or 8,1,179))
	local dead=math.rad(math.clamp(tonumber(f.abdz) or 0,0,20))
	local best,bestScore,bestCharacter,bestAngle,bestPoint=nil,math.huge,nil,0,nil
	for _,entry in ipairs(X.plist) do
		if not entry.friendly and _combat_player(entry.player,entry.character,
			entry.humanoid,entry.root) then
			local character,humanoid,root=entry.character,entry.humanoid,entry.root
			do
				local bone=_xbone(character,f.abb)
				if bone then
					local point=bone.Position
					if f.abpred then
						local travel=(point-origin).Magnitude
						point=point+X.velocityOf(character,
							root or bone)*
							math.clamp(travel/900,0,0.35)
					end
					if f.abr and not X.visiblePoint(point,character) then
						local visible,visiblePart,visiblePoint=
							X.visibleCharacter(character,bone)
						if visible then
							bone=visiblePart
							point=visiblePoint or visiblePart.Position
						else
							bone=nil
						end
					end
					local direction=bone and (point-origin) or Vector3.zero
					local distance=direction.Magnitude
					if distance>0.2 and distance<=f.abmax and
						bone then
						local angle=math.acos(math.clamp(direction.Unit:Dot(look),-1,1))
						if angle<=limit and angle>=dead then
							local score=angle
							if f.abpri=="distance" then score=distance
							elseif f.abpri=="health" then
								score=_health_of(character,humanoid)
							elseif f.abpri=="threat" then
								score=angle*math.max(distance,1)*0.02
							end
							if X.sticky and X.sticky==bone then score=score*0.55 end
							if score<bestScore then
								best,bestScore=bone,score
								bestCharacter,bestAngle=character,angle
								bestPoint=point
							end
						end
					end
				end
			end
		end
	end
	X.pickBest,X.pickAngle,X.pickPoint=best,bestAngle,bestPoint
	return best,bestAngle,bestCharacter
end
function X.aimDelta(target,dt)
	local camera=workspace.CurrentCamera
	if not camera or not target then return nil end
	local cf=camera.CFrame
	local look=cf.LookVector
	local targetPoint=(target==X.pickBest and typeof(X.pickPoint)=="Vector3")
		and X.pickPoint or target.Position
	local toTarget=(targetPoint-cf.Position)
	if toTarget.Magnitude<0.05 then return nil end
	toTarget=toTarget.Unit
			local yawNow=math.atan2(-look.X,-look.Z)
	local yawWant=math.atan2(-toTarget.X,-toTarget.Z)
	local dYaw=(yawWant-yawNow+math.pi)%(math.pi*2)-math.pi
	local dPitch=math.asin(math.clamp(toTarget.Y,-1,1))-
		math.asin(math.clamp(look.Y,-1,1))
	local smooth=math.clamp(tonumber(f.abs) or 0.25,0.02,1)
	local step=math.min(dt,1/30)
	local gain
	if f.absm=="snap" then
		gain=1
	elseif f.absm=="linear" then
		gain=math.clamp(smooth*step*16,0,1)
	elseif f.absm=="ease_in_out" then
		local raw=math.clamp(smooth*step*20,0,1)
		gain=raw*raw*(3-2*raw)
	else
		gain=1-math.exp(-(smooth*24)*step)
	end
	local yawOut,pitchOut=dYaw*gain,dPitch*gain
					local cap=math.rad(math.max(f.abspeed,1))*step
	yawOut=math.clamp(yawOut,-cap,cap)
	pitchOut=math.clamp(pitchOut,-cap,cap)
	if f.abpitchw~=1 then pitchOut=pitchOut*math.clamp(f.abpitchw,0,2) end
	return Vector2.new(yawOut,pitchOut)
end
X.fovKey=X.tag..".fov"
function X.cameraController()
	if X.camCtl==nil or (X.camCtl==false and tick()>=(X.camCtlRetryAt or 0)) then
		local module=_child(_ns(),"Controllers","CameraController")
		local ok,controller=M.safeRequire(module)
		X.camCtl=(ok and type(controller)=="table") and controller or false
		if not X.camCtl then X.camCtlRetryAt=tick()+1 end
	end
	return X.camCtl or nil
end
function X.releaseFovLock()
	if not X.fovLocked then return end
	X.fovLocked=false
	X.fovLockValue=nil
	local controller=X.cameraController()
	if controller and type(controller.setFOVLock)=="function" then
		pcall(controller.setFOVLock,X.fovKey,false)
	end
end
function X.restoreSensitivity()
		X.sensTouched=false
	X.sensOriginal=nil
end
function X.applyFov(camera,wanted,scoped)
	if not camera then return end
	if scoped then
								X.releaseFovLock()
		X.restoreSensitivity()
		_camera_fov_orig[camera]=nil
		return
	end
	if wanted==70 and not X.fovUserSet then
		X.releaseFovLock()
		X.restoreSensitivity()
		if _camera_fov_orig[camera]~=nil then
			local original=_camera_fov_orig[camera]
			_camera_fov_orig[camera]=nil
			pcall(function() camera.FieldOfView=original end)
		end
		return
	end
					X.releaseFovLock()
	local given=camera.FieldOfView
	if given>0 and math.abs(given-wanted)>0.001 then
		_set_camera_fov(camera,wanted)
	end
end
function X.shownSpread()
	if f.ns then return 0 end
	return X.liveSpread()
end
function X.liveSpread()
	local weapon=X.weapon
	if type(weapon)~="table" or type(weapon.getSpread)~="function" then return nil end
	local ok,value=pcall(weapon.getSpread,weapon)
	if ok and type(value)=="number" then return value end
	return nil
end
function X.prepareAim()
	if X.aimController then return true end
	local module=_child(_ns(),"Controllers","AimAssistController")
	if not module then return false end
	local ok,controller=M.safeRequire(module)
	if not ok or type(controller)~="table" then return false end
	if type(controller.GetMagnetismRotation)~="function" then return false end
	if not M.registerModule(module,controller) then return false end
	X.aimController=controller
	local constantsModule=_child(_ns(),"Database","Custom","Constants")
	local okConstants,constants=M.safeRequire(constantsModule)
	if okConstants and type(constants)=="table" and
		type(constants.AIM_ASSIST_CONFIGS)=="table" then
		local config=constants.AIM_ASSIST_CONFIGS.PLAYER
		if type(config)=="table" and type(config.Friction)=="table" then
			X.aimFriction=config.Friction
			if X.aimFrictionOriginal==nil then
				X.aimFrictionOriginal=config.Friction.MaxSensitivity
			end
		end
	end
	return true
end
function X.installAim()
	if X.aimHooked then return true end
	if not X.prepareAim() then return false end
	local controller=X.aimController
					local hooked,_,_,_,restore=_hook_method(controller,"GetMagnetismRotation",
		function(original,...)
			local args=table.pack(...)
			local dt=tonumber(args[1])
			if args[1]==controller then dt=tonumber(args[2]) end
			dt=dt or 1/60
			X.aimBridgeSeen=tick()
			local function native()
				return original(table.unpack(args,1,args.n))
			end
			if not f.ab or not X.aimKeyDown() then
				X.lastKick=nil
				return native()
			end
			local target=X.pickTarget()
			local now=tick()
			if target then
				X.heldTarget=target
				X.heldUntil=now+math.max(f.abdelay,0)/1000
			elseif X.heldTarget and now<(X.heldUntil or 0) and
				X.heldTarget.Parent then
								target=X.heldTarget
			else
				X.heldTarget=nil
			end
			X.aimTarget=target
			if not target then
				X.lastKick=nil
				return native()
			end
			if f.abstick then X.sticky=target end
			local delta=X.aimDelta(target,dt)
			if not delta then return native() end
			if f.abhum>0 then
				local noise=math.rad(f.abhum)*0.01
				delta=delta+Vector2.new((math.random()-0.5)*noise,
					(math.random()-0.5)*noise)
			end
			return delta
		end)
	X.aimHooked=hooked==true
	X.aimRestore=restore
	return X.aimHooked
end
function X.removeAim()
	if X.aimRestore then pcall(X.aimRestore) end
	X.aimRestore=nil
	X.aimHooked=false
	X.aimBridgeSeen=nil
	X.aimTarget=nil
	X.sticky=nil
end
function X.applyAimFallback(target,dt)
	local camera=workspace.CurrentCamera
	if not camera or not target then return false end
	local delta=X.aimDelta(target,dt or 1/60)
	if not delta then return false end
	if f.abhum>0 then
		local noise=math.rad(f.abhum)*0.01
		delta=delta+Vector2.new((math.random()-0.5)*noise,
			(math.random()-0.5)*noise)
	end
	local cf=camera.CFrame
	local rotation=CFrame.Angles(0,delta.X,0)*cf.Rotation*
		CFrame.Angles(delta.Y,0,0)
	camera.CFrame=CFrame.new(cf.Position)*rotation
	return true
end
function X.updateAimFriction()
	if not X.aimFriction then X.prepareAim() end
	local config=X.aimFriction
	local original=X.aimFrictionOriginal
	if type(config)~="table" or type(original)~="number" then return end
	local desired=original
	if f.abfric and X.pickTarget() then desired=original*0.45 end
	if config.MaxSensitivity~=desired then config.MaxSensitivity=desired end
end
X.profileKeys={"abf","abs","absm","abb","abdz","safov","sapoint",
	"tbd"}
X.profiles={}
function X.storeProfile(name)
	if not f.wprof or not name then return end
	local slot=X.profiles[name]
	if not slot then slot={};X.profiles[name]=slot end
	for _,key in ipairs(X.profileKeys) do slot[key]=f[key] end
end
function X.loadProfile(name)
	if not f.wprof or not name then return false end
	local slot=X.profiles[name]
	if not slot then return false end
	for key,value in pairs(slot) do
		if f[key]~=nil and type(f[key])==type(value) then f[key]=value end
	end
	if X.openModule and X.active then X.reopen() end
	return true
end
function X.captureWeapon(weapon)
	if type(weapon)~="table" then return false end
	local properties=weapon.Properties
	if type(properties)~="table" or properties.Class~="Weapon" then return false end
	local previous=X.weapon
	if previous and previous~=weapon then
		_clear_reload_watch(previous)
		_reload_seen[previous]=nil
	end
		if X.profileName and X.profileName~=weapon.Name then
		X.storeProfile(X.profileName)
	end
	X.weapon=weapon
	if X.rememberSkinViewmodel then X.rememberSkinViewmodel(weapon.Viewmodel) end
	M.ammoNext=0
	X.firePlaint=false
	if f.wprof and weapon.Name and weapon.Name~=X.profileName then
		X.profileName=weapon.Name
		if X.loadProfile(weapon.Name) then
			X.log("INFO","profile loaded for "..tostring(weapon.Name))
		else
			X.storeProfile(weapon.Name)
		end
	end
	return true
end
function X.refreshWeapon()
	local controller=X.inventoryController
	if type(controller)~="table" or type(controller.getCurrentInventory)~="function" then
		return false
	end
	local ok,inventory=pcall(controller.getCurrentInventory)
	if not ok or type(inventory)~="table" then return false end
	for _,weapon in pairs(inventory) do
		if type(weapon)=="table" and weapon.IsEquipped==true and weapon.IsDestroyed~=true then
			if X.weapon==weapon then return true end
			if X.captureWeapon(weapon) then return true end
		end
	end
	local current=X.weapon
	if type(current)~="table" or current.IsDestroyed==true or current.IsEquipped~=true then
		X.weapon=nil
	end
	return false
end
function X.installWeapon()
	if X.weaponBound then return true end
	local module=_child(_ns(),"Controllers","InventoryController")
	if not module then return false end
	local ok,controller=M.safeRequire(module)
	if not ok or type(controller)~="table" then return false end
	local signal=controller.OnInventoryItemEquipped
	if type(signal)~="table" or type(signal.Connect)~="function" then return false end
	local connected,connection=pcall(function()
		return signal:Connect(function(_,weapon)
			if X.captureWeapon(weapon) and
				(_sh or tick()<(X.firstShotBufferedUntil or 0)) then
				_defer(function()
					if _on and X.weapon==weapon then X.pullTrigger() end
				end)
			end
		end)
	end)
	if not connected or not connection then return false end
	table.insert(_connections,connection)
	X.weaponConnection=connection
	X.inventoryController=controller
	X.weaponBound=true
	X.refreshWeapon()
	return true
end
function X.roundFirePingSeconds()
	local milliseconds=tonumber(X.statPing)
	if not milliseconds then
		pcall(function()
			milliseconds=game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
	end
	return math.clamp((tonumber(milliseconds) or 0)/1000,0,0.5)
end
function X.armRoundFire(reason)
	local now=tick()
	local ping=X.roundFirePingSeconds()
	-- Ping extends the preparation/retry window. We intentionally do not emit a
	-- shot before the server changes round state: an authoritative server drops it.
	X.roundFireWarmUntil=math.max(X.roundFireWarmUntil or 0,now+1.25+ping)
	X.roundFireProbeAt=0
	X.weaponRetry=0
	X.roundFireReason=reason
	if _sh then
		X.firstShotBufferedUntil=math.max(X.firstShotBufferedUntil or 0,
			X.roundFireWarmUntil,now+0.45+ping)
	end
	_defer(function()
		if not _on then return end
		if not X.weaponBound then pcall(X.installWeapon) end
		if X.weaponBound then pcall(X.refreshWeapon) end
		if type(X.weapon)=="table" then X.clearCooldown(X.weapon) end
		if _sh or tick()<(X.firstShotBufferedUntil or 0) then X.pullTrigger() end
	end)
end
function X.stepRoundFireWarmup()
	local now=tick()
	local state=workspace:GetAttribute("GameState")
	if state~=X.roundFireState then
		local previous=X.roundFireState
		X.roundFireState=state
		-- Every transition out of the buy phase may be the live-round edge. The
		-- initial non-buy state is also warmed because the script can load mid-round.
		if state~="Buy Period" or previous==nil then
			X.armRoundFire("state:"..tostring(state))
		end
	end
	local warming=now<(X.roundFireWarmUntil or 0)
	if not _sh then X.firstShotBufferedUntil=0 end
	local buffered=_sh and now<(X.firstShotBufferedUntil or 0)
	if not warming and not buffered then return end
	if now>=(X.roundFireProbeAt or 0) then
		X.roundFireProbeAt=now+(f.hvh and 0.012 or 0.025)
		if not X.weaponBound then pcall(X.installWeapon) end
		if X.weaponBound then pcall(X.refreshWeapon) end
		if type(X.weapon)=="table" then X.clearCooldown(X.weapon) end
	end
	if (_sh or buffered) and not X.blocked() then
		if X.pullTrigger() then X.firstShotBufferedUntil=0 end
	end
end
function X.resetRespawnWeaponState(character)
	X.releaseTrigger(true)
	if X.weaponConnection then
		pcall(function() X.weaponConnection:Disconnect() end)
		X.weaponConnection=nil
	end
	X.weapon=nil
	X.weaponBound=false
	X.inventoryController=nil
	X.weaponRetry=0
	X.hadWeapon=false
	X.lostAt=nil
	X.lostSaid=false
	X.firePlaint=false
	X.holdUntil=nil
	X.lastShotIdentity=nil
	M.ammoNext=0
	table.clear(X.shotLog)
	X.armRoundFire("character-added")
	-- Inventory is rebuilt asynchronously after CharacterAdded. Bind to the new
	-- controller/signal and keep looking until the first equipped weapon exists.
	_spawn(function()
		local deadline=os.clock()+8
		local delaySeconds=0.02
		while os.clock()<deadline do
			if not _on or lp.Character~=character then return end
			if not X.weaponBound then pcall(X.installWeapon) end
			if X.weaponBound and X.refreshWeapon() then return end
			task.wait(delaySeconds)
			delaySeconds=math.min(delaySeconds+0.01,0.15)
		end
	end)
end
_connect(lp.CharacterRemoving,function()
	X.releaseTrigger(true)
	X.weapon=nil
	X.hadWeapon=false
	X.holdUntil=nil
end)
_connect(lp.CharacterAdded,function(character)
	X.resetRespawnWeaponState(character)
end)
_connect(workspace:GetAttributeChangedSignal("GameState"),function()
	local state=workspace:GetAttribute("GameState")
	if state~="Buy Period" then X.armRoundFire("round-live:"..tostring(state)) end
end)
_connect(lp:GetAttributeChangedSignal("Dead"),function()
	if lp:GetAttribute("Dead")~=true then X.armRoundFire("dead-cleared") end
end)
_connect(lp:GetAttributeChangedSignal("IsSpectating"),function()
	if lp:GetAttribute("IsSpectating")~=true then X.armRoundFire("spectate-cleared") end
end)
function X.stepAim(dt)
	local active=f.ab
	local camera=workspace.CurrentCamera
	if not camera then X.aimRing.Visible=false;return end
			if not active and not f.abfric then
		X.aimRing.Visible=false
		if X.aimHooked then X.removeAim() end
		if type(X.aimFriction)=="table" and type(X.aimFrictionOriginal)=="number"
			and X.aimFriction.MaxSensitivity~=X.aimFrictionOriginal then
			X.aimFriction.MaxSensitivity=X.aimFrictionOriginal
		end
		X.aimTarget=nil
		X.sticky=nil
		return
	end
	local wanted=active and X.aimKeyDown()
	if wanted then X.aimHold=tick()+0.4 end
	if not wanted and X.aimHooked and tick()>(X.aimHold or 0) then
		X.removeAim()
	elseif wanted and not X.aimHooked then
		local now=tick()
		if now>=(X.aimRetry or 0) then
			X.aimRetry=now+1
			if X.installAim() then
				X.log("SUCCESS","aim assist attached to AimAssistController.")
			elseif not X.aimPlaint then
				X.aimPlaint=true
				X.log("ERROR","AimAssistController not reachable; aim assist is off.")
			end
		end
	end
	X.updateAimFriction()
			local rageOwnsRing=f.sadraw2 and X.rageActive and X.rageActive()
	if active and f.abdraw and not X.scopeActive and not rageOwnsRing then
		local viewport=camera.ViewportSize
		X.aimRingEdge.Color=X.col(f.abcol)
		local limit=math.clamp(tonumber(f.abf) or 8,1,179)
								local radius=X.screenConeRadius(camera,limit,0)
		X.aimRing.Size=UDim2.fromOffset(radius*2,radius*2)
		X.aimRing.Position=UDim2.fromOffset(viewport.X*0.5,viewport.Y*0.5)
		X.aimRing.Visible=true
	else
		X.aimRing.Visible=false
	end
	if not active or not X.aimKeyDown() then
		X.aimTarget=nil
		X.sticky=nil
		return
	end
			local target,angle=X.pickTarget()
	X.aimTarget=target
	if target and (not X.aimHooked or
		tick()-(X.aimBridgeSeen or 0)>0.12) then
		X.applyAimFallback(target,dt)
	end
	if target and f.abauto and angle and angle<math.rad(1.5) then
		X.pullTrigger()
	end
end
function X.penetration(origin,target)
	local delta=target-origin
	local distance=delta.Magnitude
	if distance<0.05 then return 0,true,0 end
	local unit=delta.Unit
	local params=X.penParams
	local ignore=X.penIgnore
	table.clear(ignore)
	if lp.Character then ignore[#ignore+1]=lp.Character end
	if workspace.CurrentCamera then ignore[#ignore+1]=workspace.CurrentCamera end
	params.FilterDescendantsInstances=ignore
	local travelled,total,walls=0,0,0
	for _=1,10 do
		if travelled>=distance then break end
		local hit=workspace:Raycast(origin+unit*travelled,unit*(distance-travelled),params)
		if not hit then return total,true,walls end
		local group=X.group(hit.Instance)
		if group=="RayBarrier" or group=="Barriers" then walls=walls+1 end
		local entry=(hit.Position-origin).Magnitude
		local back=X.penBackParams
		X.penBackInclude[1]=hit.Instance
		back.FilterDescendantsInstances=X.penBackInclude
		local far=origin+unit*distance
		local exitHit=workspace:Raycast(far,-unit*(distance-entry),back)
		local exit=exitHit and (exitHit.Position-origin).Magnitude or (entry+0.5)
		total=total+math.max(exit-entry,0)
		walls=walls+1
		travelled=math.max(exit+0.05,entry+0.05)
		table.insert(ignore,hit.Instance)
		params.FilterDescendantsInstances=ignore
	end
	return total,false,walls
end
function X.muzzle(character)
	local camera=workspace.CurrentCamera
			if camera then
		for _,item in ipairs(camera:GetDescendants()) do
			if item:IsA("BasePart") or item:IsA("Attachment") then
				local lower=string.lower(item.Name)
				if string.find(lower,"muzzle",1,true) or
					string.find(lower,"barrel",1,true) then
					return item:IsA("Attachment") and item.WorldPosition or item.Position
				end
			end
		end
	end
	if character then
		local tool=character:FindFirstChildOfClass("Tool")
		if tool then
			local muzzle=tool:FindFirstChild("Muzzle",true) or tool:FindFirstChild("Handle")
			if muzzle and muzzle:IsA("BasePart") then return muzzle.Position end
		end
	end
	if not camera then return nil end
	local cf=camera.CFrame
	return cf.Position+cf.LookVector*1.8+cf.RightVector*0.65-cf.UpVector*0.4
end
function X.shotIdentity(bullet)
	local weapon=type(bullet)=="table" and bullet.Weapon or nil
	if type(weapon)=="table" then
		return tostring(weapon)..":"..tostring(weapon.ShotSeq or 0)
	end
	return tostring(bullet)..":"..tostring(math.floor(os.clock()*1000))
end
function X.captureResolvedShot(bullet,result)
	if type(result)~="table" then return end
	local origin,direction=result.Origin,result.Direction
	if typeof(origin)~="Vector3" or typeof(direction)~="Vector3" or
		direction.Magnitude<0.001 then return end
	local identity=X.shotIdentity(bullet)
	local firstPellet=X.noteShot(identity)
	if firstPellet and f.shotsound and X.playCombatSound then
		X.playCombatSound("shot")
	end
	local start
	if identity==X.tracerIdentity then
		start=X.tracerStart
	else
		X.tracerIdentity=identity
		start=X.muzzle(lp.Character) or origin
		X.tracerStart=start
	end
	local distance=tonumber(result.Distance)
	if not distance or distance<=0 then
		local hits=result.Hits
		local first=type(hits)=="table" and hits[1]
		distance=(type(first)=="table" and typeof(first.Position)=="Vector3")
			and (first.Position-origin).Magnitude or 1500
	end
	local finish=origin+direction.Unit*math.clamp(distance,0.05,4000)
	X.lastShotVisual={origin=origin,start=start,finish=finish,at=tick(),
		identity=identity,first=firstPellet}
	if f.bt then
		local pending=X.tracerPending
		if #pending>=64 then table.remove(pending,1) end
		pending[#pending+1]={a=start,b=finish,born=tick()}
	end
end
function X.effectColor(key)
	return X.col(f.fxunified and f.fxunifiedcol or f[key])
end
function X.stepTracers()
	local enabled=_xg("bt")
	if not enabled then table.clear(X.tracerPending) end
	if enabled and #X.tracerPending>0 then
		for _,entry in ipairs(X.tracerPending) do
			if #X.tracers>=48 then
				local oldest=table.remove(X.tracers,1)
				_xline_put(oldest.frame)
				if oldest.glow then _xline_put(oldest.glow) end
			end
			entry.frame=_xline_get(X.layer,3)
			entry.glow=_xline_get(X.layer,2)
			X.tracers[#X.tracers+1]=entry
		end
		table.clear(X.tracerPending)
	end
	if not enabled and #X.tracers==0 then return end
	local now=tick()
	for index=#X.tracers,1,-1 do
		local entry=X.tracers[index]
		local age=(now-entry.born)/math.max(f.btdur,0.05)
		if age>=1 then
			_xline_put(entry.frame)
			if entry.glow then _xline_put(entry.glow) end
			table.remove(X.tracers,index)
		else
			local a,onA=_xproject(entry.a)
			local b,onB=_xproject(entry.b)
			if a and b and onA and onB then
				entry.frame.Visible=true
				local style=f.btstyle or "Classic"
				local colour=X.effectColor("btcol")
				local pulse=(math.sin(now*(tonumber(f.btpulse) or 6)*math.pi)+1)*0.5
				local width=tonumber(f.btth) or 2
				if style=="Pulse" then width=width*(0.8+pulse*0.55) end
				local glow=entry.glow
				if glow then
					local glowing=style~="Classic"
					glow.Visible=glowing
					if glowing then
						local fade=math.clamp(0.68+age*0.3,0,1)
						if style=="Pulse" then fade=math.clamp(fade-pulse*0.18,0,1) end
						_xline_draw(glow,a,b,width*(tonumber(f.btglow) or 3),colour,fade)
					end
				end
				local core=colour
				if style=="Dual core" then core=Color3.new(1,1,1) end
				_xline_draw(entry.frame,a,b,width,core,age)
			else
				entry.frame.Visible=false
				if entry.glow then entry.glow.Visible=false end
			end
		end
	end
end
function X.number(text,position,color)
	local label=X.txt(X.layer,{Size=UDim2.fromOffset(70,18),
		AnchorPoint=Vector2.new(0.5,0.5),TextSize=14,TextColor3=color,Text=text,
		TextStrokeTransparency=0.3,ZIndex=7,
		TextXAlignment=Enum.TextXAlignment.Center})
	table.insert(X.numbers,{label=label,at=position,born=tick()})
end
X.customModelAssets={
	["Evil Triple T"]={id="116615563871570",height=6.4,yaw=0},
	["Triple T"]={id="137189209569355",height=6.4,yaw=0,
		cameraFade=1.8,maxWidth=4.2,maxDepth=3.2},
	["Skibidi"]={id="14819601003",height=5.8,yaw=0,forceYaw=true},
	["Shrek"]={id="4965946518",height=6.5,yaw=0,forceYaw=true},
	["Patrick"]={id="111307113439135",height=6.2,yaw=180},
	["Homelander"]={id="13130861716",height=5.6,yaw=180,preserveAvatar=true},
	["Gordon"]={id="100884864837095",height=6.3,yaw=0,forceYaw=true},
	["Astronaut"]={id="5365789108",height=5.7,yaw=180,preserveAvatar=true},
	["Chicken"]={id="4376443752",height=4.8,yaw=0,forceYaw=true},
	["Brainrot 67"]={id="112586636995159",height=6.2,yaw=0,forceYaw=true},
	["Banana"]={id="10729673944",height=5.8,yaw=0,forceYaw=true,floor=-1.8},
}
X.customModelNames={"Evil Triple T","Triple T","Skibidi","Shrek","Patrick",
	"Homelander","Gordon","Astronaut","Chicken",
	"Brainrot 67","Banana","Random"}
X.customModelTemplates={}
X.customModelTemplateYaw={}
X.customModelLoading={}
X.customModelFailed={}
X.customModelOverlays={}
X.customModelHidden={}
X.customModelRandomChoices=setmetatable({},{__mode="k"})
function X.customModelChoice(player)
	local name=f.cmodelpick or "Evil Triple T"
	if name~="Random" then return name end
	local count=math.max(#X.customModelNames-1,1)
	local cached=player and X.customModelRandomChoices[player]
	if cached and X.customModelAssets[cached] then return cached end
	local chosen=X.customModelNames[math.random(1,count)]
	if player then X.customModelRandomChoices[player]=chosen end
	return chosen
end
function X.sanitiseCustomModel(root,spec)
	local humanoid=root:FindFirstChildWhichIsA("Humanoid",true)
	if humanoid then
		pcall(function()
			humanoid.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
			humanoid.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff
			humanoid.NameDisplayDistance=0
			humanoid.HealthDisplayDistance=0
			humanoid.BreakJointsOnDeath=false
			humanoid.RequiresNeck=false
			humanoid.AutoRotate=false
			humanoid.PlatformStand=true
		end)
	end
	local all=root:GetDescendants()
	for index=#all,1,-1 do
		local item=all[index]
		local remove=item:IsA("LuaSourceContainer") or item:IsA("RemoteEvent") or
			item:IsA("RemoteFunction") or item:IsA("BindableEvent") or
			item:IsA("BindableFunction") or item:IsA("Tool") or
			item:IsA("HopperBin") or
			item:IsA("AnimationController") or item:IsA("Animator") or
			item:IsA("Animation") or item:IsA("Sound") or
			item:IsA("ParticleEmitter") or item:IsA("Trail") or
			item:IsA("Beam") or item:IsA("Smoke") or item:IsA("Fire") or
			item:IsA("Sparkles") or item:IsA("Highlight") or
			item:IsA("Explosion") or item:IsA("ForceField") or
			item:IsA("ProximityPrompt") or item:IsA("ClickDetector") or
			item:IsA("LayerCollector") or item:IsA("PostEffect") or
			item:IsA("Light") or item:IsA("Atmosphere") or
			item:IsA("Clouds") or item:IsA("BodyMover") or
			item:IsA("Constraint")
		if remove then
			pcall(function() item:Destroy() end)
		elseif item:IsA("BasePart") then
			local lower=string.lower(item.Name)
			local rigRoot=humanoid and lower=="humanoidrootpart"
			local helper=(lower=="humanoidrootpart" and not rigRoot) or lower=="rootpart" or
				lower=="root" or string.find(lower,"hitbox",1,true) or
				string.find(lower,"collision",1,true) or
				string.find(lower,"baseplate",1,true) or
				string.find(lower,"spawn",1,true)
			local flatBase=item.Size.Y<=1 and item.Size.X>=8 and item.Size.Z>=8
			local decalSurface=item:FindFirstChildWhichIsA("Decal") or
				item:FindFirstChildWhichIsA("Texture")
			if (item.Transparency>=0.98 and not decalSurface and not rigRoot) or helper or flatBase then
				pcall(function() item:Destroy() end)
			else
				item.Anchored=true
				item.CanCollide=false
				item.CanTouch=false
				item.CanQuery=false
				item.Massless=true
				item.LocalTransparencyModifier=0
			end
		end
	end
	if humanoid and humanoid.Parent and not (spec and spec.preserveAvatar) then
		pcall(function() humanoid:Destroy() end)
	end
end
function X.fitCustomModelEnvelope(model,box,size,spec)
	if not model or typeof(box)~="CFrame" or typeof(size)~="Vector3" then
		return box,size
	end
	local sx=math.min(1,(tonumber(spec and spec.maxWidth) or size.X)/
		math.max(size.X,0.01))
	local sz=math.min(1,(tonumber(spec and spec.maxDepth) or size.Z)/
		math.max(size.Z,0.01))
	if sx>0.999 and sz>0.999 then return box,size end
					for _,part in ipairs(model:GetDescendants()) do
		if part:IsA("BasePart") then
			local relative=box:ToObjectSpace(part.CFrame)
			local rotation=relative-relative.Position
			local position=relative.Position
			part.Size=Vector3.new(math.max(part.Size.X*sx,0.01),part.Size.Y,
				math.max(part.Size.Z*sz,0.01))
			part.CFrame=box*CFrame.new(position.X*sx,position.Y,position.Z*sz)*rotation
		end
	end
	local ok,newBox,newSize=pcall(function()
		local b,s=model:GetBoundingBox()
		return b,s
	end)
	if ok then return newBox,newSize end
	return box,size
end
function X.requestCustomModel(name)
	if X.customModelTemplates[name] or X.customModelLoading[name] then return end
	local failedAt=X.customModelFailed[name]
	if failedAt and tick()-failedAt<5 then return end
	X.customModelFailed[name]=nil
	local spec=X.customModelAssets[name]
	if not spec then return end
	X.customModelLoading[name]=true
	_spawn(function()
		local ok,objects=pcall(game.GetObjects,game,"rbxassetid://"..spec.id)
		local source=ok and type(objects)=="table" and objects[1] or nil
		if not _on then
			if source then pcall(function() source:Destroy() end) end
			X.customModelLoading[name]=nil
			return
		end
		if not source then
			X.customModelFailed[name]=tick()
			X.customModelLoading[name]=nil
			X.log("ERROR","custom model could not load: "..name)
			return
		end
		local model
		if source:IsA("Model") then
			model=source
		else
			model=Instance.new("Model")
			model.Name=name
			source.Parent=model
		end
										for _,container in ipairs(model:GetDescendants()) do
			if container:IsA("Tool") or container:IsA("HopperBin") then
				for _,child in ipairs(container:GetChildren()) do child.Parent=model end
				pcall(function() container:Destroy() end)
			end
		end
						local facingPart=model:FindFirstChild("HumanoidRootPart",true)
			or model:FindFirstChild("UpperTorso",true)
			or model:FindFirstChild("Torso",true)
		local facing=facingPart and facingPart:IsA("BasePart") and
			facingPart.CFrame.LookVector or nil
		X.sanitiseCustomModel(model,spec)
		local okBox,box,size=pcall(model.GetBoundingBox,model)
		if not okBox or typeof(size)~="Vector3" or size.Y<=0.01 then
			pcall(function() model:Destroy() end)
			X.customModelFailed[name]=tick()
			X.customModelLoading[name]=nil
			X.log("ERROR","custom model has no drawable parts: "..name)
			return
		end
		local targetHeight=math.max(tonumber(spec.height) or 6,1)
						pcall(function()
			model:ScaleTo(model:GetScale()*(targetHeight/size.Y))
		end)
								pcall(function()
			box,size=model:GetBoundingBox()
			local scaledSize=size
									if scaledSize.Y>0.01 and math.abs(scaledSize.Y-targetHeight)>0.05 then
				model:ScaleTo(model:GetScale()*(targetHeight/scaledSize.Y))
				box,size=model:GetBoundingBox()
			end
		end)
		box,size=X.fitCustomModelEnvelope(model,box,size,spec)
		if facing and box then
			local localForward=box:VectorToObjectSpace(facing)
			if Vector3.new(localForward.X,0,localForward.Z).Magnitude>0.01 then
				X.customModelTemplateYaw[name]=math.deg(math.atan2(
					localForward.X,-localForward.Z))
			end
		end
		model.Archivable=true
		model.Name=X.rname()
		X.customModelTemplates[name]=model
		X.customModelLoading[name]=nil
		X.log("SUCCESS","custom model ready: "..name)
		if f.cmodel then _defer(function()
			if _on and f.cmodel then pcall(X.stepCustomModels) end
		end) end
	end)
end
function X.restoreCustomPlayer(player)
	local overlay=X.customModelOverlays[player]
	if overlay and overlay.model then pcall(function() overlay.model:Destroy() end) end
	X.customModelOverlays[player]=nil
	local hidden=X.customModelHidden[player]
	if hidden and hidden.parts then
		if hidden.descendantConnection then
			pcall(function() hidden.descendantConnection:Disconnect() end)
		end
		for part,value in pairs(hidden.parts) do
			if type(value)=="table" and value.connection then
				pcall(function() value.connection:Disconnect() end)
			end
			if part.Parent then
				local baseline=type(value)=="table" and value.localTransparency or value
				pcall(function() part.LocalTransparencyModifier=tonumber(baseline) or 0 end)
			end
		end
	end
	X.customModelHidden[player]=nil
end
function X.dropCustomModels(clearTemplates)
	for player in pairs(X.customModelOverlays) do X.restoreCustomPlayer(player) end
	for player in pairs(X.customModelHidden) do X.restoreCustomPlayer(player) end
	if clearTemplates then
		for name,model in pairs(X.customModelTemplates) do
			pcall(function() model:Destroy() end)
			X.customModelTemplates[name]=nil
			X.customModelTemplateYaw[name]=nil
		end
	end
end
function X.hideCharacterForCustomModel(player,character)
	local record=X.customModelHidden[player]
	if record and record.character~=character then
		X.restoreCustomPlayer(player)
		record=nil
	end
	if not record then
		record={character=character,parts=setmetatable({},{__mode="k"})}
		X.customModelHidden[player]=record
		local function hide(item)
			if not item:IsA("BasePart") then return end
			local overlay=X.customModelOverlays[player]
			if overlay and overlay.model and item:IsDescendantOf(overlay.model) then
				return
			end
			local state=record.parts[item]
			if state==nil then
				-- Preserve the exact client-side state for every character part.
				-- Continue observing it while hidden: death/respawn/team fades may change
				-- the game-owned baseline and must survive replacement teardown.
				state={
					localTransparency=item.LocalTransparencyModifier,
				}
				record.parts[item]=state
				state.connection=item:GetPropertyChangedSignal(
					"LocalTransparencyModifier"):Connect(function()
					if state.writing or X.customModelHidden[player]~=record or
						not item.Parent then return end
					state.localTransparency=item.LocalTransparencyModifier
					state.writing=true
					item.LocalTransparencyModifier=1
					state.writing=false
				end)
			end
			if item.LocalTransparencyModifier~=1 then
				state.writing=true
				item.LocalTransparencyModifier=1
				state.writing=false
			end
		end
		for _,item in ipairs(character:GetDescendants()) do hide(item) end
		record.descendantConnection=character.DescendantAdded:Connect(function(item)
			if X.customModelHidden[player]==record then hide(item) end
		end)
		return
	end
	for item,state in pairs(record.parts) do
		if item.Parent then
			if item.LocalTransparencyModifier~=1 then
				state.writing=true
				item.LocalTransparencyModifier=1
				state.writing=false
			end
		else
			if state.connection then pcall(function() state.connection:Disconnect() end) end
			record.parts[item]=nil
		end
	end
end
function X.updateCustomModelCameraFade(player,entry,cameraPosition)
	if not entry or not entry.size or not entry.boxTarget then return end
	local fade=0
	if player==lp and typeof(cameraPosition)=="Vector3" then
		local point=entry.boxTarget:PointToObjectSpace(cameraPosition)
		local half=entry.size*0.5
		local dx=math.max(math.abs(point.X)-half.X,0)
		local dy=math.max(math.abs(point.Y)-half.Y,0)
		local dz=math.max(math.abs(point.Z)-half.Z,0)
		local distance=math.sqrt(dx*dx+dy*dy+dz*dz)
		local spec=X.customModelAssets[entry.name]
		local radius=math.max(tonumber(spec and spec.cameraFade) or 1.35,0.1)
		fade=math.clamp(1-distance/radius,0,1)
	end
	local fadeChanged=math.abs(fade-(entry.cameraFade or 0))>0.005
	if fadeChanged then
		entry.cameraFade=fade
	end
	for _,part in ipairs(entry.visualParts or {}) do
		if part.Parent then
			if fadeChanged then
				local base=entry.visualTransparency and
					entry.visualTransparency[part] or 0
				part.Transparency=base+(1-base)*fade
			end
															if math.abs(part.LocalTransparencyModifier-fade)>0.005 then
				part.LocalTransparencyModifier=fade
			end
		end
	end
end
function X.refreshCustomModelSelection()
	X.customModelRevision=(X.customModelRevision or 0)+1
	table.clear(X.customModelRandomChoices)
	X.dropCustomModels(false)
	if not f.cmodel then return end
	local name=f.cmodelpick
	if name=="Random" then
		for _,candidate in ipairs(X.customModelNames) do
			if candidate~="Random" then X.requestCustomModel(candidate) end
		end
	else
		X.requestCustomModel(name)
	end
	pcall(X.stepCustomModels)
end
function X.customModelFor(player,character,root,name)
	if not character or not character.Parent or not root or
		not root.Parent or not root:IsDescendantOf(character) then
		return nil
	end
	local template=X.customModelTemplates[name]
	if not template then X.requestCustomModel(name);return nil end
	local entry=X.customModelOverlays[player]
	if not entry or entry.character~=character or entry.name~=name or
		entry.followRoot~=root or
		entry.revision~=(X.customModelRevision or 0) or
		not entry.model or not entry.model.Parent then
		X.restoreCustomPlayer(player)
		local model=X.own(template:Clone())
		model.Name=X.rname()
		local visualParts={}
		local visualTransparency=setmetatable({},{__mode="k"})
		for _,item in ipairs(model:GetDescendants()) do
			if item:IsA("BasePart") then
				item.Anchored=true
				item.CanCollide=false
				item.CanTouch=false
				item.CanQuery=false
				item.Massless=true
				_custom_overlay_parts[item]=true
				visualParts[#visualParts+1]=item
				visualTransparency[item]=item.Transparency
			end
		end
		local box,pivot,size
		local ok=pcall(function()
			box,size=model:GetBoundingBox()
			pivot=model:GetPivot()
		end)
		if not ok then model:Destroy();return nil end
										model.Parent=(player==lp and character) or workspace
		entry={model=model,character=character,name=name,size=size,
			revision=X.customModelRevision or 0,
			visualParts=visualParts,visualTransparency=visualTransparency,cameraFade=0,
			boxToPivot=box:ToObjectSpace(pivot),followRoot=root,readyFrames=0}
		X.customModelOverlays[player]=entry
	end
	local spec=X.customModelAssets[name]
	local height=entry.size and entry.size.Y or 6
	local yawValue=(spec and spec.forceYaw) and spec.yaw or
		X.customModelTemplateYaw[name] or (spec and spec.yaw) or 0
	local yaw=math.rad(yawValue)
	local pitch=math.rad(spec and spec.pitch or 0)
	local roll=math.rad(spec and spec.roll or 0)
	local offset=(spec and spec.offset) or Vector3.zero
	local floorOffset=tonumber(spec and spec.floor) or -2.8
	local boxTarget=root.CFrame*CFrame.new(offset.X,
		height*0.5+floorOffset+offset.Y,offset.Z)*
		CFrame.Angles(pitch,yaw,roll)
	local moved=pcall(entry.model.PivotTo,entry.model,boxTarget*entry.boxToPivot)
	if not moved then
		entry.readyFrames=0
		return nil
	end
	entry.boxTarget=boxTarget
	entry.anchorPosition=boxTarget.Position
	entry.readyFrames=math.min((entry.readyFrames or 0)+1,3)
				local camera=workspace.CurrentCamera
	if camera then X.updateCustomModelCameraFade(player,entry,camera.CFrame.Position) end
	if entry.readyFrames<2 then return nil end
	return entry
end
function X.stepCustomModels()
	local observer=X.observerPlayer()
	local side=tostring(lp:GetAttribute("Team") or
		(lp.Team and lp.Team.Name) or ""):lower()
	local spectatorTeam=side:find("spectat",1,true)~=nil or
		side:find("observ",1,true)~=nil
	local spectating=observer~=lp or lp:GetAttribute("IsSpectating")==true or
		lp:GetAttribute("Dead")==true or spectatorTeam
	if spectating then
		-- SpectateController owns which replicated character is displayed. Keeping
		-- anchored replacements alive here hides those live models and makes stale
		-- Player.Character spawn shells appear frozen. Relinquish visual ownership
		-- completely until the local player returns to their own character.
		if next(X.customModelOverlays) or next(X.customModelHidden) then
			X.dropCustomModels(false)
		end
		return
	end
	if not f.cmodel then
		if next(X.customModelOverlays) or next(X.customModelHidden) then
			X.dropCustomModels(false)
		end
		return
	end
	X.customWanted=X.customWanted or {}
	local wanted=X.customWanted
	table.clear(wanted)
	local target=f.cmodeltarget or "Self"
	local selfThirdPerson=f.tp and not X.freecamOn and
		(not X.scopeActive or f.tpscope or f.tpnoscope)
	if (target=="Self" or target=="Everyone") and selfThirdPerson then
		local character=lp.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if character and root then
			X.customSelfScan=X.customSelfScan or {player=lp}
			X.customSelfScan.character=character
			X.customSelfScan.root=root
			wanted[lp]=X.customSelfScan
		end
	end
	if target=="Enemies" or target=="Everyone" then
		for _,entry in ipairs(X.plist) do
			if target=="Everyone" or not entry.friendly then
				wanted[entry.player]=entry
			end
		end
	end
	for player in pairs(X.customModelOverlays) do
		if not wanted[player] then X.restoreCustomPlayer(player) end
	end
	for player in pairs(X.customModelHidden) do
		if not wanted[player] then X.restoreCustomPlayer(player) end
	end
	for player,data in pairs(wanted) do
		local character=data.character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if not root or not root:IsA("BasePart") then
			X.restoreCustomPlayer(player)
			continue
		end
		data.root=root
		local name=X.customModelChoice(player)
		if X.customModelFor(player,character,root,name) then
			X.hideCharacterForCustomModel(player,character)
		end
	end
end
X.combatSoundPresets={
	shot={
		Skeet={asset="rbxassetid://5633695679",fallback="rbxasset://sounds/clickfast.wav",pitch=1,gain=0.68},
		Neverlose={asset="rbxassetid://6534948092",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1,gain=0.64},
		Fatality={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=1,gain=0.62},
		Rust={asset="rbxassetid://1255040462",fallback="rbxasset://sounds/clickfast.wav",pitch=1.08,gain=0.6},
		COD={asset="rbxassetid://160432334",fallback="rbxasset://sounds/button.wav",pitch=1.04,gain=0.58},
		Gamesense={asset="rbxassetid://5633695679",fallback="rbxasset://sounds/clickfast.wav",pitch=1.18,gain=0.62},
		Primordial={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.84,gain=0.68},
		Metallic={asset="rbxassetid://6534948092",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1.28,gain=0.58},
		Arcade={asset="rbxassetid://160432334",fallback="rbxasset://sounds/button.wav",pitch=1.3,gain=0.55},
		Bass={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.7,gain=0.76},
	},
	kill={
		Bell={asset="rbxassetid://97724019712141",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1,gain=0.82},
		Neverlose={asset="rbxassetid://6607204501",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1,gain=0.78},
		Fatality={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.96,gain=0.78},
		Skeet={asset="rbxassetid://5447626464",fallback="rbxasset://sounds/clickfast.wav",pitch=1,gain=0.8},
		COD={asset="rbxassetid://160432334",fallback="rbxasset://sounds/button.wav",pitch=0.96,gain=0.72},
		Gamesense={asset="rbxassetid://5447626464",fallback="rbxasset://sounds/clickfast.wav",pitch=1.16,gain=0.76},
		Primordial={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.78,gain=0.86},
		Metallic={asset="rbxassetid://6607204501",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1.25,gain=0.74},
		Arcade={asset="rbxassetid://160432334",fallback="rbxasset://sounds/button.wav",pitch=1.34,gain=0.68},
		Bass={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.65,gain=0.9},
	},
	headshot={
		Glass={asset="rbxassetid://6534948092",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1.16,gain=0.72},
		Neverlose={asset="rbxassetid://6607204501",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1.12,gain=0.7},
		Fatality={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=1.1,gain=0.7},
		Skeet={asset="rbxassetid://5447626464",fallback="rbxasset://sounds/clickfast.wav",pitch=1.14,gain=0.72},
		Bell={asset="rbxassetid://97724019712141",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1.12,gain=0.68},
		Gamesense={asset="rbxassetid://5447626464",fallback="rbxasset://sounds/clickfast.wav",pitch=1.3,gain=0.68},
		Primordial={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.9,gain=0.78},
		Metallic={asset="rbxassetid://6534948092",fallback="rbxasset://sounds/electronicpingshort.wav",pitch=1.42,gain=0.64},
		Arcade={asset="rbxassetid://160432334",fallback="rbxasset://sounds/button.wav",pitch=1.45,gain=0.62},
		Bass={asset="rbxassetid://6534947869",fallback="rbxasset://sounds/button.wav",pitch=0.74,gain=0.84},
	},
}
X.shotSoundNames={"Skeet","Neverlose","Fatality","Rust","COD","Gamesense","Primordial","Metallic","Arcade","Bass"}
X.killSoundNames={"Bell","Neverlose","Fatality","Skeet","COD","Gamesense","Primordial","Metallic","Arcade","Bass"}
X.headshotSoundNames={"Glass","Neverlose","Fatality","Skeet","Bell","Gamesense","Primordial","Metallic","Arcade","Bass"}
X.combatSoundPools={shot={},kill={},headshot={}}
X.combatSoundCursor={shot=0,kill=0,headshot=0}
X.combatSoundSelected={}
X.combatWarmers={}
function X.combatSoundPreset(kind)
	local bank=X.combatSoundPresets[kind]
	if not bank then return nil end
	local selected=(kind=="shot" and f.shotpick) or
		(kind=="headshot" and f.headpick) or f.killpick
	local fallback=(kind=="shot" and "Skeet") or
		(kind=="headshot" and "Glass") or "Bell"
	return bank[selected] or bank[fallback]
end
function X.dropCombatAudio(kind)
	local function clear(pool)
		for index=#pool,1,-1 do
			pcall(function() pool[index]:Stop();pool[index]:Destroy() end)
			pool[index]=nil
		end
	end
	if kind then
		clear(X.combatSoundPools[kind] or {})
		X.combatSoundCursor[kind]=0
		X.combatSoundSelected[kind]=nil
	else
		clear(X.combatSoundPools.shot)
		clear(X.combatSoundPools.kill)
		clear(X.combatSoundPools.headshot)
		clear(X.combatWarmers)
		X.combatSoundCursor.shot=0
		X.combatSoundCursor.kill=0
		X.combatSoundCursor.headshot=0
		X.combatSoundSelected.shot=nil
		X.combatSoundSelected.kill=nil
		X.combatSoundSelected.headshot=nil
	end
end
function X.tuneCombatVoice(sound,kind)
			local equalizer=Instance.new("EqualizerSoundEffect")
	equalizer.Name=X.rname()
	equalizer.LowGain=kind=="shot" and -8 or -5
	equalizer.MidGain=kind=="shot" and -2 or -1
	equalizer.HighGain=kind=="shot" and -4 or -2.5
	equalizer.Parent=sound
	local compressor=Instance.new("CompressorSoundEffect")
	compressor.Name=X.rname()
	compressor.Threshold=-18
	compressor.Ratio=2.25
	compressor.Attack=0.008
	compressor.Release=0.09
	compressor.GainMakeup=0
	compressor.Parent=sound
end
function X.prepareCombatAudio(kind,force)
	local preset=X.combatSoundPreset(kind)
	local pool=X.combatSoundPools[kind]
	if not preset or not pool then return false end
	local wanted=(kind=="shot" and 6) or (kind=="headshot" and 4) or 3
	local signature=preset.asset.."|"..tostring(preset.pitch).."|"..tostring(preset.gain)
	if not force and #pool==wanted and pool[1] and
		X.combatSoundSelected[kind]==signature then return true end
	X.dropCombatAudio(kind)
	X.combatSoundSelected[kind]=signature
	for index=1,wanted do
		local sound=X.own(Instance.new("Sound"))
		sound.Name=X.rname()
		sound.SoundId=preset.asset
		sound.Volume=0
		sound.PlaybackSpeed=preset.pitch
		sound.PlayOnRemove=false
		sound.Looped=false
		sound.Parent=game:GetService("SoundService")
		pcall(X.tuneCombatVoice,sound,kind)
		pool[index]=sound
	end
			local requestedAsset=preset.asset
	_spawn(function()
		local loaded=pcall(function()
			game:GetService("ContentProvider"):PreloadAsync(pool)
		end)
		local first=pool[1]
		if not _on or not first or not first.Parent or
			first.SoundId~=requestedAsset or (loaded and first.IsLoaded) then return end
		for _,sound in ipairs(pool) do sound.SoundId=preset.fallback end
		pcall(function() game:GetService("ContentProvider"):PreloadAsync(pool) end)
	end)
	return true
end
function X.currentEquippedItem()
	local controller=X.inventoryController
	if type(controller)~="table" then
		X.installWeapon()
		controller=X.inventoryController
	end
	if type(controller)~="table" then return nil end
	if type(controller.getCurrentEquipped)=="function" then
		local ok,item=pcall(controller.getCurrentEquipped)
		if ok and type(item)=="table" and item.IsDestroyed~=true then return item end
	end
	return nil
end
function X.currentGrenade()
	local item=X.currentEquippedItem()
	if type(item)=="table" and type(item.Properties)=="table" and
		item.Properties.Class=="Grenade" and item.ThrowFinished~=true then return item end
	local controller=X.inventoryController
	if type(controller)~="table" then return nil end
	if type(controller.getCurrentInventory)=="function" then
		local ok,inventory=pcall(controller.getCurrentInventory)
		if ok and type(inventory)=="table" then
			for _,item in pairs(inventory) do
				if type(item)=="table" and item.IsEquipped==true and
					type(item.Properties)=="table" and
					item.Properties.Class=="Grenade" and item.IsDestroyed~=true and
					item.ThrowFinished~=true then
					return item
				end
			end
		end
	end
	return nil
end
function X.findClassModule(name,methods)
	local root=_ns()
	if not root then return nil,nil end
	for _,module in ipairs(root:GetDescendants()) do
		if module:IsA("ModuleScript") and module.Name==name then
			local ok,value=M.safeRequire(module)
			if ok and type(value)=="table" then
				local good=true
				for _,method in ipairs(methods) do
					if type(value[method])~="function" then good=false;break end
				end
				if good then return module,value end
			end
		end
	end
	return nil,nil
end
function X.noScopeSniperWanted(weapon)
	local enabled=(f.tp and f.tpnoscope) or ((not f.tp) and f.fpnoscope)
	if not _on or not enabled or
		(type(X.ownView)=="function" and not X.ownView()) then return false end
	weapon=type(weapon)=="table" and weapon or X.currentEquippedItem() or X.weapon
	local name=type(weapon)=="table" and weapon.Name or X.equippedName()
	return name=="AWP" or name=="SSG 08" or name=="SSG-007"
end
function X.clearNoScopeHookState()
	X.noScopeHookRequest=false
	X.noScopeHookActive=false
	X.noScopeHookWeapon=nil
	X.fpNoScopeActive=false
	X.tpNoScopeActive=false
	if X.showScopeCross then X.showScopeCross(false) end
	if X.showScope then X.showScope(true) end
end
function X.installNoScopeBackend()
	if M.scopeHooked then return true end
	if tick()<(M.scopeHookRetry or 0) then return false end
	M.scopeHookRetry=tick()+1
	X.installWeapon()
	local _,weaponClass=X.findClassModule("Weapon",{"scope","unscope","shoot"})
	local _,scopeUi=X.findClassModule("SniperScope",{"toggle","Initialize","updateScope"})
	local cameraModule=_child(_ns(),"Controllers","CameraController")
	local okCamera,cameraController=M.safeRequire(cameraModule)
	if not weaponClass or not scopeUi or not okCamera or
		type(cameraController)~="table" or
		type(cameraController.updateCameraFOV)~="function" then return false end
	local scopeHooked,_,_,_,scopeRestore=_hook_method(weaponClass,"scope",
		function(original,self,...)
			local wanted=X.noScopeSniperWanted(self)
			if wanted then
				X.noScopeHookRequest=true
				X.noScopeHookActive=true
				X.noScopeHookWeapon=self
				if X.showScopeCross then X.showScopeCross(true,true) end
			end
			local result=table.pack(pcall(original,self,...))
			X.noScopeHookRequest=false
			if not result[1] then error(result[2],0) end
			if wanted and self.IsAiming~=true then X.clearNoScopeHookState() end
			return table.unpack(result,2,result.n)
		end)
	local unscopeHooked,_,_,_,unscopeRestore=_hook_method(weaponClass,"unscope",
		function(original,self,...)
			local result=table.pack(pcall(original,self,...))
			if X.noScopeHookWeapon==self then X.clearNoScopeHookState() end
			if not result[1] then error(result[2],0) end
			return table.unpack(result,2,result.n)
		end)
	local uiHooked,_,_,_,uiRestore=_hook_method(scopeUi,"toggle",
		function(original,want,...)
			if want and X.noScopeSniperWanted(X.noScopeHookWeapon) then
				X.noScopeHookActive=true
				if X.showScopeCross then X.showScopeCross(true,true) end
				return original(false,...)
			end
			return original(want,...)
		end)
	local cameraHooked,_,_,_,cameraRestore=_hook_method(cameraController,
		"updateCameraFOV",function(original,value,...)
			if (X.noScopeHookRequest or X.noScopeHookActive) and
				X.noScopeSniperWanted(X.noScopeHookWeapon) and
				type(value)=="number" and value<60 then
				value=math.clamp(tonumber(f.cf) or 70,50,120)
			end
			return original(value,...)
		end)
	if not (scopeHooked and unscopeHooked and uiHooked and cameraHooked) then
						for _,restore in pairs({cameraRestore,uiRestore,unscopeRestore,scopeRestore}) do
			if type(restore)=="function" then pcall(restore) end
		end
		return false
	end
	for _,restore in pairs({scopeRestore,unscopeRestore,uiRestore,cameraRestore}) do
		if restore then M.hookRestores[#M.hookRestores+1]=restore end
	end
	M.scopeWeaponClass=weaponClass
	M.scopeUiClass=scopeUi
	M.scopeCameraController=cameraController
	M.scopeHooked=true
				if X.showScopeCross then
		X.showScopeCross(true,true)
		X.showScopeCross(false)
	end
	return true
end
function X.queueGrenadeThrow(grenade)
	if type(grenade)~="table" or grenade.IsDestroyed==true or
		grenade.ThrowFinished==true then return false end
	if X.grenadeRapidPending and X.grenadeRapidPending~=grenade then return false end
	if X.grenadeRapidPending==grenade then return true end
	X.grenadeRapidPending=grenade
	X.grenadeRapidStarted=tick()
	_delay(math.clamp(tonumber(f.grprime) or 0.08,0.03,0.3),function()
		if _on and f.grrapid and X.grenadeRapidPending==grenade and
			grenade.IsDestroyed~=true and grenade.ThrowStarted==true and
			grenade.ThrowFinished~=true then
			grenade.LastThrowTime=0
			pcall(grenade.Throw,grenade,"Far")
		end
	end)
	return true
end
function X.installGrenadeBackend()
	if M.grenadeHooked then return true end
	if tick()<(M.grenadeRetry or 0) then return false end
	M.grenadeRetry=tick()+1
	X.installWeapon()
	local module,class=X.findClassModule("Grenade",{"StartThrow","Throw","destroy"})
	if not module or not class then return false end
	for _,method in ipairs({"StartThrow","Throw"}) do
		local methodName=method
		local hooked,_,_,_,restore=_hook_method(class,methodName,
			function(original,self,...)
				local rapid=_on and f.grrapid and type(self)=="table"
				if rapid then
					self.LastThrowTime=0
					if methodName=="StartThrow" then self.EquipTime=0 end
				end
				local result=table.pack(pcall(original,self,...))
				if not result[1] then error(result[2],0) end
																				if rapid and methodName=="StartThrow" and self.ThrowStarted==true and
					self.ThrowFinished~=true then X.queueGrenadeThrow(self) end
				return table.unpack(result,2,result.n)
			end)
		if not hooked then return false end
		if restore then M.hookRestores[#M.hookRestores+1]=restore end
	end
	M.grenadeClass=class
	M.grenadeHooked=true
	return true
end
function X.equipNextGrenade()
	local controller=X.inventoryController
	if type(controller)~="table" or type(controller.getInventorySlot)~="function" or
		type(controller.equip)~="function" then return false end
	local ok,slot=pcall(controller.getInventorySlot,4)
	local items=ok and type(slot)=="table" and slot._items or nil
	if type(items)~="table" then return false end
	for index,item in ipairs(items) do
		if type(item)=="table" and item.IsDestroyed~=true and
			item.ThrowFinished~=true and
			type(item.Properties)=="table" and item.Properties.Class=="Grenade" then
			local equipped=X.currentEquippedItem()
			if equipped~=item then pcall(controller.equip,4,index) end
			return true
		end
	end
	return false
end
function X.stepGrenadeRapid()
	if not f.grrapid then
		X.grenadeRapidPending=nil
		X.grenadeRapidStarted=nil
		return
	end
	if not M.grenadeHooked and not X.installGrenadeBackend() then return end
	local now=tick()
	local pending=X.grenadeRapidPending
	if type(pending)=="table" then
		if pending.IsDestroyed==true or pending.ThrowFinished==true or
			now-(X.grenadeRapidStarted or now)>2.5 then
			X.grenadeRapidPending=nil
			M.grenadeNext=now+math.clamp(tonumber(f.grrate) or 0.45,0.12,1.5)
			X.equipNextGrenade()
		end
		return
	end
	if not _sh or X.blocked() then return end
	if now<(M.grenadeNext or 0) then return end
	local grenade=X.currentGrenade()
	if not grenade or grenade.IsDestroyed==true then
		X.equipNextGrenade()
		M.grenadeNext=now+0.08
		return
	end
	grenade.LastThrowTime=0
	grenade.EquipTime=0
	if not grenade.ThrowStarted then pcall(grenade.StartThrow,grenade) end
	if not grenade.ThrowStarted then
		X.grenadeRapidPending=nil
		M.grenadeNext=now+0.12
		return
	end
	X.queueGrenadeThrow(grenade)
end
function X.warmCombatAudio()
	if X.combatAudioWarming then return end
	X.combatAudioWarming=true
	local seen={}
	for _,bank in pairs(X.combatSoundPresets) do
		for _,preset in pairs(bank) do
			if not seen[preset.asset] then
				seen[preset.asset]=true
				local sound=X.own(Instance.new("Sound"))
				sound.Name=X.rname()
				sound.SoundId=preset.asset
				sound.Volume=0
				sound.Parent=game:GetService("SoundService")
				X.combatWarmers[#X.combatWarmers+1]=sound
			end
		end
	end
	_spawn(function()
		pcall(function()
			game:GetService("ContentProvider"):PreloadAsync(X.combatWarmers)
		end)
		for index=#X.combatWarmers,1,-1 do
			pcall(function() X.combatWarmers[index]:Destroy() end)
			X.combatWarmers[index]=nil
		end
	end)
end
X.warmCombatAudio()
function X.isLocalShotSoundRequest(request)
	if type(request)~="table" or type(request.Name)~="string" or
		not string.find(string.lower(request.Name),"shoot",1,true) then return false end
	local parent=request.Parent
	if typeof(parent)~="Instance" then return false end
	local playerGui=lp:FindFirstChildOfClass("PlayerGui")
	if playerGui and (parent==playerGui or parent:IsDescendantOf(playerGui)) then
		return true
	end
	local character=lp.Character
	if character and (parent==character or parent:IsDescendantOf(character)) then
		return true
	end
	local camera=workspace.CurrentCamera
	return camera~=nil and (parent==camera or parent:IsDescendantOf(camera))
end
function X.installNativeShotMute()
	if X.nativeShotMuteHooked then return true end
	local module=_child(_ns(),"Classes","Sound")
	if not module then return false end
	local ok,class=M.safeRequire(module)
	if not ok or type(class)~="table" or type(class.play)~="function" then
		return false
	end
	if not M.registerModule(module,class) then return false end
	local hooked,_,_,_,restore=_hook_method(class,"play",
		function(original,soundClass,request,multiplier)
			if f.shotsound and X.isLocalShotSoundRequest(request) then return nil end
			return original(soundClass,request,multiplier)
		end)
	X.nativeShotMuteHooked=hooked==true
	if restore then X.nativeShotMuteRestore=restore end
	return X.nativeShotMuteHooked
end
function X.stepNativeShotMute()
	if not f.shotsound or X.nativeShotMuteHooked or
		tick()<(X.nativeShotMuteRetryAt or 0) then return end
	X.nativeShotMuteRetryAt=tick()+1
	X.installNativeShotMute()
end
function X.removeNativeShotMute()
	if X.nativeShotMuteRestore then pcall(X.nativeShotMuteRestore) end
	X.nativeShotMuteRestore=nil
	X.nativeShotMuteHooked=false
end
function X.playCombatSound(kind)
	local enabled=(kind=="shot" and f.shotsound) or
		(kind=="headshot" and f.headsound) or
		(kind=="kill" and f.killsound)
	if not enabled then return end
	local preset=X.combatSoundPreset(kind)
	if not preset then return end
	local pool=X.combatSoundPools[kind]
	if not pool or #pool==0 then
		X.prepareCombatAudio(kind)
		pool=X.combatSoundPools[kind]
	end
	if not pool or #pool==0 then return end
	local signature=preset.asset.."|"..tostring(preset.pitch).."|"..tostring(preset.gain)
	if X.combatSoundSelected[kind]~=signature then
		X.prepareCombatAudio(kind,true)
		pool=X.combatSoundPools[kind]
	end
	local cursor=(X.combatSoundCursor[kind] or 0)%#pool+1
	X.combatSoundCursor[kind]=cursor
	local sound=pool[cursor]
	local volume=(kind=="shot" and (tonumber(f.shotvol) or 0.5)) or
		(kind=="headshot" and (tonumber(f.headvol) or 0.68)) or
		(tonumber(f.killvol) or 0.72)
	local userPitch=(kind=="shot" and (tonumber(f.shotpitch) or 1)) or
		(kind=="headshot" and (tonumber(f.headpitch) or 1)) or
		(tonumber(f.killpitch) or 1)
			local variation=kind=="shot" and ({0,0.018,-0.012,0.009,-0.006,0.014})[cursor]
		or 0
	pcall(function()
		sound:Stop()
		sound.Volume=math.clamp(volume*preset.gain,0,10)
		sound.PlaybackSpeed=math.clamp(preset.pitch*userPitch+variation,0.5,3)
		sound.TimePosition=0
		sound:Play()
	end)
end
function X.playKillSound()
	X.playCombatSound("kill")
end
function X.playHeadshotSound(player,now)
	if not f.headsound then return end
	now=tonumber(now) or tick()
	if player then
		local previous=X.headshotPlayed[player]
		if previous and now-previous<0.75 then return end
		X.headshotPlayed[player]=now
	end
	X.playCombatSound("headshot")
end
function X.stepFxWatch()
	if not f.fxworld then X.fxWatchAt=nil;X.fxWatchSaid=false;return end
	if X.fxSaidOnce then return end
	local now=tick()
	if not X.fxWatchAt then X.fxWatchAt=now;return end
	if now-X.fxWatchAt<10 or X.fxWatchSaid then return end
	X.fxWatchSaid=true
	X.log("WARN","world effects on, no confirmed impact received yet")
end
function X.hideMarkerSet(set)
	if not set then return end
	for _,arm in ipairs(set.arms) do arm.Visible=false end
	set.ring.Visible=false;set.dot.Visible=false
end
function X.drawMarkerSet(set,center,age,kind)
	local style=f.fxmarkerstyle or "X"
	local base=math.max(tonumber(f.fxsize) or 9,4)
	local animation=f.fxmarkeranim or "Fade"
	local scale=1
	if animation=="Expand" then scale=0.65+age*0.65
	elseif animation=="Contract" then scale=1.35-age*0.5
	elseif animation=="Pop" then scale=1+math.sin(math.min(age,0.5)*math.pi)*0.45 end
	local reach=base*scale
	local alpha=(animation=="Static") and 0 or math.clamp(age,0,1)
	local colour=X.effectColor("fxcol")
	if kind=="head" then colour=X.effectColor("fxheadcol")
	elseif kind=="kill" then colour=X.effectColor("fxkillmarkercol") end
	X.hideMarkerSet(set)
	if style=="Circle" then
		set.ring.Visible=true
		set.ring.Position=UDim2.fromOffset(center.X,center.Y)
		set.ring.Size=UDim2.fromOffset(reach*2,reach*2)
		set.ringStroke.Color=colour
		set.ringStroke.Thickness=math.max(1,tonumber(f.fxmarkerth) or 2)
		set.ringStroke.Transparency=alpha
		return
	elseif style=="Dot" then
		set.dot.Visible=true
		set.dot.Position=UDim2.fromOffset(center.X,center.Y)
		set.dot.Size=UDim2.fromOffset(reach*0.65,reach*0.65)
		set.dot.BackgroundColor3=colour
		set.dot.BackgroundTransparency=alpha
		return
	end
	for index,arm in ipairs(set.arms) do
		local left=index==1 or index==3
		local top=index<=2
		local dx=left and -reach or reach
		local dy=top and -reach or reach
		if style=="Plus" then
			dx=(index<=2) and ((index==1) and -reach or reach) or 0
			dy=(index>2) and ((index==3) and -reach or reach) or 0
			arm.Rotation=(index<=2) and 0 or 90
		elseif style=="Diamond" then
			arm.Rotation=(left==top) and 45 or -45
			dx=dx*0.7;dy=dy*0.7
		else
			arm.Rotation=(left==top) and 45 or -45
		end
		arm.Visible=true
		arm.Size=UDim2.fromOffset(reach+2,math.max(1,tonumber(f.fxmarkerth) or 2))
		arm.BackgroundColor3=colour
		arm.BackgroundTransparency=alpha
		arm.Position=UDim2.fromOffset(center.X+dx,center.Y+dy)
	end
end
function X.stepEffects()
	X.stepFxWatch()
			local marks=_xg("fx")
	if not marks then
		X.hideMarkerSet(X.screenMarker);X.hideMarkerSet(X.worldMarker)
		for index=#X.numbers,1,-1 do
			X.numbers[index].label:Destroy();table.remove(X.numbers,index)
		end
		if not f.fxworld and not f.killsound and not f.stats then
			table.clear(X.health);return
		end
	end
	local now=tick()
	if now>=(X.healthNext or 0) then
		X.healthNext=now+X.backgroundInterval(X.perf.healthScan)
					for _,player in ipairs(X.allPlayers) do
		if player~=lp and X.friendlyCache[player]~=true then
			local cached=X.playerCache[player]
			local character=(cached and cached.character) or
				X.characterForPlayer(player,player.Character)
			local humanoid=(cached and cached.humanoid) or
				(character and character:FindFirstChildOfClass("Humanoid"))
			if not humanoid and character~=player.Character and player.Character then
				humanoid=player.Character:FindFirstChildOfClass("Humanoid")
			end
			local root=character and character:FindFirstChild("HumanoidRootPart")
			if character and root and (humanoid or
				typeof(character:GetAttribute("Health"))=="number") then
				local health=_health_of(character,humanoid)
				local record=X.health[player]
				local previous=record and record.character==character and record.health or nil
				if not record or record.character~=character then
					record={character=character,health=health}
					X.health[player]=record
				else
					record.health=health
				end
				if previous and health<previous-0.5 then
					local damage=previous-health
					local confirmed=X.confirmedHits[player]
					if X.impactListenerReady then
						if confirmed and now-confirmed.at<0.8 then
							X.applyDamageFeedback(player,damage,confirmed.position)
							confirmed.damageSeen=true
						else
																					record.pendingDrop={at=now,amount=damage,position=root.Position}
						end
					elseif now-X.lastShot<0.45 then
												local head=character:FindFirstChild("Head")
						local at=(head and head.Position) or root.Position
						X.markerUntil=now+0.16
						X.stat.hits=X.stat.hits+1
						X.applyDamageFeedback(player,damage,at)
						if f.fxworld then pcall(X.hitShow,at,head or root) end
						local camera=cm or workspace.CurrentCamera
						local torso=X.damageFor and X.damageFor("Torso",
							(root.Position-(camera and camera.CFrame.Position or Vector3.zero)).Magnitude,
							false,false)
						if torso and damage>torso*1.4 then X.stat.head=X.stat.head+1 end
					end
					if health<=0 and not X.killListenerReady and now-X.lastShot<0.6 then
						local at=(confirmed and confirmed.position) or root.Position
						X.stat.kills=X.stat.kills+1
						if X.activateML then X.activateML("first_kill") end
						if f.killsound then pcall(X.playKillSound) end
						if f.fxworld then pcall(X.killShow,at,{Victim=player.UserId}) end
					end
				end
			end
		end
	end
	for player,hit in pairs(X.confirmedHits) do
		if not player.Parent or now-hit.at>3 then X.confirmedHits[player]=nil end
	end
	end
	if not marks then return end
	local camera=cm or workspace.CurrentCamera
	local viewport=camera and camera.ViewportSize or Vector2.new(1280,720)
	local showMarker=now<X.markerUntil
	local duration=math.max(tonumber(f.fxmarkerlifetime) or 0.18,0.05)
	local age=math.clamp((now-(X.markerStart or now))/duration,0,1)
	local location=f.fxmarkerloc or "Screen"
	if showMarker and (location=="Screen" or location=="Both") then
		X.drawMarkerSet(X.screenMarker,Vector2.new(viewport.X*0.5,viewport.Y*0.5),age,X.markerKind)
	else X.hideMarkerSet(X.screenMarker) end
	if showMarker and X.markerWorldPosition and (location=="World" or location=="Both") then
		local point,visible=_xproject(X.markerWorldPosition)
		if point and visible then X.drawMarkerSet(X.worldMarker,point,age,X.markerKind)
		else X.hideMarkerSet(X.worldMarker) end
	else X.hideMarkerSet(X.worldMarker) end
	for index=#X.numbers,1,-1 do
		local entry=X.numbers[index]
		local age=(now-entry.born)/0.9
		if age>=1 then
			entry.label:Destroy();table.remove(X.numbers,index)
		else
			local screen,visible=_xproject(entry.at+Vector3.new(0,age*2.5,0))
			if screen and visible then
				entry.label.Position=UDim2.fromOffset(screen.X,screen.Y)
				entry.label.TextTransparency=age
				entry.label.TextStrokeTransparency=0.3+age*0.7
				entry.label.Visible=true
			else
				entry.label.Visible=false
			end
		end
	end
end
X.arc={}
X.arcMark=X.mk("Frame",X.layer,{Size=UDim2.fromOffset(18,18),
	AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Visible=false,
	ZIndex=4})
X.mk("UICorner",X.arcMark,{CornerRadius=UDim.new(1,0)})
X.arcMarkEdge=X.mk("UIStroke",X.arcMark,{Color=cl.tx,Thickness=2})
function X.group(part)
	local ok,name=pcall(function() return part.CollisionGroup end)
	return ok and name or nil
end
function X.isDroppedWeapon(part)
	return X.group(part)=="WeaponDropped"
end
function X.isViewmodelPart(part)
	local group=X.group(part)
	return group=="Viewmodel" or group=="WeaponModel" or group=="Charm"
end
X.nadeWords={"nade","grenade","flash","smoke","molot","incend","decoy","frag"}
X.bombWords={"c4","bomb","defusekit","defuser"}
function X.modelWeaponName(model)
	if not model then return nil end
	local named=model:GetAttribute(X.attrKey)
	if type(named)=="string" and named~="" then return named end
	return model.Name
end
function X.equippedName()
	local model=X.equippedWeaponModel and X.equippedWeaponModel()
	local named=model and X.modelWeaponName(model)
	if named and named~="" then return named end
	local camera=workspace.CurrentCamera
	if camera then
		for _,item in ipairs(camera:GetChildren()) do
			if item:IsA("Model") and item.Name~="" and item.Name~="Model" then
												if X.nadeSpec[item.Name] then return item.Name end
			end
		end
	end
	local name=X.attr(lp,"Weapon","EquippedWeapon","CurrentWeapon","ActiveWeapon")
	local character=lp.Character
	if not name and character then
		name=X.attr(character,"Weapon","EquippedWeapon","CurrentWeapon")
	end
	if not name and camera then
		for _,item in ipairs(camera:GetChildren()) do
			if item:IsA("Model") then
				local part=item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart")
				if part and X.isViewmodelPart(part) then name=item.Name;break end
				if item.Name~="" and item.Name~="Model" then name=item.Name end
			end
		end
	end
	if not name and character then
		local tool=character:FindFirstChildOfClass("Tool")
		if tool then name=tool.Name end
	end
	return name and tostring(name) or nil
end
X.nadeName=nil
function X.nadeEquipped()
	if f.gpalways then return "forced" end
	local name=X.equippedName()
	if not name then return nil end
	local lower=string.lower(name)
	for _,word in ipairs(X.nadeWords) do
		if string.find(lower,word,1,true) then return name end
	end
	return nil
end
X.floorNormal=0.7
X.minFuse=0.1
X.nadeSpec={
	["Flashbang"]={fuse=1.7,floor=false,radius=0.35},
	["HE Grenade"]={fuse=1.6,floor=false,radius=0.35},
	["Smoke Grenade"]={fuse=1.6,floor=false,radius=0.4},
	["Decoy Grenade"]={fuse=1.6,floor=false,radius=0.35},
	["Molotov"]={fuse=nil,floor=true,radius=0.35},
	["Incendiary Grenade"]={fuse=nil,floor=true,radius=0.35},
}
X.nadeLearned={}
function X.nadeMatch(name)
	if not name then return nil end
	local spec=X.nadeSpec[name]
	if spec then return spec,name end
	local lower=string.lower(name)
	for key,value in pairs(X.nadeSpec) do
		if string.find(lower,string.lower(key),1,true) then return value,key end
	end
		if string.find(lower,"molot",1,true) or string.find(lower,"incend",1,true) then
		return {fuse=nil,floor=true,radius=0.35},name
	end
	if string.find(lower,"flash",1,true) then
		return {fuse=1.7,floor=false,radius=0.35},name
	end
	return {fuse=1.6,floor=false,radius=0.35},name
end
function X.learnFuse(name,seconds)
	if not name or type(seconds)~="number" then return end
	if seconds<0.2 or seconds>6 then return end
	local spec,key=X.nadeMatch(name)
	if spec and spec.floor then return end
	local previous=X.nadeLearned[key]
	if previous then
		X.nadeLearned[key]=previous+(seconds-previous)*0.35
	else
		X.nadeLearned[key]=seconds
		X.log("INFO",string.format("%s fuse measured at %.2fs",key,seconds))
	end
end
function X.nadeFuse(name)
	local spec,key=X.nadeMatch(name)
	if not spec then return nil,false,nil end
	local override=tonumber(f.gpfuse) or 0
	local fuse=X.nadeLearned[key] or spec.fuse
	if override>0 and not spec.floor then fuse=override end
	if spec.floor then
						return fuse,true,X.minFuse
	end
	return fuse,false,nil
end
function X.nadeRadius(name)
	local spec=X.nadeMatch(name)
	return (spec and spec.radius) or 0.35
end
function X.nadeConstants()
	if X.nadeSim==nil or (X.nadeSim==false and tick()>=(X.nadeRetryAt or 0)) then
		local module=_child(_ns(),"Shared","GrenadeSimulator")
		local ok,simulator=M.safeRequire(module)
		X.nadeSim=(ok and type(simulator)=="table" and
			type(simulator.Constants)=="table") and simulator or false
		if X.nadeSim then
			X.log("SUCCESS","grenade physics read from GrenadeSimulator.")
		else
			X.nadeRetryAt=tick()+2
			if not X.nadeWarned then
				X.nadeWarned=true
				X.log("WARN","GrenadeSimulator missing; arc falls back to estimates.")
			end
		end
	end
	return X.nadeSim and X.nadeSim.Constants or nil
end
function X.nadeSimulator()
	if X.nadeSim==nil then X.nadeConstants() end
	return X.nadeSim or nil
end
function X.nadeThrowParams(camera)
	local params=X.nadeParams
	table.clear(X.nadeIgnore)
	if lp.Character then X.nadeIgnore[#X.nadeIgnore+1]=lp.Character end
	if camera then X.nadeIgnore[#X.nadeIgnore+1]=camera end
	local debris=workspace:FindFirstChild("Debris")
	if debris then X.nadeIgnore[#X.nadeIgnore+1]=debris end
	params.FilterDescendantsInstances=X.nadeIgnore
	local team=_team_id(lp)
	local name=typeof(team)=="Instance" and team.Name or tostring(team or "")
	local group=(string.find(string.lower(name),"counter",1,true))
		and "CTGrenade" or "TGrenade"
	pcall(function() params.CollisionGroup=group end)
	return params
end
function X.nadeConfig(simulator,name)
	local fuse,onFloor,minimum=X.nadeFuse(name)
	return simulator.createConfig(
		X.nadeRadius(name),
		1,
		false,
		fuse,
		minimum,
		onFloor or nil)
end
function X.charVelocity()
	local character=lp.Character
	if not character then return Vector3.zero end
	local root=character:FindFirstChild("HumanoidRootPart")
	return X.velocityOf(character,root)
end
function X.simulateExact(name)
	local simulator=X.nadeSimulator()
	if not simulator or type(simulator.createInitialState)~="function"
		or type(simulator.step)~="function" then
		return nil
	end
	local camera=workspace.CurrentCamera
	if not camera then return nil end
			local cf=camera.CFrame
	local origin,direction=cf.Position,cf.LookVector
	if type(simulator.calculateThrowParameters)=="function" then
		local ok,releaseAt,aim=pcall(simulator.calculateThrowParameters,
			cf.Position,cf.LookVector,"Far",1)
		if ok and typeof(releaseAt)=="Vector3" and typeof(aim)=="Vector3" then
			origin,direction=releaseAt,aim
		end
	end
	local okState,state=pcall(simulator.createInitialState,origin,direction,
		"Far",X.charVelocity(),1,os.clock())
	if not okState or type(state)~="table" then return nil end
	local okConfig,config=pcall(X.nadeConfig,simulator,name)
	if not okConfig or type(config)~="table" then return nil end
	local params=X.nadeThrowParams(camera)
	local points=X.simPoints
	table.clear(points)
	points[1]=state.position
	local dt=(simulator.Constants and simulator.Constants.FIXED_TIMESTEP) or 0.0078125
	local kept=state.position
	local why,elapsed,bounces=nil,0,0
	for _=1,420 do
		local okStep,nextState,event=pcall(simulator.step,state,config,params,dt)
		if not okStep or type(nextState)~="table" then break end
		state=nextState
		elapsed=state.simulationTime or (elapsed+dt)
										local kind=event and string.lower(tostring(event.type or "")) or nil
		local bounced=kind=="bounce"
		local terminal=kind~=nil and not bounced
		local here=state.position
		local far=(here-kept).Magnitude>=0.6
		if (far or bounced or terminal or state.isAtRest) and #points<160 then
			points[#points+1]=here
			kept=here
			if bounced then bounces=bounces+1 end
		end
		if terminal then
			why=string.upper(kind)
			if why=="FLOOR_IMPACT" then why="FLOOR" end
			break
		end
		if state.isAtRest then why="REST";break end
	end
			if points[#points]~=state.position then points[#points+1]=state.position end
	X.detonateIndex=#points
	X.detonateTime=elapsed
	X.detonateWhy=why or "TIMEOUT"
	X.detonateBounces=bounces
	return points
end
function X.nadeRelease()
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	local cf=camera.CFrame
	local simulator=X.nadeSim
	if simulator==nil then X.nadeConstants();simulator=X.nadeSim end
	if simulator and type(simulator.calculateThrowParameters)=="function" then
		local ok,origin,direction=pcall(simulator.calculateThrowParameters,
			cf.Position,cf.LookVector,"Far",1)
		if ok and typeof(origin)=="Vector3" and typeof(direction)=="Vector3" then
			return origin,direction
		end
	end
	return cf.Position+cf.LookVector*2,(cf.LookVector+Vector3.new(0,0.18,0)).Unit
end
function X.simulate(origin,velocity,name,points,ignore,burnt)
	local params=X.nadeThrowParams(workspace.CurrentCamera)
	if ignore then
		for _,item in ipairs(ignore) do X.nadeIgnore[#X.nadeIgnore+1]=item end
		params.FilterDescendantsInstances=X.nadeIgnore
	end
				local constants=X.nadeConstants()
	local gravity=(constants and typeof(constants.GRAVITY)=="Vector3")
		and constants.GRAVITY or Vector3.new(0,-workspace.Gravity,0)
	local elasticity=(constants and tonumber(constants.GRENADE_ELASTICITY)) or 0.42
	local sleep=(constants and tonumber(constants.SLEEP_VELOCITY)) or 6
	local step=1/60
	points=points or X.simPoints
	table.clear(points)
	points[1]=origin
	local position,current=origin,velocity
	local bounces=0
	local maxBounces=math.max(math.floor(tonumber(f.gpb) or 4),0)
	local fuse,onFloor,minimum=X.nadeFuse(name or X.nadeName)
	if fuse and burnt and burnt>0 then fuse=math.max(fuse-burnt,0) end
	local stopIndex,stopTime,stopWhy
	local elapsed=0
	stopIndex=nil
	stopTime=nil
	stopWhy=nil
	for _=1,420 do
		local nextVelocity=current+gravity*step
		local nextPosition=position+nextVelocity*step
				if fuse and elapsed>=fuse then
			stopIndex=#points
			stopTime=elapsed
			stopWhy="FUSE"
			break
		end
		local hit=workspace:Raycast(position,nextPosition-position,params)
		elapsed=elapsed+step
		if hit then
			position=hit.Position+hit.Normal*0.05
			table.insert(points,position)
			local normal=hit.Normal
						if onFloor and normal.Y>X.floorNormal and
				(not minimum or elapsed>=minimum) then
				stopIndex=#points
				stopTime=elapsed
				stopWhy="FLOOR"
				break
			end
			current=(nextVelocity-2*nextVelocity:Dot(normal)*normal)*elasticity
			bounces=bounces+1
			if bounces>maxBounces then
				stopWhy="BOUNCES"
				break
			end
						if current.Magnitude<sleep and not fuse then
				stopWhy="REST"
				break
			end
		else
			position,current=nextPosition,nextVelocity
			table.insert(points,position)
		end
	end
	if not stopIndex then
		stopIndex=#points
		stopTime=elapsed
		stopWhy=stopWhy or "REST"
	end
			if points==X.simPoints then
		X.detonateIndex,X.detonateTime,X.detonateWhy=stopIndex,stopTime,stopWhy
	end
	return points,stopIndex,stopTime,stopWhy
end
X.preview=X.dock(X.mk("Frame",X.layer,{Name=X.rname(),
	Size=UDim2.fromOffset(236,164),
	BackgroundColor3=cl.bg,BackgroundTransparency=0.15,BorderSizePixel=0,
	Visible=false,ZIndex=5,Active=true}),"top-right")
X.mk("UIStroke",X.preview,{Color=cl.ln})
X.previewGrip=X.mk("TextButton",X.preview,{Size=UDim2.new(1,0,0,16),
	BackgroundColor3=cl.sh,BackgroundTransparency=0.45,BorderSizePixel=0,
	Text="Impact",Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=cl.tx,
	AutoButtonColor=false,ZIndex=7})
X.previewInfo=X.txt(X.preview,{Size=UDim2.new(1,-10,0,14),
	Position=UDim2.new(0,6,1,-16),TextColor3=cl.dm,TextSize=10,ZIndex=7})
X.viewport=X.mk("ViewportFrame",X.preview,{Size=UDim2.new(1,-12,1,-40),
	Position=UDim2.fromOffset(6,20),BackgroundColor3=Color3.fromRGB(2,10,5),
	BackgroundTransparency=0.15,BorderSizePixel=0,ZIndex=6,
	LightColor=Color3.fromRGB(255,255,255),Ambient=Color3.fromRGB(150,150,150)})
X.previewWorld=X.mk("WorldModel",X.viewport,{})
X.previewCam=X.mk("Camera",X.viewport,{})
X.viewport.CurrentCamera=X.previewCam
X.previewDot=X.mk("Part",X.previewWorld,{Name=X.rname(),
	Shape=Enum.PartType.Ball,Size=Vector3.new(1.6,1.6,1.6),Anchored=true,
	CanCollide=false,CanQuery=false,Material=Enum.Material.Neon,
	Color=Color3.fromRGB(255,140,60)})
X.previewClones={}
X.dragPanel(X.previewGrip,X.preview)
function X.buildPreview(point)
	for index=#X.previewClones,1,-1 do
		X.previewClones[index]:Destroy()
		X.previewClones[index]=nil
	end
	if not X.previewParams then
		X.previewParams=OverlapParams.new()
		X.previewParams.FilterType=Enum.RaycastFilterType.Exclude
		X.previewParams.MaxParts=260
	end
	X.previewParams.FilterDescendantsInstances={lp.Character,workspace.CurrentCamera}
	local radius=math.clamp(f.gpcamzoom,10,60)
	local ok,parts=pcall(function()
		return workspace:GetPartBoundsInRadius(point,radius,X.previewParams)
	end)
	if ok and parts then
		local budget=140
		for _,part in ipairs(parts) do
			if budget<=0 then break end
			if part:IsA("BasePart") and part.Transparency<0.9 and
				part.Size.Magnitude<400 then
				budget=budget-1
				local stand=Instance.new("Part")
				stand.Anchored=true
				stand.CanCollide=false
				stand.CanQuery=false
				stand.CastShadow=false
				stand.Size=part.Size
				stand.CFrame=part.CFrame
				stand.Color=part.Color
				stand.Material=part.Material
				stand.Transparency=part.Transparency
				stand.Parent=X.previewWorld
				X.previewClones[#X.previewClones+1]=stand
			end
		end
	end
end
function X.clearPreview()
	for index=#X.previewClones,1,-1 do
		X.previewClones[index]:Destroy()
		X.previewClones[index]=nil
	end
	X.previewAt=nil
	X.previewNext=0
	if X.preview then X.preview.Visible=false end
end
function X.stepPreview(point,seconds)
	if not f.gpcam or not point then
		if X.preview.Visible then X.clearPreview() end
		return
	end
	local now=tick()
	local moved=not X.previewAt or (point-X.previewAt).Magnitude>2.5
	if moved or now>=(X.previewNext or 0) then
		X.previewNext=now+0.5
		X.previewAt=point
		X.buildPreview(point)
	end
	X.previewDot.Position=point
	X.previewDot.Color=(X.detonateWhy=="FLOOR") and Color3.fromRGB(255,140,60)
		or Color3.fromRGB(255,225,80)
	local angle=math.rad(f.gpcamangle)
	local distance=math.clamp(f.gpcamzoom,10,60)*0.85
	X.previewCam.CFrame=CFrame.lookAt(point+Vector3.new(math.sin(angle)*distance,
		distance*0.6,math.cos(angle)*distance),point)
	local camera=workspace.CurrentCamera
	local range=camera and (point-camera.CFrame.Position).Magnitude or 0
	X.previewInfo.Text=string.format("%s  %.0fm  %s %.2fs",
		string.upper(tostring(X.nadeName or "nade")),range/3,
		X.detonateWhy or "REST",seconds or 0)
	X.preview.Visible=true
end
X.collection=game:GetService("CollectionService")
X.tracked=setmetatable({},{__mode="k"})
X.trackMarks={}
function X.trackMark(index)
	local mark=X.trackMarks[index]
	if mark then return mark end
	local ring=X.mk("Frame",X.layer,{Size=UDim2.fromOffset(16,16),
		AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,
		Visible=false,ZIndex=6})
	X.mk("UICorner",ring,{CornerRadius=UDim.new(1,0)})
	local edge=X.mk("UIStroke",ring,{Color=cl.wn,Thickness=2})
	local label=X.txt(X.layer,{Size=UDim2.fromOffset(130,14),
		AnchorPoint=Vector2.new(0.5,0.5),TextSize=11,TextStrokeTransparency=0.4,
		Visible=false,ZIndex=6,TextXAlignment=Enum.TextXAlignment.Center})
				local body=X.mk("Frame",X.layer,{Size=UDim2.fromOffset(8,8),
		AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,
		BackgroundColor3=cl.wn,Visible=false,ZIndex=6})
	X.mk("UICorner",body,{CornerRadius=UDim.new(1,0)})
	local trail=X.mk("Frame",X.layer,{Size=UDim2.fromOffset(2,2),
		AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,
		BackgroundColor3=cl.wn,BackgroundTransparency=0.45,
		Visible=false,ZIndex=5})
	mark={ring=ring,edge=edge,label=label,body=body,trail=trail,points={}}
	X.trackMarks[index]=mark
	return mark
end
function X.hideTrackMarks(from)
	for index=from,#X.trackMarks do
		local mark=X.trackMarks[index]
		mark.ring.Visible=false
		mark.label.Visible=false
		mark.body.Visible=false
		mark.trail.Visible=false
	end
end
function X.stepNadeTracker()
	if not f.gtrack then
		if #X.trackMarks>0 then X.hideTrackMarks(1) end
		return
	end
	if not X.taskDue("grenade_tracker",os.clock(),X.perf.grenadeTrack) then return end
	local now=tick()
	local shown=0
	local ok,tagged=pcall(function()
		return X.collection:GetTagged("Grenade")
	end)
	if not ok or not tagged then return end
	for _,model in ipairs(tagged) do
		if shown>=6 then break end
		local part=model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
		if part and model:GetAttribute("SimulationFinished")~=true then
			local record=X.tracked[model]
			local position=part.Position
			if not record then
				record={at=now,position=position,velocity=Vector3.zero,next=0,
					points={},born=now,label=model:GetAttribute("GrenadeName")}
				X.tracked[model]=record
												local watcher
				watcher=model:GetAttributeChangedSignal("SimulationFinished"):Connect(
					function()
						if model:GetAttribute("SimulationFinished")==true then
							X.learnFuse(record.label,tick()-record.born)
							pcall(function() watcher:Disconnect() end)
						end
					end)
				table.insert(_connections,watcher)
			else
				local gap=now-record.at
				if gap>0.005 then
																									local sampled=(position-record.position)/gap
					record.velocity=record.velocity:Lerp(sampled,
						(record.velocity.Magnitude<0.01) and 1 or 0.45)
					record.at=now
					record.position=position
				end
			end
																					local drift=(record.velocity-(record.solvedVel or Vector3.zero)).Magnitude
			if now>=record.next and record.velocity.Magnitude>0.5 and
				(drift>2 or not record.solvedVel or now>=(record.next or 0)+0.5) then
				record.next=now+0.1
				record.solvedVel=record.velocity
				local name=model:GetAttribute("GrenadeName")
				local points,stop,time,why=X.simulate(position,record.velocity,
					name,record.points,{model},now-record.born)
				record.stop=math.clamp(stop or #points,1,#points)
				record.time=time
				record.why=why
				record.name=name
				record.solvedAt=now
			end
			if record.stop and record.points and record.points[record.stop] then
																																				local solved=record.points[record.stop]
				local held=record.shown
				if not held or (solved-held).Magnitude>6 then
					record.shown=solved
				else
					record.shown=held:Lerp(solved,0.18)
				end
				local screen,visible=_xproject(record.shown)
				if screen and visible then
					shown=shown+1
					local mark=X.trackMark(shown)
																				local here,hereOn=_xproject(position)
					if here and hereOn then
						mark.body.Position=UDim2.fromOffset(here.X,here.Y)
						mark.body.BackgroundColor3=mark.edge.Color
						mark.body.Visible=true
					else
						mark.body.Visible=false
					end
					local left=math.max((record.time or 0)-(now-(record.solvedAt or now)),0)
					local fire=record.why=="FLOOR"
					mark.edge.Color=fire and Color3.fromRGB(255,140,60)
						or Color3.fromRGB(255,225,80)
					mark.ring.Position=UDim2.fromOffset(screen.X,screen.Y)
					mark.ring.Visible=true
					mark.label.Text=string.format("%s  %.1fs",
						string.upper(tostring(record.name or "nade")),left)
					mark.label.TextColor3=mark.edge.Color
					mark.label.Position=UDim2.fromOffset(screen.X,screen.Y+18)
					mark.label.Visible=true
				end
			end
		end
	end
	X.hideTrackMarks(shown+1)
end
X.arcLabel=X.txt(X.layer,{Size=UDim2.fromOffset(210,14),
	AnchorPoint=Vector2.new(0.5,0.5),TextSize=11,TextStrokeTransparency=0.4,
	Visible=false,ZIndex=5,TextXAlignment=Enum.TextXAlignment.Center})
function X.clearArc()
	for index=#X.arc,1,-1 do
		_xline_put(X.arc[index]);X.arc[index]=nil
	end
	X.arcMark.Visible=false
	if X.arcLabel then X.arcLabel.Visible=false end
	X.arcFrom=nil;X.arcLook=nil
	if X.preview then X.clearPreview() end
end
function X.stepNade()
	if not _xg("gp") or not X.nadeEquipped() then
		X.arcNext=0;X.clearArc();return
	end
	local camera=workspace.CurrentCamera
	if not camera then X.clearArc();return end
																			local cf=camera.CFrame
	local velocity=X.charVelocity()
	local jump=velocity.Y>5
	local moved=true
	if X.arcFrom then
		moved=(cf.Position-X.arcFrom).Magnitude>0.25 or
			cf.LookVector:Dot(X.arcLook or cf.LookVector)<0.99995 or
			jump~=X.arcJump or
			(velocity-(X.arcVel or Vector3.zero)).Magnitude>1
	end
	local now=tick()
	if moved or now>=X.arcNext or #X.simPoints==0 then
		X.arcNext=now+(moved and 1/20 or 1/8)
		X.arcFrom,X.arcLook=cf.Position,cf.LookVector
		X.arcVel,X.arcJump=velocity,jump
		if not X.simulateExact(X.nadeName) then
						local origin,direction=X.nadeRelease()
			if origin then
				local constants=X.nadeConstants()
				local speed=(constants and tonumber(constants.MAX_THROW_SPEED)) or 50
				local launch=direction*speed
				local velocity=X.charVelocity()
				launch=launch+Vector3.new(velocity.X,0,velocity.Z)*0.15
				X.simulate(origin,launch)
			end
		end
	end
	local points=X.simPoints
			local stop=math.clamp(X.detonateIndex or #points,1,#points)
	local used=0
	local previous,previousOn=_xproject(points[1])
	for index=2,stop do
		local screen,onScreen=_xproject(points[index])
		if previous and screen and previousOn and onScreen then
			used=used+1
			local frame=X.arc[used]
			if not frame then frame=_xline_get(X.layer,3);X.arc[used]=frame end
			frame.Visible=true
			local fade=index/#points
			_xline_draw(frame,previous,screen,2,
				X.col(f.gpcol):Lerp(cl.tx,fade),0.15+fade*0.35)
		end
		previous,previousOn=screen,onScreen
	end
	for index=#X.arc,used+1,-1 do
		_xline_put(X.arc[index]);X.arc[index]=nil
	end
	X.stepPreview(points[stop],X.detonateTime)
	local landing,landingOn=_xproject(points[stop])
	X.arcMarkEdge.Color=X.col(f.gpcol)
	if landing and landingOn and f.gpmark then
		X.arcMark.Position=UDim2.fromOffset(landing.X,landing.Y)
		if X.detonateWhy=="FLOOR" then
			X.arcMarkEdge.Color=Color3.fromRGB(255,140,60)
		elseif X.detonateWhy=="FUSE" then
			X.arcMarkEdge.Color=Color3.fromRGB(255,225,80)
		end
								local fuseNow=X.nadeFuse(X.nadeName)
		X.arcLabel.Text=string.format("%s  %s  %.2fs  %db%s",
			string.upper(tostring(X.nadeName or "nade")),
			X.detonateWhy or "REST",X.detonateTime or 0,X.detonateBounces or 0,
			fuseNow and string.format("  fuse %.2f",fuseNow) or "")
		X.arcLabel.TextColor3=X.arcMarkEdge.Color
		X.arcLabel.Position=UDim2.fromOffset(landing.X,landing.Y+18)
		X.arcLabel.Visible=f.gplabel
		X.arcMark.Visible=true
	else
		X.arcMark.Visible=false
		X.arcLabel.Visible=false
	end
end
X.worldMarks={}
X.worldScanAt=0
function X.worldMark(instance,text,color,lines)
	local mark=X.worldMarks[instance]
	if not mark or not mark.gui.Parent then
		local billboard=X.mk("BillboardGui",g,{Name=X.rname(),
			Size=UDim2.fromOffset(140,20),
			StudsOffsetWorldSpace=Vector3.new(0,1.6,0),
			AlwaysOnTop=true,LightInfluence=0})
		local label=X.txt(billboard,{Size=UDim2.fromScale(1,1),TextSize=11,
			TextStrokeTransparency=0.35,
			TextXAlignment=Enum.TextXAlignment.Center})
		mark={gui=billboard,label=label}
		X.worldMarks[instance]=mark
	end
	local part=instance:IsA("BasePart") and instance or
		(instance:IsA("Model") and (instance.PrimaryPart or
			instance:FindFirstChildWhichIsA("BasePart")))
		or instance:FindFirstChildWhichIsA("BasePart")
	mark.gui.Adornee=part
	mark.gui.Enabled=part~=nil
	mark.gui.Size=UDim2.fromOffset(180,lines and (lines*13+6) or 20)
	mark.label.Text=text
	mark.label.TextColor3=color
	mark.label.TextSize=lines and 10 or 11
	mark.seen=true
end
function X.bombState()
	local tagged=X.collection:GetTagged("Bomb")
	local model=tagged and tagged[1]
	if not model or not model.Parent then return nil end
	local raw=model:GetAttribute("BombPlanted")
	local at,fuse
	if type(raw)=="string" then
		at=tonumber(string.match(raw,'"Time"%s*:%s*(%-?[%d%.eE+]+)'))
		fuse=tonumber(string.match(raw,'"TimeUntilExplode"%s*:%s*(%-?[%d%.eE+]+)'))
	end
	local now=workspace:GetServerTimeNow()
	fuse=fuse or 40
	at=at or now
	local explodeAt=at+fuse
	local state={model=model,fuse=fuse,explodeAt=explodeAt,
		left=math.max(explodeAt-now,0),
		defused=model:GetAttribute("Defused")==true,
		gone=model:GetAttribute("Exploding")==true or
			model:GetAttribute("Exploded")==true,
		reachable=model:GetAttribute("CanDefuse")==true,
		claimed=model:GetAttribute("IsGettingDefused")==true}
				for _,player in ipairs(X.allPlayers) do
		if player:GetAttribute("IsDefusingBomb")==true then
			state.defuser=player
			state.kit=player:GetAttribute("HasDefuseKit")==true
			state.need=state.kit and 5 or 10
			local began=tonumber(player:GetAttribute("DefuseStartTime"))
			if began then
				state.doneAt=began+state.need
				state.spent=math.max(now-began,0)
				state.progress=math.clamp(state.spent/state.need,0,1)
				state.inTime=state.doneAt<=explodeAt
			end
			break
		end
	end
	return state
end
function X.autoDefuseApi()
	local controller=X.getMenuInputController()
	if not controller or type(controller.isActionActive)~="function" then
		return nil,nil
	end
	if type(X.autoDefuseUse)~="table" or
		type(X.autoDefuseUse.Callback)~="function" then
		local module=_child(_ns(),"Controllers","InputController","Actions","Use")
		if not module or not module:IsA("ModuleScript") then return nil,nil end
		local ok,action=M.safeRequire(module)
		if not ok or type(action)~="table" or type(action.Callback)~="function" then
			return nil,nil
		end
		X.autoDefuseUse=action
	end
	return controller,X.autoDefuseUse
end
function X.installAutoDefuseHold()
	local controller,action=X.autoDefuseApi()
	if not controller or not action then return nil end
	if not X.autoDefuseActiveWrapper then
		local original=controller.isActionActive
		local wrapper
		wrapper=function(name,...)
			if name=="Use" and X.autoDefuseHolding then return true end
			return original(name,...)
		end
		X.autoDefuseController=controller
		X.autoDefuseOriginalActive=original
		X.autoDefuseActiveWrapper=wrapper
		controller.isActionActive=wrapper
	end
	return action
end
function X.stopAutoDefuse(cancel)
	local wasHolding=X.autoDefuseHolding==true
	local action=X.autoDefuseUse
	if wasHolding and cancel and type(action)=="table" and
		type(action.Callback)=="function" then
		pcall(action.Callback,Enum.UserInputState.End,{})
	end
	X.autoDefuseHolding=false
	X.autoDefuseBomb=nil
	X.autoDefusePendingUntil=nil
	X.autoDefusePulseAt=nil
end
function X.dropAutoDefuse(cancel)
	X.stopAutoDefuse(cancel)
	local controller=X.autoDefuseController
	if controller and controller.isActionActive==X.autoDefuseActiveWrapper and
		type(X.autoDefuseOriginalActive)=="function" then
		controller.isActionActive=X.autoDefuseOriginalActive
	end
	X.autoDefuseController=nil
	X.autoDefuseOriginalActive=nil
	X.autoDefuseActiveWrapper=nil
	X.autoDefuseUse=nil
end
function X.startAutoDefuse(bomb)
	if X.autoDefuseHolding then return true end
	local action=X.installAutoDefuseHold()
	if not action then
		X.autoDefuseRetryAt=tick()+1
		return false
	end
	X.autoDefuseHolding=true
	X.autoDefuseBomb=bomb.model
	local ok=pcall(action.Callback,Enum.UserInputState.Begin,{})
	if not ok then
		X.autoDefuseHolding=false
		X.autoDefuseBomb=nil
		X.autoDefuseRetryAt=tick()+0.2
		return false
	end
	-- The local/server attributes are asynchronous. Keep Use active while the
	-- acknowledgement travels instead of cancelling it in this same call.
	local now=tick()
	X.autoDefusePendingUntil=now+0.85
	X.autoDefusePulseAt=now+0.14
	return true
end
function X.stepAutoDefuse()
	if not _xg("ad") then
		if X.autoDefuseHolding or X.autoDefuseActiveWrapper then
			X.dropAutoDefuse(true)
		end
		return
	end
	local now=tick()
	if now<(X.autoDefuseStepAt or 0) then return end
	X.autoDefuseStepAt=now+0.04
	local character=lp.Character
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	local root=character and (character:FindFirstChild("HumanoidRootPart") or
		character.PrimaryPart)
	local canRun=workspace:GetAttribute("Gamemode")=="Bomb Defusal" and
		lp:GetAttribute("Team")=="Counter-Terrorists" and
		not X.blocked() and not (lp:GetAttribute("IsPlayerChatting")==true) and
		_combat_player(lp,character,humanoid,root)
	if not canRun then
		X.stopAutoDefuse(true)
		return
	end
	local bomb=X.bombState()
	if not bomb or bomb.defused or bomb.gone then
						X.stopAutoDefuse(false)
		return
	end
	if X.autoDefuseBomb and X.autoDefuseBomb~=bomb.model then
		X.stopAutoDefuse(true)
		return
	end
	local localDefusing=lp:GetAttribute("IsLocallyDefusingBomb")==true or
		lp:GetAttribute("IsDefusingBomb")==true
	local pending=X.autoDefuseHolding and
		now<(X.autoDefusePendingUntil or 0)
	if localDefusing then
		X.autoDefusePendingUntil=nil
		X.autoDefusePulseAt=nil
		pending=false
	end
	if bomb.claimed and not localDefusing and not pending then
		X.stopAutoDefuse(true)
		return
	end
	if X.autoDefuseHolding then
		if localDefusing then return end
		if pending then
			-- Some input runtimes miss the first Begin on the exact range edge.
			-- Reassert sparingly while waiting for the native acknowledgement.
			if now>=(X.autoDefusePulseAt or 0) and type(X.autoDefuseUse)=="table" and
				type(X.autoDefuseUse.Callback)=="function" then
				X.autoDefusePulseAt=now+0.14
				pcall(X.autoDefuseUse.Callback,Enum.UserInputState.Begin,{})
			end
			return
		end
		X.stopAutoDefuse(true)
		X.autoDefuseRetryAt=now+0.12
		return
	end
	if bomb.reachable and not bomb.claimed and
		now>=(X.autoDefuseRetryAt or 0) then
		X.startAutoDefuse(bomb)
	end
end
function _clock(seconds)
	seconds=math.max(seconds or 0,0)
	return string.format("%d:%04.1f",math.floor(seconds/60),seconds%60)
end
function X.bombCaption(state)
	local lines={}
	local away=""
	local camera=workspace.CurrentCamera
	local part=state.model.PrimaryPart or
		state.model:FindFirstChildWhichIsA("BasePart")
	if camera and part then
		away=string.format("   %.0fm",
			(part.Position-camera.CFrame.Position).Magnitude/3)
	end
	if state.defused then
		lines[1]="C4  DEFUSED"..away
	elseif state.gone then
		lines[1]="C4  GONE"
	else
		lines[1]="C4  ".._clock(state.left)..away
	end
	if not state.defused and not state.gone then
		if state.defuser then
			lines[#lines+1]=(state.defuser.DisplayName or state.defuser.Name)..
				(state.kit and "  +kit" or "  no kit")
			if state.doneAt then
				lines[#lines+1]=string.format("%.1fs left  %s",
					math.max(state.need-state.spent,0),
					state.inTime and "IN TIME" or "TOO LATE")
			end
		else
			lines[#lines+1]=state.claimed and "being defused"
				or (state.reachable and "nobody defusing" or "no defuser")
		end
	end
	return table.concat(lines,"\n"),#lines
end
function X.looksLikeBomb(name)
	local lower=string.lower(name)
	for _,word in ipairs(X.bombWords) do
		if string.find(lower,word,1,true) then return true end
	end
	return false
end
function X.looksLikeDrop(instance)
	if instance:IsA("Tool") then return true end
	if instance:IsA("BasePart") and X.isDroppedWeapon(instance) then return true end
	if instance:IsA("Model") then
		local part=instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart")
		if part and X.isDroppedWeapon(part) then return true end
	end
	local parent=instance.Parent
	local parentName=parent and string.lower(parent.Name) or ""
	if string.find(parentName,"drop",1,true) or string.find(parentName,"loose",1,true) then
		return true
	end
	local lower=string.lower(instance.Name)
	return string.find(lower,"dropped",1,true)~=nil
end
function X.stepWorldEsp()
	local drops=_xg("be")
	local bombOnly=_xg("bombesp")
	if not drops and not bombOnly then
		for instance,mark in pairs(X.worldMarks) do
			mark.gui:Destroy();X.worldMarks[instance]=nil
		end
		return
	end
	local now=tick()
	if now<X.worldScanAt then return end
	X.worldScanAt=now+X.backgroundInterval(X.perf.worldScan)
	for _,mark in pairs(X.worldMarks) do mark.seen=false end
	for _,model in ipairs(drops and X.collection:GetTagged("WeaponDropped") or {}) do
		if model.Parent then
			local named=model:GetAttribute("Weapon")
			if type(named)~="string" or named=="" then named=model.Name end
			X.worldMark(model,named,(named=="C4")
				and Color3.fromRGB(255,180,60) or Color3.fromRGB(200,200,120))
		end
	end
	local bomb=(drops or bombOnly) and X.bombState() or nil
	if bomb and bomb.model.Parent then
		local caption,lines=X.bombCaption(bomb)
		local colour=Color3.fromRGB(255,120,60)
		if bomb.defused then colour=Color3.fromRGB(120,230,140)
		elseif bomb.defuser then
			colour=bomb.inTime==false and Color3.fromRGB(255,90,90)
				or Color3.fromRGB(90,220,255)
		elseif bomb.left<10 then colour=Color3.fromRGB(255,70,70) end
		X.worldMark(bomb.model,caption,colour,lines)
	end
	for _,item in ipairs(drops and X.collection:GetTagged("Hostage") or {}) do
		if item.Parent then
			X.worldMark(item,"hostage",Color3.fromRGB(120,200,255))
		end
	end
	for instance,mark in pairs(X.worldMarks) do
		if not mark.seen or not instance.Parent then
			mark.gui:Destroy();X.worldMarks[instance]=nil
		end
	end
end
X.defuse=X.dock(X.mk("Frame",X.layer,{Name=X.rname(),Size=UDim2.fromOffset(330,68),
	Position=UDim2.new(1,-348,0,44),BackgroundColor3=cl.pn,
	BackgroundTransparency=0.12,BorderSizePixel=0,Visible=false,ZIndex=5,
	Active=true}),"top-right")
X.mk("UICorner",X.defuse,{CornerRadius=UDim.new(0,12)})
X.defuseStroke=X.mk("UIStroke",X.defuse,{Color=cl.ac,Transparency=0.38,
	Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
X.defuseGrip=X.mk("TextButton",X.defuse,{Size=UDim2.new(1,0,0,27),
	BackgroundColor3=cl.sf,BackgroundTransparency=0.28,BorderSizePixel=0,
	Text="Bomb status",Font=Enum.Font.GothamMedium,TextSize=12,
	TextColor3=cl.tx,TextXAlignment=Enum.TextXAlignment.Left,
	AutoButtonColor=false,ZIndex=7})
X.mk("UICorner",X.defuseGrip,{CornerRadius=UDim.new(0,12)})
X.mk("UIPadding",X.defuseGrip,{PaddingLeft=UDim.new(0,28),PaddingRight=UDim.new(0,12)})
X.defuseAccent=X.mk("Frame",X.defuse,{Size=UDim2.fromOffset(7,7),
	Position=UDim2.fromOffset(12,10),BackgroundColor3=cl.ac,BorderSizePixel=0,ZIndex=8})
X.mk("UICorner",X.defuseAccent,{CornerRadius=UDim.new(1,0)})
X.dragPanel(X.defuseGrip,X.defuse)
X.defuseText=X.txt(X.defuse,{Size=UDim2.new(1,-88,0,20),
	Position=UDim2.fromOffset(12,31),TextSize=11,TextColor3=cl.dm,ZIndex=6})
X.defuseTime=X.txt(X.defuse,{Size=UDim2.fromOffset(66,20),
	Position=UDim2.new(1,-78,0,31),TextSize=11,TextColor3=cl.dm,
	TextXAlignment=Enum.TextXAlignment.Right,ZIndex=6})
X.defuseBack=X.mk("Frame",X.defuse,{Size=UDim2.new(1,-24,0,4),
	Position=UDim2.fromOffset(12,57),BackgroundColor3=cl.sf,BorderSizePixel=0,
	ZIndex=6})
X.mk("UICorner",X.defuseBack,{CornerRadius=UDim.new(1,0)})
X.defuseFill=X.mk("Frame",X.defuseBack,{Size=UDim2.fromScale(0,1),
	BackgroundColor3=cl.ac,BorderSizePixel=0,ZIndex=7})
X.mk("UICorner",X.defuseFill,{CornerRadius=UDim.new(1,0)})
function X.attr(source,...)
	if not source then return nil end
	for _,name in ipairs({...}) do
		local ok,value=pcall(source.GetAttribute,source,name)
		if ok and value~=nil then return value end
	end
	return nil
end
function X.stepDefuse()
	if not _xg("di") then X.defuse.Visible=false;return end
	local bomb=X.bombState()
	if not bomb or bomb.gone then X.defuse.Visible=false;return end
	local title,detail,timeText="Bomb status","Waiting",""
	local fill,colour=0,cl.ac
	if bomb.defused then
		title="Bomb defused"
		detail="Round secured"
		timeText="Complete"
		fill=1
		colour=Color3.fromRGB(120,230,140)
	elseif bomb.defuser then
		title="Defusing · "..(bomb.defuser.DisplayName or bomb.defuser.Name)
		detail=bomb.kit and "Defuse kit equipped" or "Without a defuse kit"
		if bomb.doneAt then
			timeText=string.format("%.1f s",math.max(bomb.need-bomb.spent,0))
			detail=detail..(bomb.inTime and " · In time" or " · Too late")
			fill=bomb.progress or 0
		end
		colour=(bomb.inTime==false) and cl.dn or cl.ag
	else
		title="Bomb planted"
		detail=bomb.claimed and "Defuse in progress"
			or (bomb.reachable and "no defuser" or "out of reach")
		fill=1-math.clamp(bomb.left/math.max(bomb.fuse,1),0,1)
		if bomb.left<10 then colour=Color3.fromRGB(255,70,70) end
	end
	if not bomb.defused and timeText=="" then timeText=string.format("%.1f s",bomb.left) end
	X.defuseGrip.Text=title
	X.defuseText.Text=detail
	X.defuseTime.Text=timeText
	X.defuseFill.Size=UDim2.fromScale(math.clamp(fill,0,1),1)
	X.defuseFill.BackgroundColor3=colour
	X.defuseAccent.BackgroundColor3=colour
	X.defuseStroke.Color=colour
	X.defuse.Visible=true
end
X.infoFrame=0
function X.damageFor(part,distance,throughWall,armoured)
	local weapon=X.weapon
	local properties=type(weapon)=="table" and weapon.Properties
	if type(properties)~="table" then return nil end
	local table_=properties.DamagePerPart
	if type(table_)~="table" then return nil end
	local base=table_[part]
	if type(base)~="number" then return nil end
	local damage=base
	local falloff=tonumber(properties.RangeModifier)
	if falloff and falloff>0 and falloff<1 then
		damage=damage*(falloff^(math.max(distance,0)/100))
	end
	if armoured and (part=="Torso" or part=="Head") then
		local pierce=tonumber(properties.ArmorPenetration)
		if pierce then damage=damage*pierce end
	end
	if throughWall then
		local wall=tonumber(properties.WallbangMultiplier)
		if wall then damage=damage*wall end
	end
	return damage
end
function X.shotsToKill(character,humanoid,distance,throughWall,armoured)
	if not character then return nil end
	local body=X.damageFor("Torso",distance,throughWall,armoured)
	local head=X.damageFor("Head",distance,throughWall,armoured)
	if not body or body<=0 then return nil end
	local health=math.max(_health_of(character,humanoid),1)
	local bodyShots=math.ceil(health/body)
	local headShots=(head and head>0) and math.ceil(health/head) or nil
	return bodyShots,headShots,body,head
end
function X.readAmmo(player,character)
				local rawWeapon=X.attr(player,"CurrentEquipped","Weapon","EquippedWeapon",
		"CurrentWeapon","ActiveWeapon","EquippedItem")
		or X.attr(character,"CurrentEquipped","Weapon","EquippedWeapon",
			"CurrentWeapon","ActiveWeapon","EquippedItem")
	local weapon,packedAmmo,packedReserve
	if type(rawWeapon)=="table" then
		local properties=type(rawWeapon.Properties)=="table" and rawWeapon.Properties or nil
		weapon=rawWeapon.DisplayName or rawWeapon.Name or rawWeapon.WeaponName or
			rawWeapon.Weapon or rawWeapon.Identifier or
			(properties and (properties.DisplayName or properties.Name))
		packedAmmo=rawWeapon.Rounds or rawWeapon.Ammo or rawWeapon.CurrentAmmo
		packedReserve=rawWeapon.Capacity or rawWeapon.ReserveAmmo or rawWeapon.Reserve
	elseif typeof(rawWeapon)=="Instance" then
		weapon=rawWeapon.Name
	elseif type(rawWeapon)=="string" then
		local text=rawWeapon:match("^%s*(.-)%s*$")
		local decoded
		if text:sub(1,1)=="{" then
			local ok,value=pcall(a6.JSONDecode,a6,text)
			if ok and type(value)=="table" then decoded=value end
		end
		if decoded then
			local properties=type(decoded.Properties)=="table" and decoded.Properties or nil
			weapon=decoded.DisplayName or decoded.Name or decoded.WeaponName or
				decoded.Weapon or decoded.Identifier or
				(properties and (properties.DisplayName or properties.Name))
			packedAmmo=decoded.Rounds or decoded.Ammo or decoded.CurrentAmmo
			packedReserve=decoded.Capacity or decoded.ReserveAmmo or decoded.Reserve
		else
			weapon=text:match('"DisplayName"%s*:%s*"([^"]+)"') or
				text:match('"WeaponName"%s*:%s*"([^"]+)"') or
				text:match('"Name"%s*:%s*"([^"]+)"') or
				text:match('"Weapon"%s*:%s*"([^"]+)"')
			if not weapon and #text<=48 and not text:find("[{}]",1) then weapon=text end
		end
	end
	if type(weapon)=="table" then
		weapon=weapon.DisplayName or weapon.Name or weapon.WeaponName or
			weapon.Identifier
	end
	if weapon~=nil and (type(weapon)=="string" or type(weapon)=="number") then
		weapon=tostring(weapon):match("^%s*(.-)%s*$")
		if weapon=="" or #weapon>48 then weapon=nil end
	else
		weapon=nil
	end
	if not weapon then
		local tool=character:FindFirstChildOfClass("Tool")
		weapon=tool and tool.Name or nil
	end
				if not weapon then
		for _,model in ipairs(character:GetDescendants()) do
			if model:IsA("Model") then
				local named=X.attr(model,"Weapon","WeaponName","ItemName")
				if type(named)=="string" and named~="" then
					weapon=named
					break
				end
				local part=model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
				if part and X.group(part)=="WeaponModel" and model.Name~="" and
					model.Name~="Model" then
					weapon=model.Name
					break
				end
			end
		end
	end
	local ammo=X.attr(player,"Ammo","CurrentAmmo","MagazineAmmo","Rounds")
		or X.attr(character,"Ammo","CurrentAmmo","Rounds") or packedAmmo
	local reserve=X.attr(player,"ReserveAmmo","SpareAmmo","BackupAmmo")
		or X.attr(character,"ReserveAmmo","SpareAmmo","BackupAmmo") or packedReserve
	local function cleanCount(value)
		if type(value)=="number" then return value end
		if type(value)=="string" then
			local trimmed=value:match("^%s*(.-)%s*$")
			if trimmed:match("^%-?%d+%.?%d*$") and #trimmed<=12 then return trimmed end
		end
		return nil
	end
	ammo=cleanCount(ammo)
	reserve=cleanCount(reserve)
	return weapon,ammo,reserve
end
function X.stepInfo()
	local ammoOn=_xg("ea")
	local penOn=_xg("wb")
	local killOn=f.espdmg
	if not f.e or (not ammoOn and not penOn and not killOn) then
		for _,entry in pairs(_ec) do
			if entry.ammo then entry.ammo.Visible=false end
			if entry.pen then entry.pen.Visible=false end
			if entry.kill then entry.kill.Visible=false end
		end
		return
	end
	X.infoFrame=X.infoFrame+1
	local refresh=X.infoFrame%4==0
	if not refresh then return end
	local camera=workspace.CurrentCamera
	local fireCf=camera and ((X.fireCFrame and X.fireCFrame()) or camera.CFrame)
	local origin=fireCf and fireCf.Position or Vector3.zero
	local budget=4
			for _,entry in pairs(_ec) do
		entry.ammo.Visible=false
		entry.pen.Visible=false
		entry.kill.Visible=false
	end
	for _,scan in ipairs(X.plist) do
		local player=scan.player
		local character,root=scan.character,scan.root
		local entry=_ec[player]
		if entry and character and root and not scan.friendly then
			if ammoOn then
				local weapon,ammo,reserve=X.readAmmo(player,character)
				local text=weapon and tostring(weapon) or "?"
				if ammo~=nil then
					text=text.."  "..tostring(ammo)..
						(reserve~=nil and ("/"..tostring(reserve)) or "")
				end
				entry.ammo.Text=text
				entry.ammo.TextColor3=X.col(f.espdistc)
				entry.ammo.Visible=true
			end
			if penOn and budget>0 and camera then
				local bone=_xbone(character,"Torso")
				if bone then
					budget=budget-1
					local thickness,clear,walls=X.penetration(origin,bone.Position)
					local limit=math.max(tonumber(f.wbt) or 12,1)
					if clear and walls==0 then
						entry.pen.Text="CLEAR"
						entry.pen.TextColor3=Color3.fromRGB(120,255,150)
					elseif clear and thickness<=limit then
						entry.pen.Text=string.format("PEN %.1f/%d (%dw)",
							thickness,limit,walls)
						entry.pen.TextColor3=Color3.fromRGB(255,215,90)
					else
						entry.pen.Text=string.format("BLOCKED %.1f",thickness)
						entry.pen.TextColor3=Color3.fromRGB(235,90,90)
					end
					entry.pen.Visible=true
				end
			end
			if killOn then
				local range=(root.Position-origin).Magnitude
				local armoured=(X.attr(player,"Armor","Armour","ArmorValue") or 0)
				armoured=(type(armoured)=="number" and armoured>0) or armoured==true
				local body,head=X.shotsToKill(character,scan.humanoid,range,false,
					armoured)
				if body then
					entry.kill.Text=head and
						string.format("%d shots  |  hs %d",body,head)
						or string.format("%d shots",body)
					entry.kill.TextColor3=(body<=1) and Color3.fromRGB(255,90,90)
						or ((body<=2) and Color3.fromRGB(255,215,90) or cl.dm)
					entry.kill.Visible=true
				end
			end
		end
	end
end
X.lighting=game:GetService("Lighting")
X.supConns={}
X.supGuarded=setmetatable({},{__mode="k"})
function _sup_conn(connection)
	table.insert(X.supConns,connection)
	return connection
end
function X.dropSupConns()
	for index=#X.supConns,1,-1 do
		pcall(function() X.supConns[index]:Disconnect() end)
		X.supConns[index]=nil
	end
	X.supGuarded=setmetatable({},{__mode="k"})
end
function X.guardProp(instance,prop,wanted,active,violates)
	if typeof(instance)~="Instance" then return end
	local guarded=X.supGuarded[instance]
	if not guarded then guarded={};X.supGuarded[instance]=guarded end
	if guarded[prop] then return end
	guarded[prop]=true
	local function enforce()
		if not _on or not instance.Parent or not active() then return end
		local ok,current=pcall(function() return instance[prop] end)
		if ok and (not violates or violates(current)) then
									X.visRec.remember(instance,prop,current)
			X.visRec.set(instance,prop,wanted)
		end
	end
	enforce()
	local ok,signal=pcall(function() return instance:GetPropertyChangedSignal(prop) end)
	if ok and signal then _sup_conn(signal:Connect(enforce)) end
end
function X.voxelValue(kind)
	local mode=(kind=="smoke") and f.nsmmode or f.nmomode
	return (mode=="fade") and 0.85 or 1
end
function X.wantVoxel(kind)
	if kind=="smoke" then return f.nsm end
	return f.nmo
end
function X.suppressVoxelItem(item,kind)
	if not X.wantVoxel(kind) then return end
	local mode=(kind=="smoke") and f.nsmmode or f.nmomode
	local value=X.voxelValue(kind)
	if item:IsA("BasePart") then
		X.visRec.set(item,"LocalTransparencyModifier",value)
	elseif item:IsA("ParticleEmitter") then
												local alpha=(mode=="fade") and 0.9 or 1
		X.guardProp(item,"Transparency",NumberSequence.new(alpha),function()
			return X.wantVoxel(kind)
		end,function(current)
			return typeof(current)~="NumberSequence" or
				current.Keypoints[1].Value<alpha-0.001
		end)
		if mode=="hide" then
			X.guardProp(item,"Size",NumberSequence.new(0),function()
				return X.wantVoxel(kind) and
					((kind=="smoke" and f.nsmmode) or f.nmomode)=="hide"
			end,function(current)
				return typeof(current)~="NumberSequence" or
					current.Keypoints[1].Value>0.001
			end)
		end
		pcall(function() item:Clear() end)
	elseif item:IsA("Beam") or item:IsA("Trail") then
		if mode=="hide" then
			X.guardProp(item,"Enabled",false,function()
				return X.wantVoxel(kind) and
					((kind=="smoke" and f.nsmmode) or f.nmomode)=="hide"
			end,function(current) return current~=false end)
		else
			X.visRec.set(item,"Transparency",NumberSequence.new(0.85))
		end
	elseif item:IsA("Light") and mode=="hide" then
		X.guardProp(item,"Enabled",false,function()
			return X.wantVoxel(kind) and
				((kind=="smoke" and f.nsmmode) or f.nmomode)=="hide"
		end,function(current) return current~=false end)
	end
end
function X.hideVoxelFolder(folder,kind)
	if not X.wantVoxel(kind) then return end
	X.suppressVoxelItem(folder,kind)
	for _,item in ipairs(folder:GetDescendants()) do
		X.suppressVoxelItem(item,kind)
	end
	_sup_conn(folder.DescendantAdded:Connect(function(item)
		if _on and X.wantVoxel(kind) then X.suppressVoxelItem(item,kind) end
	end))
end
function X.considerDebris(child)
	local name=child.Name
	if string.sub(name,1,11)=="VoxelSmoke_" or name=="SmokeVoxel" then
		X.hideVoxelFolder(child,"smoke")
	elseif string.sub(name,1,10)=="VoxelFire_" then
		X.hideVoxelFolder(child,"fire")
	end
end
function X.considerFlashGui(child)
	if not f.nf then return end
	if child:IsA("ScreenGui") and (child.Name=="FlashbangEffect" or
		child.Name=="FlashScreenshot") then
		if f.nfmode=="dim" then
			local function dim(item)
				if item:IsA("Frame") then
					X.guardProp(item,"BackgroundTransparency",0.88,function()
						return f.nf and f.nfmode=="dim"
					end,function(current) return current<0.88 end)
				elseif item:IsA("ImageLabel") then
					X.guardProp(item,"ImageTransparency",0.88,function()
						return f.nf and f.nfmode=="dim"
					end,function(current) return current<0.88 end)
				end
			end
			for _,item in ipairs(child:GetDescendants()) do dim(item) end
			_sup_conn(child.DescendantAdded:Connect(function(item)
				if _on and f.nf and f.nfmode=="dim" then dim(item) end
			end))
		else
			X.guardProp(child,"Enabled",false,function()
				return f.nf and f.nfmode=="hide"
			end,function(current) return current~=false end)
		end
	end
end
function X.considerFlashLight(child)
	if not f.nf then return end
	if child:IsA("ColorCorrectionEffect") and child.Name=="FlashbangColorCorrection" then
		if f.nfmode=="dim" then
			X.guardProp(child,"Brightness",0.1,function()
				return f.nf and f.nfmode=="dim"
			end,function(current) return current>0.1 end)
			X.guardProp(child,"Saturation",-0.1,function()
				return f.nf and f.nfmode=="dim"
			end,function(current) return current< -0.1 end)
		else
			X.guardProp(child,"Enabled",false,function()
				return f.nf and f.nfmode=="hide"
			end,function(current) return current~=false end)
		end
	end
end
function X.sweepSuppression()
	local debris=workspace:FindFirstChild("Debris")
	if debris then
		for _,child in ipairs(debris:GetChildren()) do X.considerDebris(child) end
	end
	local playerGui=lp:FindFirstChildOfClass("PlayerGui")
	if playerGui then
		for _,child in ipairs(playerGui:GetChildren()) do X.considerFlashGui(child) end
	end
	for _,child in ipairs(X.lighting:GetChildren()) do X.considerFlashLight(child) end
end
function X.stepSuppress()
	local active=f.nf or f.nsm or f.nmo
	if not active then
		if X.supKey then
			X.dropSupConns()
			X.visRec.restore()
			X.supKey=nil
		end
		return
	end
	local key=(f.nf and "f"..f.nfmode or "")..(f.nsm and "s"..f.nsmmode or "")..
		(f.nmo and "m"..f.nmomode or "")
	if key==X.supKey then return end
		X.dropSupConns()
	X.visRec.restore()
	X.supKey=key
	X.sweepSuppression()
	local debris=workspace:FindFirstChild("Debris")
	if debris then
		_sup_conn(debris.ChildAdded:Connect(function(child)
			if _on then X.considerDebris(child) end
		end))
	else
		_sup_conn(workspace.ChildAdded:Connect(function(child)
			if _on and child.Name=="Debris" then X.supKey=nil end
		end))
	end
	local playerGui=lp:FindFirstChildOfClass("PlayerGui")
	if playerGui then
		_sup_conn(playerGui.ChildAdded:Connect(function(child)
			if _on then X.considerFlashGui(child) end
		end))
	end
	_sup_conn(X.lighting.ChildAdded:Connect(function(child)
		if _on then X.considerFlashLight(child) end
	end))
	X.log("INFO","suppression armed: "..key)
end
X.armNames={
	["left arm"]=true,["right arm"]=true,["arm"]=true,
	["left hand"]=true,["right hand"]=true,["hand"]=true,
	["sleeve"]=true,["sleeves"]=true,
	["forearm"]=true,["left forearm"]=true,["right forearm"]=true,
}
X.gloveNames={
	["glove"]=true,["gloves"]=true,["left glove"]=true,["right glove"]=true,
	["wrap"]=true,["wraps"]=true,["cuff"]=true,["cuffs"]=true,
}
X.armModelWords={"sleeve"}
X.gloveModelWords={"glove","wrap"}
function X.namedArm(name)
	return X.armNames[string.lower(name)]==true
end
function X.namedGlove(name)
	return X.gloveNames[string.lower(name)]==true
end
function X.partInNamedModel(part,words)
	local model=part:FindFirstAncestorOfClass("Model")
	while model do
		local lower=string.lower(model.Name)
		for _,word in ipairs(words) do
			if string.find(lower,word,1,true) then return true end
		end
		model=model:FindFirstAncestorOfClass("Model")
	end
	return false
end
function X.isGlovePart(part)
	return X.namedGlove(part.Name) or X.partInNamedModel(part,X.gloveModelWords)
end
function X.isArmPart(part)
	return X.namedArm(part.Name) or X.partInNamedModel(part,X.armModelWords)
end
function X.viewmodelRoots(out)
	table.clear(out)
	local camera=workspace.CurrentCamera
	if not camera then return out end
	for _,item in ipairs(camera:GetChildren()) do
		if item:IsA("Model") then
			local part=item:FindFirstChildWhichIsA("BasePart",true)
			if part and X.isViewmodelPart(part) then out[#out+1]=item end
		elseif item:IsA("BasePart") and X.isViewmodelPart(item) then
			out[#out+1]=item
		end
	end
	return out
end
X.skinSelections={}
X.skinWear="Factory New"
X.skinDiag={}
X.skinFactoryModule=nil
X.skinFactoryOriginal={}
X.skinFactoryHooked=false
X.skinDirty=false
X.skinViewmodelModule=nil
X.skinViewmodelOriginal={}
X.skinViewmodelHooked=false
X.skinViewmodelApplied=setmetatable({},{__mode="k"})
X.skinViewmodelAppliedModel=setmetatable({},{__mode="k"})
X.skinViewmodelRetry=setmetatable({},{__mode="k"})
X.skinViewmodelRebuilding=setmetatable({},{__mode="k"})
X.skinKnownViewmodels=setmetatable({},{__mode="k"})
X.skinPreviewSignature=nil
X.skinPreviewModel=nil
X.skinPreviewPanel=nil
X.skinPreviewViewport=nil
X.skinPreviewWorld=nil
X.skinPreviewCamera=nil
X.skinPreviewInfo=nil
X.skinPreviewContext=nil
X.skinPreviewRequested=false
X.skinPreviewDeadline=0
X.viewmodelLookMaterials={
    "Off","Plastic","Smooth Plastic","Neon","Wireframe","Glass","Ghost",
    "Chroma","Metal","Chrome","Hologram","Ice","Diamond","Carbon","Marble",
    "ForceField","Diamond Plate","Corroded Metal","Granite","Slate","Wood",
    "Cracked Lava","Glacier","Foil",
}
X.viewmodelLookBoxes=setmetatable({},{__mode="k"})
X.viewmodelLookBucketAttr=X.rname()
function X.viewmodelLookConfigured()
    return (f.vmwmat and f.vmwmat~="Off") or f.vmwcoloron==true
        or (f.vmamat and f.vmamat~="Off") or f.vmacoloron==true
        or (f.vmgmat and f.vmgmat~="Off") or f.vmgcoloron==true
        or (f.vmkmat and f.vmkmat~="Off") or f.vmkcoloron==true
end
function X.viewmodelLookActive()
    return f.vmlook==true and X.viewmodelLookConfigured()
end
function X.viewmodelLookDynamic()
    return X.viewmodelLookActive() and
        (f.vmwmat=="Chroma" or f.vmamat=="Chroma" or
            f.vmgmat=="Chroma" or f.vmkmat=="Chroma")
end
function X.viewmodelLookSignature()
    return table.concat({
        tostring(f.vmlook),
        tostring(f.vmwmat),tostring(f.vmwcoloron),tostring(f.vmwcolor),
        tostring(f.vmamat),tostring(f.vmacoloron),tostring(f.vmacolor),
        tostring(f.vmgmat),tostring(f.vmgcoloron),tostring(f.vmgcolor),
        tostring(f.vmkmat),tostring(f.vmkcoloron),tostring(f.vmkcolor),
    },"|")
end
function X.viewmodelLookIsKnifeName(name)
    if X.isStockKnifeName and X.isStockKnifeName(name) then return true end
    for _,knifeName in ipairs(X.knifeNames or {}) do
        if knifeName==name then return true end
    end
    return false
end
function X.viewmodelLookBucket(vm,part)
            if X.isGlovePart(part) then return "gloves" end
    if X.isArmPart(part) then return "arms" end
    local tagged=nil
    pcall(function() tagged=part:GetAttribute(X.viewmodelLookBucketAttr) end)
    if tagged=="arms" or tagged=="gloves" or tagged=="knife" or tagged=="weapon" then return tagged end
    local ancestor=part:FindFirstAncestorOfClass("Model")
    while ancestor do
        pcall(function() tagged=ancestor:GetAttribute(X.viewmodelLookBucketAttr) end)
        if tagged=="arms" or tagged=="gloves" or tagged=="knife" or tagged=="weapon" then return tagged end
        ancestor=ancestor:FindFirstAncestorOfClass("Model")
    end
    if type(vm)=="table" then
        local weapon=vm.Weapon or vm.CameraModelWeapon
        if X.viewmodelLookIsKnifeName(weapon) then return "knife" end
    end
    return "weapon"
end
function X.viewmodelTagBucket(model,bucket)
    if typeof(model)~="Instance" then return end
    pcall(function() model:SetAttribute(X.viewmodelLookBucketAttr,bucket) end)
    for _,item in ipairs(model:GetDescendants()) do
        if item:IsA("BasePart") or item:IsA("Model") then
            pcall(function() item:SetAttribute(X.viewmodelLookBucketAttr,bucket) end)
        end
    end
end
function X.viewmodelLookConfig(bucket)
    if bucket=="arms" then
        return f.vmamat or "Off",f.vmacoloron==true,X.col(f.vmacolor)
    elseif bucket=="gloves" then
        return f.vmgmat or "Off",f.vmgcoloron==true,X.col(f.vmgcolor)
    elseif bucket=="knife" then
        return f.vmkmat or "Off",f.vmkcoloron==true,X.col(f.vmkcolor)
    end
    return f.vmwmat or "Off",f.vmwcoloron==true,X.col(f.vmwcolor)
end
function X.viewmodelLookEligible(part)
    if not part or not part:IsA("BasePart") then return false end
        local ok,transparency=pcall(function() return part.Transparency end)
    if ok and transparency>=0.94 then return false end
    local lower=string.lower(part.Name)
    if lower=="humanoidrootpart" or lower=="root" or lower=="camera" then return false end
    return true
end
function X.viewmodelStripTextures(part)
    for _,child in ipairs(part:GetChildren()) do
        if child:IsA("SurfaceAppearance") or child:IsA("Decal") or child:IsA("Texture") then
            pcall(function() child:Destroy() end)
        end
    end
    if part:IsA("MeshPart") then
        pcall(function() part.TextureID="" end)
    end
            pcall(function() part.MaterialVariant="" end)
end
function X.viewmodelSetMaterial(part,name,fallback)
    local material=nil
    pcall(function() material=Enum.Material[name] end)
    if material==nil then material=fallback or Enum.Material.SmoothPlastic end
    pcall(function() part.Material=material end)
end
function X.viewmodelClearPartFx(part)
    for _,suffix in ipairs({".wire",".fx"}) do
        local obj=part:FindFirstChild(X.tag..suffix)
        if obj then pcall(function() obj:Destroy() end) end
    end
end
function X.viewmodelHighlight(part,suffix,color,fillTransparency,outlineTransparency)
    local name=X.tag..suffix
    local old=part:FindFirstChild(name)
    if old and not old:IsA("Highlight") then
        pcall(function() old:Destroy() end)
        old=nil
    end
    local h=old
    if not h then
                        local model=part:FindFirstAncestorOfClass("Model")
        if model then
            local ours=0
            for _,desc in ipairs(model:GetDescendants()) do
                if desc:IsA("Highlight") and string.sub(desc.Name,1,#X.tag)==X.tag then
                    ours=ours+1
                end
            end
            if ours>=24 then return nil end
        end
		h=X.own(Instance.new("Highlight"))
        h.Name=name
        h.Adornee=part
        h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
        h.Parent=part
    end
    h.FillColor=color
    h.OutlineColor=color
    h.FillTransparency=fillTransparency
    h.OutlineTransparency=outlineTransparency
    return h
end
function X.viewmodelApplyPreset(part,preset,colorEnabled,color)
    if not X.viewmodelLookEligible(part) then return false end
    local active=preset~="Off" or colorEnabled
    if not active then return false end
    X.viewmodelClearPartFx(part)
                X.viewmodelStripTextures(part)
    if colorEnabled and preset~="Chroma" then
        pcall(function() part.Color=color end)
    end
    local fxColor=colorEnabled and color or part.Color
    if preset=="Off" then
        return true
    elseif preset=="Plastic" then
        X.viewmodelSetMaterial(part,"Plastic",Enum.Material.SmoothPlastic)
        pcall(function() part.Reflectance=0;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Smooth Plastic" then
        X.viewmodelSetMaterial(part,"SmoothPlastic",Enum.Material.SmoothPlastic)
                pcall(function() part.Reflectance=0.24;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Neon" then
        X.viewmodelSetMaterial(part,"Neon",Enum.Material.Neon)
        pcall(function() part.Reflectance=0;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Glass" then
        X.viewmodelSetMaterial(part,"Glass",Enum.Material.Glass)
        pcall(function() part.Reflectance=0.18;part.Transparency=math.max(part.Transparency,0.24) end)
    elseif preset=="Ghost" then
        X.viewmodelSetMaterial(part,"ForceField",Enum.Material.Glass)
        pcall(function() part.Reflectance=0;part.Transparency=math.max(part.Transparency,0.68) end)
    elseif preset=="Chroma" then
        X.viewmodelSetMaterial(part,"Neon",Enum.Material.Neon)
        pcall(function() part.Reflectance=0;part.Transparency=math.min(part.Transparency,0.03) end)
    elseif preset=="Metal" then
        X.viewmodelSetMaterial(part,"Metal",Enum.Material.Metal)
        pcall(function() part.Reflectance=0.14;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Chrome" then
        X.viewmodelSetMaterial(part,"Metal",Enum.Material.Metal)
        pcall(function() part.Reflectance=0.88;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Hologram" then
        X.viewmodelSetMaterial(part,"ForceField",Enum.Material.Neon)
        pcall(function() part.Reflectance=0.08;part.Transparency=math.max(part.Transparency,0.34) end)
        pcall(X.viewmodelHighlight,part,".fx",fxColor,0.84,0.18)
    elseif preset=="Ice" then
        X.viewmodelSetMaterial(part,"Ice",Enum.Material.Glass)
        pcall(function() part.Reflectance=0.16;part.Transparency=math.max(part.Transparency,0.18) end)
    elseif preset=="Diamond" then
        X.viewmodelSetMaterial(part,"Glass",Enum.Material.Glass)
        pcall(function() part.Reflectance=0.82;part.Transparency=math.max(part.Transparency,0.08) end)
        pcall(X.viewmodelHighlight,part,".fx",fxColor,1,0.42)
    elseif preset=="Carbon" then
                        X.viewmodelSetMaterial(part,"DiamondPlate",Enum.Material.Metal)
        pcall(function() part.Reflectance=0.05;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Marble" then
        X.viewmodelSetMaterial(part,"Marble",Enum.Material.SmoothPlastic)
        pcall(function() part.Reflectance=0.10;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="ForceField" then
        X.viewmodelSetMaterial(part,"ForceField",Enum.Material.Neon)
        pcall(function() part.Reflectance=0;part.Transparency=math.max(part.Transparency,0.16) end)
    elseif preset=="Diamond Plate" then
        X.viewmodelSetMaterial(part,"DiamondPlate",Enum.Material.Metal)
        pcall(function() part.Reflectance=0.18;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Corroded Metal" then
        X.viewmodelSetMaterial(part,"CorrodedMetal",Enum.Material.Metal)
        pcall(function() part.Reflectance=0.04;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Granite" then
        X.viewmodelSetMaterial(part,"Granite",Enum.Material.SmoothPlastic)
        pcall(function() part.Reflectance=0.02;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Slate" then
        X.viewmodelSetMaterial(part,"Slate",Enum.Material.SmoothPlastic)
        pcall(function() part.Reflectance=0.02;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Wood" then
        X.viewmodelSetMaterial(part,"Wood",Enum.Material.SmoothPlastic)
        pcall(function() part.Reflectance=0;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Cracked Lava" then
        X.viewmodelSetMaterial(part,"CrackedLava",Enum.Material.Neon)
        pcall(function() part.Reflectance=0;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Glacier" then
        X.viewmodelSetMaterial(part,"Glacier",Enum.Material.Ice)
        pcall(function() part.Reflectance=0.14;part.Transparency=math.max(part.Transparency,0.10) end)
    elseif preset=="Foil" then
        X.viewmodelSetMaterial(part,"Foil",Enum.Material.Metal)
        pcall(function() part.Reflectance=0.50;part.Transparency=math.min(part.Transparency,0.02) end)
    elseif preset=="Wireframe" then
                        X.viewmodelSetMaterial(part,"SmoothPlastic",Enum.Material.SmoothPlastic)
        pcall(function() part.Reflectance=0;part.Transparency=math.max(part.Transparency,0.72) end)
        pcall(X.viewmodelHighlight,part,".wire",fxColor,1,0)
    end
    return true
end
function X.viewmodelLookRoots(vm)
    local roots={}
    local seen={}
    local function add(obj)
        if typeof(obj)=="Instance" and obj.Parent and not seen[obj] then
            seen[obj]=true;roots[#roots+1]=obj
        end
    end
    if type(vm)=="table" then
        add(vm.Model)
        add(vm.LargeWeaponModel)
        add(vm.SmallWeaponModel)
    end
    return roots
end
function X.applyViewmodelLook(vm)
    if not X.viewmodelLookActive() or type(vm)~="table" then return 0 end
    local changed=0
    local seen={}
    for _,root in ipairs(X.viewmodelLookRoots(vm)) do
        local objects={root}
        for _,desc in ipairs(root:GetDescendants()) do objects[#objects+1]=desc end
        for _,part in ipairs(objects) do
            if part:IsA("BasePart") and not seen[part] then
                seen[part]=true
                local bucket=X.viewmodelLookBucket(vm,part)
                local preset,colorEnabled,color=X.viewmodelLookConfig(bucket)
                if X.viewmodelApplyPreset(part,preset,colorEnabled,color) then changed=changed+1 end
            end
        end
    end
    return changed
end
function X.applyViewmodelLookBucketToModel(model,bucket)
    if not X.viewmodelLookActive() or typeof(model)~="Instance" then return 0 end
    X.viewmodelTagBucket(model,bucket)
    local preset,colorEnabled,color=X.viewmodelLookConfig(bucket)
    if preset=="Off" and not colorEnabled then return 0 end
    local changed=0
    local objects={model}
    for _,desc in ipairs(model:GetDescendants()) do objects[#objects+1]=desc end
    for _,part in ipairs(objects) do
        if part:IsA("BasePart") and X.viewmodelApplyPreset(part,preset,colorEnabled,color) then
            changed=changed+1
        end
    end
    return changed
end
function X.applyViewmodelLookToFactoryModel(model,weapon)
    if not X.viewmodelLookActive() or typeof(model)~="Instance" then return 0 end
    local bucket=X.viewmodelLookIsKnifeName(weapon) and "knife" or "weapon"
    return X.applyViewmodelLookBucketToModel(model,bucket)
end
function X.stepViewmodelChroma(vm)
    if not X.viewmodelLookDynamic() or type(vm)~="table" then return end
    local base=(os.clock()*0.16)%1
    local index=0
    local seen={}
    for _,root in ipairs(X.viewmodelLookRoots(vm)) do
        local objects={root}
        for _,desc in ipairs(root:GetDescendants()) do objects[#objects+1]=desc end
        for _,part in ipairs(objects) do
            if part:IsA("BasePart") and not seen[part] and X.viewmodelLookEligible(part) then
                seen[part]=true
                local bucket=X.viewmodelLookBucket(vm,part)
                local preset=X.viewmodelLookConfig(bucket)
                if preset=="Chroma" then
                    index=index+1
                    local color=Color3.fromHSV((base+index*0.021)%1,0.9,1)
                    pcall(function() part.Color=color end)
                end
            end
        end
    end
end
X.viewmodelLookCameraConn=nil
X.viewmodelLookCharacterConn=nil
X.viewmodelLookCameraChangedConn=nil
function X.reapplyKnownViewmodelLooks(reason)
    if not X.viewmodelLookActive() then return 0 end
    local changed=0
    for vm in pairs(X.skinKnownViewmodels) do
        if type(vm)=="table" and vm.Model then
            local ok,count=pcall(X.applyViewmodelLook,vm)
            if ok and type(count)=="number" and count>0 then
                X.skinViewmodelApplied[vm]=X.skinViewmodelSignature(vm)
                X.skinViewmodelAppliedModel[vm]=vm.Model
                changed=changed+count
            end
        end
    end
    return changed
end
function X.queueViewmodelLookReapply()
    if not X.viewmodelLookActive() then return end
                    _defer(function()
        if _on and X.viewmodelLookActive() then pcall(X.reapplyKnownViewmodelLooks,"defer") end
    end)
    for _,delayTime in ipairs({0.08,0.22,0.55}) do
        _delay(delayTime,function()
            if X.viewmodelLookActive() then pcall(X.reapplyKnownViewmodelLooks,"retry") end
        end)
    end
end
function X.bindViewmodelLookCamera()
    if X.viewmodelLookCameraConn then
        pcall(function() X.viewmodelLookCameraConn:Disconnect() end)
        X.viewmodelLookCameraConn=nil
    end
    local camera=workspace.CurrentCamera
    if not camera then return end
    X.viewmodelLookCameraConn=camera.ChildAdded:Connect(function(child)
        if not _on or not X.viewmodelLookActive() or not child:IsA("Model") then return end
        X.queueViewmodelLookReapply()
    end)
end
function X.installViewmodelLookLifecycle()
    if X.viewmodelLookCharacterConn or X.viewmodelLookCameraChangedConn then return end
    X.viewmodelLookCharacterConn=lp.CharacterAdded:Connect(function()
        if not _on or not X.viewmodelLookActive() then return end
        X.queueViewmodelLookReapply()
    end)
    X.viewmodelLookCameraChangedConn=workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        if not _on then return end
        X.bindViewmodelLookCamera()
        if X.viewmodelLookActive() then X.queueViewmodelLookReapply() end
    end)
    X.bindViewmodelLookCamera()
end
function X.dropViewmodelLookLifecycle()
    for _,key in ipairs({"viewmodelLookCameraConn","viewmodelLookCharacterConn","viewmodelLookCameraChangedConn"}) do
        local connection=X[key]
        if connection then pcall(function() connection:Disconnect() end) end
        X[key]=nil
    end
end
function X.refreshViewmodelLooks()
    local active=X.viewmodelLookActive()
    if active then
                                X.installSkinHooks()
        X.installSkinViewmodelHook()
        X.installViewmodelLookLifecycle()
    else
        X.dropViewmodelLookLifecycle()
    end
    if X.skinViewmodelHooked then
        for vm in pairs(X.skinKnownViewmodels) do
            if type(vm)=="table" and vm.IsEquipped==true then
                X.skinViewmodelApplied[vm]=nil
                X.skinViewmodelAppliedModel[vm]=nil
                pcall(X.rebuildSkinViewmodel,vm,"look-now|"..X.skinViewmodelSignature(vm))
            end
        end
    end
    if active then X.queueViewmodelLookReapply() end
    if not active and not f.skin then
        if X.skinFactoryHooked then
            X.restoreSkinHooks()
        elseif not f.knife and not X.handsFovActive() then
            X.restoreSkinViewmodelHook()
        end
    end
end
X.skinIgnored={
    ["HE Grenade"]=true,["Incendiary Grenade"]=true,["Molotov"]=true,
    ["Smoke Grenade"]=true,["Flashbang"]=true,["Decoy Grenade"]=true,
    ["C4"]=true,["CT Glove"]=true,["T Glove"]=true,
}
function _skin_diag(key,level,message)
    if X.skinDiag[key] then return end
    X.skinDiag[key]=true
    pcall(function() X.log(level or "INFO",message) end)
end
function X.assets()
    local direct=a5:FindFirstChild("Assets")
    if direct then return direct end
    local root=_ns()
    direct=root and root:FindFirstChild("Assets")
    if direct then return direct end
    for _,child in ipairs(a5:GetChildren()) do
        local assets=child:FindFirstChild("Assets")
        if assets then return assets end
    end
    return nil
end
function X.skinsRoot()
    local assets=X.assets()
    return assets and assets:FindFirstChild("Skins") or nil
end
function X.dropCovers()
    pcall(function() X.coverRec.restore() end)
end
function X.skinFolder(weapon)
    local root=X.skinsRoot()
    return root and weapon and root:FindFirstChild(weapon) or nil
end
function X.skinOptions(weapon,includeStock)
    local folder=X.skinFolder(weapon)
    local list={}
    if includeStock~=false then list[#list+1]="Stock" end
    if folder then
        for _,skin in ipairs(folder:GetChildren()) do list[#list+1]=skin.Name end
    end
    table.sort(list,function(a,b)
        if a=="Stock" then return b~="Stock" end
        if b=="Stock" then return false end
        return string.lower(a)<string.lower(b)
    end)
    return list
end
function X.skinWeapons()
    local root=X.skinsRoot()
    local assets=X.assets()
    local weapons=assets and assets:FindFirstChild("Weapons")
    local list={}
    if root and weapons then
        for _,folder in ipairs(root:GetChildren()) do
            local asset=weapons:FindFirstChild(folder.Name)
            local camera=asset and asset:FindFirstChild("Camera")
            if not X.skinIgnored[folder.Name] and folder.Name~="Sports Gloves"
                and camera and camera:IsA("Model") then
                list[#list+1]=folder.Name
            end
        end
    end
    table.sort(list,function(a,b) return string.lower(a)<string.lower(b) end)
    return list
end
function X.skinSelected(weapon)
    if not weapon or weapon=="" then return "Stock" end
    return X.skinSelections[weapon] or "Stock"
end
function X.skinSource(weapon,skin)
    if not weapon or not skin or skin=="Stock" then return nil end
    local folder=X.skinFolder(weapon)
    local skinType=folder and folder:FindFirstChild(skin)
    local cameraFolder=skinType and skinType:FindFirstChild("Camera")
    if not cameraFolder then return nil end
    return cameraFolder:FindFirstChild(X.skinWear)
        or cameraFolder:FindFirstChild("Factory New")
        or cameraFolder:GetChildren()[1]
end
function X.applySkinFolderToClone(model,source)
    if not model or not source then return 0 end
    local changed=0
    for _,appearance in ipairs(source:GetChildren()) do
        if appearance:IsA("SurfaceAppearance") then
            for _,part in ipairs(model:GetDescendants()) do
                if part:IsA("MeshPart") and part.Name==appearance.Name then
                    local existing=part:FindFirstChildOfClass("SurfaceAppearance")
                    if existing then existing:Destroy() end
                    appearance:Clone().Parent=part
                    changed=changed+1
                end
            end
        end
    end
    return changed
end
function X.skinApplicationEnabled(weapon)
    if f.skin then return true end
    return f.knife==true and weapon~=nil and weapon==f.knifepick
end
function X.applySelectedSkinToClone(model,weapon)
    if not X.skinApplicationEnabled(weapon) or not model or not weapon then return 0 end
    local skin=X.skinSelected(weapon)
    if skin=="Stock" then return 0 end
    local source=X.skinSource(weapon,skin)
    if not source then
        _skin_diag("missing:"..weapon..":"..skin,"WARN",
            "skin factory: source missing for "..weapon.." / "..skin)
        return 0
    end
    return X.applySkinFolderToClone(model,source)
end
function X.rememberSkinViewmodel(vm)
    if type(vm)~="table" then return false end
    if type(vm.WeaponComponent)~="table" and typeof(vm.Model)~="Instance" then
        return false
    end
    X.skinKnownViewmodels[vm]=true
    return true
end
function X.captureCurrentSkinViewmodels()
    local found=0
    local seen={}
    local function add(vm)
        if type(vm)=="table" and not seen[vm] then
            seen[vm]=true
            if X.rememberSkinViewmodel(vm) then found=found+1 end
        end
    end
    local weapon=X.weapon
    if type(weapon)=="table" then add(weapon.Viewmodel) end
    local controller=X.inventoryController
    if type(controller)~="table" then
        local module=_child(_ns(),"Controllers","InventoryController")
        local ok,value=M.safeRequire(module)
        if ok and type(value)=="table" then
            controller=value
            X.inventoryController=value
        end
    end
    if type(controller)=="table" and type(controller.getCurrentInventory)=="function" then
        local ok,inventory=pcall(controller.getCurrentInventory)
        if ok and type(inventory)=="table" then
            for _,item in pairs(inventory) do
                if type(item)=="table" then add(item.Viewmodel) end
            end
        end
    end
    return found
end
function X.applySkinDirectToViewmodel(vm)
    if type(vm)~="table" then return 0 end
    local weapon=vm.CameraModelWeapon or vm.Weapon
    if not weapon or not X.skinApplicationEnabled(weapon) then return 0 end
    local changed=0
    local seen={}
    for _,model in ipairs({vm.Model,vm.LargeWeaponModel,vm.SmallWeaponModel}) do
        if typeof(model)=="Instance" and model.Parent and not seen[model] then
            seen[model]=true
            changed=changed+X.applySelectedSkinToClone(model,weapon)
        end
    end
    return changed
end
function X.ensureSkinPreviewUI()
    if X.skinPreviewPanel and X.skinPreviewPanel.Parent then return true end
    if not X.layer then return false end
    local panel=X.mk("Frame",X.layer,{Name=X.rname(),
        Size=UDim2.fromOffset(326,238),
        Position=UDim2.new(1,-344,0,58),
        BackgroundColor3=cl.bg,BackgroundTransparency=0.08,
        BorderSizePixel=0,Visible=false,ZIndex=18,Active=true})
    X.mk("UICorner",panel,{CornerRadius=UDim.new(0,10)})
    local stroke=X.mk("UIStroke",panel,{Color=cl.ln,Transparency=0.15})
    local grip=X.mk("TextButton",panel,{Size=UDim2.new(1,0,0,28),
        BackgroundColor3=cl.sh,BackgroundTransparency=0.35,BorderSizePixel=0,
        Text="Skin Preview",Font=Enum.Font.GothamBold,TextSize=12,
        TextColor3=cl.tx,AutoButtonColor=false,ZIndex=20})
    X.mk("UICorner",grip,{CornerRadius=UDim.new(0,10)})
    local viewport=X.mk("ViewportFrame",panel,{
        Size=UDim2.new(1,-12,1,-60),Position=UDim2.fromOffset(6,32),
        BackgroundColor3=Color3.fromRGB(7,8,11),
        BackgroundTransparency=0.05,BorderSizePixel=0,ZIndex=19,
        Ambient=Color3.fromRGB(165,165,175),
        LightColor=Color3.fromRGB(255,255,255),
        LightDirection=Vector3.new(-0.7,-0.8,-1)})
    X.mk("UICorner",viewport,{CornerRadius=UDim.new(0,8)})
    local world=X.mk("WorldModel",viewport,{})
    local camera=X.mk("Camera",viewport,{FieldOfView=34})
    viewport.CurrentCamera=camera
    local info=X.txt(panel,{Size=UDim2.new(1,-12,0,20),
        Position=UDim2.new(0,6,1,-24),Text="",TextColor3=cl.dm,
        TextSize=10,TextXAlignment=Enum.TextXAlignment.Center,ZIndex=20})
    X.skinPreviewPanel=panel
    X.skinPreviewGrip=grip
    X.skinPreviewStroke=stroke
    X.skinPreviewViewport=viewport
    X.skinPreviewWorld=world
    X.skinPreviewCamera=camera
    X.skinPreviewInfo=info
    X.dragPanel(grip,panel)
    if X.applyAuxiliaryAppearance then pcall(X.applyAuxiliaryAppearance) end
    return true
end
function X.clearSkinPreviewModel()
    if X.skinPreviewModel then
        pcall(function() X.skinPreviewModel:Destroy() end)
        X.skinPreviewModel=nil
    end
    if X.skinPreviewWorld then
        for _,child in ipairs(X.skinPreviewWorld:GetChildren()) do
            pcall(function() child:Destroy() end)
        end
    end
end
function X.invalidateSkinPreview()
    X.skinPreviewSignature=nil
end
function X.skinPreviewChoice()
    local target=X.skinPreviewContext or "Weapon"
    if target=="Knife" then
        local weapon=f.knifepick or "Butterfly Knife"
        return "Knife",weapon,X.skinSelected(weapon)
    elseif target=="Gloves" then
        return "Gloves","Sports Gloves",X.skinSelected("Sports Gloves")
    end
    local weapon=X.skinCurrentWeapon()
    return "Weapon",weapon,X.skinSelected(weapon)
end
function X.requestSkinPreview(target)
    if target~="Weapon" and target~="Knife" and target~="Gloves" then return end
    X.skinPreviewContext=target
    X.skinPreviewRequested=true
	X.skinPreviewDeadline=os.clock()+5
    X.invalidateSkinPreview()
            pcall(X.stepSkinPreview)
end
function X.skinPreviewNormalizeName(name)
    return string.lower(tostring(name or "")):gsub("[%s_%-%.]","")
end
X.skinPreviewArmMeshIds={
    ["rbxassetid://17109575167"]=true,
    ["17109575167"]=true,
}
function X.skinPreviewMeshId(part)
    if not part or not part:IsA("MeshPart") then return "" end
    local value=""
    pcall(function() value=tostring(part.MeshId or part.MeshID or "") end)
    return value
end
function X.skinPreviewIsArmMesh(part)
    if not part or not part:IsA("MeshPart") then return false end
    local id=X.skinPreviewMeshId(part)
    if X.skinPreviewArmMeshIds[id] then return true end
    local digits=id:match("(%d+)$")
    return digits=="17109575167"
end
function X.stripSkinPreviewHelpers(model)
    if not model then return end
    local remove={}
    local exactPart={
        humanoidrootpart=true,rootpart=true,root=true,camera=true,head=true,
        viewmodellight=true,muzzlepart=true,muzzlepartl=true,muzzlepartr=true,
    }
    local exactArm={
        leftarm=true,rightarm=true,lefthand=true,righthand=true,
        leftglove=true,rightglove=true,leftsleeve=true,rightsleeve=true,
    }
    for _,obj in ipairs(model:GetDescendants()) do
        if obj:IsA("BasePart") then
            local n=X.skinPreviewNormalizeName(obj.Name)
            local lower=string.lower(tostring(obj.Name or ""))
            local transparency=0
            pcall(function() transparency=obj.Transparency end)
            local kill=false
                        if X.skinPreviewIsArmMesh(obj) or exactArm[n] then
                kill=true
                                    elseif transparency>=0.94 and not (
                            obj:FindFirstChildWhichIsA("ParticleEmitter",true)
                            or obj:FindFirstChildWhichIsA("Trail",true)
                            or obj:FindFirstChildWhichIsA("Beam",true)
                            or obj:FindFirstChildWhichIsA("PointLight",true)) then
                kill=true
            elseif exactPart[n] then
                kill=true
                                                elseif obj:IsA("Part") and lower:match("_part$") then
                kill=true
            end
            if kill then remove[#remove+1]=obj end
        elseif obj:IsA("Script") or obj:IsA("LocalScript") or obj:IsA("Sound") then
            remove[#remove+1]=obj
        end
    end
    for _,obj in ipairs(remove) do
        if obj and obj.Parent then pcall(function() obj:Destroy() end) end
    end
end
function X.makeSkinPreviewClone(weapon,skin)
    if not weapon or weapon=="" then return nil end
    local assets=X.assets()
    local weapons=assets and assets:FindFirstChild("Weapons")
    local folder=weapons and weapons:FindFirstChild(weapon)
    if not folder then return nil end
    local model
    local cameraAsset=folder:FindFirstChild("Camera")
    if cameraAsset and cameraAsset:IsA("Model") then
        model=cameraAsset:Clone()
    else
                model=Instance.new("Model")
        model.Name=weapon
        for _,child in ipairs(folder:GetChildren()) do
            if child:IsA("BasePart") then child:Clone().Parent=model end
        end
        if #model:GetChildren()==0 then
            model:Destroy()
            return nil
        end
    end
    if skin and skin~="Stock" then
        local source=X.skinSource(weapon,skin)
        if source then X.applySkinFolderToClone(model,source) end
    end
                if weapon~="Sports Gloves" then X.stripSkinPreviewHelpers(model) end
    for _,obj in ipairs(model:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.Anchored=true
            obj.CanCollide=false
            obj.CanTouch=false
            obj.CanQuery=false
            obj.CastShadow=true
        end
    end
    return model
end
X.skinPreviewViewportModelModule=nil
X.skinPreviewViewportModelTried=false
function X.getSkinPreviewViewportModel()
    if X.skinPreviewViewportModelModule then return X.skinPreviewViewportModelModule end
    if X.skinPreviewViewportModelTried then return nil end
    X.skinPreviewViewportModelTried=true
    local root=_ns()
    local module=_child(root,"Shared","ViewportModel")
    if not module or not module:IsA("ModuleScript") then return nil end
    local ok,value=pcall(require,module)
    if ok and type(value)=="table" and type(value.new)=="function" then
        X.skinPreviewViewportModelModule=value
        return value
    end
    return nil
end
function skinPreviewPartCorners(part)
    local s=part.Size*0.5
    local cf=part.CFrame
    return {
        cf*Vector3.new(-s.X,-s.Y,-s.Z),cf*Vector3.new(-s.X,-s.Y,s.Z),
        cf*Vector3.new(-s.X,s.Y,-s.Z), cf*Vector3.new(-s.X,s.Y,s.Z),
        cf*Vector3.new(s.X,-s.Y,-s.Z), cf*Vector3.new(s.X,-s.Y,s.Z),
        cf*Vector3.new(s.X,s.Y,-s.Z),  cf*Vector3.new(s.X,s.Y,s.Z),
    }
end
function X.skinPreviewProjectedScore(model,rotation)
    local inv=rotation:Inverse()
    local minX,minY=math.huge,math.huge
    local maxX,maxY=-math.huge,-math.huge
    local count=0
    for _,part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") and part.Transparency<0.94 then
            for _,point in ipairs(skinPreviewPartCorners(part)) do
                local p=inv*point
                minX=math.min(minX,p.X);maxX=math.max(maxX,p.X)
                minY=math.min(minY,p.Y);maxY=math.max(maxY,p.Y)
                count=count+1
            end
        end
    end
    if count==0 then return -math.huge end
    local width=math.max(maxX-minX,0.001)
    local height=math.max(maxY-minY,0.001)
    local area=width*height
        if width>=height then area=area*1.08 end
    return area
end
function X.skinPreviewBestRotation(model,target)
    if target=="Gloves" then
                return CFrame.Angles(math.rad(-8),math.rad(130)),math.rad(2)
    end
        local pitch=(target=="Knife") and 100 or -7
    local roll=(target=="Knife") and 4 or -2
    local candidates=(target=="Knife") and {35,55,75,95,115,135,155}
        or {35,55,75,95,115,135}
    local best,bestScore=nil,-math.huge
    for _,yaw in ipairs(candidates) do
        local rotation=CFrame.Angles(math.rad(pitch),math.rad(yaw),math.rad(roll))
        local score=X.skinPreviewProjectedScore(model,rotation)
        if score>bestScore then bestScore=score;best=rotation end
    end
    return best or CFrame.Angles(math.rad(pitch),math.rad(90),math.rad(roll))
end
function X.centerSkinPreviewModel(model)
    local ok,box=pcall(function()
        local cf=model:GetBoundingBox()
        return cf
    end)
    if not ok or not box then return false end
    local pivot=model:GetPivot()
    pcall(function() model:PivotTo(CFrame.new(-box.Position)*pivot) end)
    return true
end
function X.frameSkinPreviewModel(model,target)
    if not model or not X.skinPreviewCamera then return false end
    if not X.centerSkinPreviewModel(model) then return false end
    local rotation=X.skinPreviewBestRotation(model,target)
    local native=X.getSkinPreviewViewportModel()
    if native then
        local ok,cf=pcall(function()
            local fitter=native.new(X.skinPreviewViewport,X.skinPreviewCamera)
            fitter:SetModel(model)
            return fitter:GetMinimumFitCFrame(rotation)
        end)
        if ok and cf then
                                                local orientation=cf-cf.Position
            X.skinPreviewCamera.CFrame=CFrame.new(cf.Position*1.03)*orientation
            return true
        end
    end
            local ok,_,size=pcall(function()
        local cf,sz=model:GetBoundingBox()
        return cf,sz
    end)
    if not ok or not size then return false end
    local vfov=math.rad(X.skinPreviewCamera.FieldOfView or 34)
    local viewport=X.skinPreviewViewport and X.skinPreviewViewport.AbsoluteSize
    local aspect=(viewport and viewport.Y>1) and math.max(viewport.X/viewport.Y,0.5) or 1.45
    local hfov=2*math.atan(math.tan(vfov/2)*aspect)
    local halfW=size.Magnitude*0.5
    local distance=halfW/math.max(math.sin(math.min(vfov,hfov)/2),0.05)
    local orientation=rotation-rotation.Position
    X.skinPreviewCamera.CFrame=CFrame.new((orientation*Vector3.new(0,0,distance*1.03)))*orientation
    return true
end
function X.rebuildSkinPreview()
    if not X.ensureSkinPreviewUI() then return false end
    local target,weapon,skin=X.skinPreviewChoice()
    local signature=table.concat({tostring(target),tostring(weapon),tostring(skin)},"|")
    if X.skinPreviewSignature==signature and X.skinPreviewModel
        and X.skinPreviewModel.Parent then
        return true
    end
    X.clearSkinPreviewModel()
    X.skinPreviewSignature=signature
    local model=X.makeSkinPreviewClone(weapon,skin)
    if not model then
        X.skinPreviewInfo.Text=tostring(weapon or "?").."  |  preview unavailable"
        return false
    end
    model.Name="SkinPreviewModel"
    model.Parent=X.skinPreviewWorld
    X.skinPreviewModel=model
    X.frameSkinPreviewModel(model,target)
    X.skinPreviewInfo.Text=tostring(target).."  |  "..tostring(weapon).."  |  "..tostring(skin or "Stock")
    return true
end
function X.stepSkinPreview()
    local inSkins=X.menuOpen() and X.active=="skins"
    if not inSkins then
        if X.skinPreviewPanel then X.skinPreviewPanel.Visible=false end
                        X.skinPreviewRequested=false
        X.skinPreviewDeadline=0
        return
    end
	if X.skinPreviewRequested~=true then
		if X.skinPreviewPanel then X.skinPreviewPanel.Visible=false end
		return
	end
        if (X.skinPreviewDeadline or 0)>0 and os.clock()>=X.skinPreviewDeadline then
        X.hideSkinPreview()
        return
    end
    if not X.ensureSkinPreviewUI() then return end
    X.skinPreviewPanel.Visible=true
    X.rebuildSkinPreview()
end
function X.hideSkinPreview()
    if X.skinPreviewPanel then X.skinPreviewPanel.Visible=false end
    X.clearSkinPreviewModel()
    X.skinPreviewSignature=nil
    X.skinPreviewRequested=false
    X.skinPreviewContext=nil
    X.skinPreviewDeadline=0
end
function X.skinFactory()
    if X.skinFactoryModule then return X.skinFactoryModule end
    local root=_ns()
    local scriptObject=_child(root,"Database","Components","Libraries","Skins")
    if not scriptObject then
        scriptObject=_child(a5,"Database","Components","Libraries","Skins")
    end
    if not scriptObject or not scriptObject:IsA("ModuleScript") then return nil end
        local ok,module=pcall(require,scriptObject)
    if not ok or type(module)~="table" then
        _skin_diag("factory-require","ERROR","skin factory: Skins module not reachable")
        return nil
    end
    X.skinFactoryModule=module
    return module
end
function X.skinViewmodelClass()
    if X.skinViewmodelModule then return X.skinViewmodelModule end
    local classes=a5:FindFirstChild("Classes")
    local weaponComponent=classes and classes:FindFirstChild("WeaponComponent")
    local nested=weaponComponent and weaponComponent:FindFirstChild("Classes")
    local scriptObject=nested and nested:FindFirstChild("Viewmodel")
    if not scriptObject or not scriptObject:IsA("ModuleScript") then
        _skin_diag("viewmodel-class","ERROR","skin rebuild: Viewmodel class not found")
        return nil
    end
    local ok,module=pcall(require,scriptObject)
    if not ok or type(module)~="table" then
        _skin_diag("viewmodel-require","ERROR","skin rebuild: Viewmodel class not reachable")
        return nil
    end
    X.skinViewmodelModule=module
    return module
end
function X.handsFovValue()
    return math.clamp(tonumber(f.hf) or 70,50,110)
end
function X.handsFovActive()
    return f.vmclipfix==true
end
function X.handsFovOffset()
                    return math.clamp((X.handsFovValue()-70)/40*0.65,-0.08,0.85)
end
function X.handsWeaponClearance(camera)
                local world=math.clamp(camera and tonumber(camera.FieldOfView) or
        tonumber(f.cf) or 70,20,120)
    return math.clamp((world-70)/50*0.24,0,0.24)
end
function X.handsNearestCameraZ(root,camera)
    if typeof(root)~="Instance" or not camera then return -math.huge end
    local box,size
    local ok=pcall(function()
        if root:IsA("Model") then
            box,size=root:GetBoundingBox()
        elseif root:IsA("BasePart") then
            box,size=root.CFrame,root.Size
        end
    end)
    if not ok or typeof(box)~="CFrame" or typeof(size)~="Vector3" then
        return -math.huge
    end
    local half=size*0.5
    local nearest=-math.huge
    for sx=-1,1,2 do for sy=-1,1,2 do for sz=-1,1,2 do
        local point=box:PointToWorldSpace(Vector3.new(half.X*sx,half.Y*sy,half.Z*sz))
        nearest=math.max(nearest,camera.CFrame:PointToObjectSpace(point).Z)
    end end end
    return nearest
end
function X.handsNearPlaneZ(camera)
    local near=-0.5
    if camera then
        pcall(function()
            local value=tonumber(camera.NearPlaneZ)
            if value then near=value>0 and -value or value end
        end)
    end
    return math.min(near,-0.1)-0.08
end
function X.handsFovShift(root,camera,relative,weaponProxy)
    local shift=-X.handsFovOffset()
    if weaponProxy then shift=shift-X.handsWeaponClearance(camera) end
                local nearest=X.handsNearestCameraZ(root,camera)
    local near=X.handsNearPlaneZ(camera)
    if nearest>-math.huge and nearest+shift>near then
        shift=math.min(shift,near-nearest)
    end
    return shift
end
X.handsFovState=setmetatable({},{__mode="k"})
function X.restoreHandsViewmodel(vm)
    local state=X.handsFovState[vm]
    if not state then return end
    for root,record in pairs(state) do
        if typeof(root)=="Instance" and root:IsA("Model") and root.Parent then
            local current=root:GetPivot()
            if (current.Position-record.shifted.Position).Magnitude<0.02 then
                if record.scale and type(root.ScaleTo)=="function" then
                    pcall(root.ScaleTo,root,record.scale)
                end
                root:PivotTo(record.base)
            end
        end
    end
    X.handsFovState[vm]=nil
end
function X.viewmodelDepthFactor(root,camera)
    local nearest=X.handsNearestCameraZ(root,camera)
    -- Roblox's ordinary camera near plane is roughly half a stud. Moving every
    -- camera-space point by the same factor and scaling by that factor preserves
    -- x/z and y/z exactly, so the screen position does not move.
    local safe=-0.62
    if nearest<=safe then return 1 end
    if nearest>=-0.01 then return 8 end
    return math.clamp(safe/nearest,1,8)
end
function X.restoreAllHandsViewmodels()
    for vm in pairs(X.handsFovState) do
        pcall(X.restoreHandsViewmodel,vm)
    end
end
X.viewmodelNearPlaneCamera=nil
X.viewmodelNearPlaneOriginal=nil
X.viewmodelNearPlaneApplied=false
X.viewmodelNearPlaneRoots={}
function X.writeViewmodelNearPlane(camera,value)
    if not camera or type(value)~="number" then return false end
    local env=(type(getgenv)=="function" and getgenv()) or _G
    local setter=(type(env)=="table" and
        (env.sethiddenproperty or env.set_hidden_property)) or sethiddenproperty
    if type(setter)=="function" then
        local ok=pcall(setter,camera,"NearPlaneZ",value)
        if ok then return true end
    end
    local scriptable=(type(env)=="table" and env.setscriptable) or setscriptable
    if type(scriptable)=="function" then
        local changed,previous=pcall(scriptable,camera,"NearPlaneZ",true)
        local written=pcall(function() camera.NearPlaneZ=value end)
        if changed then pcall(scriptable,camera,"NearPlaneZ",previous==true) end
        if written then return true end
    end
    return pcall(function() camera.NearPlaneZ=value end)
end
function X.restoreViewmodelNearPlane()
    local camera=X.viewmodelNearPlaneCamera
    local original=X.viewmodelNearPlaneOriginal
    if X.viewmodelNearPlaneApplied and camera and type(original)=="number" then
        pcall(X.writeViewmodelNearPlane,camera,original)
    end
    X.viewmodelNearPlaneCamera=nil
    X.viewmodelNearPlaneOriginal=nil
    X.viewmodelNearPlaneApplied=false
    X.viewmodelNearPlaneCheckAt=0
end
function X.stepViewmodelNearPlane()
    local camera=workspace.CurrentCamera
    if camera~=X.viewmodelNearPlaneCamera and X.viewmodelNearPlaneCamera then
        X.restoreViewmodelNearPlane()
    end
    local now=os.clock()
    if X.viewmodelNearPlaneApplied and X.viewmodelNearPlaneCamera==camera and
        now<(X.viewmodelNearPlaneCheckAt or 0) then
        return true
    end
    if now<(X.viewmodelNearPlaneCheckAt or 0) then return false end
    X.viewmodelNearPlaneCheckAt=now+X.backgroundInterval(X.perf.nearPlaneCheck)
    local roots=X.viewmodelRoots(X.viewmodelNearPlaneRoots)
    local wanted=camera and not f.tp and X.ownView() and #roots>0
    if not wanted then
        if X.viewmodelNearPlaneApplied then X.restoreViewmodelNearPlane() end
        return false
    end
    if X.viewmodelNearPlaneApplied and X.viewmodelNearPlaneCamera==camera then
        return true
    end
    local original
    pcall(function() original=tonumber(camera.NearPlaneZ) end)
    original=original or -0.5
    local applied=X.writeViewmodelNearPlane(camera,-0.005)
    if applied then
        X.viewmodelNearPlaneCamera=camera
        X.viewmodelNearPlaneOriginal=original
        X.viewmodelNearPlaneApplied=true
        return true
    end
    if not X.viewmodelNearPlaneWarned then
        X.viewmodelNearPlaneWarned=true
        X.log("WARN","viewmodel clip-plane override is unavailable in this executor")
    end
    return false
end
function X.applyHandsViewmodel(vm)
    if type(vm)~="table" or vm.Player~=lp or not X.handsFovActive() then return end
    local camera=workspace.CurrentCamera
    if not camera or X.viewmodelNearPlaneApplied then return end
	if X.handsFovState[vm] then return end
    local roots={}
    local model=vm.Model
    local large=vm.LargeWeaponModel
    if typeof(model)=="Instance" and model:IsA("Model") and model.Parent then
        roots[#roots+1]=model
    end
    if typeof(large)=="Instance" and large:IsA("Model") and large.Parent then
        if typeof(model)=="Instance" and model:IsDescendantOf(large) then
            roots[1]=large
        elseif not (typeof(model)=="Instance" and large:IsDescendantOf(model)) then
            roots[#roots+1]=large
        end
    end
    local state=setmetatable({},{__mode="k"})
    for _,root in ipairs(roots) do
        if root.Parent then
            local pivot=root:GetPivot()
            local relative=camera.CFrame:ToObjectSpace(pivot)
            local factor=X.viewmodelDepthFactor(root,camera)
            if factor>1.001 then
                local baseScale=root:GetScale()
                local targetRelative=CFrame.new(relative.Position*factor)*relative.Rotation
                local target=camera.CFrame*targetRelative
                root:ScaleTo(baseScale*factor)
                root:PivotTo(target)
                state[root]={base=pivot,shifted=target,scale=baseScale,factor=factor}
            end
        end
    end
    X.handsFovState[vm]=next(state) and state or nil
end
function X.isStockKnifeName(name)
    return name=="T Knife" or name=="CT Knife"
end
X.nativeKnifeSoundClass=nil
X.nativeKnifeSoundGroup=setmetatable({},{__mode="k"})
X.nativeKnifeRebuildBusy=setmetatable({},{__mode="k"})
function X.nativeKnifeDesired(vm)
    if type(vm)~="table" or not X.isStockKnifeName(vm.Weapon) then return nil end
    if f.knife then return f.knifepick end
    return vm.Weapon
end
function X.nativeKnifeSoundModule()
    if X.nativeKnifeSoundClass then return X.nativeKnifeSoundClass end
    local classes=a5:FindFirstChild("Classes")
    local scriptObject=classes and classes:FindFirstChild("Sound")
    if not scriptObject or not scriptObject:IsA("ModuleScript") then
        return nil
    end
    local ok,module=pcall(require,scriptObject)
    if ok and type(module)=="table" and type(module.new)=="function" then
        X.nativeKnifeSoundClass=module
        return module
    end
    return nil
end
function X.ensureNativeKnifeSound(vm,group)
    if type(vm)~="table" or not group then return end
    local current=vm.Sound
    if type(current)=="table" and current.SoundGroupName==group then
        if type(vm.Animation)=="table" then vm.Animation.Sound=current end
        X.nativeKnifeSoundGroup[vm]=group
        return
    end
    local soundClass=X.nativeKnifeSoundModule()
    if not soundClass then return end
    local ok,newSound=pcall(soundClass.new,group)
    if not ok or type(newSound)~="table" then return end
    local oldSound=vm.Sound
    vm.Sound=newSound
    if type(vm.Animation)=="table" then
        vm.Animation.Sound=newSound
    end
    X.nativeKnifeSoundGroup[vm]=group
    if type(oldSound)=="table" and oldSound~=newSound
        and type(oldSound.destroy)=="function" then
        pcall(oldSound.destroy,oldSound)
    end
end
function X.prepareNativeKnifeViewmodel(vm)
    local desired=X.nativeKnifeDesired(vm)
    if not desired then return nil,false end
    local changed=(vm.CameraModelWeapon~=desired)
    vm.CameraModelWeapon=desired
    X.ensureNativeKnifeSound(vm,desired)
    return desired,changed
end
function X.nativeKnifeModelMatches(vm,desired)
    if type(vm)~="table" or not desired then return true end
    local model=vm.Model
    return model and model.Name==desired
end
function X.skinViewmodelSignature(vm)
    local weapon=type(vm)=="table" and (vm.CameraModelWeapon or vm.Weapon) or nil
    return tostring(weapon).."|"..tostring(X.skinSelected(weapon)).."|"..
        tostring(X.skinSelected("Sports Gloves")).."|look:"..X.viewmodelLookSignature()
end
function X.rebuildSkinViewmodel(vm,signature)
    if type(vm)~="table" or X.skinViewmodelRebuilding[vm] then return false end
            X.prepareNativeKnifeViewmodel(vm)
    local component=vm.WeaponComponent
    local player=vm.Player
	local character=player and X.characterForPlayer(player,player.Character)
	if type(component)~="table" or component.IsDestroyed==true or not character then return false end
	local humanoid=character:FindFirstChildOfClass("Humanoid")
	local proxyAlive=player and X.playerRenderCharacters[player]==character and
		player:GetAttribute("Dead")~=true and character:GetAttribute("Dead")~=true
	if not proxyAlive and not _character_alive(character,humanoid) then return false end
    local construct=X.skinViewmodelOriginal.construct
    if type(construct)~="function" then
        local class=X.skinViewmodelClass()
        construct=class and class.construct
    end
    if type(construct)~="function" then return false end
    X.skinViewmodelRebuilding[vm]=true
    local ok=pcall(construct,vm,character,component)
    X.skinViewmodelRebuilding[vm]=nil
    if ok then
        local direct=0
        if X.skinApplicationEnabled(vm.CameraModelWeapon or vm.Weapon) then
            local directOk,count=pcall(X.applySkinDirectToViewmodel,vm)
            if directOk then direct=tonumber(count) or 0 end
        end
        if X.viewmodelLookActive() then pcall(X.applyViewmodelLook,vm) end
        X.skinViewmodelApplied[vm]=signature
        X.skinViewmodelAppliedModel[vm]=vm.Model
        X.skinViewmodelRetry[vm]=nil
        if direct>0 then X.skinApplyConfirmed=true end
        return true
    end
    return false
end
function X.refreshCurrentSkinViewmodels(reason)
    if not f.skin then return 0 end
    X.installSkinHooks()
    X.installSkinViewmodelHook()
    X.captureCurrentSkinViewmodels()
    local rebuilt,painted=0,0
    for vm in pairs(X.skinKnownViewmodels) do
        if type(vm)=="table" and vm.IsEquipped~=false then
            X.skinViewmodelApplied[vm]=nil
            X.skinViewmodelAppliedModel[vm]=nil
            local signature="skin-now|"..X.skinViewmodelSignature(vm)
            if X.rebuildSkinViewmodel(vm,signature) then rebuilt=rebuilt+1 end
            local ok,count=pcall(X.applySkinDirectToViewmodel,vm)
            if ok then painted=painted+(tonumber(count) or 0) end
        end
    end
    if rebuilt>0 or painted>0 then
        X.skinApplyConfirmed=true
        X.log("SUCCESS",string.format("skin applied (%d viewmodel, %d surfaces)",
            rebuilt,painted))
    else
        _skin_diag("skin-no-current:"..tostring(reason),"WARN",
            "skin factory armed, but no current viewmodel could be rebuilt")
    end
    return rebuilt+painted
end
function X.queueCurrentSkinRefresh(reason)
    X.skinRefreshRevision=(X.skinRefreshRevision or 0)+1
    local revision=X.skinRefreshRevision
    pcall(X.refreshCurrentSkinViewmodels,reason)
    _defer(function()
        if _on and f.skin and revision==X.skinRefreshRevision then
            pcall(X.refreshCurrentSkinViewmodels,reason.."-defer")
        end
    end)
    for _,delayTime in ipairs({0.12,0.4}) do
        _delay(delayTime,function()
            if f.skin and revision==X.skinRefreshRevision then
                pcall(X.refreshCurrentSkinViewmodels,reason.."-retry")
            end
        end)
    end
end
function X.installSkinViewmodelHook()
    if X.skinViewmodelHooked then return true end
    local class=X.skinViewmodelClass()
    if not class then return false end
    local originalRender=class.render
    local originalConstruct=class.construct
    local originalEquip=class.equip
    if type(originalRender)~="function" or type(originalConstruct)~="function" then
        return false
    end
    X.skinViewmodelOriginal.render=originalRender
    X.skinViewmodelOriginal.construct=originalConstruct
    X.skinViewmodelOriginal.equip=originalEquip
                class.construct=function(vm,character,component)
        if type(vm)=="table" then
            X.rememberSkinViewmodel(vm)
            X.prepareNativeKnifeViewmodel(vm)
        end
        local result=table.pack(originalConstruct(vm,character,component))
        if type(vm)=="table" then
            local weapon=vm.CameraModelWeapon or vm.Weapon
            if X.skinApplicationEnabled(weapon) then
                pcall(X.applySkinDirectToViewmodel,vm)
                X.skinViewmodelApplied[vm]=X.skinViewmodelSignature(vm)
                X.skinViewmodelAppliedModel[vm]=vm.Model
            end
            if X.viewmodelLookActive() then
                pcall(X.applyViewmodelLook,vm)
                X.skinViewmodelApplied[vm]=X.skinViewmodelSignature(vm)
                X.skinViewmodelAppliedModel[vm]=vm.Model
            end
        end
        return table.unpack(result,1,result.n)
    end
    if type(originalEquip)=="function" then
        class.equip=function(vm,playEquipAnimation)
            local result=table.pack(originalEquip(vm,playEquipAnimation))
            if type(vm)=="table" then
                X.rememberSkinViewmodel(vm)
                if X.viewmodelLookActive() and vm.Model then
                    pcall(X.applyViewmodelLook,vm)
                    X.skinViewmodelApplied[vm]=X.skinViewmodelSignature(vm)
                    X.skinViewmodelAppliedModel[vm]=vm.Model
                    X.queueViewmodelLookReapply()
                end
            end
            return table.unpack(result,1,result.n)
        end
    end
    class.render=function(vm,dt)
        if type(vm)=="table" then
            X.rememberSkinViewmodel(vm)
            local desired,knifeFieldChanged=X.prepareNativeKnifeViewmodel(vm)
            if desired and vm.IsEquipped==true and vm.Model
                and not X.skinViewmodelRebuilding[vm]
                and not X.nativeKnifeRebuildBusy[vm]
                and (knifeFieldChanged or not X.nativeKnifeModelMatches(vm,desired)) then
                local now=os.clock()
                if now>=(X.skinViewmodelRetry[vm] or 0) then
                    X.skinViewmodelRetry[vm]=now+0.12
                    X.nativeKnifeRebuildBusy[vm]=true
                    local ok=X.rebuildSkinViewmodel(vm,
                        "knife|"..tostring(desired).."|"..
                        tostring(X.skinSelected(desired)).."|"..
                        tostring(X.skinSelected("Sports Gloves")))
                    X.nativeKnifeRebuildBusy[vm]=nil
                    if ok then
                        X.skinViewmodelApplied[vm]=X.skinViewmodelSignature(vm)
                        X.skinViewmodelAppliedModel[vm]=vm.Model
                    end
                end
            end
                                                if (f.skin or X.viewmodelLookActive()) and vm.IsEquipped==true and vm.Model
                and not X.skinViewmodelRebuilding[vm]
                and not X.nativeKnifeRebuildBusy[vm] then
                local signature=X.skinViewmodelSignature(vm)
                                                if X.skinViewmodelApplied[vm]~=signature
                    or X.skinViewmodelAppliedModel[vm]~=vm.Model then
                    local now=os.clock()
                    if now>=(X.skinViewmodelRetry[vm] or 0) then
                        X.skinViewmodelRetry[vm]=now+0.15
                        X.rebuildSkinViewmodel(vm,signature)
                    end
                end
            end
        end
        if type(vm)=="table" then pcall(X.restoreHandsViewmodel,vm) end
        local result=table.pack(originalRender(vm,dt))
        if type(vm)=="table" and X.handsFovActive() then
            pcall(X.applyHandsViewmodel,vm)
        end
        if type(vm)=="table" and X.viewmodelLookDynamic() then
            pcall(X.stepViewmodelChroma,vm)
        end
        return table.unpack(result,1,result.n)
    end
    X.skinViewmodelHooked=true
    return true
end
function X.restoreSkinViewmodelHook()
    if not X.skinViewmodelHooked then return end
    if type(X.skinViewmodelModule)=="table" then
        if type(X.skinViewmodelOriginal.render)=="function" then
            pcall(function() X.skinViewmodelModule.render=X.skinViewmodelOriginal.render end)
        end
        if type(X.skinViewmodelOriginal.construct)=="function" then
            pcall(function() X.skinViewmodelModule.construct=X.skinViewmodelOriginal.construct end)
        end
        if type(X.skinViewmodelOriginal.equip)=="function" then
            pcall(function() X.skinViewmodelModule.equip=X.skinViewmodelOriginal.equip end)
        end
    end
    X.skinViewmodelHooked=false
end
function X.refreshNativeKnifeViewmodels()
    X.installSkinViewmodelHook()
    local rebuilt=0
    for vm in pairs(X.skinKnownViewmodels) do
        if type(vm)=="table" and X.isStockKnifeName(vm.Weapon) then
            local desired=X.nativeKnifeDesired(vm)
            X.prepareNativeKnifeViewmodel(vm)
            if desired and (not vm.Model or vm.Model.Name~=desired) then
                                                X.nativeKnifeRebuildBusy[vm]=true
                local ok=X.rebuildSkinViewmodel(vm,
                    "knife-now|"..tostring(desired).."|"..
                    tostring(X.skinSelected(desired)).."|"..
                    tostring(X.skinSelected("Sports Gloves")))
                X.nativeKnifeRebuildBusy[vm]=nil
                if ok then
                    rebuilt=rebuilt+1
                    X.skinViewmodelApplied[vm]=X.skinViewmodelSignature(vm)
                    X.skinViewmodelAppliedModel[vm]=vm.Model
                    X.skinViewmodelRetry[vm]=nil
                end
            end
        end
    end
    return rebuilt
end
function X.enableNativeKnife()
        pcall(X.removeKnife)
    X.installSkinViewmodelHook()
    local rebuilt=X.refreshNativeKnifeViewmodels()
                if rebuilt==0 then
        _defer(function()
            if _on and f.knife then X.refreshNativeKnifeViewmodels() end
        end)
    end
end
function X.disableNativeKnife()
        pcall(X.removeKnife)
    X.refreshNativeKnifeViewmodels()
            if not f.skin and not X.viewmodelLookActive() and not X.handsFovActive() then
        X.restoreSkinViewmodelHook()
    end
end
function X.restoreCurrentViewmodelsToGameSkin()
    for vm in pairs(X.skinKnownViewmodels) do
        if type(vm)=="table" and vm.IsEquipped==true then
            pcall(X.rebuildSkinViewmodel,vm,"game|"..tostring(vm.CameraModelWeapon or vm.Weapon))
        end
    end
end
function X.installSkinHooks()
    if X.skinFactoryHooked then return true end
    local module=X.skinFactory()
    if not module then return false end
    local getCamera=module.GetCameraModel
    local getGloves=module.GetGloves
    if type(getCamera)~="function" or type(getGloves)~="function" then
        _skin_diag("factory-methods","ERROR","skin factory: expected methods are missing")
        return false
    end
    X.skinFactoryOriginal.GetCameraModel=getCamera
    X.skinFactoryOriginal.GetGloves=getGloves
    module.GetCameraModel=function(...)
        local args=table.pack(...)
        local model=getCamera(table.unpack(args,1,args.n))
        local weapon=args[1]
        if model and X.skinApplicationEnabled(weapon) then
            local changed=X.applySelectedSkinToClone(model,weapon)
            if changed>0 then
                pcall(function() model:SetAttribute(X.attrKey,"skin:"..
                    tostring(weapon)..":"..X.skinSelected(weapon)) end)
            end
        end
        if model and X.viewmodelLookActive() then
            pcall(X.applyViewmodelLookToFactoryModel,model,weapon)
        end
        return model
    end
    module.GetGloves=function(...)
        local args=table.pack(...)
        local model=getGloves(table.unpack(args,1,args.n))
        if f.skin then
            local selected=X.skinSelected("Sports Gloves")
            if selected~="Stock" then
                                                                local sports=getGloves("Sports Gloves","Stock",0)
                if sports then model=sports end
                if model then
                    local changed=X.applySelectedSkinToClone(model,"Sports Gloves")
                    if changed>0 then
                        pcall(function() model:SetAttribute(X.attrKey,
                            "glove:"..selected) end)
                    end
                end
            end
        end
        if model and X.viewmodelLookActive() then
            pcall(X.applyViewmodelLookBucketToModel,model,"gloves")
        end
        return model
    end
    X.skinFactoryHooked=true
    X.installSkinViewmodelHook()
    X.log("SUCCESS","skin factory armed; current viewmodel rebuilds through the game's construct().")
    return true
end
function X.restoreSkinHooks()
    if not X.skinFactoryHooked and not X.skinViewmodelHooked then return end
    if X.viewmodelLookActive() then
                                X.skinDirty=false
        pcall(X.refreshViewmodelLooks)
        return
    end
    pcall(X.restoreCurrentViewmodelsToGameSkin)
    local module=X.skinFactoryModule
    if type(module)=="table" then
        for name,original in pairs(X.skinFactoryOriginal) do
            if type(original)=="function" then pcall(function() module[name]=original end) end
        end
    end
    if not f.knife and not X.viewmodelLookActive() and not X.handsFovActive() then
        X.restoreSkinViewmodelHook()
    end
    table.clear(X.skinFactoryOriginal)
    if not f.knife and not X.viewmodelLookActive() and not X.handsFovActive() then
        table.clear(X.skinViewmodelOriginal)
        X.skinViewmodelModule=nil
    end
    table.clear(X.skinViewmodelApplied)
    table.clear(X.skinViewmodelAppliedModel)
    table.clear(X.skinViewmodelRetry)
    X.skinFactoryHooked=false
    X.skinFactoryModule=nil
end
function X.restoreSkins()
                X.skinDirty=false
end
function X.setSkin(weapon,skin)
    if not weapon or weapon=="" then return end
    X.skinSelections[weapon]=skin or "Stock"
    X.skinDirty=true
    if X.invalidateSkinPreview then X.invalidateSkinPreview() end
    if f.skin then
        X.queueCurrentSkinRefresh("selection:"..tostring(weapon))
    end
    if f.knife and (weapon==f.knifepick or weapon=="Sports Gloves") then
                        for vm in pairs(X.skinKnownViewmodels) do
            if type(vm)=="table" and X.isStockKnifeName(vm.Weapon) then
                X.skinViewmodelApplied[vm]=nil
                if vm.Model and vm.Model.Name==X.nativeKnifeDesired(vm) then
                    X.nativeKnifeRebuildBusy[vm]=true
                    X.rebuildSkinViewmodel(vm,
                        "knife-skin-now|"..tostring(X.nativeKnifeDesired(vm)).."|"..
                        tostring(X.skinSelected(f.knifepick)).."|"..
                        tostring(X.skinSelected("Sports Gloves")))
                    X.nativeKnifeRebuildBusy[vm]=nil
                end
            end
        end
        X.refreshNativeKnifeViewmodels()
    end
end
function X.detectCameraSkinWeapon()
    local camera=workspace.CurrentCamera
    if not camera then return nil end
            for _,obj in ipairs(camera:GetChildren()) do
        if obj:IsA("Model") and X.skinFolder(obj.Name) and
            obj.Name~="T Knife" and obj.Name~="CT Knife" then
            return obj.Name
        end
    end
    return nil
end
function X.skinCurrentWeapon()
    local current=f.skinweapon
    if current and current~="" and X.skinFolder(current) then return current end
    local cameraWeapon=X.detectCameraSkinWeapon()
    if cameraWeapon then
        f.skinweapon=cameraWeapon
        return cameraWeapon
    end
    local equipped=X.equippedName and X.equippedName() or nil
    if equipped and X.skinFolder(equipped) then
        f.skinweapon=equipped
        return equipped
    end
    local list=X.skinWeapons()
    f.skinweapon=list[1] or ""
    return f.skinweapon
end
function X.skinWeaponOptions() return X.skinWeapons() end
function X.skinCurrentOptions() return X.skinOptions(X.skinCurrentWeapon(),true) end
function X.skinKnifeOptions() return X.skinOptions(f.knifepick,true) end
function X.skinGloveOptions() return X.skinOptions("Sports Gloves",true) end
X.fxPool={}
X.fxLive={}
X.fxHost=nil
function X.fxSilence(part)
	if not part then return end
	local light=part:FindFirstChildOfClass("PointLight")
	if light then light.Enabled=false end
	local sound=part:FindFirstChildOfClass("Sound")
	if sound then pcall(function() sound:Stop() end) end
end
function X.fxRoot()
	if X.fxHost and X.fxHost.Parent then return X.fxHost end
	local host=X.own(Instance.new("Folder"))
	host.Name=X.rname()
	host.Parent=workspace
	X.fxHost=host
					local now=tick()
	if now-(X.fxBornAt or 0)<5 then
		X.fxBorn=(X.fxBorn or 0)+1
		if X.fxBorn>3 and not X.fxSaid then
			X.fxSaid=true
			X.log("ERROR","the effects folder keeps being removed from workspace")
		end
	else
		X.fxBorn=0
	end
	X.fxBornAt=now
	return host
end
function X.fxPart()
	local part=table.remove(X.fxPool)
	if not part then
		part=Instance.new("Part")
		part.Anchored=true
		part.CanCollide=false
		part.CanQuery=false
		part.CanTouch=false
		part.CastShadow=false
		part.Material=Enum.Material.Neon
		part.TopSurface=Enum.SurfaceType.Smooth
		part.BottomSurface=Enum.SurfaceType.Smooth
	end
	-- Pooled burst/audio parts may be reused as a bolt segment. Reset every
	-- child effect before the part becomes visible again.
	X.fxSilence(part)
					part.Shape=Enum.PartType.Block
	part.Transparency=0
	part.Parent=X.fxRoot()
	return part
end
function X.fxAdd(part,life,style,extra)
	X.fxLive[#X.fxLive+1]={part=part,born=tick(),life=life,style=style,
		extra=extra or {}}
	if #X.fxLive>math.floor(f.fxbudget) then
		local oldest=table.remove(X.fxLive,1)
		if oldest and oldest.part then
			X.fxSilence(oldest.part)
			oldest.part.Parent=nil
			X.fxPool[#X.fxPool+1]=oldest.part
		end
	end
	return part
end
function X.fxBeam(from,to,thickness,color,life,style)
	local delta=to-from
	local length=delta.Magnitude
	if length<0.05 then return nil end
	local part=X.fxPart()
	part.Size=Vector3.new(thickness,thickness,length)
	part.CFrame=CFrame.lookAt(from+delta*0.5,to)
	part.Color=color
	return X.fxAdd(part,life,style or "fade")
end
function _fxFrame(axis)
	local side=axis:Cross(Vector3.new(0,1,0))
	if side.Magnitude<0.01 then side=axis:Cross(Vector3.new(1,0,0)) end
	side=side.Unit
	return side,axis:Cross(side).Unit
end
function X.fxBoltPath(from,to,levels,offset)
	local points={from,to}
	for _=1,levels do
		local built={}
		for index=1,#points-1 do
			local a=points[index]
			local b=points[index+1]
			local span=b-a
			local axis=span.Magnitude>0.001 and span.Unit or Vector3.new(0,1,0)
			local side,up=_fxFrame(axis)
			built[#built+1]=a
			built[#built+1]=a+span*0.5
				+side*((math.random()-0.5)*2*offset)
				+up*((math.random()-0.5)*2*offset)
		end
		built[#built+1]=points[#points]
		points=built
		offset=offset*0.52
	end
	return points
end
function _fxHot(color)
	return color:Lerp(Color3.new(1,1,1),0.72)
end
function X.fxStroke(from,to,color,life,width,halo)
	if halo then X.fxBeam(from,to,width*3.4,color,life*0.85,"glow") end
	return X.fxBeam(from,to,width,_fxHot(color),life,"flash")
end
function X.fxBolt(from,to,color,life)
	local straight=to-from
	if straight.Magnitude<0.1 then return end
	local levels=math.clamp(
		math.floor(math.log(math.max(f.fxbolt,2),2)+0.5),1,4)
	local jag=math.max(f.fxjag,0)
	local path=X.fxBoltPath(from,to,levels,jag*1.7)
	for index=1,#path-1 do
		X.fxStroke(path[index],path[index+1],color,life,f.fxwidth,true)
	end
					for _=1,math.min(3,math.floor(#path/4)) do
		local at=math.random(2,math.max(2,#path-2))
		local root=path[at]
		local heading=path[at+1]-path[at]
		if heading.Magnitude>0.01 then
			local stray=Vector3.new(math.random()-0.5,math.random()-0.5,
				math.random()-0.5)
			if stray.Magnitude<0.01 then stray=Vector3.new(0,1,0) end
			local away=(heading.Unit+stray.Unit*0.9)
			if away.Magnitude>0.01 then
				local reach=(to-root).Magnitude*(0.2+math.random()*0.3)
				local branch=X.fxBoltPath(root,root+away.Unit*reach,
					math.max(levels-1,1),jag*0.9)
				for index=1,#branch-1 do
					X.fxStroke(branch[index],branch[index+1],color,
						life*0.6,f.fxwidth*0.5,false)
				end
			end
		end
	end
end
function X.fxRing(at,radius,color,life)
	local part=X.fxPart()
	part.Shape=Enum.PartType.Cylinder
	part.Size=Vector3.new(0.2,radius*2,radius*2)
	part.CFrame=CFrame.new(at)*CFrame.Angles(0,0,math.rad(90))
	part.Color=color
	return X.fxAdd(part,life,"ring",{radius=radius})
end
function X.fxColumn(at,height,radius,color,life)
	local part=X.fxPart()
	part.Shape=Enum.PartType.Cylinder
	part.Size=Vector3.new(height,radius*2,radius*2)
	part.CFrame=CFrame.new(at+Vector3.new(0,height*0.5,0))*
		CFrame.Angles(0,0,math.rad(90))
	part.Color=color
	return X.fxAdd(part,life,"column")
end
function X.fxShards(at,count,color,life)
	for _=1,count do
		local part=X.fxPart()
		part.Size=Vector3.new(0.12,0.12,math.random(6,16)/10)
		local direction=Vector3.new(math.random()-0.5,math.random()*0.8,
			math.random()-0.5)
		if direction.Magnitude<0.01 then direction=Vector3.new(0,1,0) end
		direction=direction.Unit
		part.CFrame=CFrame.lookAt(at,at+direction)
		part.Color=color
		X.fxAdd(part,life,"shard",{origin=at,direction=direction,
			speed=math.random(14,30)})
	end
end
function X.fxSphere(at,radius,color,life)
	local part=X.fxPart()
	part.Shape=Enum.PartType.Ball
	part.Size=Vector3.new(radius,radius,radius)
	part.CFrame=CFrame.new(at)
	part.Color=color
			local light=part:FindFirstChildOfClass("PointLight")
	if not light then
		light=Instance.new("PointLight")
		light.Shadows=false
		light.Parent=part
	end
	light.Color=color
	light.Range=math.clamp(radius*7,10,60)
	light.Brightness=6
	light.Enabled=true
	return X.fxAdd(part,life,"burst",{radius=radius})
end
function X.fxParticleBurst(at,color,scale)
	local anchor=Instance.new("Part")
	anchor.Name=X.rname()
	anchor.Anchored=true
	anchor.CanCollide=false
	anchor.CanQuery=false
	anchor.CanTouch=false
	anchor.CastShadow=false
	anchor.Transparency=1
	anchor.Size=Vector3.new(0.2,0.2,0.2)
	anchor.CFrame=CFrame.new(at)
	anchor.Parent=X.fxRoot()
	local sparks=Instance.new("ParticleEmitter")
	sparks.Texture="rbxasset://textures/particles/sparkles_main.dds"
	sparks.Rate=0
	sparks.Lifetime=NumberRange.new(0.28,0.62)
	sparks.Speed=NumberRange.new(10*scale,22*scale)
	sparks.Acceleration=Vector3.new(0,-workspace.Gravity*0.42,0)
	sparks.Drag=2.5
	sparks.SpreadAngle=Vector2.new(170,170)
	sparks.Rotation=NumberRange.new(0,360)
	sparks.RotSpeed=NumberRange.new(-220,220)
	sparks.LightEmission=0.75
	sparks.LightInfluence=0
	sparks.Color=ColorSequence.new(_fxHot(color),color)
	sparks.Size=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0.14*scale),
		NumberSequenceKeypoint.new(0.35,0.08*scale),
		NumberSequenceKeypoint.new(1,0),
	})
	sparks.Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0.05),
		NumberSequenceKeypoint.new(0.7,0.25),
		NumberSequenceKeypoint.new(1,1),
	})
	sparks.Parent=anchor
	local smoke=Instance.new("ParticleEmitter")
	smoke.Texture="rbxasset://textures/particles/smoke_main.dds"
	smoke.Rate=0
	smoke.Lifetime=NumberRange.new(0.65,1.15)
	smoke.Speed=NumberRange.new(1.5*scale,4*scale)
	smoke.Acceleration=Vector3.new(0,4,0)
	smoke.Drag=3
	smoke.SpreadAngle=Vector2.new(55,55)
	smoke.Rotation=NumberRange.new(0,360)
	smoke.RotSpeed=NumberRange.new(-35,35)
	smoke.LightInfluence=0.35
	smoke.Color=ColorSequence.new(color:Lerp(Color3.new(0.18,0.18,0.2),0.7),
		Color3.new(0.12,0.12,0.14))
	smoke.Size=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0.35*scale),
		NumberSequenceKeypoint.new(0.45,1.1*scale),
		NumberSequenceKeypoint.new(1,1.6*scale),
	})
	smoke.Transparency=NumberSequence.new({
		NumberSequenceKeypoint.new(0,0.45),
		NumberSequenceKeypoint.new(0.65,0.7),
		NumberSequenceKeypoint.new(1,1),
	})
	smoke.Parent=anchor
	pcall(function() sparks:Emit(math.clamp(math.floor(18*scale),12,44)) end)
	pcall(function() smoke:Emit(math.clamp(math.floor(5*scale),4,12)) end)
	game:GetService("Debris"):AddItem(anchor,2.2)
	return anchor
end
X.fxVoices={
	strike={112663279059173},
	blast={134617846246204,91153272601218,73493528515194},
	rumble={140380495972795},
}
function X.muteFxSounds(channel)
	for _,entry in ipairs(X.fxLive) do
		if not channel or (entry.extra and entry.extra.audioChannel==channel) then
			local part=entry.part
			if part then
				local sound=part:FindFirstChildOfClass("Sound")
				if sound then pcall(function() sound:Stop() end) end
			end
		end
	end
	if not channel then
		for _,part in ipairs(X.fxPool) do
			local sound=part:FindFirstChildOfClass("Sound")
			if sound then pcall(function() sound:Stop() end) end
		end
	end
end
function X.fxSound(at,voice,pitch,gain,channel)
	channel=channel or "hit"
	if not f.fxsound or (channel=="kill" and not f.fxkillsound) then return end
	local bank=X.fxVoices[voice]
	if not bank then return end
	local part=X.fxPart()
	part.Shape=Enum.PartType.Ball
	part.Size=Vector3.new(0.2,0.2,0.2)
	part.Transparency=1
	part.CFrame=CFrame.new(at)
	local sound=part:FindFirstChildOfClass("Sound")
	if not sound then
		sound=Instance.new("Sound")
		sound.Parent=part
	end
	sound.Name=X.rname()
	sound.SoundId="rbxassetid://"..bank[math.random(#bank)]
	sound.Volume=math.clamp((tonumber(f.fxvol) or 0.6)*(gain or 1),0,3)
	sound.RollOffMinDistance=14
	sound.RollOffMaxDistance=220
	sound.PlaybackSpeed=(pitch or 1)*(0.94+math.random()*0.12)
	pcall(function() sound:Play() end)
	X.fxAdd(part,4,"mute",{audioChannel=channel})
end
function X.stepEffectsWorld(dt)
	if #X.fxLive==0 then return end
	local now=tick()
	for index=#X.fxLive,1,-1 do
		local entry=X.fxLive[index]
		local life=math.max(tonumber(entry.life) or 0.05,0.01)
		local age=(now-(tonumber(entry.born) or now))/life
		if age>=1 or not entry.part or not entry.part.Parent then
			if entry.part then
				X.fxSilence(entry.part)
				entry.part.Parent=nil
				if #X.fxPool<X.perf.fxPool then X.fxPool[#X.fxPool+1]=entry.part end
			end
			table.remove(X.fxLive,index)
		else
			local part=entry.part
			local style=entry.style
			if style=="ring" then
				local grow=entry.extra.radius*(1+age*2.2)
				part.Size=Vector3.new(0.2,grow*2,grow*2)
				part.Transparency=age
			elseif style=="burst" then
				local grow=entry.extra.radius*(1+age*3)
				part.Size=Vector3.new(grow,grow,grow)
				part.Transparency=0.25+age*0.75
				local light=part:FindFirstChildOfClass("PointLight")
				if light then light.Brightness=6*(1-age)*(1-age) end
			elseif style=="flash" then
																part.Transparency=math.clamp(
					age*age*1.25+((math.random()<0.2) and 0.45 or 0),0,1)
			elseif style=="glow" then
				part.Transparency=math.clamp(0.6+age*0.4,0,1)
			elseif style=="mute" then
				part.Transparency=1
			elseif style=="column" then
				part.Transparency=age
				part.Size=Vector3.new(part.Size.X,part.Size.Y*(1-age*0.02),
					part.Size.Z*(1-age*0.02))
			elseif style=="shard" then
				local travel=entry.extra.speed*(now-entry.born)
				local drop=Vector3.new(0,-18*(now-entry.born)^2,0)
				part.CFrame=CFrame.lookAt(
					entry.extra.origin+entry.extra.direction*travel+drop,
					entry.extra.origin+entry.extra.direction*(travel+1))
				part.Transparency=age
			else
				part.Transparency=age
			end
		end
	end
end
function X.dropWorldEffects()
	for index=#X.fxLive,1,-1 do
		if X.fxLive[index].part then
			X.fxSilence(X.fxLive[index].part)
			X.fxLive[index].part:Destroy()
		end
		X.fxLive[index]=nil
	end
	for index=#X.fxPool,1,-1 do
		pcall(function() X.fxPool[index]:Destroy() end)
		X.fxPool[index]=nil
	end
	if X.fxHost then pcall(function() X.fxHost:Destroy() end);X.fxHost=nil end
end
function X.dropSelfRotation()
	local joint=X.fxSelfRotationJoint
	if joint and joint.Parent and typeof(X.fxSelfRotationBase)=="CFrame" then
		pcall(function()
			-- Do not roll an animation back if Animator has already produced a newer
			-- transform since our last visual write.
			if X.fxSelfRotationWritten==nil or
				joint.Transform==X.fxSelfRotationWritten then
				joint.Transform=X.fxSelfRotationBase
			end
		end)
	end
	X.fxSelfRotationJoint=nil
	X.fxSelfRotationBase=nil
	X.fxSelfRotationWritten=nil
	X.fxSelfRotationAngle=0
end
function X.stepSelfRotation(dt,character,root)
	if not f.fxselfrotate or not character or not root then
		if X.fxSelfRotationJoint then X.dropSelfRotation() end
		return
	end
	local joint=X.fxSelfRotationJoint
	if not joint or not joint.Parent or not joint:IsDescendantOf(character) then
		X.dropSelfRotation()
		for _,item in ipairs(character:GetDescendants()) do
			if item:IsA("Motor6D") and (item.Part0==root or item.Part1==root) then
				joint=item
				if string.find(string.lower(item.Name),"root",1,true) then break end
			end
		end
		if not joint then return end
		X.fxSelfRotationJoint=joint
		X.fxSelfRotationBase=joint.Transform
		X.fxSelfRotationWritten=nil
	end
	-- Animator normally refreshes Transform before this visual pass. Adopt that
	-- fresh pose as the new base instead of freezing the pose captured on enable.
	if X.fxSelfRotationWritten==nil or joint.Transform~=X.fxSelfRotationWritten then
		X.fxSelfRotationBase=joint.Transform
	end
	local speed=math.clamp(tonumber(f.fxselfspeed) or 45,5,180)
	X.fxSelfRotationAngle=((X.fxSelfRotationAngle or 0)+
		math.rad(speed)*math.min(math.max(tonumber(dt) or 0,0),0.05))%math.tau
	local angle=X.fxSelfRotationAngle
	local axis=tostring(f.fxselfaxis or "Y (yaw)")
	local x=(axis=="X (pitch)" or axis=="XYZ") and angle or 0
	local y=(axis=="Y (yaw)" or axis=="XYZ") and angle or 0
	local z=(axis=="Z (roll)" or axis=="XYZ") and angle or 0
	pcall(function()
		local written=X.fxSelfRotationBase*CFrame.Angles(x,y,z)
		joint.Transform=written
		X.fxSelfRotationWritten=written
	end)
end
function X.shakeCamera(preset)
	if not f.fxshake then return end
	if X.shaker==nil or (X.shaker==false and tick()>=(X.shakerRetryAt or 0)) then
		local root=_ns()
		local shared=root and root:FindFirstChild("Shared")
		local module=shared and shared:FindFirstChild("CameraShaker")
		local ok,value=pcall(require,module)
		X.shaker=(ok and type(value)=="table") and value or false
		if not X.shaker then X.shakerRetryAt=tick()+2 end
	end
	if not X.shaker then return end
	local presets=X.shaker.Presets
	local shape=presets and presets[preset]
	if shape and type(X.shaker.Shake)=="function" then
		pcall(X.shaker.Shake,X.shaker,shape)
	end
end
function X.hitShow(position,part)
	if not X.fxSaidOnce then
		X.fxSaidOnce=true
		X.log("INFO","world effect fired")
	end
	local colour=X.effectColor("fxhitcol")
	local camera=workspace.CurrentCamera
	local shot=X.lastShotVisual
	local from=shot and tick()-(shot.at or 0)<0.8 and shot.start
		or (camera and (camera.CFrame.Position+camera.CFrame.LookVector*2)) or position
	if f.fxstyle=="bolt" or f.fxstyle=="storm" then
		X.fxBolt(from,position,colour,f.fxlife)
	end
	if f.fxstyle=="beam" or f.fxstyle=="storm" then
		X.fxBeam(from,position,f.fxwidth*1.5,colour,f.fxlife,"fade")
	end
	if f.fxring then X.fxRing(position,f.fxscale*0.6,colour,f.fxlife*1.4) end
	if f.fxspark then X.fxShards(position,math.floor(f.fxsparks),colour,f.fxlife) end
	X.fxSphere(position,f.fxscale*0.35,colour,f.fxlife*0.7)
	X.fxSound(position,"strike",1,0.75,"hit")
	X.shakeCamera("Bump")
end
function X.killShow(position,payload)
	if not f.fxworld or typeof(position)~="Vector3" then return end
	local colour=X.effectColor("fxkillcol")
	local scale=math.clamp(tonumber(f.fxscale) or 1,0.25,20)
	local particleScale=math.clamp(scale*0.55,0.75,6)
	local life=math.clamp(tonumber(f.fxlife) or 0.5,0.08,3)
	local shot=X.lastShotVisual
	local from=shot and tick()-(shot.at or 0)<1 and shot.start or nil
			X.fxSphere(position,scale*0.52,colour,life*0.8)
	if f.fxring then
		X.fxRing(position-Vector3.new(0,1.6,0),scale*0.75,colour,life*1.7)
		X.fxRing(position-Vector3.new(0,1.58,0),scale*1.2,
			colour:Lerp(Color3.new(1,1,1),0.25),life*2.2)
	end
	if f.fxspark then
		X.fxShards(position,math.clamp(math.floor(f.fxsparks*2),8,48),colour,
			life*1.7)
	end
	pcall(X.fxParticleBurst,position,colour,particleScale)
	if from and (f.fxstyle=="beam" or f.fxstyle=="storm") then
		X.fxBeam(from,position,math.max(f.fxwidth*1.8,0.04),colour,life*1.25,"flash")
	end
	if from and (f.fxstyle=="bolt" or f.fxstyle=="storm") then
		X.fxBolt(from,position,colour,life*1.2)
	end
	if f.fxpillar then
		local pillarHeight=math.clamp(tonumber(f.fxpillarh) or 1200,250,2000)
		X.fxColumn(position-Vector3.new(0,1.8,0),pillarHeight,
			math.clamp(scale*0.46,1.1,10),
			colour,life*1.8)
	end
	X.fxSound(position,"blast",0.92,0.9,"kill")
	X.fxSound(position,"rumble",0.76,0.55,"kill")
	X.shakeCamera("Explosion")
end
function X.combatEventsWanted()
	return _xg("fx") or f.fxworld or f.killsound or f.headsound or f.stats
end
function X.applyDamageFeedback(player,amount,position)
	amount=tonumber(amount) or 0
	if amount<=0 then return end
	X.stat.damage=X.stat.damage+amount
	if _xg("fx") and f.fxdmg and typeof(position)=="Vector3" then
		X.number(tostring(math.floor(amount+0.5)),position+Vector3.new(0,1.5,0),
			X.effectColor("fxcol"))
	end
end
function X.onServerImpact(payload)
	if not X.combatEventsWanted() or type(payload)~="table" then return end
	if tostring(payload.AttackerUserId or "")~=tostring(lp.UserId) then return end
	if payload.Exit==true then return end
	local instance=payload.Instance
	if typeof(instance)~="Instance" then return end
	local player=X.playerFromHit(instance)
	if not player or player==lp or X.friendlyCache[player]==true or te(lp,player) then
		return
	end
	local position=typeof(payload.Position)=="Vector3" and payload.Position
		or (instance:IsA("BasePart") and instance.Position) or nil
	if typeof(position)~="Vector3" then return end
	local now=tick()
	local signature=tostring(player.UserId)..":"..tostring(instance)..":"..
		math.floor(position.X*10)..":"..math.floor(position.Y*10)..":"..
		math.floor(position.Z*10)
	local seen=X.impactSeen[signature]
	if seen and now-seen<0.025 then return end
	X.impactSeen[signature]=now
	if now>=(X.impactPruneAt or 0) then
		X.impactPruneAt=now+2
		for key,at in pairs(X.impactSeen) do
			if now-at>2 then X.impactSeen[key]=nil end
		end
	end
	local headshot=payload.WasHelmetHeadshot==true or instance.Name=="Head"
	X.confirmedHits[player]={at=now,position=position,part=instance,
		headshot=headshot,payload=payload}
	X.markerUntil=now+0.18
	X.stat.hits=X.stat.hits+1
	if headshot then
		X.stat.head=X.stat.head+1
		if f.headsound then pcall(X.playHeadshotSound,player,now) end
	end
	local record=X.health[player]
	local pending=record and record.pendingDrop
	if pending and now-pending.at<0.4 then
		X.applyDamageFeedback(player,pending.amount,position)
		record.pendingDrop=nil
	end
	if f.fxworld then pcall(X.hitShow,position,instance) end
end
function X.onServerKill(payload)
	if not X.combatEventsWanted() or type(payload)~="table" or
		tostring(payload.Killer or "")~=tostring(lp.UserId) then return end
	local victimId=tonumber(payload.Victim)
	local player=victimId and a1:GetPlayerByUserId(victimId) or nil
	local now=tick()
	local signature=tostring(payload.Killer)..":"..tostring(payload.Victim)..":"..
		tostring(payload.Weapon or "")
	if X.lastKillSignature==signature and now-(X.lastKillAt or 0)<1 then return end
	X.lastKillSignature=signature
	X.lastKillAt=now
	local confirmed=player and X.confirmedHits[player] or nil
	local position=typeof(payload.DeathPosition)=="Vector3" and payload.DeathPosition
		or (confirmed and confirmed.position) or nil
	if not position and player and player.Character then
		local character=X.characterForPlayer(player,player.Character)
		local root=character and character:FindFirstChild("HumanoidRootPart")
		position=root and root.Position or nil
	end
	if not position and X.lastShotVisual then position=X.lastShotVisual.finish end
	X.stat.kills=X.stat.kills+1
	if X.activateML then X.activateML("first_kill") end
	if payload.Headshot==true then
		if not (confirmed and confirmed.headshot) then X.stat.head=X.stat.head+1 end
		if f.headsound then pcall(X.playHeadshotSound,player,now) end
	end
	X.markerUntil=now+0.24
	if f.killsound then pcall(X.playKillSound) end
	if f.fxworld and typeof(position)=="Vector3" then
		pcall(X.killShow,position,payload)
	end
	if player then X.confirmedHits[player]=nil end
end
function X.keepCombatListener(listener)
	if listener==nil then return end
	if type(listener)=="function" then
		M.hookRestores[#M.hookRestores+1]=listener
	elseif (typeof(listener)=="RBXScriptConnection" or type(listener)=="table"
		or type(listener)=="userdata") and type(listener.Disconnect)=="function" then
		_connections[#_connections+1]=listener
	end
end
function X.installCombatEvents()
	if X.impactListenerReady and X.killListenerReady then return true end
	local now=tick()
	if now<(X.combatRetryAt or 0) then return X.combatEventsHooked==true end
	X.combatRetryAt=now+1
	local module=_child(_ns(),"Database","Security","Remotes")
	local ok,remotes=M.safeRequire(module)
	if not ok or type(remotes)~="table" then return false end
	if not X.impactListenerReady then
		local impact=remotes.VFX and remotes.VFX.CreateImpact
		if type(impact)=="table" and type(impact.Listen)=="function" then
			local attached,listener=pcall(impact.Listen,function(payload)
				pcall(X.onServerImpact,payload)
			end)
			if attached then
				X.impactListenerReady=true
				X.keepCombatListener(listener)
			end
		end
	end
	if not X.killListenerReady then
		local killed=remotes.UI and remotes.UI.UIPlayerKilled
		if type(killed)=="table" and type(killed.Listen)=="function" then
			local attached,listener=pcall(killed.Listen,function(payload)
				pcall(X.onServerKill,payload)
			end)
			if attached then
				X.killListenerReady=true
				X.keepCombatListener(listener)
			end
		end
	end
	X.combatEventsHooked=X.impactListenerReady or X.killListenerReady
	return X.combatEventsHooked==true
end
X.gradeParts={}
function X.gradeMake(class,props)
	local item=Instance.new(class)
	X.own(item)
	for key,value in pairs(props) do item[key]=value end
	item.Name=X.tag.."."..class
	if class=="Atmosphere" then
		item.Parent=X.lighting
	else
		item.Parent=workspace.CurrentCamera or X.lighting
	end
	X.gradeParts[#X.gradeParts+1]=item
	return item
end
function X.dropGrade()
	for index=#X.gradeParts,1,-1 do
		pcall(function() X.gradeParts[index]:Destroy() end)
		X.gradeParts[index]=nil
	end
	pcall(function() X.worldRec.restore() end)
	X.gradeKey=nil
end
X.gradePresets={
	Off={},
	Clean={exposure=0.15,contrast=0.08,saturation=0.05,bloom=0.6,tint=Color3.fromRGB(255,255,255),haze=0},
	Competitive={exposure=0.22,contrast=0.2,saturation=0.08,bloom=0.18,tint=Color3.fromRGB(255,250,242),haze=0},
	["High Contrast"]={exposure=0.08,contrast=0.48,saturation=0.12,bloom=0.25,tint=Color3.fromRGB(255,255,255),haze=0},
	Flat={exposure=0.18,contrast=-0.08,saturation=-0.08,bloom=0,tint=Color3.fromRGB(255,255,255),haze=0},
	Noir={exposure=0,contrast=0.35,saturation=-1,bloom=0.4,tint=Color3.fromRGB(230,235,245),haze=0.6},
	Cyberpunk={exposure=0.1,contrast=0.25,saturation=0.45,bloom=1.6,tint=Color3.fromRGB(190,150,255),haze=1.2},
	Sunset={exposure=0.2,contrast=0.12,saturation=0.25,bloom=1.1,tint=Color3.fromRGB(255,190,140),haze=0.9},
	Vapor={exposure=0.15,contrast=0.15,saturation=0.5,bloom=1.4,tint=Color3.fromRGB(255,160,220),haze=1.4},
	Night={exposure=-0.1,contrast=0.2,saturation=-0.4,bloom=0.5,tint=Color3.fromRGB(120,170,255),haze=0.5},
	Moonlight={exposure=-0.18,contrast=0.32,saturation=-0.18,bloom=0.72,tint=Color3.fromRGB(145,185,255),haze=0.35},
	Crimson={exposure=0.06,contrast=0.3,saturation=0.32,bloom=0.9,tint=Color3.fromRGB(255,135,145),haze=0.45},
	Emerald={exposure=0.08,contrast=0.24,saturation=0.24,bloom=0.75,tint=Color3.fromRGB(145,255,190),haze=0.35},
	Amber={exposure=0.16,contrast=0.2,saturation=0.2,bloom=0.82,tint=Color3.fromRGB(255,205,125),haze=0.3},
	Ice={exposure=0.14,contrast=0.22,saturation=0.05,bloom=0.8,tint=Color3.fromRGB(175,225,255),haze=0.55},
	Film={exposure=-0.04,contrast=0.26,saturation=-0.18,bloom=0.42,tint=Color3.fromRGB(238,218,190),haze=0.3},
	Dream={exposure=0.22,contrast=-0.04,saturation=0.26,bloom=1.7,tint=Color3.fromRGB(225,190,255),haze=1.1},
	Thermal={exposure=0.3,contrast=0.6,saturation=1,bloom=2,tint=Color3.fromRGB(255,120,60),haze=0},
}
function X.stepGrade()
			local key=tostring(workspace.CurrentCamera).."|"..f.grade.."|"..f.gradeexp.."|"..f.gradesat.."|"..f.gradecon..
		"|"..f.gradebloom.."|"..f.gradedof.."|"..f.gradehaze.."|"..f.gradeclock..
		"|"..tostring(f.gradefog)
	if key==X.gradeKey then return end
	X.gradeKey=key
	for index=#X.gradeParts,1,-1 do
		pcall(function() X.gradeParts[index]:Destroy() end)
		X.gradeParts[index]=nil
	end
	pcall(function() X.worldRec.restore() end)
	if f.grade=="Off" then return end
	local preset=X.gradePresets[f.grade] or X.gradePresets.Clean
	X.gradeMake("ColorCorrectionEffect",{
		Brightness=0,
		Contrast=(preset.contrast or 0)+f.gradecon,
		Saturation=(preset.saturation or 0)+f.gradesat,
		TintColor=preset.tint or Color3.fromRGB(255,255,255),
	})
	local bloom=(preset.bloom or 0)*f.gradebloom
	if bloom>0.01 then
		X.gradeMake("BloomEffect",{Intensity=bloom,Size=24,Threshold=0.9})
	end
	if f.gradedof>0.01 then
		X.gradeMake("DepthOfFieldEffect",{
			FarIntensity=f.gradedof,NearIntensity=0,
			FocusDistance=40,InFocusRadius=60})
	end
	local haze=(preset.haze or 0)*f.gradehaze
	if haze>0.01 then
		X.gradeMake("Atmosphere",{Density=math.clamp(haze*0.25,0,1),
			Haze=math.clamp(haze*2,0,10),Glare=math.clamp(haze,0,10),
			Color=preset.tint or Color3.fromRGB(255,255,255)})
	end
		X.worldRec.set(X.lighting,"ExposureCompensation",
		(preset.exposure or 0)+f.gradeexp)
	if f.gradeclock>=0 then
		X.worldRec.set(X.lighting,"ClockTime",f.gradeclock)
	end
	if f.gradefog then
		X.worldRec.set(X.lighting,"FogEnd",1e6)
		X.worldRec.set(X.lighting,"FogStart",1e6)
	end
end
function X.dropWeather()
	pcall(function()
		X.worldRec.revert(X.lighting,"FogEnd")
		X.worldRec.revert(X.lighting,"FogStart")
		X.worldRec.revert(X.lighting,"FogColor")
	end)
	if X.weatherPart then
		pcall(function() X.weatherPart:Destroy() end)
		X.weatherPart=nil
		X.weatherEmitter=nil
	end
	X.weatherKind=nil
end
function X.stepWeather()
	if f.weather=="Off" then
		if X.weatherPart then X.dropWeather() end
		return
	end
	local camera=workspace.CurrentCamera
	if not camera then return end
	if X.weatherKind~=f.weather or not X.weatherPart or not X.weatherPart.Parent then
		X.dropWeather()
		local rain=f.weather=="Rain"
		local anchor=Instance.new("Part")
		anchor.Name=X.rname()
																				anchor.Size=Vector3.new(55,2,55)
		anchor.Transparency=1
		anchor.Anchored=true
		anchor.CanCollide=false
		anchor.CanQuery=false
		anchor.CanTouch=false
		anchor.Parent=X.fxRoot()
		local emitter=Instance.new("ParticleEmitter")
		emitter.Parent=anchor
										emitter.EmissionDirection=Enum.NormalId.Bottom
		emitter.LockedToPart=false
						emitter.Texture="rbxasset://textures/particles/sparkles_main.dds"
		emitter.Rate=rain and 900 or 260
		emitter.Lifetime=rain and NumberRange.new(1,1.3)
			or NumberRange.new(4,6)
		emitter.Speed=NumberRange.new(rain and 60 or 8)
		emitter.Acceleration=Vector3.new(0,rain and -40 or -3,0)
		emitter.Drag=rain and 0 or 1.5
		emitter.SpreadAngle=rain and Vector2.new(3,3) or Vector2.new(35,35)
		emitter.Rotation=NumberRange.new(0,360)
		emitter.RotSpeed=NumberRange.new(rain and 0 or 40)
		emitter.LightEmission=rain and 0.3 or 0.6
				emitter.LightInfluence=0
						emitter.Size=NumberSequence.new(rain and 0.35 or 0.55)
		emitter.Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0.25),
			NumberSequenceKeypoint.new(1,rain and 0.35 or 0.6)})
		emitter.Color=ColorSequence.new(rain
			and Color3.fromRGB(180,205,235) or Color3.fromRGB(245,248,255))
		X.weatherPart=anchor
		X.weatherEmitter=emitter
		X.weatherKind=f.weather
		if not X.weatherSaid then
			X.weatherSaid=true
			X.log("INFO","weather built: "..f.weather..
				" rate "..math.floor(emitter.Rate)..
				" size "..tostring(anchor.Size.X)..
				" under "..tostring(anchor.Parent))
		end
	end
	X.weatherEmitter.Rate=(f.weather=="Rain" and 260 or 140)*
		math.clamp(f.weatherdense,0.1,3)*X.perf.weatherScale
				X.weatherPart.CFrame=CFrame.new(camera.CFrame.Position
		+Vector3.new(0,f.weather=="Rain" and 40 or 26,0))
					if not f.gradefog then
		local far=f.weather=="Rain" and 420 or 300
		X.worldRec.set(X.lighting,"FogEnd",far)
		X.worldRec.set(X.lighting,"FogStart",far*0.12)
		X.worldRec.set(X.lighting,"FogColor",f.weather=="Rain"
			and Color3.fromRGB(96,104,116) or Color3.fromRGB(198,206,218))
	end
end
function X.stepMaterial()
	local key=f.matmode.."|"..f.matrange
	if key==X.matKey then return end
	X.matKey=key
	pcall(function() X.matRec.restore() end)
	if f.matmode=="Off" then return end
	local camera=workspace.CurrentCamera
	local origin=camera and camera.CFrame.Position or Vector3.zero
	local material=Enum.Material.SmoothPlastic
	if f.matmode=="Neon" then material=Enum.Material.Neon
	elseif f.matmode=="Metal" then material=Enum.Material.Metal
	elseif f.matmode=="Glass" then material=Enum.Material.Glass
	elseif f.matmode=="Wood" then material=Enum.Material.Wood end
	local params=OverlapParams.new()
	params.FilterType=Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances={lp.Character,camera,X.fxRoot()}
	params.MaxParts=X.perf.materialMax
	local ok,parts=pcall(function()
		return workspace:GetPartBoundsInRadius(origin,
			math.clamp(f.matrange,20,400),params)
	end)
	if not ok or not parts then return end
	local budget=X.perf.materialBudget
	local initialBudget=budget
	for _,part in ipairs(parts) do
		if budget<=0 then break end
		if part:IsA("BasePart") and not a1:GetPlayerFromCharacter(
			part:FindFirstAncestorOfClass("Model") or part) then
			budget=budget-1
			X.matRec.set(part,"Material",material)
			if f.matmode=="Neon" then X.matRec.set(part,"Reflectance",0) end
		end
	end
	X.log("INFO","material pass touched "..(initialBudget-budget).." parts")
end
function X.stepWorldStudio(dt)
	local idle=f.grade=="Off" and f.weather=="Off" and f.matmode=="Off"
	if idle and X.worldStudioIdle then return end
	X.stepGrade()
	X.stepWeather()
	X.stepMaterial()
	X.worldStudioIdle=idle
end
X.stat={shots=0,hits=0,kills=0,damage=0,head=0}
X.statPanel=X.dock(X.mk("Frame",X.layer,{Name=X.rname(),
	Size=UDim2.fromOffset(186,96),BackgroundColor3=cl.pn,
	BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,ZIndex=5,
	Active=true}),"top-left")
_glass(X.statPanel,12,0.4,0.85)
X.statGrip=X.mk("TextButton",X.statPanel,{Size=UDim2.new(1,0,0,18),
	BackgroundTransparency=1,Text="Round",Font=Enum.Font.GothamBold,TextSize=12,
	TextColor3=cl.tx,AutoButtonColor=false,ZIndex=7})
X.statText=X.txt(X.statPanel,{Size=UDim2.new(1,-20,1,-24),
	Position=UDim2.fromOffset(10,20),TextColor3=cl.dm,TextSize=12,ZIndex=7,
	TextYAlignment=Enum.TextYAlignment.Top})
X.dragPanel(X.statGrip,X.statPanel)
function X.stepStats()
	if not f.stats then
		if X.statPanel.Visible then X.statPanel.Visible=false end
		return
	end
	local now=tick()
	if now<(X.statNext or 0) then return end
	X.statNext=now+X.backgroundInterval(X.perf.stats)
	local shots=math.max(X.stat.shots,0)
	local accuracy=(shots>0) and (X.stat.hits/shots*100) or 0
	local heads=(X.stat.hits>0) and (X.stat.head/X.stat.hits*100) or 0
	X.statText.Text=string.format(
		"shots      %d\nhits        %d   %.0f%%\nheadshots   %.0f%%\nkills       %d\ndamage      %d",
		shots,X.stat.hits,accuracy,heads,X.stat.kills,math.floor(X.stat.damage))
	X.statPanel.Visible=true
end
X.specPanel=X.dock(X.mk("Frame",X.layer,{Name=X.rname(),
	Size=UDim2.fromOffset(196,62),BackgroundColor3=cl.pn,
	BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,ZIndex=5}),
	"top-left")
_glass(X.specPanel,12,0.4,0.85)
X.specTitle=X.txt(X.specPanel,{Size=UDim2.new(1,-20,0,18),
	Position=UDim2.fromOffset(10,4),Text="Spectators",Font=Enum.Font.GothamBold,
	TextSize=12,TextColor3=cl.tx,ZIndex=7})
X.specText=X.txt(X.specPanel,{Size=UDim2.new(1,-20,0,32),
	Position=UDim2.fromOffset(10,24),Text="not spectating",TextSize=11,
	TextColor3=cl.dm,TextYAlignment=Enum.TextYAlignment.Top,ZIndex=7})
X.dragPanel(X.specTitle,X.specPanel)
function X.applyOverlayVisibility()
	local hidden=X.quietHeld or X.specQuiet
	X.overlaySuppressed=hidden and true or false
	if X.layer then X.layer.Visible=not hidden end
	if hidden then
		for _,entry in pairs(_ec or {}) do _hide_esp(entry) end
	end
end
X.layoutPanelsById={
	radar=X.radar,impact=X.preview,bomb=X.defuse,
}
function X.stepLayoutPreview()
	local open=X.menuOpen()
	if open then
		if not X.layoutPreviewActive then
			X.layoutPreviewActive=true
			X.layoutPreviewVisibility={}
			X.layoutPreviewParents={}
			for id,panel in pairs(X.layoutPanelsById) do
				X.layoutPreviewVisibility[id]=panel.Visible==true
				X.layoutPreviewParents[id]=panel.Parent
				if X.layoutPreviewHost then panel.Parent=X.layoutPreviewHost end
			end
		end
		if X.layoutPreviewHost then X.layoutPreviewHost.Visible=true end
		X.radar.Visible=true
		X.noiseLabel.Visible=true
		X.noiseLabel.Text="Radar · drag to position"
		X.noiseLabel.TextColor3=cl.dm
		X.preview.Visible=true
		X.previewGrip.Text="Impact preview"
		X.previewInfo.Text="Grenade landing camera · drag to position"
		X.defuse.Visible=true
		X.defuseGrip.Text="Bomb planted"
		X.defuseText.Text="Defuse kit equipped · In time"
		X.defuseTime.Text="4.2 s"
		X.defuseFill.Size=UDim2.fromScale(0.58,1)
		X.defuseFill.BackgroundColor3=cl.ag
		X.defuseAccent.BackgroundColor3=cl.ag
		-- Round and the legacy spectators card are runtime overlays, not layout
		-- editor panels. Keep them out of the main-menu preview.
		X.statPanel.Visible=false
		X.specPanel.Visible=false
		return
	end
	if not X.layoutPreviewActive then return end
	X.layoutPreviewActive=false
	for id,panel in pairs(X.layoutPanelsById) do
		panel.Parent=(X.layoutPreviewParents and X.layoutPreviewParents[id]) or X.layer
		panel.Visible=X.layoutPreviewVisibility and
			X.layoutPreviewVisibility[id]==true or false
	end
	X.layoutPreviewVisibility=nil
	X.layoutPreviewParents=nil
	if X.layoutPreviewHost then X.layoutPreviewHost.Visible=false end
	X.noiseLabel.Visible=false
	X.applyOverlayVisibility()
end
function X.freecamClass()
	if X.freecamModule==nil or (X.freecamModule==false and
		tick()>=(X.freecamRetryAt or 0)) then
		local root=_ns()
		local classes=root and root:FindFirstChild("Classes")
		local module=classes and classes:FindFirstChild("Freecam")
		local ok,value=pcall(require,module)
		X.freecamModule=(ok and type(value)=="table" and
			type(value.new)=="function") and value or false
		if not X.freecamModule then X.freecamRetryAt=tick()+1 end
	end
	return X.freecamModule or nil
end
function X.freecamStop()
	X.freeYaw=nil
	if X.freecam then
		pcall(function() X.freecam:Stop() end)
		pcall(function() X.freecam:Destroy() end)
		X.freecam=nil
	end
	X.freecamOn=false
end
function X.freecamToggle()
	if X.freecamOn then
		X.freecamStop()
		X.log("INFO","freecam off")
		return
	end
	local class=X.freecamClass()
	if not class then
		X.log("ERROR","Classes.Freecam not reachable")
		return
	end
	local ok,instance=pcall(class.new)
	if not ok or not instance then
		X.log("ERROR","freecam refused to start")
		return
	end
	X.freecam=instance
	local started=pcall(function() instance:Start() end)
	if not started then
		X.freecamStop()
		X.log("ERROR","freecam refused to start")
		return
	end
	X.freecamOn=true
											X.armCharHook()
	X.freeYaw=nil
	X.log("SUCCESS","freecam on, press the key again to leave")
end
function X.spectateController()
	if X.spectate==nil or (X.spectate==false and
		tick()>=(X.spectateRetryAt or 0)) then
		local root=_ns()
		local controllers=root and root:FindFirstChild("Controllers")
		local module=controllers and controllers:FindFirstChild("SpectateController")
		local ok,value=pcall(require,module)
		X.spectate=(ok and type(value)=="table") and value or false
		if not X.spectate then X.spectateRetryAt=tick()+1 end
	end
	return X.spectate or nil
end
function X.spectateState()
	local controller=X.spectateController()
	if not controller then return nil,nil end
	local dead=nil
	if type(controller.IsLocalPlayerDead)=="function" then
		local ok,value=pcall(controller.IsLocalPlayerDead)
		if ok then dead=value end
	end
	local watching=nil
	if type(controller.GetPlayer)=="function" then
		local ok,value=pcall(controller.GetPlayer)
		if ok and typeof(value)=="Instance" then watching=value.Name
		elseif ok and type(value)=="string" then watching=value end
	end
	return dead,watching
end
function X.spectatorNames()
	local names={}
	local character=lp.Character
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	if not character or not character:IsDescendantOf(workspace) then return names end
	if character:GetAttribute("Dead")==true then return names end
	if not _character_alive(character,humanoid) then return names end
	local side=lp:GetAttribute("Team")
	if side~="Counter-Terrorists" and side~="Terrorists" then return names end
	local mode=workspace:GetAttribute("ServerGamemode")
	for _,player in ipairs(X.allPlayers) do
		if player~=lp and player:GetAttribute("IsSpectating")==true then
									if mode~="Competitive" or player:GetAttribute("Team")==side then
				names[#names+1]=player.DisplayName or player.Name
			end
		end
	end
	table.sort(names)
	return names
end
function X.stepSpectate()
	if not f.spec then
		if X.specPanel.Visible then X.specPanel.Visible=false end
		if X.specQuiet then
			X.specQuiet=false
			X.applyOverlayVisibility()
		end
		return
	end
	local now=tick()
	if now<(X.specNext or 0) then return end
	X.specNext=now+0.5
	local dead,watching=X.spectateState()
	X.specDead=dead
	X.specWatching=watching
	local observer=X.observerPlayer()
	local spectators=X.spectatorNames()
	if observer~=lp then watching=observer.DisplayName end
	X.specText.Text=(#spectators>0)
		and ((#spectators==1 and "viewer    1" or ("viewers   "..#spectators))..
			"\n"..table.concat(spectators,", "))
		or (observer~=lp)
		and ("watching  "..tostring(watching or observer.Name)..
			"\nteam      "..tostring(_team_id(observer) or "unknown"))
		or ((dead==true and "dead - waiting for target") or "not spectating")
	X.specPanel.Visible=true
			if f.specquiet then
		local hide=(dead==true)
		if hide~=X.specQuiet then
			X.specQuiet=hide
			X.applyOverlayVisibility()
			X.log("INFO",hide and "quiet mode: overlay hidden while dead"
				or "quiet mode released")
		end
	elseif X.specQuiet then
		X.specQuiet=false
		X.applyOverlayVisibility()
	end
end
X.knifeFallbackNames={"Karambit","Butterfly Knife","M9 Bayonet","Flip Knife","Gut Knife",
    "Stiletto Knife","Skeleton Knife","LightSaber"}
function X.knifeAssetReady(name)
    if type(name)~="string" or name=="" or X.isStockKnifeName(name) then return false end
    local weaponFolder=_child(a5,"Assets","Weapons",name)
    local camera=weaponFolder and weaponFolder:FindFirstChild("Camera")
    local animationFolder=_child(a5,"Assets","WeaponAnimations",name)
    local cameraAnimations=animationFolder and animationFolder:FindFirstChild("CameraAnimations")
    local weaponData=_child(a5,"Database","Custom","Weapons",name)
    return weaponFolder~=nil and camera~=nil and camera:IsA("Model")
        and cameraAnimations~=nil and cameraAnimations:IsA("Folder")
        and weaponData~=nil and weaponData:IsA("ModuleScript")
end
function X.discoverKnifeNames()
    local list,seen={},{}
    local function add(name)
        if not seen[name] and X.knifeAssetReady(name) then
            seen[name]=true
            list[#list+1]=name
        end
    end
    for _,name in ipairs(X.knifeFallbackNames) do add(name) end
    local categoriesScript=_child(a5,"Database","Custom","GameStats","WeaponCategories")
    if categoriesScript and categoriesScript:IsA("ModuleScript") then
        local ok,categories=M.safeRequire(categoriesScript)
        if ok and type(categories)=="table" and type(categories.GetWeapons)=="function"
            and type(categories.GetCategory)=="function" then
            local got,weapons=pcall(categories.GetWeapons)
            if got and type(weapons)=="table" then
                for _,name in ipairs(weapons) do
                    local categoryOk,category=pcall(categories.GetCategory,name)
                    if categoryOk and category=="Melee" then add(name) end
                end
            end
        end
    end
    return list
end
X.knifeNames=X.discoverKnifeNames()
function X.equippedWeaponModel()
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	for _,child in ipairs(camera:GetChildren()) do
		if child:IsA("Model") and child:FindFirstChild("Weapon") then return child end
	end
	return nil
end
function X.knifeInCamera()
	local camera=workspace.CurrentCamera
	if not camera then return nil end
	for _,child in ipairs(camera:GetChildren()) do
		if child:IsA("Model") and X.isStockKnifeName(child.Name) then
			return child
		end
	end
	return nil
end
function X.removeKnife()
	if X.knifeModel then
		pcall(function() X.knifeModel:Destroy() end)
		X.knifeModel=nil
	end
	X.skinMode=nil
	X.previewDirty=true
end
function X.stepKnife()
                            if not f.knife then return end
    if not X.skinViewmodelHooked then
        X.installSkinViewmodelHook()
    end
end
function X.stepHands()
	if not X.handsFovActive() then
		pcall(X.restoreAllHandsViewmodels)
		pcall(X.restoreViewmodelNearPlane)
		return
	end
	local nearPlaneApplied=X.stepViewmodelNearPlane()
	if nearPlaneApplied then
		pcall(X.restoreAllHandsViewmodels)
		return
	end
	X.installSkinViewmodelHook()
	X.captureCurrentSkinViewmodels()
	for vm in pairs(X.skinKnownViewmodels) do
		if type(vm)=="table" and vm.IsEquipped~=false then
			pcall(X.applyHandsViewmodel,vm)
		end
	end
end
X.grounded=false
X.groundAt=0
X.aaFlip=1
function X.releaseFlight()
	if X.flyOn then
		X.flyOn=false
		if X.flyHum and X.flyHum.Parent then
			pcall(function() X.flyHum.PlatformStand=X.flyStand end)
		end
		X.flyHum=nil
	end
	M.flyVisibleRoot=nil;M.flyVisibleHum=nil
	M.flyVisibleVelocity=nil;M.flyVisibleAngular=nil;M.flyVisibleStand=nil
end
function X.claimFlight(humanoid,root)
	if not X.flyOn or X.flyHum~=humanoid then
		if X.flyHum and X.flyHum.Parent then
			pcall(function() X.flyHum.PlatformStand=X.flyStand end)
		end
		M.movementReadInternal=true
		M.flyVisibleRoot=root
		M.flyVisibleHum=humanoid
		M.flyVisibleStand=humanoid.PlatformStand
		M.flyVisibleVelocity=X.velocityOf(root.Parent,root)
		M.flyVisibleAngular=root.AssemblyAngularVelocity
		M.movementReadInternal=false
		M.aaVisibleRoot=nil;M.aaVisibleCFrame=nil
		X.flyOn=true
		X.flyHum=humanoid
		X.flyStand=humanoid.PlatformStand
	end
	humanoid.PlatformStand=true
end
function X.flyKeyDown()
	if X.usesActivationBind("fly") then return f.fly==true end
	local key=f.flykey
	if key=="Always" then return true end
	if a3:GetFocusedTextBox() then return false end
	if key=="Alt" then
		return a3:IsKeyDown(Enum.KeyCode.LeftAlt) or
			a3:IsKeyDown(Enum.KeyCode.RightAlt)
	end
	if key=="RMB" then
		return a3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	end
	return a3:IsKeyDown(Enum.KeyCode.LeftShift) or
		a3:IsKeyDown(Enum.KeyCode.RightShift)
end
function X.stepNoclipHeight(humanoid,root)
	if not _xg("nc") or not f.ncfloat or not root then return false end
	if X.blocked() then return false end
	local rise=0
	if not a3:GetFocusedTextBox() then
		if a3:IsKeyDown(Enum.KeyCode.Space) then rise=rise+1 end
		if a3:IsKeyDown(Enum.KeyCode.LeftControl) then rise=rise-1 end
	end
	local velocity=X.velocityOf(root.Parent,root)
	X.writeLocalVelocity(root,Vector3.new(velocity.X,
		rise*math.max(f.ncspeed,1),velocity.Z),false)
	return true
end
function X.stepNoclipMotion(dt,root)
	if not _xg("nc") or X.blocked() or not root then
		X.ncLastRootPosition=nil
		X.ncGhostUntil=0
		return false
	end
	local _,state=X.movementState(root.Parent)
	if not state then return false end
	local position=root.Position
	local previous=X.ncLastRootPosition
	X.ncLastRootPosition=position
	if typeof(previous)~="Vector3" then return false end
	local direction=_movement_input_direction()
	local rise=0
	if f.ncfloat and not a3:GetFocusedTextBox() then
		if a3:IsKeyDown(Enum.KeyCode.Space) then rise=rise+1 end
		if a3:IsKeyDown(Enum.KeyCode.LeftControl) then rise=rise-1 end
	end
	if direction.Magnitude<0.01 and rise==0 then return false end
	local horizontalSpeed=(_xg("sp") and tonumber(f.sv)) or 18.75
	local wanted=direction*math.max(horizontalSpeed or 18.75,1)*dt+
		Vector3.new(0,rise*math.max(tonumber(f.ncspeed) or 24,1)*dt,0)
	if wanted.Magnitude<=0 then return false end
	local params=X.motionCastParams()
	local hit=workspace:Raycast(position,wanted.Unit*math.max(wanted.Magnitude+0.8,1),params)
	local now=tick()
	if hit then X.ncGhostUntil=now+0.4 end
	if now>(X.ncGhostUntil or 0) then return false end
	local actual=position-previous
	local missing=Vector3.zero
	if direction.Magnitude>0.01 then
		local expected=direction*math.max(horizontalSpeed or 18.75,1)*dt
		local made=math.max(actual:Dot(direction),0)
		missing=missing+direction*math.max(expected.Magnitude-made,0)
	end
	if rise~=0 then
		local expectedY=rise*math.max(tonumber(f.ncspeed) or 24,1)*dt
		local madeY=actual.Y
		if math.sign(madeY)~=math.sign(expectedY) then madeY=0 end
		missing=missing+Vector3.new(0,
			math.sign(expectedY)*math.max(math.abs(expectedY)-math.abs(madeY),0),0)
	end
	if missing.Magnitude<=0.0001 then return false end
	local shifted=X.shiftLocalMovement(root,missing)
	if shifted then X.ncLastRootPosition=root.Position end
	return shifted
end
function X.stepFly(dt,humanoid,root)
	if X.blocked() then X.releaseFlight();return false end
			if f.bh and not f.fly then
		X.releaseFlight()
		return false
	end
	if (not f.fly and not f.hover) or not root then
		X.releaseFlight()
		return false
	end
			local move=Vector3.zero
	if f.fly and X.flyKeyDown() then
		local camera=workspace.CurrentCamera
		if camera and not a3:GetFocusedTextBox() then
			local cf=camera.CFrame
			if a3:IsKeyDown(Enum.KeyCode.W) then move=move+cf.LookVector end
			if a3:IsKeyDown(Enum.KeyCode.S) then move=move-cf.LookVector end
			if a3:IsKeyDown(Enum.KeyCode.D) then move=move+cf.RightVector end
			if a3:IsKeyDown(Enum.KeyCode.A) then move=move-cf.RightVector end
		end
	end
	local steering=move.Magnitude>0.01
					if not steering and not f.hover then
		X.releaseFlight()
		return false
	end
	if humanoid then X.claimFlight(humanoid,root) end
	local wrote=false
	if steering then
				X.writeLocalVelocity(root,move.Unit*math.max(f.flyspeed,1),false)
		root.AssemblyAngularVelocity=Vector3.new(0,0,0)
		wrote=true
	end
	if f.hover then
						local velocity=X.velocityOf(root.Parent,root)
		X.writeLocalVelocity(root,Vector3.new(velocity.X,0,velocity.Z),false)
		root.AssemblyAngularVelocity=Vector3.new(0,0,0)
		wrote=true
	end
	return wrote
end
function X.spiderKeyDown()
	if X.usesActivationBind("spider") then return f.spider==true end
	local key=f.spiderkey
	if key=="Always" then return true end
	if a3:GetFocusedTextBox() then return false end
	if key=="Alt" then
		return a3:IsKeyDown(Enum.KeyCode.LeftAlt) or
			a3:IsKeyDown(Enum.KeyCode.RightAlt)
	end
	if key=="RMB" then
		return a3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	end
	if key=="Space" then return a3:IsKeyDown(Enum.KeyCode.Space) end
	return a3:IsKeyDown(Enum.KeyCode.LeftShift) or
		a3:IsKeyDown(Enum.KeyCode.RightShift)
end
function X.stepSpider(humanoid,root)
	if not _xg("spider") or X.blocked() or not root then
		X.spiderOn=false
		return false
	end
	if not X.spiderKeyDown() then X.spiderOn=false;return false end
	local move=_movement_input_direction()
	if move.Magnitude<0.01 then X.spiderOn=false;return false end
	local params=X.motionCastParams()
	local hit=workspace:Raycast(root.Position,
		move*math.clamp(f.spiderreach,1,8),params)
			if not hit or math.abs(hit.Normal.Y)>0.5 then X.spiderOn=false;return false end
	X.spiderOn=true
	local rise=math.max(f.spiderspeed,1)
	if not a3:GetFocusedTextBox() and
		a3:IsKeyDown(Enum.KeyCode.LeftControl) then
		rise=-rise
	end
		local into=-hit.Normal*4
	X.writeLocalVelocity(root,Vector3.new(into.X,rise,into.Z),false)
	root.AssemblyAngularVelocity=Vector3.zero
	return true
end
function X.characterClass()
	if X.charClass==nil or (X.charClass==false and tick()>=(X.charClassRetryAt or 0)) then
		local module=_child(_ns(),"Classes","Character")
		local ok,value=M.safeRequire(module)
		X.charClass=(ok and type(value)=="table" and
			(type(value.MoveFunction)=="function" or
				type(value.Jump)=="function")) and value or false
		if not X.charClass then X.charClassRetryAt=tick()+1 end
	end
	return X.charClass or nil
end
function X.groundUnder(root)
	if not root then return true end
	local params=X.motionCastParams()
	return workspace:Raycast(root.Position,Vector3.new(0,-3.6,0),params)~=nil
end
function X.armCharHook()
	if X.jumpRestore then return true end
	X.currentCharacterController()
	local class=X.characterClass()
	if not class then
		X.log("ERROR","Classes.Character not reachable")
		return false
	end
	local method=type(class.MoveFunction)=="function" and "MoveFunction" or "Jump"
	local ok,_,_,_,restore=_hook_method(class,method,function(original,self,...)
		if type(self)~="table" then return original(self,...) end
		X.charSelf=self
		local state=type(self.MovementState)=="table" and self.MovementState or nil
		local before=state and state.LastJumpTick or self.LastJumpTick
		local held=f.bh and not X.flyOn and not a3:GetFocusedTextBox() and
			X.jumpInputHeld()
		X.bhAutoHeld=held==true
		if method=="MoveFunction" and held and state and state.OnGround==true then
			local timeline=self.MovementJumpInput
			if type(timeline)=="table" and type(timeline.Push)=="function" then
				local now=workspace:GetServerTimeNow()
																pcall(timeline.Push,timeline,false,now-0.000001)
				pcall(timeline.Push,timeline,true,now)
				self.MovementJumpInputUsesExplicitEvents=true
			end
		elseif method=="Jump" and held then
			self.IsJumpRequested=true
		end
		local result=table.pack(original(self,...))
		state=type(self.MovementState)=="table" and self.MovementState or state
		local after=state and state.LastJumpTick or self.LastJumpTick
		if after~=before then X.jumpWanted=true end
		return table.unpack(result,1,result.n)
	end)
	if not ok then
		X.log("ERROR","Character."..method.." could not be wrapped")
		return false
	end
	X.charHookMethod=method
	X.jumpRestore=restore
	return true
end
function X.releaseCharHook()
	if not X.jumpRestore then return end
	if X.needsCharHook and X.needsCharHook() then return end
	pcall(X.jumpRestore)
	X.jumpRestore=nil
	X.charHookMethod=nil
	X.charSelf=nil
end
function X.needsCharHook()
	if f.bh and not X.simHooked then return true end
			if X.currentCharacterController() then return false end
	return _xg("ej") or _xg("sp") or _xg("nc") or
		f.fly or f.hover or _xg("spider") or _xg("ij") or
		_xg("aa") or X.freecamOn==true
end
function X.stepInfJump(humanoid,root)
	if not _xg("ij") or X.blocked() or not root then
		X.ijHeld=false
		return
	end
	local pressed=(not a3:GetFocusedTextBox()) and X.jumpInputHeld()
	local newPress=pressed and not X.ijHeld
	X.ijHeld=pressed
	if not newPress then return end
			local _,state=X.movementState(root.Parent)
	if state and state.OnGround==true then return end
	if not state then
		if humanoid and humanoid.FloorMaterial~=Enum.Material.Air then return end
		if not humanoid and X.groundUnder(root) then return end
	end
	local now=tick()
	if now-(X.ijAt or 0)<math.max(f.ijgap,0.05) then return end
	X.ijAt=now
			X.ijPending=true
end
function X.stepFreecamHold(root)
	if not X.freecamOn then return end
	if root and not X.simHooked then
		local velocity=X.velocityOf(root.Parent,root)
		if velocity.X~=0 or velocity.Z~=0 then
			X.writeLocalVelocity(root,Vector3.new(0,velocity.Y,0))
		end
	end
	local controller=X.charSelf
	if type(controller)~="table" then return end
	if type(controller.TargetYRotation)~="number" then return end
	if not X.freeYaw then
		X.freeYaw=tonumber(controller.CurrentYRotation)
		if not X.freeYaw then return end
	end
	controller.TargetYRotation=X.freeYaw
	controller.CurrentYRotation=X.freeYaw
	local align=X.alignOf(root)
	if align then align.CFrame=CFrame.Angles(0,X.freeYaw,0) end
end
function X.stepEdge(humanoid,root)
	if not _xg("ej") or not root then X.grounded=false;return end
	local grounded=X.groundUnder(root)
	local now=tick()
	if grounded then X.groundAt=now end
	local velocity=X.velocityOf(root.Parent,root)
	if X.grounded and not grounded and velocity.Y<2 and
		now-X.groundAt<0.12 then
		local controller=X.charSelf
		local timeline=type(controller)=="table" and controller.MovementJumpInput
		if type(timeline)=="table" and type(timeline.Pulse)=="function" then
			pcall(timeline.Pulse,timeline,workspace:GetServerTimeNow())
		elseif humanoid then
			M.setScriptJump(humanoid)
		end
	end
	X.grounded=grounded
end
function X.alignOf(root)
	if X.alignPart==root and X.align and X.align.Parent then return X.align end
	X.alignPart=root
	X.align=root and root:FindFirstChildOfClass("AlignOrientation") or nil
	if not X.align and root then
		local character=root.Parent
		X.align=character and character:FindFirstChildWhichIsA(
			"AlignOrientation",true) or nil
	end
	return X.align
end
function X.antiAim(root,dt)
			if not X.jumpRestore then X.armCharHook() end
	local camera=workspace.CurrentCamera
	local base=0
	if camera then
		local look=camera.CFrame.LookVector
		base=math.atan2(-look.X,-look.Z)
	end
	local now=os.clock()
	local updateRate=math.clamp(tonumber(f.aarate) or 15,1,60)
	if not X.aaYaw or now>=(X.aaNext or 0) then
		X.aaNext=now+1/updateRate
		local mode=f.aam
		local yaw
		local flip=(math.floor(now*updateRate)%2==0) and 1 or -1
		X.aaFlip=flip
		if mode=="Jitter" then
			yaw=base+math.rad(f.aajit*flip)
		elseif mode=="Backwards" then
			yaw=base+math.pi
		elseif mode=="Sway" then
			yaw=base+math.rad(math.sin(now*updateRate*math.pi)*
				math.min(f.aajit,90))
		elseif mode=="Random" then
			yaw=math.rad(math.random()*360)
		elseif mode=="Left" then
			yaw=base+math.rad(90)
		elseif mode=="Right" then
			yaw=base-math.rad(90)
		else
			yaw=math.rad((now*(tonumber(f.aaspin) or 480))%360)
		end
		yaw=yaw+math.rad(f.aayaw)
		X.aaYaw=(yaw+math.pi)%(math.pi*2)-math.pi
	end
				local amount=math.rad(math.clamp(tonumber(f.aapamp) or 65,0,85))
	local headRate=math.clamp(tonumber(f.aaprate) or 12,1,40)
	local headFlip=(math.floor(now*headRate)%2==0) and 1 or -1
	local pitch=0
	if f.aap=="Down" then pitch=amount
	elseif f.aap=="Up" then pitch=-amount
	elseif f.aap=="Jitter" then pitch=amount*headFlip
	elseif f.aap=="Sway" then pitch=amount*math.sin(now*headRate*math.pi)
	elseif f.aap=="Random" then
		if now>=(X.aaHeadNext or 0) then
			X.aaHeadNext=now+1/headRate
			X.aaHeadRandom=(math.random()*2-1)*amount
		end
		pitch=X.aaHeadRandom or 0
	end
	X.aaHeadPitch=pitch
	X.aaHeadRoll=math.rad(math.clamp(tonumber(f.aaroll) or 0,-60,60))*headFlip
																															X.aaPitch=0
	X.armAntiAim()
end
function X.restoreAntiAimHead()
	if X.aaNeck and X.aaNeck.Parent and X.aaNeckC0 then
		pcall(function() X.aaNeck.C0=X.aaNeckC0 end)
	end
	X.aaNeck=nil
	X.aaNeckC0=nil
	X.aaHeadPitch=0
	X.aaHeadRoll=0
end
function X.applyAntiAimHead(character)
	local torso=character and (character:FindFirstChild("UpperTorso") or
		character:FindFirstChild("Torso"))
	local neck=torso and torso:FindFirstChild("Neck")
	if not neck or not neck:IsA("Motor6D") then
		X.restoreAntiAimHead()
		return
	end
	if X.aaNeck~=neck then
		X.restoreAntiAimHead()
		X.aaNeck=neck
		X.aaNeckC0=neck.C0
	end
	local pitch=X.aaHeadPitch or 0
	local roll=X.aaHeadRoll or 0
	if f.aap=="Off" and math.abs(roll)<0.0001 then
		if X.aaNeckC0 then neck.C0=X.aaNeckC0 end
		return
	end
	neck.C0=X.aaNeckC0*CFrame.Angles(pitch,0,roll)
end
function X.armAntiAim()
	if X.aaConn then return end
	X.aaConn=a2.Heartbeat:Connect(function()
		if not _on or not _xg("aa") or X.aaYaw==nil then
			X.restoreAntiAimHead()
			return
		end
		local character=lp.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local yaw=X.aaYaw
		X.applyAntiAimHead(character)
																local humanoid=character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.AutoRotate then humanoid.AutoRotate=false end
		local controller=X.charSelf
		if type(controller)=="table" and
			type(controller.TargetYRotation)=="number" then
															controller.TargetYRotation=yaw
			controller.CurrentYRotation=yaw
		end
														local align=X.alignOf(root)
		if align and align.Enabled then
			align.CFrame=CFrame.Angles(0,yaw,0)
		else
			local at=root.Position
			if at.X==at.X then
				root.CFrame=CFrame.new(at)*CFrame.Angles(X.aaPitch or 0,yaw,0)
			end
		end
	end)
	table.insert(_connections,X.aaConn)
end
X.aaPresetNames={"HvH Balanced","Head Breaker","Low Delta","Fast Jitter",
	"Static Back","Spinbot","Chaos","Custom"}
X.aaPresets={
	["HvH Balanced"]={aam="Jitter",aap="Sway",aayaw=180,aajit=118,
		aaspin=540,aarate=32,aapamp=54,aaprate=17,aaroll=8},
	["Head Breaker"]={aam="Random",aap="Jitter",aayaw=180,aajit=168,
		aaspin=900,aarate=48,aapamp=82,aaprate=34,aaroll=24},
	["Low Delta"]={aam="Sway",aap="Down",aayaw=180,aajit=38,
		aaspin=300,aarate=20,aapamp=32,aaprate=10,aaroll=0},
	["Fast Jitter"]={aam="Jitter",aap="Jitter",aayaw=0,aajit=145,
		aaspin=480,aarate=36,aapamp=58,aaprate=20,aaroll=10},
	["Static Back"]={aam="Backwards",aap="Down",aayaw=0,aajit=90,
		aaspin=360,aarate=20,aapamp=48,aaprate=12,aaroll=0},
	Spinbot={aam="Spin",aap="Sway",aayaw=0,aajit=110,
		aaspin=840,aarate=60,aapamp=52,aaprate=16,aaroll=12},
	Chaos={aam="Random",aap="Random",aayaw=0,aajit=180,
		aaspin=720,aarate=30,aapamp=72,aaprate=24,aaroll=18},
}
function X.applyAntiAimPreset()
	local preset=X.aaPresets[f.aapreset]
	if not preset then return false end
	for key,value in pairs(preset) do f[key]=value end
	X.aaYaw=nil;X.aaNext=nil;X.aaHeadNext=nil
	return true
end
X.bulletHooked=false
X.rageSolution=nil
X.rageStamp=-1
X.rageOrigin=nil
X.rageLook=nil
X.rageAutoPlayer=nil
X.rageAutoFrames=0
function X.rageAutoReady(solution)
	if not solution or not solution.player or not solution.part then
		X.rageAutoPlayer=nil
		X.rageAutoFrames=0
		return false
	end
	if X.rageAutoPlayer==solution.player then
		X.rageAutoFrames=X.rageAutoFrames+1
	else
		X.rageAutoPlayer=solution.player
		X.rageAutoFrames=1
	end
	return X.rageAutoFrames>=(f.hvh and 1 or 2)
end
function X.rayIgnoreList()
	if X.rayIgnoreStamp==X.frame and type(X.rayIgnoreCached)=="table" then
		return X.rayIgnoreCached
	end
	if X.getRayIgnore==nil or (X.getRayIgnore==false and
		tick()>=(X.rayIgnoreRetryAt or 0)) then
		local module=_child(_ns(),"Components","Common","GetRayIgnore")
		local ok,value=M.safeRequire(module)
		X.getRayIgnore=(ok and type(value)=="function") and value or false
		if not X.getRayIgnore then X.rayIgnoreRetryAt=tick()+1 end
	end
	if X.getRayIgnore then
		local ok,list=pcall(X.getRayIgnore)
		if ok and type(list)=="table" then
			X.rayIgnoreStamp=X.frame
			X.rayIgnoreCached=list
			return list
		end
	end
	X.rayIgnoreFallback=X.rayIgnoreFallback or {}
	table.clear(X.rayIgnoreFallback)
	local character=lp.Character
	local camera=workspace.CurrentCamera
	if character then X.rayIgnoreFallback[#X.rayIgnoreFallback+1]=character end
	if camera then X.rayIgnoreFallback[#X.rayIgnoreFallback+1]=camera end
	X.rayIgnoreStamp=X.frame
	X.rayIgnoreCached=X.rayIgnoreFallback
	return X.rayIgnoreFallback
end
function X.chainHit(hits,instance,position,normal,material,distance,isExit)
	X.chainHitPool=X.chainHitPool or {}
	local index=#hits+1
	local record=X.chainHitPool[index]
	if not record then record={};X.chainHitPool[index]=record end
	record.Instance=instance
	record.Position=position
	record.Normal=normal
	record.Material=material
	record.Distance=distance
	record.Exit=isExit==true
	hits[index]=record
	return record
end
function X.chainGrazeHit(hits,part,origin,direction,along,walls,spent)
	local point=_onPart(part,origin+direction*along)
	local range=(point-origin).Magnitude
	X.chainHit(hits,part,point,(origin-point).Unit,"Plastic",range,false)
	return hits,direction,range,walls,spent
end
function X.copyChainHits(source)
	X.rageBestHits=X.rageBestHits or {}
	X.rageBestHitPool=X.rageBestHitPool or {}
	local target=X.rageBestHits
	table.clear(target)
	for index=1,#source do
		local hit=source[index]
		local record=X.rageBestHitPool[index]
		if not record then record={};X.rageBestHitPool[index]=record end
		record.Instance=hit.Instance
		record.Position=hit.Position
		record.Normal=hit.Normal
		record.Material=hit.Material
		record.Distance=hit.Distance
		record.Exit=hit.Exit==true
		target[index]=record
	end
	return target
end
function X.ragepoints(character)
	local points=X.pointBuffer
	if not points then points={};X.pointBuffer=points end
	table.clear(points)
	local head=character:FindFirstChild("Head")
	local upper=character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	local root=character:FindFirstChild("HumanoidRootPart")
	local lower=character:FindFirstChild("LowerTorso")
	local mode="Multi"
	if not f.hvh then
		if f.sa then mode=f.sapoint
		elseif f.mb then mode=f.mbpoint end
	end
	if mode=="Head" then
		if head then points[#points+1]=head end
		if not head and root then points[#points+1]=root end
		return points
	end
	if mode=="Body" then
		if upper then points[#points+1]=upper end
		if root then points[#points+1]=root end
		return points
	end
		if head then points[#points+1]=head end
	if upper then points[#points+1]=upper end
	if root then points[#points+1]=root end
	if lower then points[#points+1]=lower end
	return points
end
X.pointOffsets={
	Vector3.new(0,0,0),
	Vector3.new(0,0.35,0),
	Vector3.new(0,-0.35,0),
	Vector3.new(0.3,0,0),
	Vector3.new(-0.3,0,0),
}
function _approach(origin,direction,point)
	local along=(point-origin):Dot(direction)
	if along<0 then return math.huge,0 end
	return ((origin+direction*along)-point).Magnitude,along
end
function _onPart(part,point)
	local ok,local_=pcall(function() return part.CFrame:PointToObjectSpace(point) end)
	if not ok then return part.Position end
	local half=part.Size*0.5
	local clamped=Vector3.new(
		math.clamp(local_.X,-half.X,half.X),
		math.clamp(local_.Y,-half.Y,half.Y),
		math.clamp(local_.Z,-half.Z,half.Z))
	return part.CFrame:PointToWorldSpace(clamped)
end
function X.rageActive()
	return f.sa or f.mb or f.eh
end
X.hvhProfileKeys={"sa","saauto","satight","safov","samax","sapri",
	"sapoint","samulti","saaw","sawall","sathick",
	"mb","mbaim","mbmode","mbfov","mbmax","mbpoint",
	"mbmulti","mbpri","eh","ehpart","ehsize","ns","rf","rfloud",
	"aa","aam","aap","aapamp","aaprate","aaroll","aajit","aarate"}
function X.applyHvhProfile()
	if not X.hvhSaved then
		X.hvhSaved={}
		for _,key in ipairs(X.hvhProfileKeys) do X.hvhSaved[key]=f[key] end
	end
	local style=f.hvhstyle or "Aggressive"
	f.sa=true;f.saauto=true;f.sapri="threat";f.sapoint="Multi";f.samulti=true
	f.saaw=true;f.samax=1000;f.aa=true;f.aam="Jitter";f.aap="Jitter"
	-- HvH may optimise the solver and enable its ordinary fast-fire baseline, but
	-- Ignore Weapon Rate is an explicit loud user choice. Preserve the switch
	-- exactly as it was, including while changing profiles, so Maximum cannot
	-- silently enable it again after the player turns it off.
	f.ns=true;f.rf=true
	if style=="Adaptive" then
		f.satight=true;f.safov=180;f.sawall=2;f.sathick=12
		f.eh=false;f.mb=false
		f.aajit=125;f.aarate=24;f.aapamp=55;f.aaprate=16;f.aaroll=8
	elseif style=="Maximum" then
		f.satight=false;f.safov=360;f.sawall=4;f.sathick=40
		f.eh=true;f.ehpart="All";f.ehsize=3
		f.mb=true;f.mbaim="target";f.mbmode="clean"
		f.mbpoint="Multi";f.mbmulti=true;f.mbpri="threat";f.mbmax=1000
		f.aajit=175;f.aarate=45;f.aapamp=80;f.aaprate=32;f.aaroll=25
	else
		f.satight=false;f.safov=300;f.sawall=3;f.sathick=24
		f.eh=true;f.ehpart="Head";f.ehsize=2.2;f.mb=false
		f.aajit=155;f.aarate=32;f.aapamp=70;f.aaprate=24;f.aaroll=15
	end
	X.hvhTarget=nil;X.hvhTargetAt=0
	X.playerNext=0
	X.scheduler.next={}
	X.installBullet()
	X.log("SUCCESS","HvH "..style.." profile active")
	_defer(function()
		if _on and X.buildTabs and X.tabs then
			X.buildTabs()
			if X.active then X.openModule(X.active) end
		end
	end)
end
function X.restoreHvhProfile()
	X.hvhTarget=nil;X.hvhTargetAt=0
	if X.hvhShotAt then table.clear(X.hvhShotAt) end
	if X.shotLog then table.clear(X.shotLog) end
	if not f.sesp and X.soundConn then
		pcall(function() X.soundConn:Disconnect() end)
		X.soundConn=nil
	end
	if _unloading then X.hvhSaved=nil return end
	if X.hvhSaved then
		for key,value in pairs(X.hvhSaved) do f[key]=value end
		X.hvhSaved=nil
	end
	if X.rageActive() or f.ns then X.installBullet() else X.removeBullet() end
	if not f.aa then pcall(X.restoreAntiAimHead) end
	_defer(function()
		if _on and X.buildTabs and X.tabs then
			X.buildTabs()
			if X.active then X.openModule(X.active) end
		end
	end)
end
function X.hvhHitboxBias(solved,entry)
	if not solved or not solved.part or not entry then return 0 end
	local name=solved.part.Name
	local head=name=="Head"
	local body=name=="UpperTorso" or name=="LowerTorso" or
		name=="Torso" or name=="HumanoidRootPart"
	if not head and not body then return 0 end
	local armour=X.attr(entry.player,"Armor","Armour","ArmorValue")
	if armour==nil then
		armour=X.attr(entry.character,"Armor","Armour","ArmorValue")
	end
	armour=(type(armour)=="number" and armour>0) or armour==true
	local bodyShots=X.shotsToKill(entry.character,entry.humanoid,
		math.max(tonumber(solved.distance) or 0,0),
		(tonumber(solved.walls) or 0)>0,armour)
	if not bodyShots then return 0 end
	if bodyShots>1 then
		if head then return -1.45 end
		return 0.70
	end
	if body then return -1.50 end
	return 0.20
end
function X.hvhThreatScore(solved,entry,origin,reach)
	local distance=math.max(tonumber(solved.distance) or 0,0)
	local health=math.max(_health_of(entry.character,entry.humanoid),0)
	local maximum=_max_health_of(entry.character,entry.humanoid)
	local score=(distance/math.max(reach,1))*2+
		(solved.angle/math.pi)*0.65+(health/math.max(maximum,1))*0.3
	local root=entry.root
	if root and typeof(origin)=="Vector3" then
		local toward=origin-root.Position
		if toward.Magnitude>0.1 then
			local aim=math.acos(math.clamp(root.CFrame.LookVector:Dot(toward.Unit),-1,1))
			score=score+(aim/math.pi)*1.35
		end
	end
	local fired=X.hvhShotAt and X.hvhShotAt[entry.player]
	if fired then
		local age=tick()-fired
		if age<1.5 then score=score-(1-age/1.5)*1.4 end
	end
	local equipped=tostring(entry.player:GetAttribute("CurrentEquipped") or "")
	local lower=string.lower(equipped)
	if equipped~="" and not string.find(lower,"knife",1,true) and
		not string.find(lower,"grenade",1,true) then score=score-0.2 end
	if solved.walls==0 then score=score-0.45 else score=score+solved.walls*0.25 end
	if X.hvhTarget==entry.player then score=score*0.52 end
	score=score+X.hvhHitboxBias(solved,entry)
	return score
end
function X.coneCeiling()
	if not f.satight then return 180 end
	local spread=X.liveSpread()
	if type(spread)~="number" or spread<=0 then return 2 end
		return math.clamp(spread,0.25,180)
end
function X.rageCone()
	local wanted
	if f.sa then
								local full=math.clamp(tonumber(f.safov) or 1,1,360)
		if f.hvh then
			full=math.max(full,(f.hvhstyle=="Adaptive") and 180 or
				((f.hvhstyle=="Maximum") and 360 or 300))
		end
		wanted=full*0.5
	elseif f.mb then wanted=math.clamp(f.mbfov,1,180)
	else wanted=3 end
	return math.min(wanted,X.coneCeiling())
end
function X.rageReach()
	if f.sa then return math.clamp(tonumber(f.samax) or 600,50,1000) end
	if f.mb then return math.clamp(tonumber(f.mbmax) or 600,50,1000) end
	return math.clamp(tonumber(f.ehmax) or 600,50,1000)
end
function X.ragePriority()
	if f.hvh then return "threat" end
	if f.sa then return f.sapri end
	if f.mb then return f.mbpri end
	return "distance"
end
function X.rageMultipoint()
	if f.hvh then return true end
	if f.sa then return f.samulti end
	if f.mb then return f.mbmulti end
	return true
end
X.ehHeads={Head=true}
X.ehBodies={UpperTorso=true,LowerTorso=true,Torso=true,HumanoidRootPart=true}
function X.ehCovers(part)
	if f.ehpart=="All" then return true end
	if f.ehpart=="Head" then return X.ehHeads[part.Name]==true end
	if f.ehpart=="Body" then return X.ehBodies[part.Name]==true end
	return true
end
function X.rageChain(origin,target,part,penetration)
	local delta=target-origin
	local distance=delta.Magnitude
	if distance<0.05 then return nil end
	local direction=delta.Unit
	local ignore=X.rayIgnoreList()
	local scratch=X.chainIgnore
	if not scratch then scratch={};X.chainIgnore=scratch end
	table.clear(scratch)
	for index=1,#ignore do scratch[index]=ignore[index] end
	local params=X.rageRayParams
	params.FilterDescendantsInstances=scratch
	local hits=X.chainHits
	if not hits then hits={};X.chainHits=hits end
	table.clear(hits)
	local magic=f.mb
	local quiet=f.mb and f.mbmode=="clean"
	local walls=0
	local spent=0
	local maxWalls=magic and 64 or (f.saaw and math.floor(f.sawall) or 0)
	local budget=magic and math.huge
		or (f.saaw and math.min(penetration or 0,f.sathick) or 0)
	local travelled=0
		local reach=0
	local closest,along=math.huge,0
	if f.eh and X.ehCovers(part) then
		reach=part.Size.Magnitude*0.5*math.max(f.ehsize,1)
		closest,along=_approach(origin,direction,part.Position)
	end
	local grazes=reach>0 and closest<=reach
	for _=1,66 do
		local remaining=distance-travelled
		if remaining<=0 then
			if grazes then
				return X.chainGrazeHit(hits,part,origin,direction,along,walls,spent)
			end
			return nil
		end
		local hit=workspace:Raycast(origin+direction*travelled,direction*remaining,params)
		if not hit then
			if grazes then
				return X.chainGrazeHit(hits,part,origin,direction,along,walls,spent)
			end
						return hits,direction,distance,walls,spent
		end
		local entry=(hit.Position-origin).Magnitude
		if hit.Instance==part or hit.Instance:IsDescendantOf(part.Parent) then
			X.chainHit(hits,hit.Instance,hit.Position,hit.Normal,
				hit.Material.Name,entry,false)
			return hits,direction,entry,walls,spent
		end
		if grazes and along<entry then
			return X.chainGrazeHit(hits,part,origin,direction,along,walls,spent)
		end
		if walls>=maxWalls then return nil end
		local back=X.rageBackParams
		table.clear(X.rageBackInclude)
		X.rageBackInclude[1]=hit.Instance
		back.FilterDescendantsInstances=X.rageBackInclude
		local far=origin+direction*distance
		local exitHit=workspace:Raycast(far,-direction*(distance-entry),back)
		local exitAt=exitHit and (exitHit.Position-origin).Magnitude or (entry+0.5)
		local thickness=math.max(exitAt-entry,0)
		if spent+thickness>budget then return nil end
		spent=spent+thickness
		walls=walls+1
		if not quiet then
			X.chainHit(hits,hit.Instance,hit.Position,hit.Normal,
				hit.Material.Name,entry,false)
			if exitHit then
				X.chainHit(hits,exitHit.Instance,exitHit.Position,exitHit.Normal,
					exitHit.Material.Name,exitAt,true)
			end
		end
		scratch[#scratch+1]=hit.Instance
		params.FilterDescendantsInstances=scratch
		travelled=math.max(exitAt+0.02,entry+0.02)
	end
	if grazes then
		return X.chainGrazeHit(hits,part,origin,direction,along,walls,spent)
	end
	return nil
end
function X.grazeSolve(origin,direction)
	local bestPart,bestPoint,bestScore=nil,nil,math.huge
	local limit=math.max(tonumber(f.ehmax) or 600,1)
	local scale=math.max(tonumber(f.ehsize) or 1,1)
	for _,entry in ipairs(X.plist) do
		if not entry.friendly and entry.character and
			_combat_player(entry.player,entry.character,entry.humanoid,entry.root) then
			for _,part in ipairs(entry.character:GetChildren()) do
				if part:IsA("BasePart") and X.ehCovers(part) then
					local reach=part.Size.Magnitude*0.5*scale
					local closest,along=_approach(origin,direction,part.Position)
					if along>0 and along<=limit and closest<=reach and
						closest<bestScore then
						bestScore=closest
						bestPart=part
						bestPoint=_onPart(part,origin+direction*along)
					end
				end
			end
		end
	end
	return bestPart,bestPoint
end
function X.fireCFrame()
				if X.eyeCFrame then return X.eyeCFrame end
	local camera=workspace.CurrentCamera
	return camera and camera.CFrame or nil
end
function X.throughChain(origin,direction)
	if typeof(origin)~="Vector3" or typeof(direction)~="Vector3" or direction.Magnitude<0.001 then
		local fireCf=X.fireCFrame()
		if not fireCf then return nil end
		origin,direction=fireCf.Position,fireCf.LookVector
	end
	direction=direction.Unit
	local range=math.max(f.mbmax,50)
	local ignore=X.rayIgnoreList()
	local scratch=X.chainIgnore
	if not scratch then scratch={};X.chainIgnore=scratch end
	table.clear(scratch)
	for index=1,#ignore do scratch[index]=ignore[index] end
	local params=X.throughRayParams
	params.FilterDescendantsInstances=scratch
	local hits=X.chainHits
	if not hits then hits={};X.chainHits=hits end
	table.clear(hits)
	local quiet=f.mbmode=="clean"
	local travelled=0
	local walls=0
	for _=1,80 do
		local remaining=range-travelled
		if remaining<=0 then return nil end
		local hit=workspace:Raycast(origin+direction*travelled,direction*remaining,params)
		if not hit then return nil end
		local entry=(hit.Position-origin).Magnitude
		local model=hit.Instance:FindFirstAncestorOfClass("Model")
		local player=model and a1:GetPlayerFromCharacter(model)
		if player and player~=lp and not te(lp,player) and _xchar(player) then
			X.chainHit(hits,hit.Instance,hit.Position,hit.Normal,
				hit.Material.Name,entry,false)
			return hits,direction,entry,walls,player
		end
		local back=X.throughBackParams
		table.clear(X.throughBackInclude)
		X.throughBackInclude[1]=hit.Instance
		back.FilterDescendantsInstances=X.throughBackInclude
		local far=origin+direction*range
		local exitHit=workspace:Raycast(far,-direction*(range-entry),back)
		local exitAt=exitHit and (exitHit.Position-origin).Magnitude or (entry+0.5)
		walls=walls+1
		if not quiet then
			X.chainHit(hits,hit.Instance,hit.Position,hit.Normal,
				hit.Material.Name,entry,false)
			if exitHit then
				X.chainHit(hits,exitHit.Instance,exitHit.Position,exitHit.Normal,
					exitHit.Material.Name,exitAt,true)
			end
		end
		scratch[#scratch+1]=hit.Instance
		params.FilterDescendantsInstances=scratch
		travelled=math.max(exitAt+0.02,entry+0.02)
	end
	return nil
end
X.hvhPriorityNone="- automatic -"
function X.hvhPriorityNames()
	local names={X.hvhPriorityNone}
	for _,player in ipairs(X.allPlayers) do
		if player~=lp and not te(lp,player) then names[#names+1]=player.Name end
	end
	table.sort(names,function(one,two)
		if one==X.hvhPriorityNone then return true end
		if two==X.hvhPriorityNone then return false end
		return string.lower(one)<string.lower(two)
	end)
	return names
end
function X.hvhPriorityPlayer(name)
	if type(name)~="string" or name==X.hvhPriorityNone then return nil end
	for _,player in ipairs(X.allPlayers) do
		if player~=lp and player.Name==name then return player end
	end
	return nil
end
function X.refreshHvhPriorityEditor()
	_defer(function()
		if _unloaded then return end
		local controls=X.cascadeControls
		if type(controls)~="table" then return end
		local previousSync=X.cascadeSyncing
		X.cascadeSyncing=true
		local ok,err=pcall(function()
			local weight=math.clamp(tonumber(f.hvhpriorityweight) or 50,0,100)
			local weightRecord=controls.hvhpriorityweight
			if weightRecord and weightRecord.control then
				weightRecord.modelValue=weight
				weightRecord.control.Value=weight
				if weightRecord.valueLabel then
					weightRecord.valueLabel.Text=string.format("%.0f",weight)
				end
			end
			local maxRecord=controls.hvhprioritymax
			if maxRecord and maxRecord.control then
				local enabled=f.hvhprioritymax==true
				maxRecord.modelValue=enabled
				maxRecord.control.Value=enabled
			end
		end)
		X.cascadeSyncing=previousSync==true
		if not ok and X.log then
			X.log("ERROR","HvH priority editor sync failed: "..tostring(err))
		end
	end)
end
function X.setHvhPriorityPlayer(name)
	name=tostring(name or X.hvhPriorityNone)
	local player=X.hvhPriorityPlayer(name)
	f.hvhpriorityplayer=player and player.Name or X.hvhPriorityNone
	local weights=type(f.hvhpriorities)=="table" and f.hvhpriorities or {}
	f.hvhpriorities=weights
	f.hvhpriorityweight=player and math.clamp(tonumber(weights[tostring(player.UserId)])
		or 50,0,100) or 50
	f.hvhprioritymax=player~=nil and
		tostring(f.hvhmaxpriority or "")==tostring(player.UserId)
	X.rageStamp=nil
	X.refreshHvhPriorityEditor()
end
function X.setCurrentHvhPriority(value)
	local player=X.hvhPriorityPlayer(f.hvhpriorityplayer)
	if not player then return end
	if type(f.hvhpriorities)~="table" then f.hvhpriorities={} end
	value=math.clamp(tonumber(value) or 50,0,100)
	f.hvhpriorities[tostring(player.UserId)]=value
	f.hvhpriorityweight=value
	X.hvhTarget=nil;X.hvhTargetAt=0;X.rageStamp=nil
end
function X.setCurrentHvhMaxPriority(value)
	local player=X.hvhPriorityPlayer(f.hvhpriorityplayer)
	if value==true and player then
		-- A single stored UserId makes the status mutually exclusive by design.
		f.hvhmaxpriority=tostring(player.UserId)
		f.hvhprioritymax=true
	elseif player and tostring(f.hvhmaxpriority or "")==tostring(player.UserId) then
		f.hvhmaxpriority=""
		f.hvhprioritymax=false
	else
		f.hvhprioritymax=false
	end
	X.hvhTarget=nil;X.hvhTargetAt=0;X.rageStamp=nil
end
function X.hvhMaxPriorityName()
	if not f.hvh then return nil end
	local wanted=tostring(f.hvhmaxpriority or "")
	if wanted=="" then return nil end
	for _,player in ipairs(X.allPlayers) do
		if player~=lp and not te(lp,player) and tostring(player.UserId)==wanted then
			return player.Name
		end
	end
	return nil
end
function X.hvhPriorityMap()
	if not f.hvh then return nil,0 end
	local map,count={},0
	local weights=type(f.hvhpriorities)=="table" and f.hvhpriorities or {}
	for _,player in ipairs(X.allPlayers) do
		if player~=lp and not te(lp,player) then
			map[player.Name]=math.clamp(tonumber(weights[tostring(player.UserId)]) or 50,0,100)
			count=count+1
		end
	end
	return count>0 and map or nil,count
end
function X.rageSolve(shotOrigin,shotLook)
	if typeof(shotOrigin)~="Vector3" or typeof(shotLook)~="Vector3" or shotLook.Magnitude<0.001 then
		local fireCf=X.fireCFrame()
		if not fireCf then return nil end
		shotOrigin,shotLook=fireCf.Position,fireCf.LookVector
	end
	shotLook=shotLook.Unit
	if X.rageStamp==X.frame and typeof(X.rageOrigin)=="Vector3" and
		(X.rageOrigin-shotOrigin).Magnitude<0.01 and typeof(X.rageLook)=="Vector3" and
		X.rageLook:Dot(shotLook)>0.99999 then return X.rageSolution end
	X.rageStamp=X.frame
	X.rageOrigin=shotOrigin
	X.rageLook=shotLook
	X.rageSolution=nil
	if not X.rageActive() or X.blocked() then return nil end
					local origin=shotOrigin
	local look=shotLook
			local limit=math.rad(X.rageCone())
	local reach=X.rageReach()
	local penetration=0
	local weapon=X.weapon
	if type(weapon)=="table" and type(weapon.Properties)=="table" then
		penetration=weapon.Properties.Penetration or 0
	end
	local manualPriorities=X.hvhPriorityMap()
	local absolutePriority=X.hvhMaxPriorityName()
	local best,bestScore,bestAbsolute=nil,math.huge,false
	local multipoint=X.rageMultipoint()
	local priority=X.ragePriority()
	local candidate=X.rageCandidate
	if not candidate then candidate={};X.rageCandidate=candidate end
	for _,entry in ipairs(X.plist) do
		local manualPriority=manualPriorities and manualPriorities[entry.player.Name] or nil
		local candidateAbsolute=absolutePriority~=nil and entry.player.Name==absolutePriority
		if not entry.friendly and
			_combat_player(entry.player,entry.character,entry.humanoid,entry.root) and
			(manualPriorities==nil or manualPriority~=nil) then
			local character=entry.character
			local points=X.ragepoints(character)
			for index=1,#points do
				local part=points[index]
				local solvedHits,solvedAim,solvedAngle,solvedDistance
				local solvedWalls,solvedSpent,solvedDirection
				for offsetIndex=1,#X.pointOffsets do
					local offset=X.pointOffsets[offsetIndex]
					local aim=part.Position+offset
					local toAim=aim-origin
					local range=toAim.Magnitude
					if range>0.2 and range<=reach then
						local angle=math.acos(math.clamp(toAim.Unit:Dot(look),-1,1))
						if angle<=limit then
							local hits,direction,dist,walls,spent=
								X.rageChain(origin,aim,part,penetration)
							if hits then
								solvedHits,solvedAim,solvedAngle=hits,aim,angle
								solvedDistance,solvedWalls=dist,walls
								solvedSpent,solvedDirection=spent,direction
								break
							end
						end
					end
					if not multipoint then break end
				end
				if solvedHits then
					candidate.part=part
					candidate.point=solvedAim
					candidate.angle=solvedAngle
					candidate.distance=solvedDistance
					candidate.walls=solvedWalls
					candidate.spent=solvedSpent
					candidate.direction=solvedDirection
					candidate.character=character
					candidate.player=entry.player
					candidate.bone=index
					local score=candidate.angle
					if priority=="distance" then score=candidate.distance
					elseif priority=="health" then
						score=_health_of(entry.character,entry.humanoid)
					elseif priority=="threat" then
						if f.hvh then score=X.hvhThreatScore(candidate,entry,origin,reach)
						else score=candidate.angle*math.max(candidate.distance,1)*0.02 end
					end
					score=score+candidate.walls*0.35
					if manualPriority~=nil and not candidateAbsolute then
						-- Soft progressive bias: 100 removes the penalty, while 0 adds
						-- four threat-score points. Conditions can still outweigh it.
						score=score+(100-manualPriority)*0.04
					end
					if (candidateAbsolute and not bestAbsolute) or
						(candidateAbsolute==bestAbsolute and score<bestScore) then
						best=X.rageBestSolution
						if not best then best={};X.rageBestSolution=best end
						best.part=candidate.part
						best.point=candidate.point
						best.angle=candidate.angle
						best.distance=candidate.distance
						best.walls=candidate.walls
						best.spent=candidate.spent
						best.direction=candidate.direction
						best.character=candidate.character
						best.player=candidate.player
						best.bone=candidate.bone
						best.hits=X.copyChainHits(solvedHits)
						bestScore=score
						bestAbsolute=candidateAbsolute
					end
					if not multipoint then break end
				end
			end
		end
	end
	if f.hvh then
		local now=tick()
		if best then
			X.hvhTarget=best.player;X.hvhTargetAt=now
		elseif X.hvhTarget and now-(X.hvhTargetAt or 0)>
			math.max(tonumber(f.hvhhold) or 0.3,0) then
			X.hvhTarget=nil
		end
	end
	X.rageSolution=best
	return best
end
function X.installBullet()
	if X.bulletHooked then return true end
	local module=_child(_ns(),"Components","Weapon","Classes","Bullet")
	if not module then return false end
	local ok,class=M.safeRequire(module)
	if not ok or type(class)~="table" or type(class._performRaycast)~="function" then
		return false
	end
	if not M.registerModule(module,class) then return false end
	local hooked,_,_,_,restore=_hook_method(class,"_performRaycast",
		function(original,bullet,spread)
																																										if X.tpHold and X.eyeCFrame then
				local camera=workspace.CurrentCamera
				local behind=camera and camera.CFrame or nil
				if camera then pcall(function() camera.CFrame=X.eyeCFrame end) end
				local answer=table.pack(X.castRay(original,bullet,spread))
				if camera and behind then
					pcall(function() camera.CFrame=behind end)
				end
				return table.unpack(answer,1,answer.n)
			end
			return X.castRay(original,bullet,spread)
		end)
	X.bulletHooked=hooked==true
	if restore then X.bulletRestore=restore end
	return X.bulletHooked
end
function X.castRayRaw(original,bullet,spread)
	do
																					if f.ns then spread=0 end
																		local result=original(bullet,spread)
			if type(result)~="table" then return result end
			if not X.rageActive() then return result end
			local shotOrigin=result.Origin
			local shotDirection=result.Direction
			if typeof(shotOrigin)~="Vector3" or typeof(shotDirection)~="Vector3" or
				shotDirection.Magnitude<0.001 then
				local fireCf=X.fireCFrame()
				if not fireCf then return result end
				shotOrigin,shotDirection=fireCf.Position,fireCf.LookVector
			end
			shotDirection=shotDirection.Unit
																																																																						if f.eh and not f.sa and not f.mb then
				local origin=shotOrigin
				local direction=shotDirection
				if typeof(origin)=="Vector3" and typeof(direction)=="Vector3" then
					local part,point=X.grazeSolve(origin,direction)
					if part and point then
						result.Hits={{Instance=part,Position=point,
							Normal=(origin-point).Unit,Material="Plastic",
							Distance=(point-origin).Magnitude,Exit=false}}
						result.Distance=(point-origin).Magnitude
					end
				end
				return result
			end
						if f.mb and f.mbaim=="crosshair" then
				local hits,direction,distance=X.throughChain(shotOrigin,shotDirection)
				if hits then
					local copy={}
					for index,hit in ipairs(hits) do
						copy[index]={Instance=hit.Instance,Position=hit.Position,
							Normal=hit.Normal,Material=hit.Material,
							Distance=hit.Distance,Exit=hit.Exit}
					end
					result.Origin=shotOrigin
					result.Direction=direction
					result.Distance=distance
					result.Hits=copy
					X.rageShots=(X.rageShots or 0)+1
					return result
				end
																if not f.sa then
					return result
				end
			end
			local solution=X.rageSolve(shotOrigin,shotDirection)
			if not solution then return result end
									local hits=solution.hits or {}
			result.Origin=shotOrigin
			result.Direction=solution.direction
			result.Distance=solution.distance
			result.Hits=hits
			X.rageShots=(X.rageShots or 0)+1
			return result
	end
end
function X.castRay(original,bullet,spread)
	local result=X.castRayRaw(original,bullet,spread)
			pcall(X.captureResolvedShot,bullet,result)
	return result
end
function X.removeBullet()
	if X.bulletRestore then pcall(X.bulletRestore) end
	X.bulletRestore=nil
	X.bulletHooked=false
	X.rageSolution=nil
	X.rageOrigin=nil
	X.rageLook=nil
end
X.crossArms={}
for index=1,4 do
	local arm=X.mk("Frame",X.layer,{AnchorPoint=Vector2.new(0.5,0.5),
		BorderSizePixel=0,Visible=false,ZIndex=3,
		BackgroundColor3=Color3.fromRGB(255,255,255)})
	local edge=X.mk("UIStroke",arm,{Color=Color3.new(0,0,0),Thickness=1,
		Transparency=0.35})
	X.crossArms[index]={frame=arm,edge=edge}
end
X.crossDot=X.mk("Frame",X.layer,{AnchorPoint=Vector2.new(0.5,0.5),
	Size=UDim2.fromOffset(2,2),BorderSizePixel=0,Visible=false,ZIndex=3,
	BackgroundColor3=Color3.fromRGB(255,255,255)})
function X.stepCrosshair()
	if not f.chair or X.scopeActive then
		for _,arm in ipairs(X.crossArms) do arm.frame.Visible=false end
		X.crossDot.Visible=false
		return
	end
	if not X.taskDue("crosshair",os.clock(),X.perf.hudVisual) then return end
	local camera=workspace.CurrentCamera
	if not camera then return end
	local viewport=camera.ViewportSize
	local cx,cy=viewport.X*0.5,viewport.Y*0.5
	local colour=X.col(f.chcol)
		local gap=f.chgap
	local spread=X.shownSpread and X.shownSpread()
	if spread and f.chdyn then
		local radius=math.tan(math.rad(math.max(spread,0.01)*0.5))/
			math.tan(math.rad(camera.FieldOfView*0.5))*(viewport.Y*0.5)
		gap=math.clamp(radius,f.chgap,f.chgap+90)
	end
	local length=f.chlen
	local thickness=f.chth
	for index,arm in ipairs(X.crossArms) do
		local horizontal=index<=2
		local sign=(index%2==1) and -1 or 1
		if horizontal then
			arm.frame.Size=UDim2.fromOffset(length,thickness)
			arm.frame.Position=UDim2.fromOffset(cx+sign*(gap+length*0.5),cy)
		else
			arm.frame.Size=UDim2.fromOffset(thickness,length)
			arm.frame.Position=UDim2.fromOffset(cx,cy+sign*(gap+length*0.5))
		end
		arm.frame.BackgroundColor3=colour
		arm.edge.Transparency=f.chout and 0.25 or 1
		arm.frame.Visible=true
	end
	X.crossDot.BackgroundColor3=colour
	X.crossDot.Size=UDim2.fromOffset(thickness,thickness)
	X.crossDot.Position=UDim2.fromOffset(cx,cy)
	X.crossDot.Visible=f.chdot
end
function X.stepSpreadRing()
	local rageOwnsRing=f.sadraw2 and X.rageActive()
	local aimOwnsRing=f.ab and f.abdraw
	if not f.crring or X.scopeActive or rageOwnsRing or aimOwnsRing then
		X.spreadRing.Visible=false;return
	end
	if not X.taskDue("spread_ring",os.clock(),X.perf.hudVisual) then return end
	local camera=workspace.CurrentCamera
	local spread=X.shownSpread()
	if not camera or not spread then X.spreadRing.Visible=false;return end
	local viewport=camera.ViewportSize
	local radius=math.tan(math.rad(math.max(spread,0.01)*0.5))/
		math.tan(math.rad(camera.FieldOfView*0.5))*(viewport.Y*0.5)
	radius=math.clamp(radius,2,math.max(viewport.X,viewport.Y))
	X.spreadRing.Size=UDim2.fromOffset(radius*2,radius*2)
	X.spreadRing.Position=UDim2.fromOffset(viewport.X*0.5,viewport.Y*0.5)
	X.spreadRingEdge.Color=X.col(f.crcol)
	X.spreadRing.Visible=true
end
X.pings={}
X.loudFrom=90
function X.considerSound(item)
	if (not f.sesp and not f.hvh) or not item:IsA("Sound") then return end
	local part=item.Parent
	if not part or not part:IsA("BasePart") then return end
	local model=part:FindFirstAncestorOfClass("Model")
	local player=model and a1:GetPlayerFromCharacter(model)
	local host=part.Parent
	local worldSound=host~=nil and host.Name=="Debris"
	if not player and not worldSound then return end
	if player then
		local observer=X.observerPlayer()
		if player==lp or player==observer then return end
		if te(lp,player) and not f.sespally then return end
	end
	local reach=tonumber(item.RollOffMaxDistance) or 0
	if player and reach>=X.loudFrom then
		X.hvhShotAt=X.hvhShotAt or {}
		X.hvhShotAt[player]=tick()
	end
	if not f.sesp then return end
	table.insert(X.pings,{position=part.Position,born=tick(),
		loud=reach>=X.loudFrom or worldSound,
		name=player and player.DisplayName or nil})
	if #X.pings>24 then table.remove(X.pings,1) end
end
function X.pingDot()
	local dot=table.remove(X.pingPool or {})
	if not dot then
		dot=X.mk("Frame",X.radar,{Size=UDim2.fromOffset(6,6),
			AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,ZIndex=4})
		X.mk("UICorner",dot,{CornerRadius=UDim.new(1,0)})
	end
	dot.Visible=true
	return dot
end
function X.stepSound()
	if not X.soundConn and (f.sesp or f.hvh) then
		X.soundConn=_connect(workspace.DescendantAdded,function(item)
			if _on then X.considerSound(item) end
		end)
	end
	if f.sesp and not X.taskDue("sound_visual",os.clock(),X.perf.soundVisual) then return end
	X.pingPool=X.pingPool or {}
	X.pingShown=X.pingShown or {}
	for index=#X.pingShown,1,-1 do
		X.pingShown[index].Visible=false
		table.insert(X.pingPool,X.pingShown[index])
		X.pingShown[index]=nil
	end
	if not f.sesp then
		table.clear(X.pings)
		if X.pingMarks then
			for _,mark in ipairs(X.pingMarks) do
				mark.dot.Visible=false;mark.label.Visible=false
			end
		end
		return
	end
	local now=tick()
	local life=math.max(f.sesplife,0.5)
	local camera=workspace.CurrentCamera
	local _,_,root=_xchar(lp)
	if not camera or not root then
		for index=#X.pings,1,-1 do
			if now-X.pings[index].born>life then table.remove(X.pings,index) end
		end
		return
	end
			X.pingMarks=X.pingMarks or {}
	local drawn=0
	for index=#X.pings,1,-1 do
		local ping=X.pings[index]
		local age=(now-ping.born)/life
		if age>=1 then
			table.remove(X.pings,index)
		elseif drawn<10 then
			local screen,visible=_xproject(ping.position)
			if screen and visible then
				drawn=drawn+1
				local mark=X.pingMarks[drawn]
				if not mark then
					local dot=X.mk("Frame",X.layer,{
						AnchorPoint=Vector2.new(0.5,0.5),BorderSizePixel=0,ZIndex=5})
					X.mk("UICorner",dot,{CornerRadius=UDim.new(1,0)})
					local label=X.txt(X.layer,{Size=UDim2.fromOffset(90,12),
						AnchorPoint=Vector2.new(0.5,0.5),TextSize=9,
						TextStrokeTransparency=0.5,ZIndex=5,
						TextXAlignment=Enum.TextXAlignment.Center})
					mark={dot=dot,label=label}
					X.pingMarks[drawn]=mark
				end
				local size=(ping.loud and 10 or 6)*(1-age*0.4)
				mark.dot.Size=UDim2.fromOffset(size,size)
				mark.dot.Position=UDim2.fromOffset(screen.X,screen.Y)
				mark.dot.BackgroundColor3=X.col(ping.loud and f.sespcol or "yellow")
				mark.dot.BackgroundTransparency=age
				mark.dot.Visible=true
				mark.label.Text=ping.name or (ping.loud and "shot" or "step")
				mark.label.TextColor3=mark.dot.BackgroundColor3
				mark.label.TextTransparency=age
				mark.label.Position=UDim2.fromOffset(screen.X,screen.Y-size-8)
				mark.label.Visible=true
			end
		end
	end
	for index=drawn+1,#X.pingMarks do
		X.pingMarks[index].dot.Visible=false
		X.pingMarks[index].label.Visible=false
	end
	if not X.radar.Visible then return end
	local look=camera.CFrame.LookVector
	local forward=Vector3.new(look.X,0,look.Z)
	if forward.Magnitude<0.001 then forward=Vector3.new(0,0,-1) end
	forward=forward.Unit
	local right=Vector3.new(-forward.Z,0,forward.X)
	local box=X.radar.AbsoluteSize
	local cx,cy=box.X*0.5,box.Y*0.5
	local half=math.max(math.min(cx,cy)-9,10)
	local range=math.max(tonumber(f.rdz) or 140,20)
	for index=#X.pings,1,-1 do
		local ping=X.pings[index]
		local age=(now-ping.born)/life
		do
			local rel=ping.position-root.Position
			local px=rel:Dot(right)/range*half
			local py=-rel:Dot(forward)/range*half
			local reach=math.sqrt(px*px+py*py)
			if reach>half and reach>0 then
				px,py=px*half/reach,py*half/reach
			end
			local dot=X.pingDot()
			local size=(ping.loud and 8 or 5)*(1-age*0.4)
			dot.Size=UDim2.fromOffset(size,size)
			dot.Position=UDim2.fromOffset(cx+px,cy+py)
			dot.BackgroundColor3=X.col(ping.loud and f.sespcol or "yellow")
			dot.BackgroundTransparency=age
			X.pingShown[#X.pingShown+1]=dot
		end
	end
end
function X.armBullet()
	if (f.mb or f.eh) and not f.sa and not X.soloNoted then
		X.soloNoted=true
		X.log("INFO","magic bullet / extended hitbox running on their own, "..
			"cone "..math.min(X.rageCone()*2,360).." deg")
	end
	if X.bulletHooked then
		X.bulletHold=tick()+0.6
		return true
	end
	if X.installBullet() then
		X.bulletHold=tick()+0.6
		return true
	end
	return false
end
function X.wantsBullet()
									local feedback=_xg("fx") or f.fxworld or f.shotsound or f.killsound or f.headsound or f.stats
	if not X.rageActive() and not f.ns and not f.bt and not feedback and
		not (f.tp and X.tpHold) then
		return false
	end
	if X.blocked() then return false end
	return true
end
function X.stepBulletWindow()
	X.stepNativeShotMute()
	if X.combatEventsWanted() then X.installCombatEvents() end
	if X.wantsBullet() then
		X.armBullet()
	elseif X.bulletHooked and tick()>(X.bulletHold or 0) then
		X.removeBullet()
	end
end
X.chromaPool={}
X.chromaUsed=0
X.CHROMA_LIMIT=28
function X.chromaHome()
	if X.chromaHost and X.chromaHost.Parent then return X.chromaHost end
	local host=Instance.new("Folder")
	host.Name=X.rname()
	host.Parent=g
	X.chromaHost=host
	return host
end
function X.chromaSlot()
	X.chromaUsed=X.chromaUsed+1
	local mark=X.chromaPool[X.chromaUsed]
	if not mark or not mark.Parent then
		if mark then pcall(function() mark:Destroy() end) end
		mark=Instance.new("Highlight")
		mark.Name="Chroma"
		mark.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
		mark.Parent=X.chromaHome()
		X.chromaPool[X.chromaUsed]=mark
	end
	return mark
end
function X.chromaHide(from)
	for index=from,#X.chromaPool do
		local mark=X.chromaPool[index]
		if mark and mark.Parent then mark.Enabled=false end
	end
end
function X.dropChroma()
	if X.chromaHost then
		pcall(function() X.chromaHost:Destroy() end)
		X.chromaHost=nil
	end
	for index=#X.chromaPool,1,-1 do
		pcall(function() X.chromaPool[index]:Destroy() end)
		X.chromaPool[index]=nil
	end
	X.chromaUsed=0
end
function X.rainbow(offset,now)
	local hue=((now or tick())*0.28+(offset or 0)*0.04)%1
	return Color3.fromHSV(hue,0.9,1)
end
function X.chromaWanted()
			return f.bergb
end
function X.stepChroma()
	if not X.chromaWanted() then
		if #X.chromaPool>0 then X.chromaHide(1) end
		return
	end
	local now=tick()
	if now<(X.chromaNext or 0) then return end
	X.chromaNext=now+X.backgroundInterval(0.05)
	local camera=workspace.CurrentCamera
	X.chromaUsed=0
	local hue=(now*0.28)%1
	local step=0.04
	local fill=0.72
	local ceiling=math.min(24,X.CHROMA_LIMIT)
	local function mark(adornee)
		if not adornee or X.chromaUsed>=ceiling then return end
		local slot=X.chromaSlot()
		local shade=Color3.fromHSV((hue+X.chromaUsed*step)%1,0.9,1)
		slot.Adornee=adornee
		slot.FillColor=shade
		slot.OutlineColor=shade
		slot.FillTransparency=fill
		slot.OutlineTransparency=0
		slot.Enabled=true
	end
	if f.bergb then
		local origin=camera and camera.CFrame.Position or Vector3.zero
		local reach=250
		for _,child in ipairs(workspace:GetChildren()) do
			if X.chromaUsed>=ceiling then break end
			if child~=lp.Character and not a1:GetPlayerFromCharacter(child) then
				local part=child:IsA("BasePart") and child or
					(child:IsA("Model") and (child.PrimaryPart or
						child:FindFirstChildWhichIsA("BasePart")))
				if part and (part.Position-origin).Magnitude<=reach then
					if X.looksLikeBomb(child.Name) or X.looksLikeDrop(child) then
						mark(child)
					end
				end
			end
		end
	end
	X.chromaHide(X.chromaUsed+1)
end
function X.stepRageRing()
	local camera=workspace.CurrentCamera
	if not camera or X.scopeActive or not f.sadraw2 or not X.rageActive() then
		X.rageRing.Visible=false
		return
	end
	if not X.taskDue("rage_ring",os.clock(),X.perf.hudVisual) then return end
			local degrees=f.sa and math.clamp(tonumber(f.safov) or 1,1,360)
		or math.min(X.rageCone()*2,360)
	if degrees>=179 then
								X.rageRing.Visible=false
		return
	end
	local viewport=camera.ViewportSize
	local radius=math.tan(math.rad(degrees*0.5))/
		math.tan(math.rad(camera.FieldOfView*0.5))*(viewport.Y*0.5)
	radius=math.clamp(radius,6,math.max(viewport.X,viewport.Y))
	X.rageRing.Size=UDim2.fromOffset(radius*2,radius*2)
	X.rageRing.Position=UDim2.fromOffset(viewport.X*0.5,viewport.Y*0.5)
	X.rageRingEdge.Color=X.col(f.sacol)
	X.rageRingEdge.Transparency=math.clamp(f.sadraw2a,0,1)
	X.rageRing.Visible=true
end
function X.stepRage()
	local hvhFast=f.hvh==true
	if hvhFast then
		-- Install the threat listener once; visual sound processing stays suspended.
		if not X.soundConn then X.stepSound() end
	else
		if f.bergb or #X.chromaPool>0 then X.stepChroma() end
		if f.sadraw2 or X.rageRing.Visible then X.stepRageRing() end
		if f.sesp or X.soundConn or #X.pings>0 then X.stepSound() end
		if f.gtrack or #X.trackMarks>0 then X.stepNadeTracker() end
		if f.chair or X.crossDot.Visible or X.crossArms[1].frame.Visible then
			X.stepCrosshair()
		end
		if f.crring or X.spreadRing.Visible then X.stepSpreadRing() end
	end
	X.stepBulletWindow()
	local solution=X.rageActive() and X.rageSolve() or nil
				if f.eh and f.ehdraw then
		local part=solution and solution.part or X.pickTarget()
		local camera=workspace.CurrentCamera
		if part and camera then
			local screen,visible,depth=_xproject(part.Position)
			if screen and visible and depth>0 then
				local world=part.Size.Magnitude*0.5*math.max(f.ehsize,1)
				local pixels=(world/depth)/
					math.tan(math.rad(camera.FieldOfView*0.5))*
					(camera.ViewportSize.Y*0.5)
				pixels=math.clamp(pixels,4,camera.ViewportSize.Y)
				X.ehRing.Size=UDim2.fromOffset(pixels*2,pixels*2)
				X.ehRing.Position=UDim2.fromOffset(screen.X,screen.Y)
				X.ehRing.Visible=true
				X.ehLabel.Text=string.format("%s  %.1fst",part.Name,world)
				X.ehLabel.TextColor3=X.ehRingEdge.Color
				X.ehLabel.Position=UDim2.fromOffset(screen.X,screen.Y-pixels-10)
				X.ehLabel.Visible=true
			else
				X.ehRing.Visible=false
				X.ehLabel.Visible=false
			end
		else
			X.ehRing.Visible=false
			X.ehLabel.Visible=false
		end
	else
		X.ehRing.Visible=false
		X.ehLabel.Visible=false
	end
	if solution and f.sadraw then
		local screen,visible=_xproject(solution.point)
		if screen and visible then
			X.rageMark.Position=UDim2.fromOffset(screen.X,screen.Y)
			X.rageMarkEdge.Color=(solution.walls>0) and cl.wn or X.col(f.sacol)
			X.rageMark.Visible=true
		else
			X.rageMark.Visible=false
		end
	else
		X.rageMark.Visible=false
	end
	local silentAuto=solution and f.sa and (f.saauto or f.hvh)
	local silentReady=silentAuto and X.rageAutoReady(solution) or false
	if not silentAuto then X.rageAutoReady(nil) end
	if solution and silentReady then
		if X.bulletHooked or X.armBullet() then X.pullTrigger() end
	end
end
function X.step1(dt,character,humanoid,root)
	if f.hvh then
		X.triggerHot=false
		X.holdUntil=nil
	else
		X.stepTrigger()
	end
	X.stepEdge(humanoid,root)
end
function X.stepMove(dt,character,humanoid,root,flying)
	character=character or lp.Character
	humanoid=humanoid or (character and character:FindFirstChildOfClass("Humanoid"))
	root=root or (character and character:FindFirstChild("HumanoidRootPart"))
	if not root then
		_movement_restore_root=nil
		_movement_restore_velocity=nil
		M.aaVisibleRoot=nil
		M.aaVisibleCFrame=nil
		if _aa_on then
			if _aa_hm and _aa_hm.Parent then
				pcall(function() _aa_hm.AutoRotate=_aa_orig end)
			end
			_aa_on=false;_aa_hm=nil;_aa_orig=nil
		end
		return
	end
	local speedReady=_xg("sp") and _hk_speed
	local blocked=workspace:GetAttribute("GameState")=="Buy Period" or
		lp:GetAttribute("IsDefusingBomb")==true or
		lp:GetAttribute("IsRescuingHostage")==true
	local adjusted=false
				if not flying and not blocked and speedReady and not adjusted then
		local direction=_movement_input_direction()
		if direction.Magnitude>0 then
			M.movementReadInternal=true
			local velocity=X.velocityOf(character,root)
			M.movementReadInternal=false
			_movement_restore_root=root
			_movement_restore_velocity=velocity
			adjusted=true
			local horizontal=Vector3.new(velocity.X,0,velocity.Z)
			local currentSpeed=horizontal.Magnitude
			local targetSpeed=f.sv
			local moveDirection=direction
			if currentSpeed>0.1 then
				local steered=horizontal.Unit:Lerp(direction,math.clamp(dt*8,0,1))
				if steered.Magnitude>0 then moveDirection=steered.Unit end
			end
			local nextHorizontal=moveDirection*targetSpeed
			X.writeLocalVelocity(root,
				Vector3.new(nextHorizontal.X,velocity.Y,nextHorizontal.Z))
		end
	end
	if not adjusted then
		_movement_restore_root=nil
		_movement_restore_velocity=nil
	end
	if _xg("aa") and not X.freecamOn then
		if humanoid and (not _aa_on or _aa_hm~=humanoid) then
			if _aa_on and _aa_hm and _aa_hm.Parent then
				pcall(function() _aa_hm.AutoRotate=_aa_orig end)
			end
			_aa_on=true;_aa_hm=humanoid;_aa_orig=humanoid.AutoRotate
		end
		if humanoid then humanoid.AutoRotate=false end
		M.movementReadInternal=true
		local actualCFrame=root.CFrame
		local naturalDirection=humanoid and humanoid.MoveDirection or
			X.liveMovementDirection()
		local flatDirection=Vector3.new(naturalDirection.X,0,naturalDirection.Z)
		if flatDirection.Magnitude>0.05 then
			M.aaVisibleCFrame=CFrame.lookAt(actualCFrame.Position,
				actualCFrame.Position+flatDirection.Unit)
		elseif M.aaVisibleRoot==root and M.aaVisibleCFrame then
			local rotation=M.aaVisibleCFrame-M.aaVisibleCFrame.Position
			M.aaVisibleCFrame=CFrame.new(actualCFrame.Position)*rotation
		else
			M.aaVisibleCFrame=actualCFrame
		end
		M.aaVisibleRoot=root
						local keepLinear=X.velocityOf(character,root)
		local keepAngular=root.AssemblyAngularVelocity
		X.antiAim(root,dt)
		X.writeLocalVelocity(root,keepLinear)
		root.AssemblyAngularVelocity=keepAngular
		M.movementReadInternal=false
	else
		if X.freecamOn then
			X.aaYaw=nil
			X.restoreAntiAimHead()
		end
		if _aa_hm and _aa_hm.Parent then
			pcall(function() _aa_hm.AutoRotate=_aa_orig end)
		end
		_aa_on=false;_aa_hm=nil;_aa_orig=nil
		M.aaVisibleRoot=nil;M.aaVisibleCFrame=nil
	end
end
function X.step2(dt,character,humanoid,root)
	local clock=os.clock()
	local hvhFast=f.hvh==true
	X.watchToggles()
	if X.bindPaintPending then
		X.bindPaintPending=false
		local ok,err=pcall(X.flushBindPaint)
		if not ok then
			-- Retry from a later game frame; never let a restricted Cascade callback
			-- abort config application or the render loop.
			X.bindPaintPending=true
			if not X.bindPaintErrorSaid then
				X.bindPaintErrorSaid=true
				X.log("WARN","bind labels deferred: "..tostring(err))
			end
		else
			X.bindPaintErrorSaid=false
		end
	end
	X.stepRoundFireWarmup()
	if f.fl or (X.fakeLagQueue and #X.fakeLagQueue>0) or X.fakeLagV2Choked then
		X.stepFakeLag()
	end
	X.stepCursor()
	X.stepSpectatorStreaming()
	if X.stepSpectateTrace then X.stepSpectateTrace() end
	-- Interaction ownership is resolved before HvH fire. Once the bomb is in
	-- range, auto-defuse can hold Use without rage immediately cancelling it.
	if _xg("ad") or X.autoDefuseHolding or X.autoDefuseActiveWrapper then
		X.stepAutoDefuse()
	end
	-- In HvH, resolve the combat frame before movement, cosmetics and HUD work.
	-- Presets still decide which combat capabilities are enabled.
	if hvhFast then
		X.refreshPlayers(true)
		X.stepWeaponWatch(character,humanoid)
		X.stepRage()
	end
	-- Custom replacements are anchored client-side visuals. Their follow and
	-- restore pass is correctness-critical: skipping it in HvH freezes clones at
	-- their last CFrame while the replicated characters stay locally hidden.
	if f.cmodel or next(X.customModelOverlays) or next(X.customModelHidden) then
		X.stepCustomModels()
	end
	if not hvhFast and (f.grrapid or X.grenadeRapidPending) then X.stepGrenadeRapid() end
	if (f.fpnoscope or f.tpnoscope) and not M.scopeHooked then X.installNoScopeBackend() end
	if X.movementBackendWanted() and not X.simHooked and
		tick()>=(_movement_retry_at or 0) then
		_movement_retry_at=tick()+1
		pcall(_install_movement_backend)
	end
	if X.needsCharHook() and not X.jumpRestore then X.armCharHook() end
	if X.simHooked then
						X.releaseFlight()
		X.stepMove(dt,character,humanoid,root,true)
		X.stepInfJump(humanoid,root)
	else
		local flying=X.stepFly(dt,humanoid,root)
		local climbing=(not flying) and X.stepSpider(humanoid,root) or false
		X.stepMove(dt,character,humanoid,root,flying or climbing)
		if not flying and not climbing then X.stepNoclipHeight(humanoid,root) end
		if not flying and not climbing then X.stepNoclipMotion(dt,root) end
		if not flying and not climbing then X.stepInfJump(humanoid,root) end
	end
	X.stepFreecamHold(root)
	if not hvhFast and X.taskDue("weapon_watch",clock,X.perf.playerScan) then
		X.stepWeaponWatch(character,humanoid)
	end
	if not hvhFast then X.stepRage() end
	if not hvhFast then X.stepAim(dt) end
	if not hvhFast and (f.bt or #X.tracerPending>0 or #X.tracers>0) then X.stepTracers() end
	if not hvhFast and f.gp then X.stepNade() end
	if X.taskDue("overlay_fast",clock,X.perf.overlayFast) then
		X.stepRadar()
		if not hvhFast then X.stepEffects() end
	end
	if not hvhFast and X.taskDue("overlay_info",clock,X.perf.overlayInfo) then
		X.stepInfo()
		X.stepDefuse()
	end
	if not hvhFast and (f.be or f.bombesp or next(X.worldMarks)) then X.stepWorldEsp() end
	if not hvhFast and (f.nf or f.nsm or f.nmo or X.supKey) then X.stepSuppress() end
	-- Cleanup is lifecycle work, not optional visual work. Skipping this in HvH
	-- froze existing lightning forever. Run it at a small fixed budget in all modes.
	if #X.fxLive>0 then
		if not f.fxworld then
			X.dropWorldEffects()
		elseif X.taskDue("world_effect_cleanup",clock,X.perf.worldEffects) then
			X.stepEffectsWorld(dt)
		end
	end
	if not hvhFast and (f.grade~="Off" or f.weather~="Off" or f.matmode~="Off" or
		X.worldStudioIdle~=true) then
		X.stepWorldStudio(dt)
	end
	if not hvhFast and (f.spec or X.specPanel.Visible or X.specQuiet) then X.stepSpectate() end
	if not hvhFast and (f.stats or X.statPanel.Visible) then X.stepStats() end
	if not hvhFast or X.menuOpen() then X.layoutPanels() end
	if not hvhFast then X.stepKnife() end
	if not hvhFast then X.stepHands() end
	X.stepUI(dt)
	X.frame=X.frame+1
end
X.loudKeys={
	{key="ir",cost=4,why="reload packets carry rounds and capacity you chose"},
	{key="ia",cost=4,why="ammo packets carry rounds and capacity you chose"},
	{key="mb",cost=4,why="the shot is solved through geometry the camera cannot see"},
	{key="sa",cost=3,why="shot direction stops matching the camera"},
	{key="eh",cost=3,why="hits land outside the parts the server accepts"},
	{key="aa",cost=3,why="root rotation is replicated to everyone"},
	{key="fl",cost=3,why="movement input arrives in deliberately timed bursts"},
	{key="fly",cost=3,why="movement leaves what the character controller allows"},
	{key="spider",cost=3,why="a vertical face is climbed, which is visible to everyone"},
	{key="rf",cost=3,why="shots arrive faster than the weapon can produce them"},
	{key="ij",cost=3,why="height is gained with no ground contact behind it"},
	{key="nc",cost=2,why="collision is disabled on replicated parts"},
	{key="sp",cost=2,why="velocity exceeds the game's own cap"},
	{key="ns",cost=2,why="the shot cone the packet implies is not the weapon's"},
	{key="tb",cost=1,why="reaction time becomes machine steady"},
}
function X.exposure()
	local score,reasons=0,nil
	for _,entry in ipairs(X.loudKeys) do
		if f[entry.key]==true then
			score=score+entry.cost
			if entry.cost>=3 then
				reasons=reasons or entry.why
			end
		end
	end
	if f.sa and f.saauto then score=score+1 end
	if f.sa and f.safov>=180 then score=score+2 end
	return score,reasons
end
function X.status(parts)
	if f.hvh then table.insert(parts,"HVH") end
	if f.fl then
		local choking=X.fakeLagV2Choked or
			(X.fakeLagQueue and #X.fakeLagQueue>0)
		table.insert(parts,choking and "FL*" or "FL")
	end
	if _xg("rdr") then table.insert(parts,"RDR") end
	if _xg("ab") then table.insert(parts,X.aimTarget and "AIM*" or "AIM") end
	if _xg("tb") then table.insert(parts,X.triggerHot and "TRG*" or "TRG") end
	if _xg("wb") then table.insert(parts,"PEN") end
	if f.rf then table.insert(parts,"RF") end
	if f.ir then table.insert(parts,"IR") end
	if f.ia then table.insert(parts,"AMMO") end
	if f.mb then table.insert(parts,X.bulletHooked and "MB*" or "MB") end
	if f.eh then table.insert(parts,X.bulletHooked and "EH*" or "EH") end
	if f.sa then
		table.insert(parts,X.bulletHooked and
			(X.rageSolution and "SILENT*" or "SILENT") or "SILENT!")
	end
	if _xg("gp") then table.insert(parts,"NADE") end
	if _xg("ej") then table.insert(parts,"EJ") end
end
function X.unload()
	pcall(X.setTpOrbitOwnership,workspace.CurrentCamera,false)
	pcall(function() X.flushFakeLag("unload") end)
	f.fl=false
	f.rdr=false;f.tb=false;f.ab=false;f.gp=false
	f.hvh=false
	f.be=false;f.di=false;f.ad=false;f.ea=false
	f.nf=false;f.nsm=false;f.nmo=false
	f.bt=false;f.fx=false;f.wb=false;f.oi=false;f.ej=false
	f.ir=false;f.ia=false
	f.skin=false;f.knife=false;f.vmlook=false
	f.cmodel=false;f.killsound=false;f.headsound=false;f.fpscope=false;f.fpnoscope=false;f.tpnoscope=false;f.aa=false
	f.heavyfast=false;f.grrapid=false
	pcall(X.clearNoScopeHookState)
	X.grenadeRapidPending=nil
	pcall(X.dropCustomModels,true)
	pcall(X.restoreAntiAimHead)
	pcall(X.refreshViewmodelLooks)
	pcall(X.dropViewmodelLookLifecycle)
	pcall(X.refreshNativeKnifeViewmodels)
	pcall(X.restoreAllHandsViewmodels)
	f.hf=70
	X.dropSupConns()
	X.supKey=nil
	pcall(function() X.visRec.restore() end)
	pcall(X.restoreSkins)
	if X.hideSkinPreview then pcall(X.hideSkinPreview) end
	pcall(X.restoreSkinHooks)
	for _,mark in pairs(X.worldMarks) do pcall(function() mark.gui:Destroy() end) end
	table.clear(X.worldMarks)
	for _,mark in pairs(X.arrows) do pcall(function() mark:Destroy() end) end
	table.clear(X.arrows)
	table.clear(X.dots)
	for index=#X.numbers,1,-1 do
		pcall(function() X.numbers[index].label:Destroy() end)
		X.numbers[index]=nil
	end
	for index=#X.tracers,1,-1 do
		_xline_put(X.tracers[index].frame)
		if X.tracers[index].glow then _xline_put(X.tracers[index].glow) end
		X.tracers[index]=nil
	end
	table.clear(X.tracerPending)
	for index=#X.arc,1,-1 do _xline_put(X.arc[index]);X.arc[index]=nil end
	table.clear(X.linePool)
	table.clear(X.health)
	table.clear(X.confirmedHits)
	table.clear(X.headshotPlayed)
	table.clear(X.impactSeen)
	table.clear(X.playerCache)
	table.clear(X.plist)
	table.clear(X.allPlayers)
	table.clear(X.friendlyCache)
	table.clear(X.simPoints)
	table.clear(X.logLines)
	X.releaseTrigger()
	X.removeAim()
	if type(X.aimFriction)=="table" and type(X.aimFrictionOriginal)=="number" then
		X.aimFriction.MaxSensitivity=X.aimFrictionOriginal
	end
	X.weapon=nil;X.weaponBound=false;X.inventoryController=nil
	pcall(X.dropChroma)
	pcall(X.dropWorldEffects)
	pcall(X.dropSelfRotation)
	pcall(X.dropCombatAudio)
	pcall(X.removeNativeShotMute)
	pcall(X.dropAutoDefuse,true)
	pcall(X.freecamStop)
	if X.statPanel then X.statPanel.Visible=false end
	if X.layer then X.layer.Visible=true end
	pcall(X.dropGrade)
	pcall(X.dropWeather)
	pcall(function() X.matRec.restore() end)
	pcall(X.removeKnife)
	pcall(function() X.sinkWheel(false) end)
	pcall(function() X.setGameplayInputBlock(false) end)
	pcall(function() X.setCursor(false) end)
	pcall(function() X.setNativeInputBlock(false) end)
	pcall(X.closeCascadeBugReport)
	pcall(X.clearPreview)
	if X.ehRing then X.ehRing.Visible=false end
	if X.ehLabel then X.ehLabel.Visible=false end
	f.fly=false;f.hover=false;f.bh=false;f.bhstrafe=false
	pcall(X.releaseFlight)
	pcall(X.releaseCharHook)
	X.skinMode=nil;X.supKey=nil;X.aimTarget=nil
	X.sticky=nil
end
f.espboxon=false;f.espbox="corner";f.esphl=false;f.espname=false;f.esphp=false;f.espdist=false
f.espvis=false;f.espmax=400;f.espfill=0.8;f.espout=0.04
f.espce="red";f.espca="cyan";f.espinvc="purple";f.esptext=12
f.espthick=1;f.espcorner=0.3;f.espboxscale=1.16;f.espboxfill=1;f.espfade=false;f.esphpn=false
f.espchip=false;f.espnamec="white";f.espdistc="white"
f.esptarget=false;f.esptargetc="yellow"
f.rdsize=230;f.rdally=false;f.rdcone=false;f.rddot=7;f.rdalpha=0.2
f.rdnoise=false;f.rdnoisecol="orange"
f.abpri="threat";f.abpred=true;f.abdz=0;f.absm="ease_out";f.abauto=false
f.abdraw=false;f.abmax=750;f.abstick=true;f.abcol="green"
f.abfric=false
f.abspeed=360;f.abpitchw=1
f.tbmax=350
f.btcol="green";f.btdur=0.35;f.btth=2
f.fxdmg=false;f.fxsize=9;f.fxcol="yellow"
f.gpb=4;f.gpcol="lime";f.gpmark=false;f.gpalways=false
f.nfmode="hide";f.nsmmode="hide";f.nmomode="hide"
f.tpd=10;f.tph=2;f.tps=1.5;f.tpscope=true;f.tpnoscope=false;f.tpfree=false;f.tpzoom=1;f.tpzoom2=2;f.tpshoulder=0.5
f.fpscope=false;f.fpnoscope=false;f.fpzoom=1.5;f.fpzoom2=3;f.fpscopeoverlay=false
	f.aapreset="HvH Balanced";f.aayaw=180;f.aajit=118;f.aaspin=540;f.aarate=32
f.aapamp=65;f.aaprate=12;f.aaroll=0
f.oisize=38
f.fl=false;f.flmode="Adaptive";f.fldelay=110;f.flshot=true
f.bh=false;f.bhstrafe=false;f.bhairaccel=12;f.bhcap=24
f.hvh=false;f.hvhstyle="Aggressive";f.hvhhold=0.3
f.sa=false;f.satight=true;f.safov=30;f.sapoint="Multi";f.samulti=false;f.sapri="fov";f.samax=600
f.saaw=false;f.sawall=2;f.sathick=12;f.saauto=false
f.sadraw=false;f.sacol="pink";f.sadraw2=false;f.sadraw2a=0.4
f.abhum=0;f.abdelay=220
f.crring=false;f.crcol="lime"
f.gplabel=false
f.gpcam=false;f.gpfuse=0;f.gpcamzoom=25;f.gpcamangle=40
f.espdmg=false
f.gtrack=false
f.wprof=false
f.chair=false;f.chgap=6;f.chlen=8;f.chth=2;f.chdot=false;f.chout=false
f.chdyn=false;f.chcol="green"
f.hvhpriorityplayer=X.hvhPriorityNone;f.hvhpriorityweight=50;f.hvhpriorities={}
f.hvhprioritymax=false;f.hvhmaxpriority=""
f.mb=false;f.mbmode="clean";f.mbfov=180;f.mbaim="crosshair"
f.mbpoint="Multi";f.mbmulti=false;f.mbpri="fov";f.mbmax=600
f.eh=false;f.ehpart="All";f.ehsize=2;f.ehmax=600;f.ehdraw=false
f.rf=false;f.rfloud=false
f.ir=false;f.ia=false
f.fly=false;f.flyspeed=60;f.hover=false;f.flykey="Always"
f.spider=false;f.spiderspeed=28;f.spiderreach=4;f.spiderkey="Always"
f.ij=false;f.ijpower=19.5;f.ijgap=0.25
f.ncfloat=false;f.ncspeed=24
f.heavyfast=false
f.grrapid=false;f.grrate=0.45;f.grprime=0.08
f.esprgb=false;f.espfrgb=false;f.bergb=false
f.skk="Off";f.skkcol="white";f.skkmat="Metal";f.skkrefl=0.3;f.skktrans=0
f.skk="Off";f.skkcol="white";f.skkmat="Metal";f.skkrefl=0.3;f.skktrans=0
f.bombesp=false;f.ad=false;f.fxworld=false;f.fxstyle="bolt";f.fxhitcol="cyan";f.fxkillcol="orange"
f.fxunified=false;f.fxunifiedcol="cyan"
f.fxscale=6;f.fxlife=0.45;f.fxwidth=0.2;f.fxbolt=7;f.fxjag=1.4
f.fxring=false;f.fxspark=false;f.fxsparks=8;f.fxpillar=false;f.fxpillarh=1200
f.fxshake=false;f.fxbudget=90;f.fxsound=true;f.fxkillsound=true;f.fxvol=0.6
f.fxselfrotate=false;f.fxselfaxis="Y (yaw)";f.fxselfspeed=45
f.btstyle="Classic";f.btglow=3;f.btpulse=6
f.grade="Off";f.gradeexp=0;f.gradesat=0;f.gradecon=0;f.gradebloom=1
f.gradedof=0;f.gradehaze=1;f.gradeclock=-1;f.gradefog=false
f.weather="Off";f.weatherdense=1
f.matmode="Off";f.matrange=120
f.spec=false;f.specquiet=false
f.stats=false;f.theme="Dark Red"
f.knife=false;f.knifepick="Butterfly Knife"
f.skin=false;f.skinweapon="";f.skinpick="Stock";f.skinglove="Stock";f.knifeskin="Stock"
f.cmodel=false;f.cmodelpick="Evil Triple T";f.cmodeltarget="Self"
f.shotsound=false;f.shotpick="Neverlose";f.shotvol=0.5;f.shotpitch=1
f.killsound=false;f.killpick="Bell";f.killvol=0.72;f.killpitch=1
f.headsound=false;f.headpick="Glass";f.headvol=0.68;f.headpitch=1
f.vmlook=false
f.vmwmat="Off";f.vmwcoloron=false;f.vmwcolor="white"
f.vmamat="Off";f.vmacoloron=false;f.vmacolor="white"
f.vmgmat="Off";f.vmgcoloron=false;f.vmgcolor="white"
f.vmkmat="Off";f.vmkcoloron=false;f.vmkcolor="white"
f.esphead=false;f.espsnap=false;f.espskel=false;f.esppartvis=false;f.espteam=false
f.espchvis=false;f.espchvisc="lime"
f.espseen=false;f.espcv="lime"
f.sesp=false;f.sesplife=3;f.sespcol="orange";f.sespally=false
X.masters={"e","oi","wb","rdr","sesp","crring","chair","ea","espdmg","hvh","fl",
	"ab","abfric","abauto","tb",
	"sa","mb","eh","saauto",
	"rdnoise","bh","ej","sp","nc","fly","hover","spider","ij","heavyfast","aa","tp","fpscope","fpnoscope","tpnoscope",
	"nr","ns","rl","ir","ia","bt","fx","rf",
	"nf","nsm","nmo","be","di","ad","gp","gpcam","gtrack","esprgb","espfrgb","bergb","skin","knife","vmlook","cmodel","killsound","headsound",
	"fxworld","fxshake","fxselfrotate","spec","stats","bombesp",
	"esphead","espskel","espsnap","espboxon",
	"wprof","grrapid"}
X.teardown={
	e=function()
		for _,entry in pairs(_ec) do _hide_esp(entry) end
		_esp_enabled_last=false
	end,
	nf=function() X.supKey=nil end,
	nsm=function() X.supKey=nil end,
	nmo=function() X.supKey=nil end,
	gp=function() pcall(X.clearArc) end,
	gpcam=function() pcall(X.clearPreview) end,
	gtrack=function() if X.hideTrackMarks then X.hideTrackMarks(1) end end,
	nc=function()
		pcall(_restore_noclip)
		X.ncLastRootPosition=nil
		X.ncGhostUntil=0
		if X.ncMv2Queries then table.clear(X.ncMv2Queries) end
	end,
	bh=function() X.resetBhopAutoJump() end,
	ij=function() X.ijPending=false; X.ijHeld=false end,
	grrapid=function()
		M.grenadeNext=0
		X.grenadeRapidPending=nil
		X.grenadeRapidStarted=nil
	end,
	fl=function()
		pcall(function() X.flushFakeLag("disabled") end)
		X.fakeLagNext=nil
	end,
	aa=function()
		pcall(X.restoreAntiAimHead)
		X.aaYaw=nil;X.aaNext=nil
	end,
	tp=function()
		pcall(X.setTpOrbitOwnership,workspace.CurrentCamera,false)
		local camera=workspace.CurrentCamera
		if camera and X.eyeCFrame then pcall(function() camera.CFrame=X.eyeCFrame end) end
		X.tpHold=false;X.tpCFrame=nil;X.eyeCFrame=nil
		_tp_active_last=false;_wt=false
		pcall(_restore_camera_viewmodels)
		pcall(_restore_tp_character)
		pcall(function() X.showScope(X.scopeNativeActive==true) end)
		pcall(function() X.showScopeCross(false) end)
		if not f.fpnoscope then pcall(X.clearNoScopeHookState) end
		X.scopeActive=false;X.scopeNativeActive=false;X.scopeCustomReticle=false;X.scopeWroteFov=nil
	end,
	fpscope=function()
		pcall(function() X.showScope(X.scopeNativeActive==true) end)
		pcall(function() X.showScopeCross(false) end)
	end,
	fpnoscope=function()
		X.fpNoScopeActive=false
		X.scopeWroteFov=nil
		X.runtimeCacheUntil=0
		if not f.tpnoscope then pcall(X.clearNoScopeHookState) end
		pcall(function() X.showScope(X.scopeNativeActive==true) end)
		pcall(function() X.showScopeCross(false) end)
	end,
	tpnoscope=function()
		X.tpNoScopeActive=false
		X.scopeWroteFov=nil
		X.runtimeCacheUntil=0
		if not f.fpnoscope then pcall(X.clearNoScopeHookState) end
		pcall(function() X.showScope(X.scopeNativeActive==true) end)
		pcall(function() X.showScopeCross(false) end)
	end,
	cmodel=function() pcall(X.dropCustomModels,false) end,
	sesp=function()
		if X.soundConn then
			pcall(function() X.soundConn:Disconnect() end)
			X.soundConn=nil
		end
		table.clear(X.pings)
		if X.pingMarks then
			for _,mark in ipairs(X.pingMarks) do
				mark.dot.Visible=false;mark.label.Visible=false
			end
		end
	end,
	be=function()
		for instance,mark in pairs(X.worldMarks) do
			pcall(function() mark.gui:Destroy() end)
			X.worldMarks[instance]=nil
		end
	end,
	ad=function() pcall(X.dropAutoDefuse,true) end,
	hvh=function() pcall(X.restoreHvhProfile) end,
	ea=function() X.dropInfoTags() end,
	wb=function() X.dropInfoTags() end,
	espdmg=function() X.dropInfoTags() end,
	fly=function()
		if not f.hover then pcall(X.releaseFlight) end
	end,
	hover=function()
		if not f.fly then pcall(X.releaseFlight) end
	end,
	sa=function() if not f.mb and not f.eh and not f.ns then X.removeBullet() end end,
	mb=function() if not f.sa and not f.eh and not f.ns then X.removeBullet() end end,
	eh=function()
		if X.ehRing then X.ehRing.Visible=false end
		if X.ehLabel then X.ehLabel.Visible=false end
		if not f.sa and not f.mb and not f.ns then X.removeBullet() end
	end,
	ab=function() X.removeAim() end,
	rf=function() X.shotLog={} end,
	bergb=function()
		pcall(X.dropChroma)
	end,
	fxworld=function() pcall(X.dropWorldEffects) end,
	fxselfrotate=function() pcall(X.dropSelfRotation) end,
	headsound=function() pcall(X.dropCombatAudio,"headshot") end,
	spec=function()
		if X.specPanel then X.specPanel.Visible=false end
		X.specQuiet=false
		X.applyOverlayVisibility()
	end,
	gradefog=function() X.gradeKey=nil end,
	skin=function() pcall(X.restoreSkinHooks) end,
	knife=function() pcall(X.disableNativeKnife) end,
	vmlook=function() pcall(X.refreshViewmodelLooks) end,
}
X.wasOn={}
function X.dropInfoTags()
	for _,entry in pairs(_ec) do
		if entry.ammo then entry.ammo.Visible=false end
		if entry.pen then entry.pen.Visible=false end
		if entry.kill then entry.kill.Visible=false end
	end
end
function X.watchToggles()
	local now=tick()
	if now<(X.toggleNext or 0) then return end
	X.toggleNext=now+X.backgroundInterval(X.perf.toggleScan)
	for key,revert in pairs(X.teardown) do
		local value=f[key]
		local live=(value==true) or (type(value)=="string" and value~="Off")
		if X.wasOn[key] and not live then pcall(revert) end
		X.wasOn[key]=live
	end
end
function _sync_tp()
	tp.d=f.tpd;tp.h=f.tph;tp.s=f.tps
end
_sync_tp()
X.modules={
	{id="aimbot",label="aim assist",tag="how the view is helped along",
		blurb="nudging the view toward a target, and what that looks like",groups={
		{title="targeting",hint="who the aim assist picks and how far it looks",rows={
			{key="ab",label="enabled",kind="bool",
				hint="master switch; installs the one required camera bridge only while on",
				onSet=function()
					if f.ab then X.installAim() else X.removeAim() end
				end},
			{key="abb",label="target_part",kind="list",
				values={"Head","Neck","Torso","Root","Nearest"},
				hint="which bone the camera is pulled toward"},
			{key="abauto",label="auto_shoot",kind="bool",
				hint="fire once aim assist is settled on the selected bone"},
			{key="abpri",label="priority",kind="list",
				values={"fov","distance","health","threat"},
				hint="fov = closest to crosshair, threat = mixes angle and range"},
			{key="abmax",label="max_distance",kind="num",min=50,max=1000,step=10,
				hint="targets past this many studs are ignored"},
			{key="abr",label="visibility_check",kind="bool",
				hint="skip targets hidden behind geometry"},
			{key="abstick",label="sticky_target",kind="bool",
				hint="keep the current target until it leaves the field of view"},
		}},
		{title="motion",hint="steering uses one temporary camera bridge",rows={
			{key="abf",label="fov_radius",kind="num",min=1,max=180,step=1,
				unit=" deg",bar=true,hint="cone half angle searched for targets"},
			{key="abdz",label="deadzone",kind="num",min=0,max=20,step=0.5,unit=" deg",
				hint="ignore targets already this close to the crosshair"},
			{key="abs",label="smoothing",kind="num",min=0.05,max=1,step=0.01,bar=true,
				hint="higher is faster and more obvious"},
			{key="absm",label="curve",kind="list",
				values={"linear","ease_out","ease_in_out","snap"},
				hint="shape of the movement, snap is instant"},
			{key="abspeed",label="turn_speed",kind="num",min=20,max=600,step=10,
				unit=" deg/s",bar=true,
				hint="how fast the view is pulled; the camera itself never accepts more than about 300 a second"},
			{key="abpitchw",label="pitch_weight",kind="num",min=0,max=2,step=0.05,
				bar=true,
				hint="scales the vertical pull only; 0 keeps the aim purely horizontal"},
			{key="abpred",label="prediction",kind="bool",
				hint="lead the target using its current velocity"},
			{key="abk",label="hold_key",kind="list",
				values={"RMB","LMB","Alt","Always"},
				hint="legacy activation used by old configs when no new activation key is assigned"},
			{key="abhum",label="humanise",kind="num",min=0,max=10,step=0.5,
				hint="adds a small random wobble so the pull is not perfectly rigid"},
			{key="abdelay",label="target_hold",kind="num",min=0,max=500,step=10,
				unit="ms",hint="keep the lock briefly when a target ducks behind cover"},
			{key="abfric",label="aim_friction",kind="bool",
				hint="slow the mouse down while the crosshair is near a target"},
		}},
		{title="overlay",hint="what the aim module draws on screen",rows={
			{key="abdraw",label="draw_fov_ring",kind="bool",
				hint="show the search cone as a circle"},
			{key="abcol",label="ring_color",kind="color",hint="colour of that circle"},
		}},
	}},
	{id="trigger",label="triggerbot",tag="firing without a click",
		blurb="firing on its own the moment a target is under the cursor",groups={
		{title="triggerbot",hint="independent crosshair trigger using the game's own fire path",rows={
			{key="tb",label="triggerbot",kind="bool",
				hint="fire whenever the crosshair rests on an enemy"},
			{key="tbd",label="trigger_delay",kind="num",min=0,max=300,step=5,
				unit="ms",hint="reaction delay before the shot goes out"},
			{key="tbmax",label="trigger_range",kind="num",min=50,max=1000,step=10,
				hint="maximum distance the triggerbot reacts at"},
		}},
	}},
	{id="rage",label="rage",tag="shot solving that never moves the view",
		blurb="solving the shot instead of aiming it, and hiding where you look",groups={
		{title="HvH controller",hint="one coordinated profile for fighting other assisted players",rows={
			{key="hvh",label="hvh_mode",kind="bool",
				hint="enables threat scoring, soft target lock, multipoint and automatic fire, then applies the selected combat profile; disabling restores every setting it replaced",
				onSet=function() if f.hvh then X.applyHvhProfile() else X.restoreHvhProfile() end end},
			{key="hvhstyle",label="profile",kind="list",
				values={"Adaptive","Aggressive","Maximum"},
				hint="Adaptive stays closer to live spread; Aggressive favours quick reliable solutions; Maximum opens the full 360-degree solver and clean magic bullet and is the loudest",
				onSet=function()
					if f.hvh and not X.configApplying then X.applyHvhProfile() end
				end},
			{key="hvhhold",label="target_hold",kind="num",min=0,max=1.5,step=0.05,
				unit=" s",hint="scoring bonus kept for the current target; every other solvable target is still scanned, so hard cover cannot stall the lock"},
			{key="hvhpriorityplayer",label="player_profile",kind="dyn",empty="no enemies",
				hint="choose any current opponent; the single slider below edits that player's saved HvH weight",
				options=function() return X.hvhPriorityNames() end,
				get=function() return f.hvhpriorityplayer end,
				set=function(value) X.setHvhPriorityPlayer(value) end},
			{key="hvhpriorityweight",label="player_priority",kind="num",min=0,max=100,
				step=1,unit="%",bar=true,
				hint="50 is neutral; 100 usually wins a small score deficit, while 0 receives a strong penalty but can still win when it is the only viable target",
				onSet=function(value) X.setCurrentHvhPriority(value) end},
			{key="hvhprioritymax",label="max_priority  (one player only)",kind="bool",
				hint="exclusive status: only one player can have it. enabling it here automatically removes it from the previous player; every solvable shot on them beats every scored opponent, with normal fallback only while they cannot be solved",
				onSet=function(value) X.setCurrentHvhMaxPriority(value) end},
		}},
		{title="silent aim",
			hint="the bullet solver is rewritten, the camera is left alone",rows={
			{key="sa",label="enabled",kind="bool",
				hint="solve every shot against a chosen point instead of the crosshair",
				onSet=function()
					if f.sa then X.installBullet()
					elseif not f.mb and not f.eh and not f.ns then X.removeBullet() end
				end},
			{key="satight",label="stay_inside_spread",kind="bool",
				hint="holds the search to the cone the weapon is throwing right now. the client reports its own look angle to the server every fifty milliseconds and the shot packet carries the bullet's direction, so the angle between them is free to check -- inside the spread cone that difference is what an honest client produces anyway. costs reach: a settled rifle has a very narrow cone",
				onSet=function()
					if f.satight then
						X.log("INFO","cone now follows the live spread")
					else
						X.log("WARN","cone unbound; the shot angle no longer matches your reported aim")
					end
				end},
			{key="safov",label="fov",kind="num",min=1,max=360,step=1,unit=" deg",
				bar=true,hint="full target cone: 180 covers the forward hemisphere; 360 also resolves targets behind you. stay_inside_spread can still narrow the effective cone"},
			{key="samax",label="max_distance",kind="num",min=50,max=1000,step=10,
				hint="targets beyond this are ignored"},
			{key="sapri",label="priority",kind="list",
				values={"fov","distance","health","threat"},
				hint="how the winning target is chosen when several are solvable"},
			{key="sapoint",label="point_set",kind="list",
				values={"Head","Body","Multi"},
				hint="Multi walks head, chest, root, pelvis in that order"},
			{key="samulti",label="scan_offsets",kind="bool",
				hint="also try points around the part when the centre is blocked"},
			{key="saaw",label="auto_wall",kind="bool",
				hint="allow silent aim solutions that cross geometry within the weapon budget"},
			{key="sawall",label="max_walls",kind="num",min=1,max=4,step=1,
				hint="how many surfaces a silent aim shot may cross"},
			{key="sathick",label="max_thickness",kind="num",min=1,max=40,step=0.5,
				unit="st",hint="silent aim material budget, capped by weapon penetration"},
			{key="saauto",label="auto_fire",kind="bool",
				hint="pull the trigger whenever a silent aim solution exists"},
		}},
		{title="magic bullet",hint="dropping the penetration budget entirely",rows={
			{key="mb",label="enabled",kind="bool",
				hint="cover stops nothing; the server owns the same world and can re-cast this"},
			{key="mbaim",label="direction",kind="list",values={"crosshair","target"},
				hint="crosshair, the default, shoots exactly where you are looking and only removes the walls in the way. target redirects the bullet to whoever is in the cone instead -- which is why it appears to kill people you were not aiming at, and why it is also far easier for a server to catch"},
			{key="mbmode",label="chain",kind="list",values={"plausible","clean"},
				hint="plausible keeps the real surfaces in the chain, clean reports only the target"},
			{key="mbfov",label="standalone_cone",kind="num",min=1,max=180,step=1,
				unit=" deg",
				hint="only used by target direction, and only when silent aim is off"},
			{key="mbmax",label="max_distance",kind="num",min=50,max=1000,step=10,
				hint="standalone magic bullet range; silent aim no longer supplies it"},
			{key="mbpoint",label="target_part",kind="list",
				values={"Head","Body","Multi"},
				hint="standalone target direction body point"},
			{key="mbmulti",label="scan_offsets",kind="bool",
				hint="try points around the selected part in standalone target mode"},
			{key="mbpri",label="priority",kind="list",
				values={"fov","distance","health","threat"},
				hint="standalone target selection order"},
		}},
		{title="extended hitbox",hint="accepting a shot that passes near the bone",rows={
			{key="eh",label="enabled",kind="bool",
				hint="a near miss is reported as an impact clamped to the real surface"},
			{key="ehsize",label="radius",kind="num",min=1,max=6,step=0.1,bar=true,
				hint="multiple of the bone's own radius that still counts as a hit"},
			{key="ehmax",label="max_distance",kind="num",min=50,max=1000,step=10,
				hint="standalone extended hitbox range"},
			{key="ehpart",label="applies_to",kind="list",
				values={"All","Head","Body"},
				hint="which bones the enlarged radius covers. head only turns a near miss into the shot you wanted rather than into a body hit; all is the widest and the loudest"},
			{key="ehdraw",label="show_reach",kind="bool",
				hint="ring around the bone at the accepted radius, plus the point a shot would report"},
		}},
		{title="anti aim",hint="rotation applied to your root part",rows={
			{key="aa",label="enabled",kind="bool",
				hint="turns the body away from where you are looking. the yaw goes into the character controller's own TargetYRotation, so its AlignOrientation does the turning and your movement is not disturbed",
				onSet=function()
					if f.aa then
						X.applyAntiAimPreset();X.installMovementRuntime();X.armCharHook()
					end
				end},
			{key="aapreset",label="preset",kind="list",values=X.aaPresetNames,
				hint="HvH Balanced is the practical default; Head Breaker maximises head motion, Low Delta stays controlled, and the remaining presets expose the older styles",
				onSet=function() X.applyAntiAimPreset() end},
			{key="aam",label="yaw_mode",kind="list",
				values={"Spin","Jitter","Backwards","Sway","Random","Left","Right"},
				hint="how the body yaw is driven"},
			{key="aap",label="head_pitch",kind="list",
				values={"Off","Down","Up","Jitter","Sway","Random"},
				hint="moves the neck after animation, so up/down jitter remains visible while walking without pitching the anchored root or cancelling movement"},
			{key="aapamp",label="head_angle",kind="num",min=0,max=85,step=1,
				unit=" deg",hint="vertical head swing used by down, up, jitter, sway and random"},
			{key="aaprate",label="head_rate",kind="num",min=1,max=40,step=1,
				unit="hz",hint="how quickly head jitter changes direction"},
			{key="aaroll",label="head_roll",kind="num",min=-60,max=60,step=1,
				unit=" deg",hint="alternating side tilt added to the vertical head motion; zero disables roll"},
			{key="aayaw",label="yaw_offset",kind="num",min=-180,max=180,step=5,
				unit=" deg",hint="constant rotation added on top of the mode"},
			{key="aajit",label="jitter_angle",kind="num",min=15,max=180,step=1,
				unit=" deg",hint="swing size for jitter and sway"},
			{key="aaspin",label="spin_speed",kind="num",min=60,max=1200,step=10,bar=true,
				hint="degrees per second in spin mode"},
			{key="aarate",label="update_rate",kind="num",min=1,max=60,step=1,unit="hz",
				hint="actual yaw decision rate; the last chosen angle is held between updates"},
		}},
		{title="feedback",hint="what the rage module draws",rows={
			{key="sadraw2",label="show_cone",kind="bool",
				hint="circle for the solver's own search cone, separate from the aim assist ring"},
			{key="sadraw2a",label="cone_fade",kind="num",min=0,max=1,step=0.05,
				bar=true,hint="how faint that circle is"},
			{key="sadraw",label="show_point",kind="bool",
				hint="ring on the point the next bullet resolves against"},
			{key="sacol",label="point_color",kind="color",
				hint="turns amber when the solution goes through a wall"},
		}},
	}},
	{id="weapon",label="weapon",tag="recoil, spread, rate and ammo",
		blurb="what the gun itself does between the trigger and the bullet",groups={
		{title="no recoil",hint="camera recoil only; no aim-assist dependency",rows={
			{key="nr",label="no_recoil",kind="bool",
				hint="zero the weapon recoil spring through CameraController",
				onSet=function()
					_reset_backend("weapon")
					if f.nr then _try_backend("weapon",_install_weapon_backends) end
				end},
		}},
		{title="no spread",hint="answered at the shot, never written to the weapon",rows={
			{key="ns",label="no_spread",kind="bool",
				hint="the cone is a parameter of the raycast, so it is answered there. nothing is written to the weapon's own accuracy tables, which means that between shots -- switched on and idle -- there is nothing changed to find",
				onSet=function()
										_reset_backend("spread")
					pcall(_remove_spread_backend)
					if f.ns then X.installBullet()
					elseif not f.sa and not f.mb and not f.eh then
						X.removeBullet()
					end
				end},
		}},
		{title="fast fire",hint="firing without waiting out the weapon's cooldown",rows={
			{key="rf",label="fast_fire",kind="bool",
				hint="clears NextShotDue while the fire button is held and drives shooting from Heartbeat, so it keeps automatic fire alive even when render frames are busy. its ceiling is above the weapon's native rate but below ignore weapon rate",
				onSet=function() table.clear(X.shotLog) end},
			{key="rfloud",label="ignore_weapon_rate  (loud)",kind="bool",
				hint="lets the rate exceed the weapon's own FireRate. the server holds that number for every weapon, so comparing it against the arrival times of your shots costs it nothing and needs no re-simulation -- this is the single easiest thing to catch in the whole script",
				onSet=function() table.clear(X.shotLog) end},
		}},
		{title="reload and ammo",hint="reload timing and magazine refill",rows={
			{key="rl",label="reload_recovery",kind="bool",
				hint="speed up the tail of the reload after the magazine is in",
				onSet=function()
					if not f.rl then
						for weapon in pairs(_reload_watches) do _clear_reload_watch(weapon) end
						table.clear(_reload_seen)
						pcall(_restore_reload_tracks)
					end
				end},
			{key="rs",label="recovery_speed",kind="num",min=1,max=3,step=0.05,bar=true,
				hint="multiplier applied to that tail"},
			{key="ir",label="insta_reload",kind="bool",
				hint="finish a started reload immediately through the native ReloadWeapon packet",
				onSet=function()
					M.ammoNext=0
					if f.ir then X.installWeapon();X.refreshWeapon() end
				end},
			{key="ia",label="infinite_ammo",kind="bool",
				hint="preloads before the final round is consumed, preventing empty/reload races while preserving reserve ammo",
				onSet=function()
					M.ammoNext=0;M.ammoHookRetry=0
					if f.ia then
						X.installWeapon();X.refreshWeapon();M.installAmmoHook()
						M.stepAmmo(X.weapon)
					end
				end},
		}},
	}},
	{id="esp",label="player esp",tag="how other players are drawn",
		blurb="drawing other players, and everything written next to them",groups={
		{title="player esp",hint="highlights and labels on enemies",rows={
			{key="e",label="enabled",kind="bool",
				hint="master switch for player esp"},
			{key="esphl",label="chams",kind="bool",
				hint="single AlwaysOnTop Highlight; always drawn through walls when chams is enabled"},
			{key="espboxon",label="boxes",kind="bool",
				hint="stable screen-space hull from head, feet and torso width; ignores weapons and accessories so the frame does not jump while the model animates"},
			{key="espbox",label="box_style",kind="list",values={"corner","full"},
				hint="corner draws four short arms, full draws the whole outline. only read while boxes are on"},
			{key="espthick",label="box_thickness",kind="num",min=1,max=5,step=1,
				hint="line weight of the box in pixels"},
			{key="espboxscale",label="box_scale",kind="num",min=1,max=1.5,
				step=0.01,bar=true,hint="extra width and height around the stable player hull; 1.16 is the enlarged default"},
			{key="espcorner",label="corner_length",kind="num",min=0.05,max=0.5,
				step=0.01,bar=true,
				hint="how far each corner arm reaches, as a share of the box width"},
			{key="espboxfill",label="box_fill",kind="num",min=0,max=1,step=0.05,
				bar=true,hint="tint inside the box; 1 leaves it empty"},
			{key="espfade",label="distance_fade",kind="bool",
				hint="everything thins out as the target nears the cut off instead of vanishing"},
			{key="espmax",label="max_distance",kind="num",min=50,max=1000,step=10,
				hint="hide players further away than this"},
		}},
		{title="overlays",hint="drawn on the player rather than above them",rows={
			{key="esphead",label="head_dot",kind="bool",
				hint="dot on the head that shrinks with distance"},
			{key="espskel",label="skeleton",kind="bool",
				hint="always draw the full R15 skeleton in one colour; no visibility checks"},
			{key="espsnap",label="snapline",kind="bool",
				hint="line from the bottom of the screen to the target"},
			{key="espteam",label="show_team",kind="bool",
				hint="draw team mates at all; off hides them completely"},
		}},
		{title="labels",hint="name above; health left; details below the same box",rows={
			{key="espname",label="show_name",kind="bool",hint="display name above the head"},
			{key="espdist",label="show_distance",kind="bool",hint="distance in metres"},
			{key="esphp",label="show_health",kind="bool",hint="vertical health bar locked to the left edge of the box"},
			{key="espdmg",label="shots_to_kill",kind="bool",
				hint="uses the equipped weapon's own damage table, armour pierce and falloff"},
			{key="ea",label="show_weapon",kind="bool",
				hint="weapon and ammo read from player attributes"},
			{key="esptext",label="text_size",kind="num",min=8,max=18,step=1,
				hint="font size of the labels"},
			{key="esphpn",label="health_number",kind="bool",
				hint="prints the exact health next to the distance"},
			{key="espchip",label="name_plate",kind="bool",
				hint="soft plate behind the name so it stays readable on bright walls"},
			{key="espnamec",label="name_color",kind="color",hint="colour of the name"},
			{key="espdistc",label="detail_color",kind="color",
				hint="colour of the distance and health line"},
		}},
		{title="colours",hint="palette used by esp, radar and arrows",rows={
			{key="esptarget",label="mark_target",kind="bool",
				hint="paints the box of whoever the solver would resolve against"},
			{key="esptargetc",label="target_color",kind="color",
				hint="colour used for that one player"},
			{key="esprgb",label="rgb_lighting",kind="bool",
				hint="one RGB colour cycle for ESP; target and visibility colours still have priority"},
			{key="espfrgb",label="force_rgb",kind="bool",
				hint="make RGB authoritative: it overrides target, visible-parts and seen colours too"},
			{key="espce",label="enemy_color",kind="color",hint="enemies and their radar dots"},
			{key="espca",label="ally_color",kind="color",hint="team mates"},
			{key="espinvc",label="invulnerable_color",kind="color",
				hint="spawn-protected players in every match type; this colour overrides target and RGB until Invincible clears"},
			{key="espfill",label="fill_alpha",kind="num",min=0,max=1,step=0.02,bar=true,
				hint="chams transparency, 1 is invisible fill"},
			{key="espout",label="outline_alpha",kind="num",min=0,max=1,step=0.02,bar=true,
				hint="chams outline transparency"},
		}},
	}},
	{id="radar",label="radar",tag="the map overlay and off screen cues",
		blurb="where everyone is when they are not on screen",groups={
		{title="radar",hint="the circular map in the right pane",rows={
			{key="rdr",label="enabled",kind="bool",hint="draw the radar"},
			{key="rdz",label="range",kind="num",min=40,max=400,step=5,bar=true,
				hint="how many studs the outer edge represents"},
			{key="rdsize",label="size",kind="num",min=140,max=260,step=5,
				hint="radar diameter in pixels"},
			{key="rddot",label="dot_size",kind="num",min=3,max=12,step=1,
				hint="size of each player dot"},
			{key="rdalpha",label="background",kind="num",min=0,max=1,step=0.02,bar=true,
				hint="radar background transparency"},
			{key="rdally",label="show_allies",kind="bool",hint="draw team mates too"},
			{key="rdcone",label="show_cone",kind="bool",hint="draw your view cone"},
		}},
		{title="how far you are heard",hint="the circle other players react to",rows={
			{key="rdnoise",label="noise_ring",kind="bool",
				hint="draws the range your current noise carries, read from the same audio tables the game computes it from"},
			{key="rdnoisecol",label="ring_color",kind="color",
				hint="colour of that circle and of the line under the dish"},
		}},
		{title="target arrows",hint="enemy directions around the aim cone",rows={
			{key="oi",label="arrows",kind="bool",
				hint="large arrows around the current aim_fov; when aim assist is off they use a theoretical 30 degree half-angle"},
			{key="oisize",label="arrow_size",kind="num",min=32,max=72,step=1,
				hint="large arrow size in pixels"},
			{key="wb",label="wallbang_info",kind="bool",
				hint="measure wall thickness to each enemy and label it"},
			{key="wbt",label="pen_limit",kind="num",min=2,max=60,step=1,unit="st",
				hint="thickness treated as penetrable"},
		}},
	}},
	{id="entities",label="entities",tag="things on the map worth seeing",
		blurb="objects rather than players: bombs, drops and the noise they make",groups={
		{title="world entities",hint="bombs, kits and dropped weapons rendered beside player esp",rows={
			{key="bombesp",label="bomb_esp",kind="bool",
				hint="the planted charge on its own, without the dropped weapons around it. time left, who is cutting and whether they finish before the fuse does -- the cut takes five seconds with a kit and ten without, and both clocks are the server's, so it is a comparison rather than an estimate. blue while someone is cutting, red if they will not make it or under ten seconds remain, green once it is down"},
			{key="be",label="bomb_drop_esp",kind="bool",
				hint="dropped weapons and hostages as well; the charge above is drawn either way"},
			{key="bergb",label="rgb_lighting",kind="bool",
				hint="simple RGB highlight for bombs and dropped world entities within a sensible fixed range"},
			{key="di",label="bomb_timer",kind="bool",
				hint="planted bomb readout with defuse progress"},
			{key="ad",label="auto_defuse",kind="bool",
				hint="automatically holds the game's native Use action when a live CT is within the planted bomb's defuse range; releases it on another defuser, menu, death, spectate, range loss or round end"},
		}},
		{title="sound esp",hint="gunfire and footsteps pinged onto the radar",rows={
			{key="sesp",label="enabled",kind="bool",
				hint="ping the radar wherever a weapon or footstep sound plays"},
			{key="sesplife",label="ping_life",kind="num",min=1,max=8,step=0.5,unit="s",
				hint="how long a ping stays before it fades out"},
			{key="sespcol",label="ping_color",kind="color",
				hint="gunfire colour; footsteps are always yellow"},
			{key="sespally",label="include_allies",kind="bool",
				hint="also ping sounds made by your own team"},
		}},
	}},
	{id="nades",label="grenades",tag="arcs, timers and grenade visuals",
		blurb="where a grenade lands, when it goes off and what it leaves behind",groups={
		{title="grenade arc",hint="predicted flight path of the grenade you hold",rows={
			{key="gp",label="enabled",kind="bool",
				hint="draws automatically for whatever grenade is in your hand; fuse, radius and throw are taken from the game"},
			{key="gtrack",label="track_live_nades",kind="bool",
				hint="follow grenades already in the air, yours and theirs, and mark where they burst"},
			{key="gpcam",label="impact_preview",kind="bool",
				hint="separate view of the ground around the detonation point"},
			{key="gpcamzoom",label="preview_radius",kind="num",min=10,max=60,step=1,
				hint="how much of the surroundings is rebuilt in the preview"},
			{key="gpcamangle",label="preview_angle",kind="num",min=0,max=350,step=5,
				unit=" deg",hint="which side the preview looks from"},
			{key="gpfuse",label="fuse_override",kind="num",min=0,max=4,step=0.05,
				unit=" s",
				hint="how long the grenade burns before it goes off, in seconds. zero leaves it automatic: the figure starts as an estimate and is corrected from every grenade of that kind seen detonating in the match. it cannot be read straight out of the game -- the fuse travels in a packet the server sends and the client never sends, and the grenade's own database entry does not carry one. molotov and incendiary ignore this, since they burst on the floor rather than on a clock"},
			{key="gplabel",label="burst_readout",kind="bool",
				hint="shows which rule ends the flight and how long it takes"},
			{key="gpmark",label="landing_marker",kind="bool",
				hint="ring at the resting point"},
			{key="gpcol",label="arc_color",kind="color",hint="colour of the path"},
			{key="gpalways",label="always_draw",kind="bool",
				hint="draw the arc even when no grenade is detected in hand"},
		}},
		{title="grenade handling",hint="fast chaining of grenades actually present in slot 4",rows={
			{key="grrapid",label="rapid_throw",kind="bool",
				hint="while fire is held, releases the equipped grenade through its native animation, equips the next real grenade from slot 4, and repeats; spent server identifiers are never reused",
				onSet=function(value)
					M.grenadeNext=0
					if value then X.installGrenadeBackend() end
				end},
			{key="grrate",label="throw_interval",kind="num",min=0.18,max=1.5,step=0.02,
				unit=" s",hint="requested interval; animation and server cadence may impose a higher effective limit"},
			{key="grprime",label="prime_delay",kind="num",min=0.03,max=0.3,step=0.01,
				unit=" s",hint="delay between native StartThrow and releasing the Far throw"},
		}},
		{title="grenade effects",hint="flash, smoke and fire coming from grenades",rows={
			{key="nf",label="no_flash",kind="bool",hint="suppress the blind overlay"},
			{key="nfmode",label="flash_mode",kind="list",values={"hide","dim"},
				hint="hide removes it, dim keeps a light haze"},
			{key="nsm",label="no_smoke",kind="bool",hint="suppress smoke volumes"},
			{key="nsmmode",label="smoke_mode",kind="list",values={"hide","fade"},
				hint="fade leaves a faint outline of the cloud"},
			{key="nmo",label="no_molotov",kind="bool",hint="suppress fire visuals"},
			{key="nmomode",label="fire_mode",kind="list",values={"hide","fade"},
				hint="fade leaves the flames barely visible"},
		}},
	}},
	{id="movement",label="movement",tag="your own character on the ground and in the air",
		blurb="how your own character moves, and through what",groups={
		{title="fake lag",hint="chokes only movement snapshots; shots and gameplay remotes remain immediate",rows={
			{key="fl",label="enabled",kind="bool",
				hint="holds MovementV2 CommandStream sends (or queues legacy Movement.Input frames) and releases them in order; weapon, damage, inventory and interaction packets are untouched",
				onSet=function()
					if f.fl then
						X.fakeLagRetryAt=0
						X.installFakeLag()
					else
						X.flushFakeLag("disabled")
						X.fakeLagNext=nil
					end
				end},
			{key="flmode",label="mode",kind="list",
				values={"Adaptive","Static","Jitter"},
				hint="Adaptive shortens choke while still and extends it in air; Static uses one interval; Jitter varies every release"},
			{key="fldelay",label="choke_time",kind="num",min=20,max=260,step=5,
				unit=" ms",bar=true,
				hint="maximum time movement frames wait before an ordered release"},
			{key="flshot",label="release_on_shot",kind="bool",
				hint="flush movement immediately before Weapon.shoot so hit registration uses the newest server position",
				onSet=function() if f.flshot then X.installFakeLagShotHook() end end},
		}},
		{title="bunny hop",hint="hold space; command edges keep the native jump buffer armed",rows={
			{key="bh",label="bunny_hop",kind="bool",hint="hold Space to alternate Jump edges in the active server command stream; the native jump buffer consumes the edge on the exact legal landing tick while air movement stays untouched",
				onSet=function(value)
					if value then X.installMovementRuntime() else X.resetBhopAutoJump() end
				end},
			{key="bhstrafe",label="auto_strafe",kind="bool",
				hint="while Space is held, preserve air momentum, follow camera/WASD steering and accelerate progressively to the selected cap",
				onSet=function(value) if value then X.installMovementRuntime() end end},
			{key="bhairaccel",label="air_accelerate",kind="num",min=1,max=30,step=0.5,
				bar=true,hint="rate at which auto-strafe adds and redirects horizontal air momentum"},
			{key="bhcap",label="speed_cap",kind="num",min=10,max=40,step=0.5,
				unit=" st/s",bar=true,hint="maximum horizontal speed produced by auto-strafe acceleration"},
			{key="ej",label="edge_jump",kind="bool",
				hint="jumps on the exact frame the floor ends under you, so a run off a ledge turns into distance instead of a fall; fires at every ledge, whether or not you wanted to leave that one quietly"},
		}},
		{title="movement profile",hint="weapon weight control",rows={
			{key="heavyfast",label="remove_weapon_slowdown",kind="bool",
				hint="keeps MovementV2 BaseMoveSpeed at the attached build's normal 18.75 while heavy/scoped weapons request 7.5-12.75",
				onSet=function(value) if value then X.installMovementRuntime() end end},
		}},
		{title="speed",hint="explicit horizontal velocity override",rows={
			{key="sp",label="speed",kind="bool",hint="override horizontal velocity"},
			{key="sv",label="speed_value",kind="num",min=16,max=60,step=1,bar=true,
				hint="target speed in studs per second"},
		}},
		{title="noclip",hint="collision and vertical control while noclip is enabled",rows={
			{key="nc",label="noclip",kind="bool",
				hint="moves through world geometry inside the active MovementV2 owner step; floor gravity remains native unless hold_height is enabled",
				onSet=function()
					X.ncLastRootPosition=nil;X.ncGhostUntil=0
					if f.nc then X.installMovementRuntime() else pcall(_restore_noclip) end
				end},
			{key="ncfloat",label="hold_height",kind="bool",
				hint="stops you sinking through the map; space and left control move you up and down"},
			{key="ncspeed",label="vertical_speed",kind="num",min=4,max=60,step=2,
				hint="how fast space and left control lift or drop you while noclipping"},
		}},
		{title="wall climbing",hint="go up a vertical surface you walk into",rows={
			{key="spider",label="enabled",kind="bool",
				hint="walk into a wall and climb it; the surface has to be near vertical, so ramps and stairs are untouched"},
			{key="spiderspeed",label="climb_speed",kind="num",min=6,max=60,step=1,
				unit=" st/s",hint="how fast you go up; hold left control to go back down"},
			{key="spiderreach",label="reach",kind="num",min=1,max=8,step=0.5,
				unit=" st",hint="how close the wall has to be before the climb takes hold"},
			{key="spiderkey",label="hold_key",kind="list",
				values={"Always","Shift","Alt","RMB","Space"},
				hint="legacy modifier used when no activation key is assigned on the enabled row"},
		}},
		{title="air jumps",hint="jumping again without touching the ground",rows={
			{key="ij",label="enabled",kind="bool",
				hint="press jump in mid air to jump again; written as an impulse, because the humanoid ignores a jump request once it is airborne"},
			{key="ijpower",label="power",kind="num",min=5,max=60,step=0.5,
				hint="19.5 is what a normal jump gives you"},
			{key="ijgap",label="cooldown",kind="num",min=0.05,max=1,step=0.05,
				unit=" s",hint="shortest time between two air jumps"},
		}},
		{title="flight",hint="free movement, written after the character controller",rows={
			{key="fly",label="enabled",kind="bool",
				hint="off at load; once on, WASD steers along the camera and looking up or down changes height, space is never read"},
			{key="flykey",label="hold_key",kind="list",
				values={"Always","Shift","Alt","RMB"},
				hint="legacy modifier used when no activation key is assigned on the enabled row"},
			{key="flyspeed",label="speed",kind="num",min=10,max=200,step=5,bar=true,
				hint="studs per second while a direction is held"},
			{key="hover",label="hold_altitude",kind="bool",
				hint="cancels the vertical velocity so you stay at the height you are at; works with or without flight"},
		}},
	}},
	{id="camera",label="camera",tag="field of view, third person, crosshair and freecam",
		blurb="where the camera sits, how wide it sees and what is drawn on it",groups={
		{title="camera",hint="third person and field of view",rows={
			{key="tp",label="third_person",kind="bool",
				hint="move the camera behind you"},
			{key="tpfree",label="free_camera_rotation",kind="bool",
				hint="late visual orbit; the native camera/input stays active while movement LookYaw is held separately, so WASD and mouse-look no longer fight for character rotation",
				onSet=function(value)
					X.tpOrbitYaw=nil
					X.tpOrbitPitch=nil
					if value then
						pcall(X.installMovementRuntime)
					else
						pcall(X.setTpOrbitOwnership,workspace.CurrentCamera,false)
					end
				end},
			{key="tpscope",label="scope_stays_behind",kind="bool",
				hint="keep the third person view while a sniper is scoped. the scope overlay is hidden while this is up, since it would otherwise cover the screen",
				onSet=function()
					if not f.tpscope then
						X.showScope(X.scopeNativeActive==true)
					end
				end},
			{key="tpnoscope",label="third_person_no_scope_zoom",kind="bool",
				hint="use the existing no-scope/no-zoom mode while remaining in third person; native magnification and scope overlay are cancelled",
				onSet=function(value)
					X.tpNoScopeActive=false
					if value then X.installNoScopeBackend()
					elseif not f.fpnoscope then X.clearNoScopeHookState() end
				end},
			{key="tpshoulder",label="scope_shoulder",kind="num",min=0,max=0.9,
				step=0.05,bar=true,
				hint="how far from the centre of the screen you stand while zoomed, as a fraction of the way to the edge. zero puts you over the point you are aiming at, which is what you are trying to see past; higher moves you aside and leaves the middle clear. the side is taken from tp_side, so a negative one puts you on the left"},
			{key="tpzoom2",label="scope_zoom_2",kind="num",min=1,max=6,step=0.1,
				hint="magnification for the rifle's second scope step -- the one you get by clicking again. the game's own two steps are a field of view of thirty three and then ten, and which is up is read off that number, so this needs nothing from the weapon in your hands"},
			{key="tpzoom",label="scope_zoom",kind="num",min=1,max=3,step=0.1,
				hint="magnification while a sniper is scoped in third person. one is no change at all -- raising the rifle leaves the view and the camera exactly where they were, and you keep running as normal. above one the field narrows and the camera moves back by the same ratio, so you stay the same size on screen; far enough up, indoors, the wall behind you is what it backs into"},
			{key="fpscope",label="first_person_scope_override",kind="bool",
				hint="use the same stable custom zoom system while remaining in first person instead of handing FOV back to the native scope lock"},
			{key="fpnoscope",label="first_person_no_scope_zoom",kind="bool",
				hint="cancel native zoom for AWP, SSG, AUG and SG553. AWP/SSG intercept Weapon.scope, CameraController FOV and SniperScope.toggle directly, so the black full-screen plus appears without a detection frame",
				onSet=function(value)
					if value then X.installNoScopeBackend()
					elseif not f.tpnoscope then X.clearNoScopeHookState() end
				end},
			{key="fpscopeoverlay",label="keep_scope_overlay",kind="bool",
				hint="keep the native black scope mask in first-person custom zoom; off hides it and shows the thin centre cross used by third-person scope"},
			{key="fpzoom",label="first_scope_zoom",kind="num",min=1,max=6,step=0.1,
				hint="first click magnification in first person, based on your camera_fov"},
			{key="fpzoom2",label="second_scope_zoom",kind="num",min=1,max=10,step=0.1,
				hint="second click magnification in first person"},
			{key="tpd",label="tp_distance",kind="num",min=4,max=24,step=0.5,
				hint="how far back the camera sits",onSet=_sync_tp},
			{key="tph",label="tp_height",kind="num",min=0,max=8,step=0.25,
				hint="vertical offset of the camera",onSet=_sync_tp},
			{key="tps",label="tp_side",kind="num",min=-4,max=4,step=0.25,
				hint="shoulder offset, negative is left",onSet=_sync_tp},
			{key="cf",label="camera_fov",kind="num",min=50,max=120,step=1,
				hint="written after the camera step without changing mouse sensitivity",
				onSet=function()
					X.fovUserSet=true
					X.runtimeCacheUntil=0
					X.scopeWroteFov=nil
					X.baseWroteFov=nil
				end},
			{key="vmclipfix",label="full_viewmodel",kind="bool",default=true,
				hint="prevents near-plane clipping without moving the weapon on screen; uses camera near-plane when available and projection-preserving depth remap otherwise",
				onSet=function()
					X.runtimeCacheUntil=0
					if f.vmclipfix then
						X.installSkinViewmodelHook()
					else
						X.restoreAllHandsViewmodels()
						X.restoreViewmodelNearPlane()
					end
				end},
			{key="hf",label="hands_fov",kind="num",min=50,max=110,step=1,bar=true,
				hint="legacy compatibility value; full viewmodel keeps the original screen position",
				onSet=function()
					X.runtimeCacheUntil=0
					if X.handsFovActive() then
						X.installSkinViewmodelHook()
					elseif not f.skin and not f.knife and not X.viewmodelLookActive() then
						X.restoreAllHandsViewmodels()
						X.restoreSkinViewmodelHook()
					end
				end},
		}},
		{title="crosshair",hint="readouts drawn at the centre of the screen",rows={
			{key="chair",label="custom_crosshair",kind="bool",
				hint="draw a classic four arm crosshair on top of the game's"},
			{key="chdyn",label="opens_with_spread",kind="bool",
				hint="gap follows the live cone of the equipped weapon"},
			{key="chgap",label="gap",kind="num",min=0,max=30,step=1,
				hint="distance from the centre to each arm"},
			{key="chlen",label="arm_length",kind="num",min=2,max=24,step=1,
				hint="length of each arm"},
			{key="chth",label="thickness",kind="num",min=1,max=6,step=1,
				hint="arm thickness in pixels"},
			{key="chdot",label="centre_dot",kind="bool",hint="dot in the middle"},
			{key="chout",label="outline",kind="bool",
				hint="black edge so the crosshair stays readable on light walls"},
			{key="chcol",label="crosshair_color",kind="color",hint="arm colour"},
			{key="crring",label="spread_ring",kind="bool",
				hint="live accuracy cone read from the equipped weapon"},
			{key="crcol",label="ring_color",kind="color",hint="colour of that ring"},
		}},
		{title="freecam",hint="a camera detached from your character",rows={
			{key="freecam",label="freecam",kind="action",action="toggle",
				hint="starts the game's own Classes.Freecam. while it is up the body stays put -- it keeps facing the way you left it and does not walk, so flying off to look at something does not spin your character on the spot or wander it into the open",
				run=function() X.freecamToggle() end},
		}},
	}},
	{id="skins",label="skins",tag="local weapon finishes, gloves and knives",
		blurb="cosmetic replacements are copied onto your current viewmodel and restored when disabled",groups={
		{title="character models",hint="ready-made public Roblox assets; all embedded scripts and remotes are stripped before parenting",rows={
			{key="cmodel",label="custom_models",kind="bool",
				hint="locally replaces selected characters with a cleaned Creator Store model; your own replacement is shown in third person so it cannot block the first-person camera",
				onSet=function()
					if f.cmodel then X.refreshCustomModelSelection()
					else X.dropCustomModels(false) end
				end},
			{key="cmodelpick",label="model",kind="list",values=X.customModelNames,
				hint="public Creator Store models are stripped of scripts, effects and helper parts, then scaled and aligned to the player bounding box",
				onSet=function()
					X.refreshCustomModelSelection()
				end},
			{key="cmodeltarget",label="replace",kind="list",
				values={"Self","Enemies","Everyone"},
				hint="Self is visible while third person is active; Enemies and Everyone replace remote character visuals locally",
				onSet=function() X.refreshCustomModelSelection() end},
		}},
		{title="weapon skins",hint="choose any finish shipped in Assets.Skins",rows={
			{key="skin",label="enable_skinchanger",kind="bool",
				hint="rebuilds the equipped viewmodel through the game construct when a finish changes",
				onSet=function()
					if f.skin then
						X.queueCurrentSkinRefresh("enabled")
					else
						X.skinRefreshRevision=(X.skinRefreshRevision or 0)+1
						X.restoreSkinHooks()
					end
				end},
			{key="skinweapon",label="edit_weapon",kind="dyn",
				options=function() return X.skinWeaponOptions() end,
				get=function() return X.skinCurrentWeapon() end,
				set=function(value)
														f.skinweapon=value
					f.skinpick=X.skinSelected(value)
					X.reopen()
				end,
				empty="no skin folders",
				hint="weapon whose saved finish you are editing"},
			{key="skinpick",label="weapon_skin",kind="dyn",
				options=function() return X.skinCurrentOptions() end,
				get=function()
					local weapon=X.skinCurrentWeapon()
					return X.skinSelected(weapon)
				end,
				set=function(value)
					local weapon=X.skinCurrentWeapon()
					f.skinpick=value
					X.setSkin(weapon,value)
					X.requestSkinPreview("Weapon")
				end,
				onSet=function()
					local weapon=X.skinCurrentWeapon()
					X.setSkin(weapon,f.skinpick)
					X.requestSkinPreview("Weapon")
				end,
				empty="no skins",
				hint="Stock restores the game's original finish"},
		}},
		{title="gloves",hint="sports glove finish on both viewmodel arms",rows={
			{key="skinglove",label="sports_gloves",kind="dyn",
				options=function() return X.skinGloveOptions() end,
				get=function() return X.skinSelected("Sports Gloves") end,
				set=function(value)
					f.skinglove=value
					X.setSkin("Sports Gloves",value)
					X.requestSkinPreview("Gloves")
				end,
				onSet=function()
					X.setSkin("Sports Gloves",f.skinglove)
					X.requestSkinPreview("Gloves")
				end,
				empty="no glove skins",
				hint="applied inside Skins.GetGloves before the game attaches the glove model"},
		}},
		{title="knife",hint="custom knife model plus its own skin finish",rows={
			{key="knife",label="custom_knife",kind="bool",
				hint="use the selected knife as the game's native CameraModelWeapon",
				onSet=function()
					if f.knife then X.enableNativeKnife()
					else X.disableNativeKnife() end
				end},
			{key="knifepick",label="knife_model",kind="list",values=X.knifeNames,
				hint="native single-viewmodel knife; game owns arms, gloves, bob and animations",
				onSet=function()
					f.knifeskin=X.skinSelected(f.knifepick)
					if f.knife then
						local rebuilt=X.refreshNativeKnifeViewmodels()
						if rebuilt==0 then
							_defer(function()
								if _on and f.knife then
									X.refreshNativeKnifeViewmodels()
								end
							end)
						end
					end
				end},
			{key="knifeskin",label="knife_skin",kind="dyn",
				options=function() return X.skinKnifeOptions() end,
				get=function() return X.skinSelected(f.knifepick) end,
				set=function(value)
					f.knifeskin=value
					X.setSkin(f.knifepick,value)
					X.requestSkinPreview("Knife")
				end,
				onSet=function()
					X.setSkin(f.knifepick,f.knifeskin)
					X.requestSkinPreview("Knife")
				end,
				empty="no knife skins",
				hint="finish for the selected custom knife; Stock keeps its baked appearance"},
		}},
		{title="material & color",hint="master switch for all first-person material/color overrides",rows={
			{key="vmlook",label="enabled",kind="bool",
				hint="when disabled, weapon/arms/gloves/knife keep their native appearance while your selected presets remain saved",
				onSet=function() X.refreshViewmodelLooks() end},
		}},
		{title="weapon material",hint="local first-person surface override for guns; requires material & color enabled",rows={
			{key="vmwmat",label="material",kind="list",values=X.viewmodelLookMaterials,
				hint="Wireframe uses a stable silhouette outline (Roblox exposes no true MeshPart triangle wireframe); Chroma animates locally",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmwcoloron",label="replace_color",kind="bool",
				hint="tint only weapon parts; arms and knives have separate controls",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmwcolor",label="weapon_color",kind="color",
				hint="used when replace_color is enabled; Chroma intentionally ignores the static colour",
				onSet=function() if f.vmwcoloron then X.refreshViewmodelLooks() end end},
		}},
		{title="arms material",hint="bare arms, hands and sleeves only",rows={
			{key="vmamat",label="material",kind="list",values=X.viewmodelLookMaterials,
				hint="independent from gun, gloves and knife",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmacoloron",label="replace_color",kind="bool",
				hint="changes only bare arms, hands and sleeves",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmacolor",label="arms_color",kind="color",
				hint="applies to arms and sleeves when replace_color is enabled",
				onSet=function() if f.vmacoloron then X.refreshViewmodelLooks() end end},
		}},
		{title="gloves material",hint="gloves, wraps and cuffs only",rows={
			{key="vmgmat",label="material",kind="list",values=X.viewmodelLookMaterials,
				hint="independent from bare arms, weapon and knife",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmgcoloron",label="replace_color",kind="bool",
				hint="changes only first-person gloves and wraps",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmgcolor",label="gloves_color",kind="color",
				hint="used when glove replace_color is enabled",
				onSet=function() if f.vmgcoloron then X.refreshViewmodelLooks() end end},
		}},
		{title="knife material",hint="blade/handle surface independent from the arms holding it",rows={
			{key="vmkmat",label="material",kind="list",values=X.viewmodelLookMaterials,
				hint="works with stock or selected native custom knife; Wireframe no longer uses SelectionBox bounding boxes",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmkcoloron",label="replace_color",kind="bool",
				hint="changes only knife parts, not gloves or sleeves",
				onSet=function() X.refreshViewmodelLooks() end},
			{key="vmkcolor",label="knife_color",kind="color",
				hint="used when replace_color is enabled; Chroma cycles through the spectrum",
				onSet=function() if f.vmkcoloron then X.refreshViewmodelLooks() end end},
		}},
	}},
	{id="effects",label="effects",tag="what a shot leaves behind",
		blurb="tracers, hit feedback and the show around a kill",groups={
		{title="effect palette",hint="one optional colour for combat visuals; every feature keeps its own saved colour underneath",rows={
			{key="fxunified",label="unified_color",kind="bool",
				hint="applies one colour to tracers, hit markers, damage numbers and world hit/kill effects"},
			{key="fxunifiedcol",label="accent",kind="color",
				hint="turn unified color off to return instantly to every individual colour"},
		}},
		{title="self rotation",hint="local visual rotation; movement, camera and root physics stay unchanged",rows={
			{key="fxselfrotate",label="enabled",kind="bool",
				hint="rotates the visible body through RootJoint.Transform and restores it immediately when disabled",
				onSet=function() if not f.fxselfrotate then X.dropSelfRotation() end end},
			{key="fxselfaxis",label="axis",kind="list",
				values={"Y (yaw)","X (pitch)","Z (roll)","XYZ"},
				hint="yaw spins upright; pitch and roll tumble; XYZ combines all three axes"},
			{key="fxselfspeed",label="rotation_speed",kind="num",min=5,max=180,
				step=5,unit=" deg/s",bar=true,
				hint="moderate visual speed in degrees per second"},
		}},
		{title="tracers",hint="line drawn from the muzzle to the impact",rows={
			{key="bt",label="enabled",kind="bool",hint="draw each path returned by the real bullet cast",
				onSet=function() if f.bt then X.armBullet() end end},
			{key="btcol",label="color",kind="color",hint="tracer colour"},
			{key="btstyle",label="style",kind="list",
				values={"Classic","Neon","Dual core","Pulse","Soft glow"},
				hint="Classic is a single line; the other styles add a pooled glow layer"},
			{key="btth",label="width",kind="num",min=1,max=6,step=1,
				hint="line thickness in pixels"},
			{key="btglow",label="glow_size",kind="num",min=1,max=6,step=0.25,bar=true,
				hint="outer neon width multiplier; ignored by Classic"},
			{key="btpulse",label="pulse_speed",kind="num",min=1,max=12,step=0.5,bar=true,
				hint="animation speed used by Pulse"},
			{key="btdur",label="lifetime",kind="num",min=0.1,max=1.5,step=0.05,
				hint="seconds before the tracer fades out"},
		}},
		{title="hit feedback",hint="driven by the server-validated impact event",rows={
			{key="fx",label="enabled",kind="bool",hint="only confirmed impacts on enemy character parts create a marker",
				onSet=function() if f.fx then X.installCombatEvents();X.armBullet() end end},
			{key="fxdmg",label="damage_numbers",kind="bool",
				hint="floating damage value above the target"},
			{key="fxsize",label="marker_size",kind="num",min=5,max=20,step=1,
				hint="size of the crosshair hit marker"},
			{key="fxcol",label="marker_color",kind="color",hint="marker and number colour"},
		}},
		{title="shot sound",hint="replaces the local stock gunshot with a preloaded HvH cue",rows={
			{key="shotsound",label="enabled",kind="bool",
				hint="mutes local Shoot* audio and plays once per ShotSeq, not per pellet",
				onSet=function()
					if f.shotsound then
						X.prepareCombatAudio("shot",true);X.installNativeShotMute();X.armBullet()
					else X.dropCombatAudio("shot");X.removeNativeShotMute() end
				end},
			{key="shotpick",label="sound",kind="list",values=X.shotSoundNames,
				hint="ten short HvH-style tonal profiles; volume and pitch remain independent",
				onSet=function() if f.shotsound then X.prepareCombatAudio("shot",true) end end},
			{key="shotvol",label="volume",kind="num",min=0,max=3,step=0.05,bar=true,
				hint="soft EQ/compression is always applied; default is 0.5"},
			{key="shotpitch",label="pitch",kind="num",min=0.65,max=1.6,step=0.05,
				hint="fine adjustment on top of the selected preset"},
		}},
		{title="headshot sound",hint="separate cue for a server-confirmed hit to Head",rows={
			{key="headsound",label="enabled",kind="bool",
				hint="plays on a helmet headshot or confirmed Head impact; never on body hits or misses",
				onSet=function()
					if f.headsound then
						X.prepareCombatAudio("headshot",true);X.installCombatEvents();X.armBullet()
					else X.dropCombatAudio("headshot") end
				end},
			{key="headpick",label="sound",kind="list",values=X.headshotSoundNames,
				hint="ten short confirmation profiles; volume and pitch remain independent",
				onSet=function() if f.headsound then X.prepareCombatAudio("headshot",true) end end},
			{key="headvol",label="volume",kind="num",min=0,max=5,step=0.05,bar=true,
				hint="independent headshot volume; default is 0.68"},
			{key="headpitch",label="pitch",kind="num",min=0.5,max=2,step=0.05,
				hint="independent playback speed for the selected headshot cue"},
		}},
		{title="kill sound",hint="local sound played from the confirmed UIPlayerKilled event",rows={
			{key="killsound",label="enabled",kind="bool",
				hint="preloaded short cue, played only for your confirmed kill",
				onSet=function()
					if f.killsound then
						X.prepareCombatAudio("kill",true);X.installCombatEvents();X.armBullet()
					else X.dropCombatAudio("kill") end
				end},
			{key="killpick",label="sound",kind="list",values=X.killSoundNames,
				hint="ten kill-confirmation profiles from bright metallic to low bass",
				onSet=function() if f.killsound then X.prepareCombatAudio("kill",true) end end},
			{key="killvol",label="volume",kind="num",min=0,max=10,step=0.25,bar=true,
				hint="softened default is 0.72; higher values remain available"},
			{key="killpitch",label="pitch",kind="num",min=0.5,max=2,step=0.05,
				hint="playback speed for the selected kill sound"},
		}},
		{title="world effects",hint="built in the world, not drawn on the screen",rows={
			{key="fxworld",label="enabled",kind="bool",
				hint="fires only for your server-validated character impact and confirmed kill",
				onSet=function() if f.fxworld then X.installCombatEvents();X.armBullet() end end},
			{key="fxstyle",label="style",kind="list",values={"bolt","beam","storm"},
				hint="bolt forks like lightning, beam is a straight lance, storm is both"},
			{key="fxhitcol",label="hit_color",kind="color",hint="colour on a hit"},
			{key="fxkillcol",label="kill_color",kind="color",
				hint="colour on the shot that finishes them"},
			{key="fxscale",label="scale",kind="num",min=1,max=20,step=0.5,bar=true,
				hint="size of rings, bursts and the kill pillar"},
			{key="fxlife",label="lifetime",kind="num",min=0.1,max=2,step=0.05,
				bar=true,hint="seconds before a piece fades out"},
			{key="fxwidth",label="bolt_width",kind="num",min=0.05,max=1,step=0.05,
				hint="thickness of the lightning segments"},
			{key="fxbolt",label="bolt_segments",kind="num",min=2,max=14,step=1,
				hint="more segments give a finer fork"},
			{key="fxjag",label="bolt_spread",kind="num",min=0,max=6,step=0.1,
				bar=true,hint="how far the middle of the bolt wanders off the line"},
			{key="fxring",label="shockwave",kind="bool",
				hint="expanding ring at the impact"},
			{key="fxpillar",label="kill_pillar",kind="bool",
				hint="column of light rooted at the kill position and extending into the sky"},
			{key="fxpillarh",label="pillar_height",kind="num",min=250,max=2000,step=50,bar=true,
				hint="default 1200 studs; high enough to read as a beam descending from the sky"},
			{key="fxspark",label="shards",kind="bool",
				hint="flying splinters that arc and fall"},
			{key="fxsparks",label="shard_count",kind="num",min=2,max=24,step=1,
				hint="how many per hit; doubled on a kill"},
			{key="fxsound",label="effect_audio_master",kind="bool",
				hint="master switch for hit and kill world-effect audio. custom shot, headshot and kill cues remain independent",
				onSet=function() if not f.fxsound then X.muteFxSounds() end end},
			{key="fxkillsound",label="kill_effect_sound",kind="bool",
				hint="blast and rumble attached to Kill Pillar and other confirmed-kill world effects; disabling it also stops an effect already playing",
				onSet=function() if not f.fxkillsound then X.muteFxSounds("kill") end end},
			{key="fxvol",label="volume",kind="num",min=0,max=1.5,step=0.05,bar=true,
				hint="loudness of the effect sounds"},
			{key="fxshake",label="camera_shake",kind="bool",
				hint="uses the game's own CameraShaker presets"},
			{key="fxbudget",label="max_pieces",kind="num",min=20,max=250,step=10,
				bar=true,hint="ceiling on live effect parts; the oldest is recycled first"},
		}},
	}},
	{id="studio",label="studio",tag="the look of the map",
		blurb="grading, weather and materials applied to the world around you",groups={
		{title="grade",hint="colour, bloom and depth, created and destroyed by us",rows={
			{key="grade",label="preset",kind="list",
				values={"Off","Clean","Competitive","High Contrast","Flat","Noir","Cyberpunk","Sunset","Vapor","Night",
					"Moonlight","Crimson","Emerald","Amber","Ice","Film","Dream","Thermal"},
				hint="quick visual starting points; every adjustment below remains independent",
				onSet=function()
																				X.gradeKey=nil
					X.stepGrade()
				end},
			{key="gradeexp",label="exposure",kind="num",min=-1,max=1,step=0.05,
				bar=true,hint="added on top of the preset"},
			{key="gradecon",label="contrast",kind="num",min=-0.5,max=1,step=0.05,
				bar=true,hint="added on top of the preset"},
			{key="gradesat",label="saturation",kind="num",min=-1,max=1,step=0.05,
				bar=true,hint="minus one is fully grey"},
			{key="gradebloom",label="bloom",kind="num",min=0,max=3,step=0.05,
				bar=true,hint="multiplies the preset's own bloom"},
			{key="gradedof",label="depth_blur",kind="num",min=0,max=1,step=0.02,
				bar=true,hint="blurs the far distance; zero removes the effect"},
			{key="gradehaze",label="atmosphere",kind="num",min=0,max=3,step=0.05,
				bar=true,hint="multiplies the preset's haze and glare"},
			{key="gradeclock",label="clock_time",kind="num",min=-1,max=24,step=0.5,
				hint="minus one leaves the map's own time of day alone"},
			{key="gradefog",label="kill_fog",kind="bool",
				hint="pushes the fog out of the way so distance stays readable"},
			{key="gradereset",label="reset_adjustments",kind="action",buttonLabel="Reset",
				hint="keeps the selected preset and restores only its manual adjustments",
				run=function()
					f.gradeexp=0;f.gradecon=0;f.gradesat=0;f.gradebloom=1
					f.gradedof=0;f.gradehaze=1;f.gradeclock=-1;f.gradefog=false
					X.gradeKey=nil;X.stepGrade()
					if X.cascadeSync then X.cascadeSync() end
				end},
		}},
		{title="weather",hint="a local particle layer that follows the view",rows={
			{key="weather",label="kind",kind="list",values={"Off","Rain","Snow"},
				hint="falls with the world; nobody else sees it"},
			{key="weatherdense",label="density",kind="num",min=0.1,max=3,step=0.1,
				bar=true,hint="multiplies the emission rate"},
		}},
		{title="materials",hint="one bounded pass over nearby geometry",rows={
			{key="matmode",label="surface",kind="list",
				values={"Off","Flat","Neon","Metal","Glass","Wood"},
				hint="rewrites the material of parts around you; every value is recorded and restored"},
			{key="matrange",label="radius",kind="num",min=20,max=400,step=10,bar=true,
				hint="how far the pass reaches; capped at nine hundred parts"},
		}},
	}},
	{id="config",label="settings",tag="the window, the keys and the profile",
		blurb="the window itself, the keys it answers to and what is remembered",groups={
		{title="interface",hint="appearance of this window",rows={
		{key="uimenustyle",label="menu_design",kind="list",default="Cascade",
			values={"Cascade","Legacy"},
			hint="choose the interface renderer used on the next script launch",
			onSet=function(value)
				X.menuStyle=value=="Legacy" and "Legacy" or "Cascade"
				X.saveAppearancePreferences()
				X.log("INFO","menu design saved as "..X.menuStyle.."; applies next launch")
			end},
		{key="uibase",label="theme",kind="list",values={"Dark","Light"},
			onSet=function() X.applyAppearanceSelection() end},
		{key="uiaccent",label="accent",kind="list",
			values={"Red","Blue","Graphite","Purple","Green","Orange","Pink","Yellow"},
			onSet=function() X.applyAppearanceSelection() end},
			{key="uiscale",label="ui_scale",kind="num",min=0.7,max=1.3,step=0.01,
				onSet=function() X.applyScale();X.saveAppearancePreferences() end},
			{key="uialpha",label="ui_opacity",kind="num",min=0,max=0.6,step=0.02,
				onSet=function() X.applyAlpha();X.saveAppearancePreferences() end},
			{key="uiblur",label="glass_blur",kind="bool",
				onSet=function() X.applyWindowEffects();X.saveAppearancePreferences() end},
			{key="uishadow",label="drop_shadow",kind="bool",default=true,
				onSet=function() X.applyWindowEffects();X.saveAppearancePreferences() end},
			{key="uilaunchalways",label="show_launcher_every_time",kind="bool",
				hint="open the appearance launcher before the main interface on every run",
				onSet=function() X.saveAppearancePreferences() end},
			{key="uilaunchreset",label="reset_launcher_setup",kind="action",
				hint="forget launcher completion and show it again on the next run",
				run=function() X.resetLauncherPreferences() end},
			{key="uireport",label="report_a_bug",kind="action",buttonLabel="Report a bug",
				hint="open the bug report panel and prepare diagnostic work data",
				run=function() X.openBugReport() end},
			{key="uiwater",label="watermark",kind="bool",
				hint="small active feature string in the top right corner",
				onSet=function() X.mark.Visible=f.uiwater end},
			{key="wprof",label="weapon_profiles",kind="bool",
				hint="remember aim and rage settings per weapon and swap them on equip"},
			{key="uilog",label="verbose_log",kind="bool",
				hint="write every option change into the terminal log"},
		}},
		{title="privacy",hint="telemetry controls and their current availability",rows={
			{key="telemetryoff",label="disable_telemetry",kind="bool",
				hint="telemetry opt-out switch placeholder"},
		}},
		{title="configs",hint="persistent JSON profiles stored on the executor filesystem",
			note="save locally, autoload on the next launch, or import a shared JSON config",
			rows={},custom=function(body) X.fillConfigPanel(body) end},
		{title="keys",hint="system shortcuts live here; temporary combat and movement features have activation controls in their rows",
			note="activation key and mode are shown only where they are useful",rows={},
			custom=function(body)
				X.keyHost=body
				X.buildKeyRows()
			end},
		{title="messages",hint="the last few lines this script reported",
			rows={},
			custom=function(body) X.fillLogFeed(body) end},
	}},
}
-- Activation controls are intentionally limited to features that are commonly
-- used temporarily. Persistent visuals, cosmetics and preference toggles stay
-- uncluttered and continue to use their ordinary switches.
X.activationEligible={
	ab=true,tb=true,hvh=true,sa=true,mb=true,aa=true,
	fl=true,bh=true,ej=true,sp=true,nc=true,spider=true,ij=true,
	fly=true,hover=true,tp=true,
}
f.uiscale=1;f.uialpha=0;f.uibase="Dark";f.uiaccent="Red"
f.uiblur=false;f.uishadow=true;f.uiwater=false;f.uilog=false
do
	local appearance=type(__javorBridge)=="table" and __javorBridge.Appearance or
		(__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_APPEARANCE"))
	X.menuStyle=type(appearance)=="table" and appearance.menu_style=="Legacy"
		and "Legacy" or "Cascade"
	f.uimenustyle=X.menuStyle
end
X.mark.Visible=f.uiwater
X.themes={
	["Dark Red"]={ac=Color3.fromRGB(224,72,72),ag=Color3.fromRGB(255,126,126)},
	["Dark Blue"]={ac=Color3.fromRGB(38,135,255),ag=Color3.fromRGB(99,173,255)},
	["Dark Graphite"]={ac=Color3.fromRGB(160,166,177),ag=Color3.fromRGB(218,222,230)},
	["Dark Purple"]={ac=Color3.fromRGB(170,112,255),ag=Color3.fromRGB(210,174,255)},
	["Dark Green"]={ac=Color3.fromRGB(73,190,112),ag=Color3.fromRGB(132,224,161)},
	["Dark Orange"]={ac=Color3.fromRGB(240,140,70),ag=Color3.fromRGB(255,183,119)},
	["Dark Pink"]={ac=Color3.fromRGB(230,87,157),ag=Color3.fromRGB(255,150,199)},
	["Dark Yellow"]={ac=Color3.fromRGB(255,214,10),ag=Color3.fromRGB(255,231,115)},
	["Light Red"]={ac=Color3.fromRGB(255,59,48),ag=Color3.fromRGB(255,110,102)},
	["Light Blue"]={ac=Color3.fromRGB(24,112,220),ag=Color3.fromRGB(74,146,235)},
	["Light Graphite"]={ac=Color3.fromRGB(92,98,110),ag=Color3.fromRGB(130,137,151)},
	["Light Purple"]={ac=Color3.fromRGB(132,79,214),ag=Color3.fromRGB(166,121,231)},
	["Light Green"]={ac=Color3.fromRGB(40,205,65),ag=Color3.fromRGB(90,220,108)},
	["Light Orange"]={ac=Color3.fromRGB(255,149,0),ag=Color3.fromRGB(255,183,77)},
	["Light Pink"]={ac=Color3.fromRGB(255,45,85),ag=Color3.fromRGB(255,105,130)},
	["Light Yellow"]={ac=Color3.fromRGB(255,204,0),ag=Color3.fromRGB(255,221,76)},
}
function X.applyAuxiliaryAppearance()
	local light=f.uibase=="Light"
	local background=light and Color3.fromRGB(242,242,247) or Color3.fromRGB(28,28,30)
	local surface=light and Color3.fromRGB(255,255,255) or Color3.fromRGB(44,44,46)
	local primary=light and Color3.fromRGB(28,28,30) or Color3.fromRGB(245,245,247)
	local secondary=light and Color3.fromRGB(92,92,98) or Color3.fromRGB(174,174,178)
	local alpha=math.clamp(tonumber(f.uialpha) or 0,0,0.6)
	local panelAlpha=math.clamp((light and 0.06 or 0.12)+alpha*0.72,0,0.72)
	local function paintPanel(panel,grip,stroke)
		if panel and panel.Parent then
			panel.BackgroundColor3=background
			panel.BackgroundTransparency=panelAlpha
		end
		if grip and grip.Parent then
			grip.BackgroundColor3=surface
			grip.BackgroundTransparency=math.clamp(0.28+alpha*0.55,0,0.72)
			grip.TextColor3=primary
		end
		if stroke and stroke.Parent then
			stroke.Color=cl.ac
			stroke.Transparency=0.28
		end
	end
	paintPanel(X.radar,X.radarGrip,X.radar and X.radar:FindFirstChildOfClass("UIStroke"))
	paintPanel(X.preview,X.previewGrip,X.preview and X.preview:FindFirstChildOfClass("UIStroke"))
	paintPanel(X.statPanel,X.statGrip,X.statPanel and X.statPanel:FindFirstChildOfClass("UIStroke"))
	paintPanel(X.specPanel,nil,X.specPanel and X.specPanel:FindFirstChildOfClass("UIStroke"))
	paintPanel(X.skinPreviewPanel,X.skinPreviewGrip,X.skinPreviewStroke)
	paintPanel(X.defuse,X.defuseGrip,X.defuseStroke)
	if X.previewInfo then X.previewInfo.TextColor3=secondary end
	if X.statText then X.statText.TextColor3=secondary end
	if X.specTitle then X.specTitle.TextColor3=primary end
	if X.specText then X.specText.TextColor3=secondary end
	if X.defuseText then X.defuseText.TextColor3=secondary end
	if X.defuseTime then X.defuseTime.TextColor3=secondary end
	if X.defuseBack then
		X.defuseBack.BackgroundColor3=surface
		X.defuseBack.BackgroundTransparency=math.clamp(0.18+alpha*0.55,0,0.7)
	end
	if X.skinPreviewInfo then X.skinPreviewInfo.TextColor3=secondary end
	if X.skinPreviewViewport then
		X.skinPreviewViewport.BackgroundColor3=light and Color3.fromRGB(225,225,230)
			or Color3.fromRGB(7,8,11)
	end
	if X.viewport then
		X.viewport.BackgroundColor3=light and Color3.fromRGB(225,232,227)
			or Color3.fromRGB(2,10,5)
	end
end
function X.applyTheme()
	local base,accent=tostring(f.theme or ""):match("^(%S+)%s+(.+)$")
	if (base=="Dark" or base=="Light") and accent then
		f.uibase=base;f.uiaccent=accent
	end
	local theme=X.themes[f.theme]
	if not theme then return end
	cl.ac=theme.ac
	cl.ag=theme.ag
	cl.vc=theme.ag
	pcall(function()
		local dockApi=__javorEnv and rawget(__javorEnv,"__javor_control_dock")
		if type(dockApi)=="table" and type(dockApi.SetAccent)=="function" then
			dockApi:SetAccent(cl.ac)
		end
	end)
	if X.titleDot then X.titleDot.BackgroundColor3=cl.ac end
	if X.reportButton then X.reportButton.BackgroundColor3=cl.ac end
	if X.headCount then X.headCount.TextColor3=cl.ac end
	if X.rageRingEdge then X.rageRingEdge.Color=cl.ac end
	if X.tabHost then X.tabHost.ScrollBarImageColor3=cl.ac end
	if X.mobileToggle then X.mobileToggle.BackgroundColor3=cl.ac end
	if X.mobileAimButton and not X.mobileAimHeld then
		X.mobileAimButton.BackgroundColor3=cl.ac
	end
	if X.applyAuxiliaryAppearance then X.applyAuxiliaryAppearance() end
	if X.paintBinds then X.paintBinds() end
	if X.cascadeApplyTheme then pcall(X.cascadeApplyTheme) end
	if not X.cascadeApp then
		if X.buildTabs and X.tabs then X.buildTabs() end
		if X.openModule and X.active then X.openModule(X.active) end
	end
end
function X.applyAppearanceSelection()
	local base=(f.uibase=="Light") and "Light" or "Dark"
	local accents={Red=true,Blue=true,Graphite=true,Purple=true,Green=true,
		Orange=true,Pink=true,Yellow=true}
	local accent=accents[f.uiaccent] and f.uiaccent or "Red"
	f.uibase=base;f.uiaccent=accent;f.theme=base.." "..accent
	X.applyTheme()
	X.saveAppearancePreferences()
end
function X.applyWindowEffects()
	if not X.cascadeWindow then return end
	pcall(function()
		local visible=not __javorUiHeld() and _mv==true and
			X.cascadeWindow.Visible~=false and X.cascadeWindow.Minimized~=true
		X.cascadeWindow.UIBlur=visible and f.uiblur==true
		X.cascadeWindow.Dropshadow=visible and f.uishadow~=false
	end)
	if X.applyAuxiliaryAppearance then X.applyAuxiliaryAppearance() end
end
function X.saveAppearancePreferences()
	if type(_writefile)~="function" then return false end
	X.appearanceSaveRevision=(X.appearanceSaveRevision or 0)+1
	local revision=X.appearanceSaveRevision
	_delay(0.3,function()
		if revision~=X.appearanceSaveRevision or _unloaded then return end
		local ok,err=pcall(function()
			if type(_makefolder)=="function" then pcall(_makefolder,"Javor") end
			_writefile("Javor/loader_preferences.json",a6:JSONEncode({
				version=5,theme=tostring(f.theme or "Dark Red"),
				scale=math.clamp(tonumber(f.uiscale) or 1,0.7,1.3),
				transparency=math.clamp(tonumber(f.uialpha) or 0,0,0.6),
				blur=f.uiblur==true,shadow=f.uishadow~=false,
				setup_complete=X.launcherSetupComplete~=false,
				show_every_time=f.uilaunchalways==true,
				menu_style=f.uimenustyle=="Legacy" and "Legacy" or "Cascade",
			}))
		end)
		if not ok and _on then
			X.log("WARN","appearance preferences were not saved: "..tostring(err))
		end
	end)
	return true
end
function X.resetLauncherPreferences()
	if type(_writefile)~="function" then
		X.log("ERROR","launcher preferences cannot be reset: file API unavailable")
		return false
	end
	X.appearanceSaveRevision=(X.appearanceSaveRevision or 0)+1
	X.launcherSetupComplete=false
	f.uilaunchalways=false
	local ok,reason=pcall(function()
		if type(_makefolder)=="function" then pcall(_makefolder,"Javor") end
		_writefile("Javor/loader_preferences.json",a6:JSONEncode({
			version=5,theme=tostring(f.theme or "Dark Red"),
			scale=math.clamp(tonumber(f.uiscale) or 1,0.7,1.3),
			transparency=math.clamp(tonumber(f.uialpha) or 0,0,0.6),
			blur=f.uiblur==true,shadow=f.uishadow~=false,
			setup_complete=false,show_every_time=false,
			menu_style=f.uimenustyle=="Legacy" and "Legacy" or "Cascade",
		}))
	end)
	X.log(ok and "INFO" or "ERROR",ok and "launcher setup reset; it will open next run"
		or ("launcher reset failed: "..tostring(reason)))
	if X.cascadeSync then _defer(X.cascadeSync) end
	return ok
end
function X.applyScale()
	if X.cascadeWindow and X.cascadeWindow.Structures and X.cascadeWindow.Structures.Scale then
		local scale=X.cascadeWindow.Structures.Scale
		local wanted=X.cascadeWindow.Maximized==true and 1
			or math.clamp(tonumber(f.uiscale) or 1,0.7,1.3)
		X.windowEffectiveScale=wanted
		scale.Scale=wanted
		return wanted
	end
	local scale=X.window:FindFirstChildOfClass("UIScale")
	if not scale then scale=X.mk("UIScale",X.window,{}) end
	local wanted=math.clamp(tonumber(f.uiscale) or 1,0.35,1.3)
	if _mobile then
		local camera=workspace.CurrentCamera
		local viewport=camera and camera.ViewportSize or Vector2.new(WW+24,WH+24)
		local fit=math.min((viewport.X-24)/WW,(viewport.Y-24)/WH,1)
		wanted=math.min(wanted,math.max(fit,0.35))
	end
	X.windowEffectiveScale=wanted
	scale.Scale=wanted
	return wanted
end
do
	local function refreshMobileScale()
		if not _mobile then return end
		_defer(function()
			if not _on or _unloaded then return end
			pcall(X.applyScale)
			if sl and _mv then
				sl.AnchorPoint=Vector2.new(0.5,0.5)
				sl.Position=UDim2.fromScale(0.5,0.5)
			end
		end)
	end
	local function bindScaleCamera()
		if X.scaleViewportConnection then
			pcall(function() X.scaleViewportConnection:Disconnect() end)
			X.scaleViewportConnection=nil
		end
		local camera=workspace.CurrentCamera
		if camera then
			X.scaleViewportConnection=_connect(
				camera:GetPropertyChangedSignal("ViewportSize"),refreshMobileScale)
		end
		refreshMobileScale()
	end
	_connect(workspace:GetPropertyChangedSignal("CurrentCamera"),bindScaleCamera)
	bindScaleCamera()
end
function X.applyAlpha()
	if X.cascadeWindow and X.cascadeWindow.Structures and X.cascadeWindow.Structures.Body then
		pcall(function()
			X.cascadeWindow.Structures.Body.BackgroundTransparency=
				math.clamp(tonumber(f.uialpha) or 0,0,0.6)
		end)
		if X.applyAuxiliaryAppearance then X.applyAuxiliaryAppearance() end
		return
	end
	X.window.BackgroundTransparency=f.uialpha
	if X.applyAuxiliaryAppearance then X.applyAuxiliaryAppearance() end
end
function X.eachOption(callback)
	for _,module in ipairs(X.modules) do
		for _,group in ipairs(module.groups) do
			for _,def in ipairs(group.rows or {}) do callback(def,group,module) end
		end
	end
end
X.eachOption(function(def)
	if def.key then X.optionDefs[def.key]=def end
	if def.kind=="bool" then
						f[def.key]=def.default==true
	end
	if def.kind=="bool" or def.kind=="action" then
								X.optionBindDefault[def.key]=def.bind or ""
		X.optionBindKey[def.key]=X.optionBindDefault[def.key]
	end
	if def.kind=="bool" and X.activationEligible[def.key] then
		X.optionBindMode[def.key]="Toggle"
	end
	if def.kind~="action" and def.kind~="dyn" then
		X.defaults[def.key]=f[def.key]
	end
end)
for _,key in ipairs(X.masters) do
	if type(f[key])=="boolean" then f[key]=false end
end
f.fly=false;f.hover=false
f.cf=70;f.hf=70
f.grade="Off";f.weather="Off";f.matmode="Off"
__javorLauncherProfile="__JAVOR_PROFILE_PATH__"
if string.sub(__javorLauncherProfile,1,8)~="__JAVOR_" and
	type(isfile)=="function" and type(readfile)=="function" then
	pcall(function()
		if not isfile(__javorLauncherProfile) then return end
		local json=game:GetService("HttpService"):JSONDecode(readfile(__javorLauncherProfile))
		if type(json)~="table" then return end
		if type(json.espEnabled)=="boolean" then f.e=json.espEnabled end
		if type(json.thirdPersonEnabled)=="boolean" then f.tp=json.thirdPersonEnabled end
		if type(json.aimEnabled)=="boolean" then f.ab=json.aimEnabled end
		if table.find({"RMB","LMB","Alt","Always"},json.aimKey) then f.abk=json.aimKey end
		if type(json.aimFov)=="number" then f.abf=math.clamp(json.aimFov,1,179) end
		if type(json.aimSmooth)=="number" then f.abs=math.clamp(json.aimSmooth,0.02,1) end
	end)
end
__javorBootProfile=__javorEnv and __javorEnv.__JAVOR_BOOT_PROFILE
if type(__javorBootProfile)=="table" then
	X.bootProfileApplied=true
	pcall(function()
								local flags=type(__javorBootProfile.flags)=="table" and __javorBootProfile.flags or {}
		if type(__javorBootProfile.espEnabled)=="boolean" then flags.e=__javorBootProfile.espEnabled end
		if type(__javorBootProfile.thirdPersonEnabled)=="boolean" then flags.tp=__javorBootProfile.thirdPersonEnabled end
		if type(__javorBootProfile.aimEnabled)=="boolean" then flags.ab=__javorBootProfile.aimEnabled end
		for _,key in ipairs(X.masters) do
			if type(flags[key])=="boolean" and type(f[key])=="boolean" then f[key]=flags[key] end
		end
		local settings=type(__javorBootProfile.settings)=="table" and __javorBootProfile.settings or {}
		if type(__javorBootProfile.aimKey)=="string" then settings.abk=__javorBootProfile.aimKey end
		if type(__javorBootProfile.aimFov)=="number" then settings.abf=__javorBootProfile.aimFov end
		if type(__javorBootProfile.aimSmooth)=="number" then settings.abs=__javorBootProfile.aimSmooth end
		local ranges={
			cf={50,120},hf={50,110},sv={16,60},rs={1,3},
			espmax={50,2000},espfill={0,1},espout={0,1},esptext={8,24},espthick={0.5,5},espboxscale={1,1.5},espcorner={0.1,1},espboxfill={0,1},
			rdsize={100,500},rddot={2,16},rdalpha={0,1},oisize={32,72},sesplife={0.5,10},fldelay={20,260},
			abf={1,180},abs={0.05,1},abdz={0,20},abmax={50,1000},abspeed={20,600},abpitchw={0,2},abhum={0,10},abdelay={0,500},hvhhold={0,1.5},
			tbmax={50,1000},btmax={50,1000},btdur={0.05,3},btth={0.5,8},btglow={1,6},btpulse={1,12},fxsize={5,20},
			tpd={4,24},tph={0,8},tps={-4,4},tpshoulder={0,0.9},tpzoom={1,3},tpzoom2={1,6},fpzoom={1,6},fpzoom2={1,10},
			aayaw={-180,180},aajit={0,180},aaspin={60,1200},aarate={1,60},aapamp={0,89},aaprate={1,40},aaroll={-45,45},
			safov={1,360},samax={50,1000},sawall={1,4},sathick={1,40},
			hvhpriorityweight={0,100},
			mbfov={1,180},mbmax={50,1000},ehsize={1,6},ehmax={50,1000},
			flyspeed={10,200},spiderspeed={6,60},spiderreach={1,8},ijpower={8,60},ijgap={0.05,2},ncspeed={4,60},
			grrate={0.18,1.5},grprime={0.03,0.3},
			chgap={0,30},chlen={2,24},chth={1,6},gpb={2,20},gpfuse={0,8},gpcamzoom={10,80},gpcamangle={5,85},
			shotvol={0,3},shotpitch={0.65,1.6},headvol={0,5},headpitch={0.5,2},killvol={0,10},killpitch={0.5,2},fxscale={1,20},fxlife={0.1,2},fxwidth={0.05,1},fxbolt={1,20},fxjag={0,5},fxsparks={0,30},fxpillarh={250,2000},fxbudget={20,250},fxvol={0,10},fxselfspeed={5,180},
			gradeexp={-3,3},gradesat={-1,1},gradecon={-1,1},gradebloom={0,4},gradedof={0,1},gradehaze={0,4},gradeclock={-1,24},matrange={20,500},
			uiscale={0.7,1.3},uialpha={0,0.6}
		}
		for key,range in pairs(ranges) do
			if type(settings[key])=="number" then f[key]=math.clamp(settings[key],range[1],range[2]) end
		end
		if type(settings.cf)=="number" then X.fovUserSet=true end
		local choices={
			abb={"Head","Neck","Torso","Root","Nearest"},abk={"RMB","LMB","Alt","Always"},abpri={"fov","distance","health","threat"},absm={"linear","ease_out","ease_in_out","snap"},hvhstyle={"Adaptive","Aggressive","Maximum"},
			aapreset={"HvH Balanced","Head Breaker","Low Delta","Fast Jitter","Static Back","Spinbot","Chaos","Custom"},aam={"Spin","Jitter","Backwards","Sway","Random","Left","Right"},aap={"Off","Down","Up","Jitter","Sway","Random"},
			espbox={"corner","full"},flmode={"Adaptive","Static","Jitter"},flykey={"Always","Shift","Alt","RMB"},spiderkey={"Always","Shift","Alt","RMB","Space"},
			sapoint={"Head","Body","Multi"},sapri={"fov","distance","health","threat"},mbaim={"crosshair","target"},mbpoint={"Head","Body","Multi"},mbpri={"fov","distance","health","threat"},
			ehpart={"All","Head","Body"},nfmode={"hide","dim"},nsmmode={"hide","fade"},nmomode={"hide","fade"},
			cmodelpick=X.customModelNames,cmodeltarget={"Self","Enemies","Everyone"},
			shotpick=X.shotSoundNames,
			headpick=X.headshotSoundNames,
	killpick=X.killSoundNames,btstyle={"Classic","Neon","Dual core","Pulse","Soft glow"},grade={"Off","Clean","Competitive","High Contrast","Flat","Noir","Cyberpunk","Sunset","Vapor","Night","Moonlight","Crimson","Emerald","Amber","Ice","Film","Dream","Thermal"},fxstyle={"bolt","beam","storm"},fxselfaxis={"Y (yaw)","X (pitch)","Z (roll)","XYZ"},theme={"Dark Red","Dark Blue","Dark Graphite","Dark Purple","Dark Green","Dark Orange","Dark Pink","Dark Yellow","Light Red","Light Blue","Light Graphite","Light Purple","Light Green","Light Orange","Light Pink","Light Yellow"}
		}
		local legacyChoices={
			theme={Blue="Dark Blue",Maple="Dark Orange",Ice="Light Blue",
				Violet="Dark Purple",Mono="Dark Graphite",Lime="Dark Green"},
			cmodelpick={["Tung Tung Sahur"]="Evil Triple T",
				["DemonEvil Tung Tung Tung Sahur"]="Evil Triple T",
				["Tung Sahur"]="Evil Triple T",
				["Tung Tung Sahur NPC Killer"]="Triple T",
				["Tung Killer"]="Triple T",
				["Skibidi Toilet"]="Skibidi",["Gordon Freeman"]="Gordon",
				["Basic Astronaut"]="Astronaut",["67 Brainrot"]="Brainrot 67",
				["99 Nights Deer"]="Banana",["Forest Deer"]="Banana",Rick="Evil Triple T",
				["Pickle Rick"]="Evil Triple T"},
			shotpick={["Soft Click"]="Neverlose",["Dry Tap"]="Fatality",
				["Digital Tick"]="Neverlose",["Light Pop"]="COD",["Clean Snap"]="Skeet"},
			killpick={
				["Roblox Oof"]="Skeet",["Vine Boom"]="Bell",
				["Metal Pipe"]="Fatality",Bruh="Neverlose",
				["Classic Oof"]="Skeet",["Heavy Thud"]="Bell",
				["Glass Ping"]="Bell",["Soft Bell"]="Bell",
				["Clean Pop"]="Fatality",["Digital Tap"]="Neverlose",
				["Classic Click"]="Skeet"},
			sapoint={Neck="Body",Torso="Body",Root="Body"},
			mbpoint={Neck="Body",Torso="Body",Root="Body"},mbaim={camera="target"},
			ehpart={Torso="Body",Limbs="All"},espbox={["3d"]="full"},
			nsmmode={dim="fade"},nmomode={dim="fade"},
		}
		for key,values in pairs(choices) do
			local value=settings[key]
			local aliases=legacyChoices[key]
			if aliases and aliases[value] then value=aliases[value] end
			if type(value)=="string" and table.find(values,value) then f[key]=value end
		end
		local booleanSettings={"abr","abstick","abpred","abdraw","tpscope","tpnoscope","tpfree","fpscopeoverlay","chdyn","chdot","chout","satight","samulti","saaw","sadraw","sadraw2","mbmulti","ehdraw","ncfloat","flshot","specquiet","fxdmg","fxring","fxspark","fxpillar","fxsound","fxkillsound","fxunified","gradefog","gpalways","gpmark","gplabel","uiwater","uilog"}
		for _,key in ipairs(booleanSettings) do if type(settings[key])=="boolean" then f[key]=settings[key] end end
		local colourSettings={"espce","espca","espinvc","espnamec","espdistc","esptargetc","rdnoisecol","abcol","btcol","fxcol","gpcol","sacol","crcol","chcol","fxhitcol","fxkillcol","fxunifiedcol"}
		for _,key in ipairs(colourSettings) do if type(settings[key])=="string" and #settings[key]<=24 then f[key]=settings[key] end end
	end)
	_sync_tp()
	for _,key in ipairs(X.masters) do
		local def=X.optionDefs[key]
		if f[key]==true and def and def.onSet then pcall(def.onSet,true) end
	end
	__javorEnv.__JAVOR_BOOT_PROFILE=nil
end
for _,key in ipairs(X.masters) do X.wasOn[key]=false end
X.passiveRuntimeKeys={skin=true}
function X.buildRuntimeKeys()
	if X.runtimeKeys then return X.runtimeKeys end
	local keys,seen={},{}
	for _,module in ipairs(X.modules) do
		for _,group in ipairs(module.groups or {}) do
			for _,def in ipairs(group.rows or {}) do
				local key=def.key
				if def.kind=="bool" and type(key)=="string" and
					not seen[key] and not X.passiveRuntimeKeys[key] then
					seen[key]=true
					keys[#keys+1]=key
				end
			end
		end
	end
	X.runtimeKeys=keys
	return keys
end
function _runtime_active_now()
	if X.freecamOn==true then return true end
	if X.fovUserSet or (tonumber(f.cf) or 70)~=70 or
		(tonumber(f.hf) or 70)~=70 then return true end
	if f.grade~="Off" or f.weather~="Off" or f.matmode~="Off" then return true end
	for _,key in ipairs(X.buildRuntimeKeys()) do
		if f[key]==true then return true end
	end
	return false
end
function X.runtimeActive(force)
	local now=os.clock()
	if not force and now<(X.runtimeCacheUntil or 0) then
		return X.runtimeCache==true
	end
	local active=_runtime_active_now()
	X.runtimeCache=active
	X.runtimeCacheUntil=now+X.backgroundInterval(X.perf.toggleScan)
	return active
end
X.runtimeWasActive=false
function X.coldIdleStep(dt)
	X.watchToggles()
	X.stepCursor()
	X.stepUI(dt)
	X.frame=X.frame+1
end
X.search:GetPropertyChangedSignal("Text"):Connect(function()
	X.buildTabs()
	if X.active then X.openModule(X.active) end
end)
X.buildTabs()
X.applyTheme()
X.openModule("aimbot")
X.applyScale()
X.log("INFO","Javor initialised.")
X.log("SUCCESS","core UI loaded.")
X.log("INFO","cold idle: no gameplay controller is touched until a feature is enabled.")
X.fps=60
X.uiNext=0
function X.moduleLoad(module)
	local total,active=0,0
	for _,group in ipairs(module.groups) do
		for _,def in ipairs(group.rows or {}) do
			if type(f[def.key])=="boolean" then
				total=total+1
				if f[def.key] then active=active+1 end
			end
		end
	end
	if total==0 then return 0,false end
	return active/total,active>0
end
function X.stepUI(dt)
	if X.stepLayoutPreview then X.stepLayoutPreview() end
	X.fps=X.fps+((1/math.max(dt,1e-4))-X.fps)*math.min(dt*4,1)
	local now=tick()
	if now<X.uiNext then return end
	X.uiNext=now+X.backgroundInterval(X.perf.ui)
	X.paintProfile()
	if X.cascadeSync then pcall(X.cascadeSync) end
	if _mobile then
		local camera=workspace.CurrentCamera
		local viewport=camera and camera.ViewportSize or Vector2.zero
		local viewportKey=math.floor(viewport.X).."x"..math.floor(viewport.Y)
		if X.mobileViewportKey~=viewportKey then
			X.mobileViewportKey=viewportKey
			X.applyScale()
		end
		X.updateMobileControls()
	end
	if X.stepSkinPreview then pcall(X.stepSkinPreview) end
			if now>=(X.statNext or 0) then
		X.statNext=now+1
		local ping="--"
		local ok,value=pcall(function()
			return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		if ok and value then ping=tostring(math.floor(value)) end
		X.statPing=ping
	end
	local ping=X.statPing or "--"
	X.headStat.Text=string.format("fps: %d   ping: %sms",
		math.floor(X.fps+0.5),ping)
	do
		local score,reason=X.exposure()
		if score==0 then
			X.paneState.Text="[ READ ONLY ]"
			X.paneState.TextColor3=cl.dm
		elseif score<=3 then
			X.paneState.Text="[ EXPOSURE LOW ]"
			X.paneState.TextColor3=cl.tx
		elseif score<=6 then
			X.paneState.Text="[ EXPOSURE HIGH ]"
			X.paneState.TextColor3=cl.wn
		else
			X.paneState.Text="exposure severe"
			X.paneState.TextColor3=cl.dn
		end
		if score>=6 and reason and reason~=X.lastReason then
			X.lastReason=reason
			X.log("WARN",reason)
		elseif score<6 then
			X.lastReason=nil
		end
	end
		local live=0
	X.eachOption(function(def)
		local value=f[def.key]
		if value==true then live=live+1
		elseif type(value)=="string" and value~="Off" and
			X.defaults[def.key]=="Off" then live=live+1 end
	end)
	X.headCount.Text=(live==0) and "nothing running" or (live.." active")
	X.headCount.TextColor3=(live==0) and cl.dm or cl.ac
	for _,bind in ipairs(X.binds or {}) do
		local row=X.bindRows[bind.id]
		if row and row.value.Parent then
			row.value.Text="[ "..bind.state().." ]"
		end
	end
	for _,module in ipairs(X.modules) do
		local tab=X.tabs[module.id]
		if tab then
			local _,any=X.moduleLoad(module)
			local count=0
			for _,group in ipairs(module.groups) do
				for _,def in ipairs(group.rows) do
					if f[def.key]==true then count=count+1 end
				end
			end
			local needle=string.lower(X.search and X.search.Text or "")
			if needle=="" then
				tab.badge.Text="["..count.."]"
				if X.active~=module.id then
					tab.badge.TextColor3=any and cl.tx or cl.ln
				end
			else
				local hits=X.moduleMatches(module,needle)
				tab.badge.Text=hits>0 and (hits.." hit"..(hits==1 and "" or "s")) or "-"
				if X.active~=module.id then
					tab.badge.TextColor3=hits>0 and cl.ac or cl.ln
				end
			end
		end
	end
end
function X.snapshot()
	local data={}
	X.eachOption(function(def)
		if def.kind~="action" and f[def.key]~=nil then data[def.key]=f[def.key] end
	end)
	data.__skins={}
	for weapon,skin in pairs(X.skinSelections) do data.__skins[weapon]=skin end
	data.__binds={}
	if X.bindKey then
		for id,key in pairs(X.bindKey) do
			data.__binds[id]=X.validBindName(key) and key or ""
		end
	end
	data.__menuDefaultKeys=X.menuDefaultSetActive==true
	data.__optionBinds={}
	if X.optionBindKey then
		for key,bound in pairs(X.optionBindKey) do
			data.__optionBinds[key]=X.validBindName(bound) and bound or ""
		end
	end
	data.__optionBindModes={}
	for key,mode in pairs(X.optionBindMode or {}) do
		data.__optionBindModes[key]=mode
	end
	data.__hvhPriorities={}
	for userId,weight in pairs(f.hvhpriorities or {}) do
		data.__hvhPriorities[tostring(userId)]=math.clamp(tonumber(weight) or 50,0,100)
	end
	data.__hvhMaxPriority=tostring(f.hvhmaxpriority or "")
	data.__ui={}
	for id,panel in pairs(X.layoutPanelsById or {}) do
		local pos=panel.Position
		local free=false
		for _,entry in ipairs(X.docks or {}) do
			if entry.frame==panel then free=entry.free==true break end
		end
		data.__ui[id]={xs=pos.X.Scale,xo=pos.X.Offset,ys=pos.Y.Scale,
			yo=pos.Y.Offset,free=free,
			auto=(id=="radar" and X.radarAutoPlaced==true) or nil}
	end
	return data
end
X.setQueue={}
X.configValueAliases={
	cmodelpick={["Tung Tung Sahur"]="Evil Triple T",
		["DemonEvil Tung Tung Tung Sahur"]="Evil Triple T",
		["Tung Sahur"]="Evil Triple T",
		["Tung Tung Sahur NPC Killer"]="Triple T",
		["Tung Killer"]="Triple T",
		["Skibidi Toilet"]="Skibidi",["Gordon Freeman"]="Gordon",
		["Basic Astronaut"]="Astronaut",["67 Brainrot"]="Brainrot 67",
		["99 Nights Deer"]="Banana",["Forest Deer"]="Banana",Rick="Evil Triple T",
		["Pickle Rick"]="Evil Triple T"},
	shotpick={["Soft Click"]="Neverlose",["Dry Tap"]="Fatality",
		["Digital Tick"]="Neverlose",["Light Pop"]="COD",["Clean Snap"]="Skeet"},
	killpick={
		["Roblox Oof"]="Skeet",["Vine Boom"]="Bell",
		["Metal Pipe"]="Fatality",Bruh="Neverlose",
		["Classic Oof"]="Skeet",["Heavy Thud"]="Bell",
		["Glass Ping"]="Bell",["Soft Bell"]="Bell",
		["Clean Pop"]="Fatality",["Digital Tap"]="Neverlose",
		["Classic Click"]="Skeet"},
	sapoint={Neck="Body",Torso="Body",Root="Body"},
	mbpoint={Neck="Body",Torso="Body",Root="Body"},
	mbaim={camera="target"},
	ehpart={Torso="Body",Limbs="All"},
	espbox={["3d"]="full"},
	nsmmode={dim="fade"},nmomode={dim="fade"},
}
function X.normaliseConfigValue(key,value)
	local def=X.optionDefs[key]
	if not def then return nil,false end
	local aliases=X.configValueAliases[key]
	if aliases and type(value)=="string" and aliases[value]~=nil then
		value=aliases[value]
	end
	if def.kind=="num" then
		if type(value)~="number" or value~=value or value==math.huge or
			value==-math.huge then return nil,false end
		if type(def.min)=="number" then value=math.max(value,def.min) end
		if type(def.max)=="number" then value=math.min(value,def.max) end
	elseif def.kind=="list" then
		if type(value)~="string" or type(def.values)~="table" or
			not table.find(def.values,value) then return nil,false end
	elseif def.kind=="bool" then
		if type(value)~="boolean" then return nil,false end
	elseif f[key]~=nil and type(f[key])~=type(value) then
		return nil,false
	end
	return value,true
end
function X.flushSet()
	local queue=X.setQueue
	X.setQueue={}
	local desired=X.configDesired
	X.configDesired=nil
	-- Stable transition order: stop old features first, apply ordinary settings,
	-- then start the requested features against their final parameters.
	table.sort(queue,function(a,b)
		local function priority(key)
			local def=X.optionDefs[key]
			if def and def.kind=="bool" then return f[key] and 3 or 1 end
			return 2
		end
		local pa,pb=priority(a),priority(b)
		if pa~=pb then return pa<pb end
		return tostring(a)<tostring(b)
	end)
	X.configApplying=true
	for _,key in ipairs(queue) do
		local def=X.optionDefs[key]
		if def and def.onSet then
			local ok,err=pcall(def.onSet,f[key])
			if not ok then X.log("ERROR",key.." transition failed: "..tostring(err)) end
		end
	end
	X.configApplying=false
	-- Coordinated profiles (notably HvH) may alter several flags as a side
	-- effect. A saved config remains authoritative after those profiles initialise.
	if type(desired)=="table" then
		local corrective={}
		for key,value in pairs(desired) do
			if f[key]~=value then
				f[key]=value
				corrective[#corrective+1]=key
			end
		end
		table.sort(corrective,function(a,b) return tostring(a)<tostring(b) end)
		X.configApplying=true
		for _,key in ipairs(corrective) do
			local def=X.optionDefs[key]
			if key~="hvh" and key~="hvhstyle" and def and def.onSet then
				local ok,err=pcall(def.onSet,f[key])
				if not ok then X.log("ERROR",key.." correction failed: "..tostring(err)) end
			end
		end
		X.configApplying=false
	end
	X.reopen()
end
function X.restore(data,defer)
	if type(data)~="table" then return false end
	-- A newly selected config supersedes any deferred transition batch left by a
	-- previous selection. Replaying both batches makes coordinated profiles toggle
	-- features twice and was the source of apparently unresponsive switches.
	table.clear(X.setQueue)
	local desired={}
	X.configDesired=desired
	-- A selected config is a complete gameplay state. Fields introduced after an
	-- old config was saved start from their defaults instead of leaking in from
	-- whichever config happened to be active before it.
	for key,default in pairs(X.defaults or {}) do
		if f[key]~=nil then desired[key]=default end
	end
	for key,value in pairs(data) do
		if f[key]~=nil then
			local normal,valid=X.normaliseConfigValue(key,value)
			if key=="cf" and valid then X.fovUserSet=true end
			if valid then desired[key]=normal end
		end
	end
	for key,value in pairs(desired) do
		if f[key]~=value then
			f[key]=value
			X.setQueue[#X.setQueue+1]=key
		end
	end
	table.clear(X.skinSelections)
	if type(data.__skins)=="table" then
		for weapon,skin in pairs(data.__skins) do
			if type(weapon)=="string" and type(skin)=="string" then
				X.skinSelections[weapon]=skin
			end
		end
	end
	X.skinDirty=true
	if X.bindKey then
		for id in pairs(X.bindKey) do X.bindKey[id]="" end
	end
	local savedBinds=type(data.__binds)=="table" and data.__binds or nil
	if type(data.__menuDefaultKeys)=="boolean" then
		X.menuDefaultSetActive=data.__menuDefaultKeys
	else
		local oldMenuBind=savedBinds and savedBinds.menu or nil
		X.menuDefaultSetActive=oldMenuBind==nil or oldMenuBind==""
	end
	if type(data.__binds)=="table" and X.bindKey then
		for id,key in pairs(data.__binds) do
			if X.bindKey[id]~=nil and X.validBindName(key) then X.bindKey[id]=key end
		end
	end
	if X.menuDefaultSetActive and X.bindKey and X.bindKey.menu~=nil then
		X.bindKey.menu="RightShift"
	end
	if X.optionBindKey then
		for key in pairs(X.optionBindKey) do
			X.optionBindKey[key]=X.optionBindDefault[key] or ""
		end
	end
	if type(data.__optionBinds)=="table" and X.optionBindKey then
		for key,bound in pairs(data.__optionBinds) do
			if X.optionBindKey[key]~=nil and X.validBindName(bound) then
				X.optionBindKey[key]=bound
			end
		end
	end
	-- Old configs may already use Insert or Home for a feature. Preserve that
	-- assignment and fall back to the explicit RightShift menu bind instead of
	-- making one physical key perform two unrelated actions.
	if X.menuDefaultSetActive and X.menuDefaultKeys then
		for id,bound in pairs(X.bindKey or {}) do
			if id~="menu" and X.menuDefaultKeys[bound] then
				X.menuDefaultSetActive=false
				break
			end
		end
	end
	if X.menuDefaultSetActive and X.menuDefaultKeys then
		for _,bound in pairs(X.optionBindKey or {}) do
			if X.menuDefaultKeys[bound] then
				X.menuDefaultSetActive=false
				break
			end
		end
	end
	-- Legacy configs predate activation modes; their existing keybinds retain
	-- the original toggle behaviour.
	for key in pairs(X.optionBindMode or {}) do X.optionBindMode[key]="Toggle" end
	if type(data.__optionBindModes)=="table" then
		for key,mode in pairs(data.__optionBindModes) do
			if X.optionBindMode[key]~=nil and
				(mode=="Toggle" or mode=="Hold" or mode=="Always") then
				X.optionBindMode[key]=mode
			end
		end
	end
	for key,mode in pairs(X.optionBindMode or {}) do
		local wanted=(mode=="Always") and true or ((mode=="Hold") and false or f[key])
		if f[key]~=wanted then
			f[key]=wanted
			X.setQueue[#X.setQueue+1]=key
		end
		desired[key]=wanted
	end
	table.clear(f.hvhpriorities)
	if type(data.__hvhPriorities)=="table" then
		for userId,weight in pairs(data.__hvhPriorities) do
			local numeric=tonumber(weight)
			if tostring(userId):match("^%d+$") and numeric then
				f.hvhpriorities[tostring(userId)]=math.clamp(numeric,0,100)
			end
		end
	end
	local maxPriority=tostring(data.__hvhMaxPriority or "")
	f.hvhmaxpriority=maxPriority:match("^%d+$") and maxPriority or ""
	if type(data.__ui)=="table" then
		for id,panel in pairs(X.layoutPanelsById or {}) do
			local saved=data.__ui[id]
			if type(saved)=="table" and type(saved.xs)=="number"
				and type(saved.xo)=="number" and type(saved.ys)=="number"
				and type(saved.yo)=="number" and saved.free==true
				and not (id=="radar" and saved.auto==true) then
				panel.Position=UDim2.new(math.clamp(saved.xs,-1,1),
					math.clamp(saved.xo,-2000,2000),math.clamp(saved.ys,-1,1),
					math.clamp(saved.yo,-2000,2000))
				X.dockFree(panel)
				if id=="radar" then
					X.radarPositionRestored=true
					X.radarUserMoved=true
				end
			end
		end
	end
	if X.paintBinds then X.paintBinds() end
	_sync_tp()
	X.skinMode=nil;X.supKey=nil
	if not defer then X.flushSet() end
	return true
end
_fsenv=(type(getgenv)=="function" and getgenv()) or _G
_writefile=(_fsenv and _fsenv.writefile) or writefile
_readfile=(_fsenv and _fsenv.readfile) or readfile
_isfile=(_fsenv and _fsenv.isfile) or isfile
_makefolder=(_fsenv and _fsenv.makefolder) or makefolder
_listfiles=(_fsenv and _fsenv.listfiles) or listfiles
_delfile=(_fsenv and _fsenv.delfile) or delfile
_setclipboard=(_fsenv and (_fsenv.setclipboard or _fsenv.toclipboard))
	or setclipboard or toclipboard
_httpRequest=(_fsenv and (_fsenv.request or _fsenv.http_request
		or (_fsenv.syn and _fsenv.syn.request))) or request or http_request
X.telemetryApi="https://rscg.sannaluppa.com/api/v1"
X.telemetryIdentityPath="Javor/telemetry_identity.json"
X.telemetryInterval=X.perf.telemetry
function _responseCode(response)
	return type(response)=="table" and tonumber(response.StatusCode or response.Status) or nil
end
function _responseBody(response)
	return type(response)=="table" and tostring(response.Body or response.body or "") or ""
end
function X.getTelemetryHWID()
	if X.telemetryHWID then return X.telemetryHWID end
	local getter=(_fsenv and (_fsenv.gethwid or _fsenv.get_hwid)) or gethwid or get_hwid
	if type(getter)=="function" then
		local ok,value=pcall(getter)
		if ok and type(value)=="string" and #value>=8 then X.telemetryHWID=value end
	end
	if not X.telemetryHWID then
		local ok,value=pcall(function()
			return game:GetService("RbxAnalyticsService"):GetClientId()
		end)
		if ok and type(value)=="string" and #value>=8 then X.telemetryHWID=value end
	end
	return X.telemetryHWID
end
function X.telemetryRequest(path,method,payload,authorized)
	if type(_httpRequest)~="function" then return nil,"request API unavailable" end
	local headers={["Content-Type"]="application/json"}
	if authorized and X.telemetryIdentity and X.telemetryIdentity.client_token then
		headers.Authorization="Bearer "..X.telemetryIdentity.client_token
		headers["X-Device-Key"]=tostring(X.telemetryIdentity.device_key or "")
	end
	local encoded,body=pcall(a6.JSONEncode,a6,payload or {})
	if not encoded then return nil,"request encode failed: "..tostring(body) end
	local ok,response=pcall(_httpRequest,{Url=X.telemetryApi..path,
		Method=method or "POST",Headers=headers,Body=body})
	if not ok then return nil,tostring(response) end
	return response
end
function X.saveTelemetryIdentity()
	if type(_writefile)~="function" or type(X.telemetryIdentity)~="table" then return false end
	return pcall(function()
		if X.configEnsureFolders then X.configEnsureFolders() end
		_writefile(X.telemetryIdentityPath,a6:JSONEncode(X.telemetryIdentity))
	end)
end
function X.loadTelemetryIdentity()
	if X.telemetryIdentity then return X.telemetryIdentity end
	if type(_readfile)=="function" and type(_isfile)=="function" then
		local ok,exists=pcall(_isfile,X.telemetryIdentityPath)
		if ok and exists then
			local readOk,raw=pcall(_readfile,X.telemetryIdentityPath)
			local decodeOk,data=pcall(a6.JSONDecode,a6,readOk and raw or "")
			if decodeOk and type(data)=="table" and type(data.user_id)=="string"
				and type(data.client_token)=="string" then
				X.telemetryIdentity=data
				return data
			end
		end
	end
	local hwid=X.getTelemetryHWID()
	if not hwid then return nil,"HWID unavailable" end
	local response,err=X.telemetryRequest("/register","POST",{hwid=hwid},false)
	if not response or _responseCode(response)~=201 then return nil,err or "registration failed" end
	local ok,data=pcall(a6.JSONDecode,a6,_responseBody(response))
	if not ok or type(data)~="table" or type(data.user_id)~="string"
		or type(data.client_token)~="string" or type(data.device_key)~="string" then
		return nil,"invalid registration response"
	end
	X.telemetryIdentity={user_id=data.user_id,client_token=data.client_token,
		device_key=data.device_key}
	X.saveTelemetryIdentity()
	return X.telemetryIdentity
end
X.mlSampleInterval=X.perf.mlSample
X.mlMaxSamples=X.perf.mlMax
-- Behavioural telemetry is intentionally disabled. Session/profile telemetry
-- remains active, but input timing, movement and camera samples are never read.
X.behavioralTelemetryEnabled=false
X.mlRecording=false
X.mlReadyAt=tick()+45
X.mlActiveSeconds=0
function _ml_round(value,places)
	local scale=10^(places or 2)
	return math.floor((tonumber(value) or 0)*scale+0.5)/scale
end
function _ml_empty()
	local now=tick()
	return {startedAt=now,lastSampleAt=now,samples={},lastPos=nil,lastVel=nil,
		lastPitch=nil,lastYaw=nil,lastAngularVel=0,activeKeys={},
		activeMouse={},mouseDown={},lastKeyReleaseMs=nil,lastInterKeyDelayMs=-1,
		lastKeyHoldMs=-1,fovEventMs=nil,targetInFov=false,lastReactionMs=-1,
		sampleHead=1}
end
function X.resetMLStats()
	X.mlStats=_ml_empty()
	return X.mlStats
end
function X.activateML(reason)
	if not X.behavioralTelemetryEnabled then return false end
	if X.mlRecording then return false end
	X.mlRecording=true
	X.mlActivationReason=tostring(reason or "active_play")
	X.mlActivatedAt=tick()
	X.resetMLStats()
	X.log("INFO","ML recording started: "..X.mlActivationReason)
	return true
end
function X.observeMLActivity(dt)
	if X.mlRecording then return end
	if (X.stat and X.stat.kills or 0)>0 then
		X.activateML("first_kill")
		return
	end
	if tick()<(X.mlReadyAt or 0) or workspace:GetAttribute("GameState")=="Buy Period" then
		return
	end
	local character=lp.Character
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	local root=character and character:FindFirstChild("HumanoidRootPart")
	if root and _character_alive(character,humanoid,root) then
		local velocity=root.AssemblyLinearVelocity
		local moving=Vector3.new(velocity.X,0,velocity.Z).Magnitude>3
		X.mlActiveSeconds=math.max((X.mlActiveSeconds or 0)+(moving and dt or -dt*0.5),0)
		if X.mlActiveSeconds>=8 then X.activateML("active_play") end
	end
end
function X.mlNowMs()
	local ok,value=pcall(function()
		return DateTime.now().UnixTimestampMillis
	end)
	if ok and type(value)=="number" then return value end
	return math.floor(os.time()*1000+((tick()%1)*1000))
end
function _ml_angle_delta(nextValue,previousValue)
	return math.atan2(math.sin(nextValue-previousValue),math.cos(nextValue-previousValue))
end
function X.mlInputBitmask()
	local mask=0
	local bits={
		{Enum.KeyCode.W,1},{Enum.KeyCode.A,2},{Enum.KeyCode.S,4},
		{Enum.KeyCode.D,8},{Enum.KeyCode.Space,16},{Enum.KeyCode.LeftShift,32},
		{Enum.KeyCode.RightShift,64},{Enum.KeyCode.LeftControl,128},
		{Enum.KeyCode.RightControl,256},{Enum.KeyCode.R,512},
		{Enum.KeyCode.E,1024},{Enum.KeyCode.Q,2048}
	}
	for _,entry in ipairs(bits) do
		if a3:IsKeyDown(entry[1]) then mask=mask+entry[2] end
	end
	local stats=X.mlStats
	if stats and stats.mouseDown then
		if stats.mouseDown[1] then mask=mask+4096 end
		if stats.mouseDown[2] then mask=mask+8192 end
		if stats.mouseDown[3] then mask=mask+16384 end
	end
	return mask
end
function X.mlKeyHoldDuration(nowMs)
	local stats=X.mlStats or X.resetMLStats()
	local hold=stats.lastKeyHoldMs or -1
	for _,started in pairs(stats.activeKeys) do
		if type(started)=="number" then hold=math.max(hold,nowMs-started) end
	end
	for _,started in pairs(stats.activeMouse) do
		if type(started)=="number" then hold=math.max(hold,nowMs-started) end
	end
	return hold
end
function X.mlVisibleTargetInFov()
	local camera=workspace.CurrentCamera
	if not camera then return false end
	local viewport=camera.ViewportSize
	for _,player in ipairs(X.allPlayers) do
		if player~=lp then
			local character=player.Character
			local humanoid=character and character:FindFirstChildOfClass("Humanoid")
			local root=character and character:FindFirstChild("HumanoidRootPart")
			if root and humanoid and humanoid.Health>0 then
				local point,onScreen=camera:WorldToViewportPoint(root.Position)
				if onScreen and point.Z>0 and point.X>=0 and point.Y>=0
					and point.X<=viewport.X and point.Y<=viewport.Y then
					return true
				end
			end
		end
	end
	return false
end
function X.mlInputBegan(input,processed)
	if processed or not X.mlRecording then return end
	local stats=X.mlStats or X.resetMLStats()
	local nowMs=X.mlNowMs()
	if stats.fovEventMs then
		stats.lastReactionMs=math.max(nowMs-stats.fovEventMs,0)
		stats.fovEventMs=nil
	end
	if input.UserInputType==Enum.UserInputType.MouseButton1 then
		stats.mouseDown[1]=true
		stats.activeMouse[1]=nowMs
	elseif input.UserInputType==Enum.UserInputType.MouseButton2 then
		stats.mouseDown[2]=true
		stats.activeMouse[2]=nowMs
	elseif input.UserInputType==Enum.UserInputType.MouseButton3 then
		stats.mouseDown[3]=true
		stats.activeMouse[3]=nowMs
	elseif input.KeyCode and input.KeyCode~=Enum.KeyCode.Unknown then
		stats.activeKeys[input.KeyCode]=nowMs
		if stats.lastKeyReleaseMs then
			stats.lastInterKeyDelayMs=math.max(nowMs-stats.lastKeyReleaseMs,0)
			stats.lastKeyReleaseMs=nil
		end
	end
end
function X.mlInputEnded(input,processed)
	if not X.mlRecording then return end
	local stats=X.mlStats or X.resetMLStats()
	local nowMs=X.mlNowMs()
	if input.UserInputType==Enum.UserInputType.MouseButton1 then
		if stats.activeMouse[1] then stats.lastKeyHoldMs=nowMs-stats.activeMouse[1] end
		stats.mouseDown[1]=false
		stats.activeMouse[1]=nil
		stats.lastKeyReleaseMs=nowMs
	elseif input.UserInputType==Enum.UserInputType.MouseButton2 then
		if stats.activeMouse[2] then stats.lastKeyHoldMs=nowMs-stats.activeMouse[2] end
		stats.mouseDown[2]=false
		stats.activeMouse[2]=nil
		stats.lastKeyReleaseMs=nowMs
	elseif input.UserInputType==Enum.UserInputType.MouseButton3 then
		if stats.activeMouse[3] then stats.lastKeyHoldMs=nowMs-stats.activeMouse[3] end
		stats.mouseDown[3]=false
		stats.activeMouse[3]=nil
		stats.lastKeyReleaseMs=nowMs
	elseif input.KeyCode and input.KeyCode~=Enum.KeyCode.Unknown then
		local started=stats.activeKeys[input.KeyCode]
		if started then stats.lastKeyHoldMs=nowMs-started end
		stats.activeKeys[input.KeyCode]=nil
		stats.lastKeyReleaseMs=nowMs
	end
end
function X.mlSample()
	if not X.behavioralTelemetryEnabled then return end
	local stats=X.mlStats or X.resetMLStats()
	local now=tick()
	local dt=math.max(now-(stats.lastSampleAt or now),1/240)
	stats.lastSampleAt=now
	local nowMs=X.mlNowMs()
	local character=lp.Character
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	local root=character and character:FindFirstChild("HumanoidRootPart")
	local posDelta=Vector3.zero
	local velocityMagnitude=0
	local accelerationMagnitude=0
	if root then
		local pos=root.Position
		local vel=root.AssemblyLinearVelocity
		velocityMagnitude=vel.Magnitude
		if stats.lastPos then posDelta=pos-stats.lastPos end
		if stats.lastVel then
			accelerationMagnitude=(vel-stats.lastVel).Magnitude/dt
		end
		stats.lastPos=pos
		stats.lastVel=vel
	end
	local pitchDelta,yawDelta,angularVel,angularAccel=0,0,0,0
	local camera=workspace.CurrentCamera
	if camera then
		local pitch,yaw=camera.CFrame:ToOrientation()
		if stats.lastPitch and stats.lastYaw then
			pitchDelta=_ml_angle_delta(pitch,stats.lastPitch)
			yawDelta=_ml_angle_delta(yaw,stats.lastYaw)
			angularVel=math.sqrt(pitchDelta*pitchDelta+yawDelta*yawDelta)/dt
			angularAccel=(angularVel-(stats.lastAngularVel or 0))/dt
		end
		stats.lastPitch=pitch
		stats.lastYaw=yaw
		stats.lastAngularVel=angularVel
	end
	local mouseDx,mouseDy=0,0
	local ok,delta=pcall(function() return a3:GetMouseDelta() end)
	if ok and delta then
		mouseDx=math.floor(delta.X+0.5)
		mouseDy=math.floor(delta.Y+0.5)
	end
	local targetVisible=false
	pcall(function() targetVisible=X.mlVisibleTargetInFov() end)
	if targetVisible and not stats.targetInFov then
		stats.fovEventMs=nowMs
	elseif stats.fovEventMs and nowMs-stats.fovEventMs>3000 then
		stats.fovEventMs=nil
	end
	stats.targetInFov=targetVisible
	local sample={timestamp_ms=nowMs,delta_time=_ml_round(dt,4),
		raw_mouse_dx=mouseDx,raw_mouse_dy=mouseDy,
		inter_key_delay_ms=_ml_round(stats.lastInterKeyDelayMs or -1,2),
		key_hold_duration_ms=_ml_round(X.mlKeyHoldDuration(nowMs),2),
		input_bitmask=X.mlInputBitmask(),
		cam_pitch_delta=_ml_round(pitchDelta,6),
		cam_yaw_delta=_ml_round(yawDelta,6),
		cam_angular_vel=_ml_round(angularVel,6),
		cam_angular_accel=_ml_round(angularAccel,6),
		pos_delta_x=_ml_round(posDelta.X,4),
		pos_delta_y=_ml_round(posDelta.Y,4),
		pos_delta_z=_ml_round(posDelta.Z,4),
		velocity_magnitude=_ml_round(velocityMagnitude,4),
		acceleration_magnitude=_ml_round(accelerationMagnitude,4),
		is_grounded=(humanoid and humanoid.FloorMaterial~=Enum.Material.Air) and 1 or 0,
		reaction_latency_ms=_ml_round(stats.lastReactionMs or -1,2)}
	local samples=stats.samples
	if #samples<X.mlMaxSamples then
		samples[#samples+1]=sample
	else
		local head=math.clamp(tonumber(stats.sampleHead) or 1,1,#samples)
		samples[head]=sample
		stats.sampleHead=(head%#samples)+1
	end
end
function X.mlSamplesSnapshot()
	local stats=X.mlStats or X.resetMLStats()
	local out={}
	local samples=stats.samples
	local count=#samples
	local full=count>=X.mlMaxSamples
	local head=full and math.clamp(tonumber(stats.sampleHead) or 1,1,count) or 1
	for offset=0,count-1 do
		local index=((head-1+offset)%math.max(count,1))+1
		local sample=samples[index]
		local item={}
		for key,value in pairs(sample) do item[key]=value end
		out[#out+1]=item
	end
	return out
end
function X.startMLTelemetry()
	if not X.behavioralTelemetryEnabled then return false end
	if X.mlTelemetryStarted then return end
	X.mlTelemetryStarted=true
	X.resetMLStats()
	_connect(a3.InputBegan,function(input,processed)
		pcall(X.mlInputBegan,input,processed)
	end)
	_connect(a3.InputEnded,function(input,processed)
		pcall(X.mlInputEnded,input,processed)
	end)
	local accumulator=0
	local activityAccumulator=0
	_connect(a2.Heartbeat,function(dt)
		if not _on then return end
		if not X.mlRecording then
			activityAccumulator=activityAccumulator+math.min(tonumber(dt) or 0,0.5)
			if activityAccumulator>=0.5 then
				local elapsed=activityAccumulator
				activityAccumulator=0
				pcall(X.observeMLActivity,elapsed)
			end
			return
		end
		accumulator=accumulator+math.min(tonumber(dt) or 0,0.5)
		if accumulator<X.mlSampleInterval then return end
		accumulator=0
		pcall(X.mlSample)
	end)
end
function X.executorInfo()
	local executorName,executorVersion="unknown","unknown"
	local identify=(_fsenv and (_fsenv.identifyexecutor or _fsenv.getexecutorname))
		or identifyexecutor or getexecutorname
	if type(identify)=="function" then
		local ok,name,build=pcall(identify)
		if ok then executorName=tostring(name or "unknown");executorVersion=tostring(build or "unknown") end
	end
	return executorName,executorVersion
end
function X.telemetrySnapshot()
	local snapshot=(X.snapshot and X.snapshot()) or {}
	-- This option contains a live player name for the menu selector. Numeric
	-- priority maps remain useful, but the human-readable selector stays local.
	snapshot.hvhpriorityplayer=nil
	return snapshot
end
function X.staticProfile()
	local executorName,executorVersion=X.executorInfo()
	local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
	local configuration={}
	local snapshot=X.telemetrySnapshot()
	for configKey,value in pairs(snapshot) do
		if type(configKey)=="string" and (type(value)=="string" or
			type(value)=="number" or type(value)=="boolean") then
			configuration[configKey]=value
		end
	end
	local profile={schema=1,executor={name=executorName,version=executorVersion},
		roblox_version=(type(version)=="function" and version()) or "unknown",
		client={platform=tostring(a3:GetPlatform()),
			locale=game:GetService("LocalizationService").RobloxLocaleId,
			viewport=viewport and string.format("%dx%d",viewport.X,viewport.Y) or "unknown"},
		configuration=configuration}
	local configKeys={}
	for configKey in pairs(configuration) do configKeys[#configKeys+1]=tostring(configKey) end
	table.sort(configKeys)
	local ordered={1,executorName,executorVersion,profile.roblox_version,
		profile.client.platform,profile.client.locale,profile.client.viewport}
	for _,configKey in ipairs(configKeys) do
		local value=configuration[configKey]
		ordered[#ordered+1]=configKey
		ordered[#ordered+1]=type(value)..":"..tostring(value)
	end
	local key=a6:JSONEncode(ordered)
	return profile,key
end
function X.ensureDossier()
	local identity=X.loadTelemetryIdentity()
	if not identity then return false,401 end
	local profile,key=X.staticProfile()
	if identity.profile_key==key then return true end
	local response=X.telemetryRequest("/profile","POST",{profile=profile},true)
	local code=_responseCode(response)
	if code==200 then
		identity.profile_key=key
		X.saveTelemetryIdentity()
		return true
	end
	return false,code
end
function X.ensureTelemetrySession(profileReady)
	if type(X.telemetrySessionId)=="string" and X.telemetrySessionId~="" then
		return X.telemetrySessionId
	end
	if not profileReady then
		local profiled,profileCode=X.ensureDossier()
		if not profiled then return nil,profileCode end
	end
	local response=X.telemetryRequest("/game-session","POST",{
		build_id=tostring(__javorBuildId or ""),
		build_signature=tostring(__javorBuildSignature or ""),
		script_version=__javorRuntimeKey,
		job_id=tostring(game.JobId or ""),
		place={id=game.PlaceId,universe_id=game.GameId,version=game.PlaceVersion,
			name=game.Name}},true)
	local code=_responseCode(response)
	if code~=201 then return nil,code end
	local ok,data=pcall(a6.JSONDecode,a6,_responseBody(response))
	if not ok or type(data)~="table" or type(data.session_id)~="string" then
		return nil,500
	end
	X.telemetrySessionId=data.session_id
	return X.telemetrySessionId
end
function X.interfaceTelemetry()
	local function state(instance)
		if typeof(instance)~="Instance" then return {exists=false} end
		local result={exists=true,class=instance.ClassName,name=instance.Name,
			parent=instance.Parent and instance.Parent.ClassName or "nil"}
		pcall(function()
			if instance:IsA("LayerCollector") then result.enabled=instance.Enabled end
			if instance:IsA("GuiObject") then
				result.visible=instance.Visible
				result.position={x=math.floor(instance.AbsolutePosition.X+0.5),
					y=math.floor(instance.AbsolutePosition.Y+0.5)}
				result.size={x=math.floor(instance.AbsoluteSize.X+0.5),
					y=math.floor(instance.AbsoluteSize.Y+0.5)}
			end
		end)
		return result
	end
	local playerGui=lp and lp:FindFirstChildOfClass("PlayerGui")
	local dock=playerGui and playerGui:FindFirstChild("JavorControlDock")
	local cascadeBody=X.cascadeWindow and X.cascadeWindow.Structures
		and X.cascadeWindow.Structures.Body
	return {mobile=_mobile==true,style=tostring(X.menuStyle or f.uimenustyle or "unknown"),
		held=__javorUiHeld()==true,menu_visible=_mv==true,
		viewport={x=cm and math.floor(cm.ViewportSize.X+0.5) or 0,
			y=cm and math.floor(cm.ViewportSize.Y+0.5) or 0},
		overlay=state(g),window=state(sl),cascade_body=state(cascadeBody),dock=state(dock),
		mobile_toggle=state(X.mobileToggle),mobile_aim=state(X.mobileAimButton),
		bridge={reveal=type(__javorEnv and rawget(__javorEnv,"__JAVOR_MAIN_REVEAL"))=="function",
			toggle=type(__javorEnv and rawget(__javorEnv,"__JAVOR_MAIN_TOGGLE"))=="function"}}
end
function X.redactPlayerNames(value)
	local result=tostring(value or "")
	local names={}
	for _,player in ipairs(a1:GetPlayers()) do
		if type(player.Name)=="string" and player.Name~="" then names[player.Name]=true end
		if type(player.DisplayName)=="string" and player.DisplayName~="" then
			names[player.DisplayName]=true
		end
	end
	for name in pairs(names) do
		local pattern=string.gsub(name,"([^%w])","%%%1")
		result=string.gsub(result,pattern,"[player]")
	end
	return result
end
function X.automaticTelemetry(event)
	local humanoid=lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
	local memory=nil
	pcall(function() memory=game:GetService("Stats"):GetTotalMemoryUsageMb() end)
	local payload={session_id=X.telemetrySessionId,event=event or "heartbeat",
		client_time=os.time(),uptime=math.floor(tick()-X.startedAt),
		player={user_id=lp.UserId},
		performance={fps=math.floor((X.fps or 0)+0.5),
			ping_ms=tonumber(X.statPing),memory_mb=memory},
		character={rig=humanoid and tostring(humanoid.RigType) or "unknown",
			alive=humanoid~=nil and humanoid.Health>0}}
	if event=="boot" or event=="ui_boot" then
		local ok,interface=pcall(X.interfaceTelemetry)
		if ok then payload.interface=interface end
	end
	return payload
end
function X.failBuildIntegrity()
	X.buildIntegrityFailed=true
	_on=false
	pcall(function() if X.log then X.log("ERROR","build integrity failed") end end)
	pcall(function() if g then g.Enabled=false end end)
	if X.unloadNow then pcall(X.unloadNow) end
end
function X.sendTelemetry(event,retried)
	local identity=X.loadTelemetryIdentity()
	if not identity then return false end
	local profiled,profileCode=X.ensureDossier()
	if not profiled then
		if profileCode==401 and not retried then
			X.telemetryIdentity=nil
			X.telemetrySessionId=nil
			if type(_delfile)=="function" then pcall(_delfile,X.telemetryIdentityPath) end
			return X.sendTelemetry(event,true)
		end
		return false
	end
	local session,sessionCode=X.ensureTelemetrySession(true)
	if not session then
		if sessionCode==401 and not retried then
			X.telemetryIdentity=nil
			X.telemetrySessionId=nil
			if type(_delfile)=="function" then pcall(_delfile,X.telemetryIdentityPath) end
			return X.sendTelemetry(event,true)
		end
		if sessionCode==403 then pcall(X.failBuildIntegrity) end
		return false
	end
	local response=X.telemetryRequest("/telemetry","POST",X.automaticTelemetry(event),true)
	local code=_responseCode(response)
	if code==202 then
		pcall(X.resetMLStats)
		return true
	end
	if code==401 and not retried then
		X.telemetryIdentity=nil
		X.telemetrySessionId=nil
		if type(_delfile)=="function" then pcall(_delfile,X.telemetryIdentityPath) end
		return X.sendTelemetry(event,true)
	end
	if code==403 then
		pcall(X.failBuildIntegrity)
		return false
	end
	return false
end
function X.resetTelemetryIdentity()
	X.telemetryIdentity=nil
	X.telemetrySessionId=nil
	if type(_delfile)=="function" then pcall(_delfile,X.telemetryIdentityPath) end
end
function X.sendBugReport(retried)
	local identity=X.loadTelemetryIdentity()
	if not identity then return false end
	local session,sessionCode=X.ensureTelemetrySession()
	if not session then
		if sessionCode==401 and not retried then
			X.resetTelemetryIdentity()
			return X.sendBugReport(true)
		end
		return false
	end
	local messages={}
	for _,entry in ipairs(X.logLines or {}) do
		messages[#messages+1]=X.redactPlayerNames(entry.text)
	end
	local response=X.telemetryRequest("/reports","POST",{
		comment="Report button pressed; description is provided through Google Forms.",
		messages=messages,telemetry=X.automaticTelemetry("bug_report")},true)
	local code=_responseCode(response)
	if code==401 and not retried then
		X.resetTelemetryIdentity()
		return X.sendBugReport(true)
	end
	return code==201
end
function X.queueBugReportTelemetry()
	local now=os.clock()
	if now<(X.nextBugReportTelemetryAt or 0) then return false end
	X.nextBugReportTelemetryAt=now+30
	_spawn(function()
		local ok=X.sendBugReport()
		if not ok then X.nextBugReportTelemetryAt=math.min(X.nextBugReportTelemetryAt,os.clock()+5) end
	end)
	return true
end
function X.startAutomaticTelemetry()
	if type(_httpRequest)~="function" then
		X.log("WARN","automatic diagnostics unavailable on this executor")
		return false
	end
	local function cycle()
		if not _on then return end
		pcall(X.sendTelemetry,"heartbeat")
		_delay(X.telemetryInterval,cycle)
	end
	_delay(X.perf.telemetryBoot,function()
		pcall(X.sendTelemetry,"boot")
		_delay(X.telemetryInterval,cycle)
	end)
	return true
end
function X.copyReportLink()
	if type(_setclipboard)~="function" then
		X.log("WARN","clipboard API unavailable; report link shown for manual copy")
		return false
	end
	local ok,err=pcall(_setclipboard,X.reportFormUrl)
	if ok then
		X.log("SUCCESS","Google Forms report link copied")
		return true
	end
	X.log("WARN","report link clipboard failed: "..tostring(err))
	return false
end
function X.buildWorkData()
	local enabled={}
	local optionCount=0
	X.eachOption(function(def)
		if def.kind~="action" then
			optionCount=optionCount+1
			if f[def.key]==true then enabled[#enabled+1]=def.key end
		end
	end)
	table.sort(enabled)
	local function callValue(callback,fallback)
		local ok,value=pcall(callback)
		if ok then return value end
		return fallback
	end
	local camera={available=false}
	pcall(function()
		local active=workspace.CurrentCamera
		if active then
			local ox,oy,oz=active.CFrame:ToOrientation()
			camera={available=true,fov=active.FieldOfView,
				type=tostring(active.CameraType),
				subjectClass=active.CameraSubject and active.CameraSubject.ClassName or nil,
				viewport={x=active.ViewportSize.X,y=active.ViewportSize.Y},
				position={x=active.CFrame.Position.X,y=active.CFrame.Position.Y,
					z=active.CFrame.Position.Z},
				orientation={x=ox,y=oy,z=oz}}
		end
	end)
	local character={available=false}
	pcall(function()
		local model=lp.Character
		local humanoid=model and model:FindFirstChildOfClass("Humanoid")
		local root=model and model:FindFirstChild("HumanoidRootPart")
		local equipped=model and model:FindFirstChildOfClass("Tool")
		character={available=model~=nil,
			alive=humanoid~=nil and humanoid.Health>0,
			health=humanoid and math.floor(humanoid.Health*10+0.5)/10 or nil,
			maxHealth=humanoid and humanoid.MaxHealth or nil,
			rig=humanoid and tostring(humanoid.RigType) or nil,
			humanoidState=humanoid and tostring(humanoid:GetState()) or nil,
			walkSpeed=humanoid and humanoid.WalkSpeed or nil,
			jumpPower=humanoid and humanoid.JumpPower or nil,
			hipHeight=humanoid and humanoid.HipHeight or nil,
			equippedTool=equipped and equipped.Name or nil,
			position=root and {x=root.Position.X,y=root.Position.Y,z=root.Position.Z} or nil,
			velocity=root and {x=root.AssemblyLinearVelocity.X,
				y=root.AssemblyLinearVelocity.Y,z=root.AssemblyLinearVelocity.Z} or nil,
			customModel=tostring(f.cmodelpick or "Off"),thirdPerson=f.tp==true}
	end)
	local backpackTools={}
	pcall(function()
		for _,item in ipairs(lp.Backpack:GetChildren()) do
			if item:IsA("Tool") then backpackTools[#backpackTools+1]=item.Name end
		end
	end)
	table.sort(backpackTools)
	local statsService=game:GetService("Stats")
	local memoryMb=callValue(function()
		return math.floor(statsService:GetTotalMemoryUsageMb()*10+0.5)/10
	end,nil)
	local memoryByTag={}
	for _,tag in ipairs({"Internal","Gui","Script","LuaHeap","PhysicsCollision",
		"PhysicsParts","GraphicsMeshParts","GraphicsTexture","Sounds"}) do
		local enumTag=Enum.DeveloperMemoryTag[tag]
		if enumTag then
			memoryByTag[tag]=callValue(function()
				return math.floor(statsService:GetMemoryUsageMbForTag(enumTag)*10+0.5)/10
			end,nil)
		end
	end
	local platform="unknown"
	pcall(function() platform=tostring(a3:GetPlatform()) end)
	local localeService=game:GetService("LocalizationService")
	local executorName,executorVersion="unknown","unknown"
	local identify=(_fsenv and (_fsenv.identifyexecutor or _fsenv.getexecutorname))
		or identifyexecutor or getexecutorname
	if type(identify)=="function" then
		local ok,name,build=pcall(identify)
		if ok then executorName=tostring(name or "unknown");executorVersion=tostring(build or "unknown") end
	end
	if executorVersion=="unknown" then
		local versionGetter=(_fsenv and _fsenv.getexecutorversion) or getexecutorversion
		if type(versionGetter)=="function" then
			executorVersion=tostring(callValue(versionGetter,"unknown"))
		end
	end
	local placeInfo={name=game.Name,placeId=game.PlaceId,gameId=game.GameId,
		placeVersion=game.PlaceVersion,jobId=game.JobId,loaded=game:IsLoaded()}
	pcall(function()
		local info=game:GetService("MarketplaceService"):GetProductInfo(
			game.PlaceId,Enum.InfoType.Asset)
		placeInfo.name=info.Name or placeInfo.name
		placeInfo.description=info.Description
		placeInfo.creator=info.Creator and {name=info.Creator.Name,
			id=info.Creator.Id,type=tostring(info.Creator.CreatorType)} or nil
		placeInfo.created=info.Created
		placeInfo.updated=info.Updated
	end)
	local quality={}
	pcall(function()
		local settingsService=UserSettings():GetService("UserGameSettings")
		quality.saved=tostring(settingsService.SavedQualityLevel)
		quality.current=tostring(settings().Rendering.QualityLevel)
	end)
	local workspaceInfo={gravity=workspace.Gravity,
		streamingEnabled=workspace.StreamingEnabled,
		distributedGameTime=workspace.DistributedGameTime,
		serverTime=callValue(function() return workspace:GetServerTimeNow() end,nil),
		timeOfDay=game:GetService("Lighting").TimeOfDay,
		descendants=callValue(function() return #workspace:GetDescendants() end,nil)}
	local combat={}
	for key,value in pairs(X.stat or {}) do
		if type(value)=="number" or type(value)=="boolean" then combat[key]=value end
	end
	local events={}
	for index,event in ipairs(X.telemetryEvents or {}) do
		events[index]={kind=event.kind,message=X.redactPlayerNames(event.message),
			elapsed=event.elapsed}
	end
	local payload={
		schema="javor-work-data-v2",
		generatedAt={unix=os.time(),localTime=os.date("%Y-%m-%d %H:%M:%S"),
			utcTime=os.date("!%Y-%m-%d %H:%M:%S UTC")},
		privacy="Authentication tokens, licence keys, cookies, hardware identifiers and player names are excluded.",
		script={runtimeKey=__javorRuntimeKey,sessionActive=_on,
			luaHeapKb=callValue(function() return collectgarbage("count") end,nil),
			selectedConfig=X.configSelected,
			availableConfigs=callValue(function()
				return X.configNames and X.configNames() or {}
			end,{})},
		executor={name=executorName,build=executorVersion,
			robloxClientVersion=callValue(function() return version() end,"unknown"),
			threadIdentity=callValue(function()
				local getter=(_fsenv and (_fsenv.getthreadidentity or _fsenv.getidentity))
					or getthreadidentity or getidentity
				return type(getter)=="function" and getter() or nil
			end,nil)},
		session={seconds=math.floor(tick()-X.startedAt),platform=platform,
			fps=math.floor((X.fps or 0)+0.5),pingMs=tonumber(X.statPing),
			memoryMb=memoryMb,memoryByTagMb=memoryByTag,players=#X.allPlayers,
			networkReceiveKbps=callValue(function()
				return statsService.Network.ServerStatsItem["Data Receive Kbps"]:GetValue()
			end,nil),networkSendKbps=callValue(function()
				return statsService.Network.ServerStatsItem["Data Send Kbps"]:GetValue()
			end,nil)},
		client={locale=localeService.RobloxLocaleId,
			systemLocale=localeService.SystemLocaleId,
			keyboardEnabled=a3.KeyboardEnabled,touchEnabled=a3.TouchEnabled,
			mouseEnabled=a3.MouseEnabled,gamepadEnabled=a3.GamepadEnabled,
			quality=quality},
		game=placeInfo,workspace=workspaceInfo,
		player={userId=lp.UserId,
			accountAgeDays=lp.AccountAge,membership=tostring(lp.MembershipType),
			team=lp.Team and lp.Team.Name or nil,neutral=lp.Neutral,
			backpackTools=backpackTools},
		interface={activeSection=X.active,visible=_mv,folded=X.windowFolded==true,
			theme=f.uitheme,scale=f.uiscale},
		camera=camera,character=character,combat=combat,
		features={enabled=enabled,enabledCount=#enabled,optionCount=optionCount},
		capabilities={clipboard=type(_setclipboard)=="function",
			filesystem=X.configFsAvailable==true,
			hookmetamethod=type(hookmetamethod)=="function",
			getrawmetatable=type(getrawmetatable)=="function",
			getgc=type(getgc)=="function",getconnections=type(getconnections)=="function",
			gethui=type(gethui)=="function",request=type(request)=="function",
			loadstring=type(loadstring)=="function",debugLibrary=type(debug)=="table"},
		configuration=X.telemetrySnapshot(),messages=(function()
			local clean={}
			for index,entry in ipairs(X.logLines or {}) do
				clean[index]={kind=entry.kind,at=entry.at,
					text=X.redactPlayerNames(entry.text)}
			end
			return clean
		end)(),events=events,
	}
	local ok,raw=pcall(a6.JSONEncode,a6,payload)
	if not ok then return nil,tostring(raw) end
	return "--paste this to the form without editing=="..raw..
		"==paste this to the form without editing--"
end
function X.copyWorkData()
	local raw,err=X.buildWorkData()
	if not raw then
		X.log("ERROR","work data encode failed: "..tostring(err))
		return false
	end
	if type(_setclipboard)~="function" then
		X.log("WARN","clipboard API unavailable; work data could not be copied")
		return false
	end
	local ok,clipErr=pcall(_setclipboard,raw)
	if ok then
		X.log("SUCCESS","work data copied for the bug report")
		return true
	end
	X.log("WARN","work data clipboard failed: "..tostring(clipErr))
	return false
end
X.spectateTraceEvents={}
X.spectateTraceSnapshots={}
X.spectateTraceEnabled=false
X.spectateTraceUntil=0
function X.spectateTracePush(kind,item,extra)
	local full=nil
	if typeof(item)=="Instance" then pcall(function() full=item:GetFullName() end) end
	local events=X.spectateTraceEvents
	events[#events+1]={at=os.clock(),kind=kind,name=typeof(item)=="Instance" and
		item.Name or tostring(item),class=typeof(item)=="Instance" and item.ClassName or nil,
		fullName=full,extra=extra}
	if #events>120 then table.remove(events,1) end
end
function X.captureSpectateStructure(label)
	local function vec(value)
		return typeof(value)=="Vector3" and {x=value.X,y=value.Y,z=value.Z} or nil
	end
	local function modelState(model,detail)
		if typeof(model)~="Instance" or not model:IsA("Model") then return nil end
		local root=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
		local parts,visible,ltmHidden,states=0,0,0,{}
		for _,child in ipairs(model:GetDescendants()) do
			if child:IsA("BasePart") then
				parts=parts+1
				if child.LocalTransparencyModifier>=0.98 then ltmHidden=ltmHidden+1 end
				if child.Transparency<0.98 and child.LocalTransparencyModifier<0.98 then
					visible=visible+1
				end
				if detail and #states<48 then
					states[#states+1]={name=child.Name,class=child.ClassName,
						transparency=child.Transparency,ltm=child.LocalTransparencyModifier,
						position=vec(child.Position),anchored=child.Anchored}
				end
			end
		end
		local full=nil
		pcall(function() full=model:GetFullName() end)
		return {name=model.Name,fullName=full,parent=model.Parent and model.Parent.Name or nil,
			parts=parts,visibleParts=visible,hiddenByLtm=ltmHidden,
			rootPosition=root and vec(root.Position) or nil,partStates=detail and states or nil}
	end
	local players={}
	local names={}
	for _,player in ipairs(a1:GetPlayers()) do
		names[string.lower(player.Name)]=true
		local character=player.Character
		local children={}
		if character then
			for _,child in ipairs(character:GetChildren()) do
				if #children>=80 then break end
				children[#children+1]={name=child.Name,class=child.ClassName}
			end
		end
		players[#players+1]={name=player.Name,team=player:GetAttribute("Team"),
			dead=player:GetAttribute("Dead"),isSpectating=player:GetAttribute("IsSpectating"),
			character=modelState(character,true),children=children,
			customOverlay=X.customModelOverlays[player]~=nil,
			customHidden=X.customModelHidden[player]~=nil}
	end
	local related={}
	for _,item in ipairs(workspace:GetDescendants()) do
		if item:IsA("Model") and #related<160 then
			local lower=string.lower(item.Name)
			local matched=string.find(lower,"preparedragdoll",1,true)~=nil
			if not matched then
				for name in pairs(names) do
					if string.find(lower,name,1,true) then matched=true;break end
				end
			end
			if matched then related[#related+1]=modelState(item,false) end
		end
	end
	local camera=workspace.CurrentCamera
	local observer,observerCharacter=X.observerPlayer()
	return {label=label,at=os.clock(),localTeam=lp:GetAttribute("Team"),
		localSpectating=lp:GetAttribute("IsSpectating"),localDead=lp:GetAttribute("Dead"),
		observer=observer and observer.Name or nil,
		observerCharacter=observerCharacter and observerCharacter.Name or nil,
		camera={type=camera and tostring(camera.CameraType) or nil,
			position=camera and vec(camera.CFrame.Position) or nil,
			subject=camera and camera.CameraSubject and camera.CameraSubject:GetFullName() or nil},
		customModels={enabled=f.cmodel==true,target=f.cmodeltarget,pick=f.cmodelpick},
		players=players,relatedModels=related}
end
function X.captureSpectateTrace(label)
	local ok,snapshot=pcall(X.captureSpectateStructure,label)
	if not ok then
		X.spectateTracePush("snapshot-error",label,tostring(snapshot))
		return
	end
	local snapshots=X.spectateTraceSnapshots
	snapshots[#snapshots+1]=snapshot
	if #snapshots>10 then table.remove(snapshots,1) end
end
function X.stepSpectateTrace()
	local active=X.spectatorStreamingActive()
	local now=os.clock()
	if active~=X.spectateTraceActive then
		X.spectateTraceActive=active
		X.spectateTraceEnabled=true
		X.spectateTraceUntil=active and math.huge or now+2.25
		X.spectateTracePush("spectator-state",lp,active and "entered" or "left")
		for _,delaySeconds in ipairs({0,0.1,0.5,1,2}) do
			_delay(delaySeconds,function()
				if _on and X.spectateTraceEnabled then
					X.captureSpectateTrace((active and "entered+" or "left+")..
					tostring(delaySeconds)) end
			end)
		end
	end
	if not active and X.spectateTraceEnabled and now>=(X.spectateTraceUntil or 0) then
		X.spectateTraceEnabled=false
	end
end
local function spectateRelevantModel(item)
	if not item:IsA("Model") then return false end
	local lower=string.lower(item.Name)
	if string.find(lower,"preparedragdoll",1,true) then return true end
	for _,player in ipairs(a1:GetPlayers()) do
		if string.find(lower,string.lower(player.Name),1,true) then return true end
	end
	return item.Parent and (item.Parent.Name=="Characters" or item.Parent.Name=="Debris")
end
_connect(workspace.DescendantAdded,function(item)
	if X.spectateTraceEnabled and spectateRelevantModel(item) then
		X.spectateTracePush("model-added",item)
	end
end)
_connect(workspace.DescendantRemoving,function(item)
	if X.spectateTraceEnabled and spectateRelevantModel(item) then
		X.spectateTracePush("model-removing",item)
	end
end)
local function tracePlayer(player)
	_connect(player.CharacterAdded,function(character)
		if X.spectateTraceEnabled then
			X.spectateTracePush("character-added",character,player.Name)
		end
	end)
	_connect(player.CharacterRemoving,function(character)
		if X.spectateTraceEnabled then
			X.spectateTracePush("character-removing",character,player.Name)
		end
	end)
end
for _,player in ipairs(a1:GetPlayers()) do tracePlayer(player) end
_connect(a1.PlayerAdded,tracePlayer)
function X.buildSpectateDiagnostics()
	local function property(item,key)
		local ok,value=pcall(function() return item[key] end)
		return ok and value or nil
	end
	local function vector(value)
		if typeof(value)~="Vector3" then return nil end
		return {x=value.X,y=value.Y,z=value.Z}
	end
	local function instanceInfo(item)
		if typeof(item)~="Instance" then return nil end
		local full=nil
		pcall(function() full=item:GetFullName() end)
		return {class=item.ClassName,name=item.Name,fullName=full,
			parent=item.Parent and item.Parent.Name or nil}
	end
	local camera=workspace.CurrentCamera
	local cameraPosition=camera and camera.CFrame.Position or nil
	local function modelInfo(model)
		if typeof(model)~="Instance" or not model:IsA("Model") then
			return {available=false,type=typeof(model)}
		end
		local root=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
		local parts,visible,hiddenLtm,anchored=0,0,0,0
		for _,item in ipairs(model:GetDescendants()) do
			if item:IsA("BasePart") then
				parts=parts+1
				if item.LocalTransparencyModifier>=0.98 then hiddenLtm=hiddenLtm+1 end
				if item.Transparency<0.98 and item.LocalTransparencyModifier<0.98 then
					visible=visible+1
				end
				if item.Anchored then anchored=anchored+1 end
			end
		end
		local full=nil
		pcall(function() full=model:GetFullName() end)
		return {available=true,name=model.Name,fullName=full,
			parent=model.Parent and model.Parent.Name or nil,
			inWorkspace=model:IsDescendantOf(workspace),parts=parts,visibleParts=visible,
			hiddenByLtm=hiddenLtm,anchoredParts=anchored,
			root=instanceInfo(root),position=root and vector(root.Position) or nil,
			velocity=root and vector(root.AssemblyLinearVelocity) or nil,
			cameraDistance=(root and cameraPosition) and
				(root.Position-cameraPosition).Magnitude or nil}
	end
	local observer,observerCharacter=X.observerPlayer()
	local current=X.spectateNow()
	local controller=X.spectateModule or X.spectateController()
	local currentFields={}
	if type(current)=="table" then
		local count=0
		for key,value in next,current do
			count=count+1
			if count>120 then break end
			local kind=typeof(value)
			local summary={key=tostring(key),type=kind}
			if kind=="Instance" then
				summary.instance=instanceInfo(value)
			elseif kind=="string" or kind=="number" or kind=="boolean" then
				summary.value=value
			elseif type(value)=="table" then
				local keys={}
				for nestedKey,nestedValue in next,value do
					keys[#keys+1]=tostring(nestedKey)..":"..typeof(nestedValue)
					if #keys>=80 then break end
				end
				table.sort(keys)
				summary.keys=keys
			end
			currentFields[#currentFields+1]=summary
		end
	end
	local function tableKeys(value,limit)
		local keys={}
		if type(value)~="table" then return keys end
		for key,child in next,value do
			keys[#keys+1]=tostring(key)..":"..typeof(child)
			if #keys>=(limit or 120) then break end
		end
		table.sort(keys)
		return keys
	end
	local currentMeta=nil
	pcall(function()
		local meta=getmetatable(current)
		if type(meta)=="table" then
			currentMeta={keys=tableKeys(meta),indexKeys=tableKeys(rawget(meta,"__index"))}
		end
	end)
	local controllerUpvalues={}
	local upvalueGetter=type(debug)=="table" and rawget(debug,"getupvalues") or nil
	if type(upvalueGetter)~="function" and __javorEnv then
		upvalueGetter=rawget(__javorEnv,"getupvalues")
	end
	if type(upvalueGetter)=="function" and type(controller)=="table" then
		for _,methodName in ipairs({"GetCurrentSpectateInstance","Render","Switch",
			"Start","Stop","SetNextPlayer"}) do
			local method=rawget(controller,methodName)
			if type(method)=="function" then
				local ok,values=pcall(upvalueGetter,method)
				if ok and type(values)=="table" then
					local summary={}
					for key,value in next,values do
						local item={key=tostring(key),type=typeof(value)}
						if typeof(value)=="Instance" then item.instance=instanceInfo(value)
						elseif type(value)=="table" then item.keys=tableKeys(value,80)
						elseif type(value)=="string" or type(value)=="number" or
							type(value)=="boolean" then item.value=value end
						summary[#summary+1]=item
						if #summary>=80 then break end
					end
					controllerUpvalues[methodName]=summary
				end
			end
		end
	end
	local gcCandidates={}
	if type(getgc)=="function" then
		local ok,objects=pcall(getgc,true)
		if ok and type(objects)=="table" then
			for _,value in ipairs(objects) do
				if type(value)=="table" and #gcCandidates<160 then
					local player=rawget(value,"Player") or rawget(value,"player")
					local character=rawget(value,"Character") or rawget(value,"character")
					local relevant=typeof(player)=="Instance" or
						type(rawget(value,"PerspectiveState"))=="string" or
						rawget(value,"TransparencyState")~=nil
					if relevant then
						gcCandidates[#gcCandidates+1]={player=instanceInfo(player),
							character=instanceInfo(character),keys=tableKeys(value,100)}
					end
				end
			end
		end
	end
	local relevantModules={}
	local namespace=_ns()
	if namespace then
		for _,item in ipairs(namespace:GetDescendants()) do
			if item:IsA("ModuleScript") and #relevantModules<240 then
				local lower=string.lower(item.Name)
				if string.find(lower,"character",1,true) or
					string.find(lower,"spectat",1,true) or
					string.find(lower,"render",1,true) or
					string.find(lower,"replic",1,true) then
					relevantModules[#relevantModules+1]=instanceInfo(item)
				end
			end
		end
	end
	local focus=nil
	pcall(function() focus=lp.ReplicationFocus end)
	local players={}
	for _,player in ipairs(a1:GetPlayers()) do
		players[#players+1]={name=player.Name,userId=player.UserId,
			teamAttribute=player:GetAttribute("Team"),team=player.Team and player.Team.Name or nil,
			isSpectating=player:GetAttribute("IsSpectating"),dead=player:GetAttribute("Dead"),
			character=modelInfo(player.Character),isObserver=player==observer,
			customOverlay=X.customModelOverlays[player]~=nil,
			customHidden=X.customModelHidden[player]~=nil}
	end
	local controllerKeys,tableCandidates,seen={},{},{}
	local queue={{value=controller,path="controller",depth=0}}
	local visited=0
	while #queue>0 and visited<300 do
		local node=table.remove(queue,1)
		local value=node.value
		if type(value)=="table" and not seen[value] then
			seen[value]=true
			visited=visited+1
			local candidatePlayer=rawget(value,"Player") or rawget(value,"player")
			local candidateCharacter=rawget(value,"Character") or
				rawget(value,"character") or rawget(value,"Model")
			if typeof(candidatePlayer)=="Instance" or typeof(candidateCharacter)=="Instance" then
				tableCandidates[#tableCandidates+1]={path=node.path,
					player=instanceInfo(candidatePlayer),
					character=(typeof(candidateCharacter)=="Instance" and
						candidateCharacter:IsA("Model")) and modelInfo(candidateCharacter)
						or instanceInfo(candidateCharacter)}
			end
			local count=0
			for key,child in next,value do
				count=count+1
				if node.depth==0 and #controllerKeys<160 then
					controllerKeys[#controllerKeys+1]=tostring(key)..":"..typeof(child)
				end
				if node.depth<3 and type(child)=="table" and not seen[child] and #queue<300 then
					queue[#queue+1]={value=child,path=node.path.."."..tostring(key),
						depth=node.depth+1}
				end
				if count>=160 then break end
			end
		end
	end
	table.sort(controllerKeys)
	local nearbyModels={}
	if cameraPosition then
		for _,item in ipairs(workspace:GetDescendants()) do
			if item:IsA("Model") and #nearbyModels<200 then
				local root=item:FindFirstChild("HumanoidRootPart")
				if root and root:IsA("BasePart") and
					(root.Position-cameraPosition).Magnitude<=350 then
					nearbyModels[#nearbyModels+1]=modelInfo(item)
				end
			end
		end
	end
	local espObjects={}
	for player,object in pairs(_ec) do
		local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		espObjects[#espObjects+1]={player=player.Name,
			character=instanceInfo(object.character),currentCharacter=instanceInfo(player.Character),
			rootPosition=root and vector(root.Position) or nil,
			boxVisible=object.box and object.box.Visible or false,
			boxPosition=object.box and {x=object.box.Position.X.Offset,
				y=object.box.Position.Y.Offset} or nil,
			billboardVisible=object.billboard and object.billboard.Visible or false,
			billboardPosition=object.billboard and {x=object.billboard.Position.X.Offset,
				y=object.billboard.Position.Y.Offset} or nil,
			chamsEnabled=object.highlight and object.highlight.Enabled or false}
	end
	local payload={schema="javor-spectate-diagnostic-v1",capturedAt=os.time(),
		workspace={streamingEnabled=property(workspace,"StreamingEnabled"),
			streamingMinRadius=property(workspace,"StreamingMinRadius"),
			streamingTargetRadius=property(workspace,"StreamingTargetRadius"),
			replicationFocus=instanceInfo(focus)},
		camera={info=instanceInfo(camera),type=camera and tostring(camera.CameraType) or nil,
			position=vector(cameraPosition),focus=camera and vector(camera.Focus.Position) or nil,
			lookVector=camera and vector(camera.CFrame.LookVector) or nil,
			viewport=camera and vector(Vector3.new(camera.ViewportSize.X,
				camera.ViewportSize.Y,0)) or nil,
			subject=instanceInfo(camera and camera.CameraSubject)},
		localPlayer={name=lp.Name,teamAttribute=lp:GetAttribute("Team"),
			team=lp.Team and lp.Team.Name or nil,isSpectating=lp:GetAttribute("IsSpectating"),
			dead=lp:GetAttribute("Dead")},
		observer={player=instanceInfo(observer),character=modelInfo(observerCharacter)},
		currentSpectate={type=typeof(current),
			player=instanceInfo(type(current)=="table" and rawget(current,"Player")),
			character=modelInfo(type(current)=="table" and rawget(current,"Character")),
			fields=currentFields,metatable=currentMeta},
		streamCoordinator={active=X.spectatorStreamingActive(),busy=X.spectatorStreamBusy,
			failed=X.spectatorStreamFailed,last=vector(X.spectatorStreamLast)},
		controller={keys=controllerKeys,candidates=tableCandidates,visitedTables=visited},
		transparencyWrites=X.transparencyWrites or {},
		trace={aliveBaseline=X.spectateAliveSnapshot,
			snapshots=X.spectateTraceSnapshots,events=X.spectateTraceEvents},
		espRender={attempts=X.espRenderAttempts or 0,successes=X.espRenderSuccesses or 0,
			failures=X.espRenderFailures or 0,lastAttempt=X.espRenderLastAttempt,
			lastSuccess=X.espRenderLastSuccess,lastError=X.espRenderLastError,
			lastErrorAt=X.espRenderLastErrorAt,enabled=f.e==true,
			overlaySuppressed=X.overlaySuppressed==true,
			projectionCamera=instanceInfo(X.espProjectionCamera),
			projectionObserver=instanceInfo(X.espProjectionObserver),objects=espObjects},
		nativeRuntime={controllerUpvalues=controllerUpvalues,gcCandidates=gcCandidates,
			relevantModules=relevantModules,movement={simHooked=X.simHooked==true,
				simHookMode=X.simHookMode,mv2Hooked=X.mv2Hooked==true,
				legacyHooked=X.legacySimHooked==true}},
		recentLog=(function()
			local out={}
			for index=math.max(1,#X.logLines-40),#X.logLines do
				out[#out+1]=X.logLines[index]
			end
			return out
		end)(),
		players=players,modelsNearCamera=nearbyModels}
	local ok,raw=pcall(a6.JSONEncode,a6,payload)
	if not ok then return nil,tostring(raw) end
	return raw
end
function X.copySpectateDiagnostics()
	local raw,err=X.buildSpectateDiagnostics()
	if not raw then
		X.log("ERROR","spectate diagnostic failed: "..tostring(err))
		return false,err
	end
	local copied=false
	if type(_setclipboard)=="function" then copied=pcall(_setclipboard,raw) end
	X.log(copied and "SUCCESS" or "WARN",copied and
		"spectate diagnostic copied" or "spectate diagnostic clipboard failed")
	return copied,raw
end
if __javorEnv then
	X.spectateDiagnosticCommand=function()
		return X.copySpectateDiagnostics()
	end
	rawset(__javorEnv,"javor_spectate_diag",X.spectateDiagnosticCommand)
end
X.configRoot="Javor"
X.configDir="Javor/configs"
X.configAutoPath="Javor/configs/autoload.txt"
X.configSelected="default"
X.configFsAvailable=type(_writefile)=="function"
	and type(_readfile)=="function" and type(_isfile)=="function"
function _trim(text)
	return tostring(text or ""):match("^%s*(.-)%s*$") or ""
end
function X.configEnsureFolders()
	if not X.configFsAvailable then return false,"file API unavailable" end
	if type(_makefolder)=="function" then
		pcall(_makefolder,X.configRoot)
		pcall(_makefolder,X.configDir)
		return true
	end
	-- Some mobile executors implement writefile with implicit directory creation
	-- but omit makefolder. Let the guarded write decide instead of disabling
	-- otherwise working persistent configs.
	return true
end
function X.configName(name)
	name=_trim(name)
	name=name:gsub("[\\/]","_"):gsub("%.%.+","_")
	name=name:gsub("[^%w%-%_%. ]","_")
	name=name:gsub("%.[Jj][Ss][Oo][Nn]$","")
	name=_trim(name)
	if name=="" then name="default" end
	return string.sub(name,1,64)
end
function X.configPath(name)
	return X.configDir.."/"..X.configName(name)..".json"
end
function X.configPack(value)
	local kind=typeof(value)
	if kind=="Color3" then
		return {__javor_type="Color3",r=value.R,g=value.G,b=value.B}
	elseif kind=="Vector2" then
		return {__javor_type="Vector2",x=value.X,y=value.Y}
	elseif kind=="UDim2" then
		return {__javor_type="UDim2",xs=value.X.Scale,xo=value.X.Offset,
			ys=value.Y.Scale,yo=value.Y.Offset}
	elseif type(value)=="table" then
		local out={}
		for key,item in pairs(value) do
			if type(key)=="string" or type(key)=="number" then
				out[key]=X.configPack(item)
			end
		end
		return out
	elseif type(value)=="boolean" or type(value)=="number"
		or type(value)=="string" or value==nil then
		return value
	end
	return nil
end
function X.configUnpack(value)
	if type(value)~="table" then return value end
	local tag=value.__javor_type
	if tag=="Color3" and type(value.r)=="number" and type(value.g)=="number"
		and type(value.b)=="number" then
		return Color3.new(math.clamp(value.r,0,1),math.clamp(value.g,0,1),
			math.clamp(value.b,0,1))
	elseif tag=="Vector2" and type(value.x)=="number" and type(value.y)=="number" then
		return Vector2.new(value.x,value.y)
	elseif tag=="UDim2" and type(value.xs)=="number" and type(value.xo)=="number"
		and type(value.ys)=="number" and type(value.yo)=="number" then
		return UDim2.new(value.xs,value.xo,value.ys,value.yo)
	end
	local out={}
	for key,item in pairs(value) do out[key]=X.configUnpack(item) end
	return out
end
function X.configDocument(data)
	return {
		format="javor-config",
		format_version=1,
		script_version=114,
		saved_at=os.time(),
		data=X.configPack(data),
	}
end
function X.configEncode(data)
	local ok,result=pcall(function()
		return a6:JSONEncode(X.configDocument(data))
	end)
	if not ok then return nil,tostring(result) end
	return result
end
function X.configDecode(raw)
	if type(raw)~="string" or _trim(raw)=="" then return nil,"empty config" end
	local ok,decoded=pcall(function() return a6:JSONDecode(raw) end)
	if not ok or type(decoded)~="table" then
		return nil,"invalid JSON"
	end
	local packed=decoded
	if decoded.format=="javor-config" then
		if type(decoded.format_version)=="number" and decoded.format_version>1 then
			return nil,"config format is newer than this build"
		end
		if type(decoded.data)~="table" then
			return nil,"config envelope has no data table"
		end
		packed=decoded.data
	end
	local data=X.configUnpack(packed)
	if type(data)~="table" then return nil,"config has no option table" end
	return data
end
function X.configValidate(data)
	if type(data)~="table" then return false,"invalid config" end
	local recognised=false
	local metadata={__skins=true,__binds=true,__menuDefaultKeys=true,__optionBinds=true,
		__optionBindModes=true,__hvhPriorities=true,__hvhMaxPriority=true,__ui=true}
	for key in pairs(data) do
		if type(key)~="string" then return false,"config must be a JSON object" end
		if X.optionDefs[key] or metadata[key] then recognised=true end
	end
	if not recognised then return false,"config contains no recognised settings" end
	return true
end
function X.configReadSource(text)
	text=_trim(text)
	if text=="" then return nil,"enter JSON or a file path" end
	if string.sub(text,1,1)=="{" or string.sub(text,1,1)=="[" then
		return text
	end
	if type(_readfile)~="function" or type(_isfile)~="function" then
		return nil,"file reading is unavailable; paste JSON instead"
	end
	local candidates={text}
	if not text:match("%.[Jj][Ss][Oo][Nn]$") then candidates[#candidates+1]=text..".json" end
	candidates[#candidates+1]=X.configPath(text)
	for _,path in ipairs(candidates) do
		local exists=false
		pcall(function() exists=_isfile(path)==true end)
		if exists then
			local ok,raw=pcall(_readfile,path)
			if ok and type(raw)=="string" then return raw,path end
		end
	end
	return nil,"file not found"
end
function X.configApply(data,label)
	local valid,validationError=X.configValidate(data)
	if not valid then return false,validationError end
	local ok=X.restore(data,true)
	if not ok then return false,"could not restore config" end
	X.flushSet()
	if X.paintBinds then X.paintBinds() end
	if label then X.configSelected=X.configName(label) end
	return true
end
function X.saveConfig(name)
	if not X.configFsAvailable then
		X.log("ERROR","persistent configs need executor writefile/readfile support")
		return false
	end
	local folders,folderErr=X.configEnsureFolders()
	if not folders then X.log("ERROR","config save failed: "..tostring(folderErr));return false end
	name=X.configName(name)
	local raw,err=X.configEncode(X.snapshot())
	if not raw then X.log("ERROR","config encode failed: "..tostring(err));return false end
	local path=X.configPath(name)
	local ok,writeErr=pcall(_writefile,path,raw)
	if not ok then X.log("ERROR","config save failed: "..tostring(writeErr));return false end
	X.configSelected=name
	X.log("SUCCESS","saved config: "..name)
	X.refreshConfigPanel()
	return true
end
function X.loadConfig(name,quiet)
	if not X.configFsAvailable then
		if not quiet then X.log("ERROR","persistent configs need executor file support") end
		return false
	end
	X.configEnsureFolders()
	name=X.configName(name)
	local path=X.configPath(name)
	local exists=false
	pcall(function() exists=_isfile(path)==true end)
	if not exists then
		if not quiet then X.log("ERROR","config not found: "..name) end
		return false
	end
	local ok,raw=pcall(_readfile,path)
	if not ok or type(raw)~="string" then
		if not quiet then X.log("ERROR","could not read config: "..name) end
		return false
	end
	local data,err=X.configDecode(raw)
	if not data then
		if not quiet then X.log("ERROR","config load failed: "..tostring(err)) end
		return false
	end
	local applied,applyErr=X.configApply(data,name)
	if not applied then
		if not quiet then X.log("ERROR",tostring(applyErr)) end
		return false
	end
	X.log("SUCCESS",(quiet and "autoloaded config: " or "loaded config: ")..name)
	X.refreshConfigPanel()
	return true
end
function X.deleteConfig(name)
	name=X.configName(name)
	if not X.configFsAvailable then X.log("ERROR","file API unavailable");return false end
	local path=X.configPath(name)
	local exists=false
	pcall(function() exists=_isfile(path)==true end)
	if not exists then X.log("ERROR","config not found: "..name);return false end
	if type(_delfile)~="function" then
		X.log("ERROR","this executor has no delfile; config was not deleted")
		return false
	end
	local ok,err=pcall(_delfile,path)
	if not ok then X.log("ERROR","delete failed: "..tostring(err));return false end
	if X.getAutoConfig()==name then X.setAutoConfig(nil) end
	X.log("SUCCESS","deleted config: "..name)
	X.refreshConfigPanel()
	return true
end
function X.getAutoConfig()
	if not X.configFsAvailable then return nil end
	local exists=false
	pcall(function() exists=_isfile(X.configAutoPath)==true end)
	if not exists then return nil end
	local ok,text=pcall(_readfile,X.configAutoPath)
	if not ok then return nil end
	text=_trim(text)
	return text~="" and X.configName(text) or nil
end
function X.setAutoConfig(name)
	if not X.configFsAvailable then X.log("ERROR","file API unavailable");return false end
	local folders,folderErr=X.configEnsureFolders()
	if not folders then X.log("ERROR","autoload update failed: "..tostring(folderErr));return false end
	name=name and X.configName(name) or nil
	local ok,err=pcall(_writefile,X.configAutoPath,name or "")
	if not ok then X.log("ERROR","autoload update failed: "..tostring(err));return false end
	X.log("SUCCESS",name and ("autoload -> "..name) or "autoload cleared")
	X.refreshConfigPanel()
	return true
end
function X.listConfigs()
	local out={}
	if not X.configFsAvailable or type(_listfiles)~="function" then return out end
	X.configEnsureFolders()
	local ok,files=pcall(_listfiles,X.configDir)
	if not ok or type(files)~="table" then return out end
	local seen={}
	for _,path in ipairs(files) do
		if type(path)=="string" then
			local clean=path:gsub("\\","/")
			local name=clean:match("([^/]+)%.[Jj][Ss][Oo][Nn]$")
			if name and not seen[name] then seen[name]=true;out[#out+1]=name end
		end
	end
	table.sort(out,function(a,b) return string.lower(a)<string.lower(b) end)
	return out
end
function X.copyConfigJson()
	local raw,err=X.configEncode(X.snapshot())
	if not raw then
		X.log("ERROR","config encode failed: "..tostring(err))
		return false
	end
		if X.configExternalBox and X.configExternalBox.Parent then
		X.configExternalBox.Text=raw
	end
	if X.cascadeJsonField then
		X.cascadeJsonText=raw
		pcall(function() X.cascadeJsonField.Value=raw end)
	end
	if type(_setclipboard)=="function" then
		local ok,clipErr=pcall(_setclipboard,raw)
		if ok then
			X.log("SUCCESS","current config JSON copied to clipboard")
			return true
		end
		X.log("WARN","clipboard failed; JSON placed in external config box: "..tostring(clipErr))
		return false
	end
	X.log("WARN","clipboard API unavailable; JSON placed in external config box")
	return false
end
function X.loadExternalConfig(text)
	local raw,source=X.configReadSource(text)
	if not raw then X.log("ERROR","external config: "..tostring(source));return false end
	local data,err=X.configDecode(raw)
	if not data then X.log("ERROR","external config: "..tostring(err));return false end
	local ok,applyErr=X.configApply(data,nil)
	if not ok then X.log("ERROR","external config: "..tostring(applyErr));return false end
	X.log("SUCCESS","external config loaded"..(source and (" from "..source) or ""))
	return true
end
function X.importExternalConfig(text,name)
	if not X.configFsAvailable then
		X.log("ERROR","import needs executor file support; use load external for pasted JSON")
		return false
	end
	local raw,source=X.configReadSource(text)
	if not raw then X.log("ERROR","external config: "..tostring(source));return false end
	local data,err=X.configDecode(raw)
	if not data then X.log("ERROR","external config: "..tostring(err));return false end
	local valid,validationErr=X.configValidate(data)
	if not valid then X.log("ERROR","external config: "..tostring(validationErr));return false end
	name=X.configName(name)
	local normalised,encodeErr=X.configEncode(data)
	if not normalised then X.log("ERROR","import encode failed: "..tostring(encodeErr));return false end
	local folders,folderErr=X.configEnsureFolders()
	if not folders then X.log("ERROR","import save failed: "..tostring(folderErr));return false end
	local ok,writeErr=pcall(_writefile,X.configPath(name),normalised)
	if not ok then X.log("ERROR","import save failed: "..tostring(writeErr));return false end
	X.configSelected=name
	local applied,applyErr=X.configApply(data,name)
	if not applied then X.log("ERROR","import apply failed: "..tostring(applyErr));return false end
	X.log("SUCCESS","imported config as: "..name)
	X.refreshConfigPanel()
	return true
end
function X.refreshConfigPanel()
	if X.cascadeRefreshConfigs then _defer(X.cascadeRefreshConfigs) end
	local body=X.configPanel
	if not body or not body.Parent then return end
	_defer(function()
		if body.Parent then X.fillConfigPanel(body) end
	end)
end
function X.fillConfigPanel(body)
	X.configPanel=body
	for _,child in ipairs(body:GetChildren()) do
		if child:IsA("GuiObject") then child:Destroy() end
	end
	local order=0
	local function nextOrder() order=order+1 return order end
	local function button(parent,text,pos,size,handler)
		local b=X.mk("TextButton",parent,{Size=size,Position=pos,
			BackgroundColor3=cl.bg,BackgroundTransparency=0.35,BorderSizePixel=0,
			Text=text,Font=Enum.Font.Gotham,TextSize=11,TextColor3=cl.tx,
			AutoButtonColor=false})
		X.mk("UICorner",b,{CornerRadius=UDim.new(0,7)})
		X.mk("UIStroke",b,{Color=cl.ln})
		b.MouseButton1Click:Connect(handler)
		b.MouseEnter:Connect(function() b.BackgroundTransparency=0.1 end)
		b.MouseLeave:Connect(function() b.BackgroundTransparency=0.35 end)
		return b
	end
	local status=X.configFsAvailable
		and "persistent storage: ready  -  Javor/configs/*.json"
		or "persistent storage unavailable here; pasted JSON can still be loaded"
	X.txt(body,{Size=UDim2.new(1,-8,0,18),LayoutOrder=nextOrder(),Text=status,
		TextColor3=X.configFsAvailable and cl.tx or cl.wn,TextSize=10})
	local nameRow=X.mk("Frame",body,{Size=UDim2.new(1,-8,0,28),LayoutOrder=nextOrder(),
		BackgroundTransparency=1})
	X.txt(nameRow,{Size=UDim2.fromOffset(86,28),Text="config name",TextSize=11,
		TextColor3=cl.dm})
	X.configNameBox=X.mk("TextBox",nameRow,{Size=UDim2.new(1,-94,0,24),
		Position=UDim2.fromOffset(90,2),BackgroundColor3=cl.bg,
		BackgroundTransparency=0.25,BorderSizePixel=0,Text=X.configSelected or "default",
		PlaceholderText="default",PlaceholderColor3=cl.dm,Font=Enum.Font.Gotham,
		TextSize=11,TextColor3=cl.tx,ClearTextOnFocus=false,
		TextXAlignment=Enum.TextXAlignment.Left})
	X.mk("UIPadding",X.configNameBox,{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)})
	X.mk("UICorner",X.configNameBox,{CornerRadius=UDim.new(0,7)})
	X.mk("UIStroke",X.configNameBox,{Color=cl.ln})
	X.configNameBox.FocusLost:Connect(function()
		X.configSelected=X.configName(X.configNameBox.Text)
		X.configNameBox.Text=X.configSelected
	end)
	local actions=X.mk("Frame",body,{Size=UDim2.new(1,-8,0,28),LayoutOrder=nextOrder(),
		BackgroundTransparency=1})
	local gap=6
	local function act(index,label,fn)
		return button(actions,label,UDim2.new((index-1)*0.25,((index-1)*gap)/4,0,2),
			UDim2.new(0.25,-(gap*3)/4,0,24),fn)
	end
	act(1,"[ save ]",function() X.saveConfig(X.configNameBox.Text) end)
	act(2,"[ load ]",function() X.loadConfig(X.configNameBox.Text) end)
	act(3,"[ delete ]",function() X.deleteConfig(X.configNameBox.Text) end)
	act(4,"[ autoload ]",function()
		local name=X.configName(X.configNameBox.Text)
		X.setAutoConfig(X.getAutoConfig()==name and nil or name)
	end)
	local auto=X.getAutoConfig()
	X.txt(body,{Size=UDim2.new(1,-8,0,17),LayoutOrder=nextOrder(),TextSize=10,
		TextColor3=auto and cl.ac or cl.dm,
		Text=auto and ("autoload on next launch: "..auto) or "autoload on next launch: off"})
	local files=X.listConfigs()
	X.txt(body,{Size=UDim2.new(1,-8,0,17),LayoutOrder=nextOrder(),TextSize=11,
		TextColor3=cl.tx,Text="local configs ("..#files..")"})
	if #files==0 then
		X.txt(body,{Size=UDim2.new(1,-8,0,17),LayoutOrder=nextOrder(),TextSize=10,
			TextColor3=cl.dm,Text=X.configFsAvailable and "no saved configs yet" or "file list unavailable"})
	else
		for _,name in ipairs(files) do
			local row=X.mk("Frame",body,{Size=UDim2.new(1,-8,0,24),LayoutOrder=nextOrder(),
				BackgroundTransparency=1})
			local selected=(name==X.configSelected)
			local load=button(row,(selected and "> " or "  ")..name,
				UDim2.fromOffset(0,1),UDim2.new(1,-84,0,22),function()
					X.configSelected=name
					X.loadConfig(name)
				end)
			load.TextXAlignment=Enum.TextXAlignment.Left
			X.mk("UIPadding",load,{PaddingLeft=UDim.new(0,8)})
			button(row,"use",UDim2.new(1,-78,0,1),UDim2.fromOffset(78,22),function()
				X.configSelected=name
				if X.configNameBox then X.configNameBox.Text=name end
			end)
		end
	end
	local share=X.mk("Frame",body,{Size=UDim2.new(1,-8,0,28),LayoutOrder=nextOrder(),
		BackgroundTransparency=1})
	button(share,"[ copy current json ]",UDim2.fromOffset(0,2),UDim2.new(1,0,0,24),function()
		X.copyConfigJson()
	end)
	X.txt(body,{Size=UDim2.new(1,-8,0,18),LayoutOrder=nextOrder(),TextSize=11,
		TextColor3=cl.tx,Text="external config"})
	X.configExternalBox=X.mk("TextBox",body,{Size=UDim2.new(1,-8,0,62),
		LayoutOrder=nextOrder(),BackgroundColor3=cl.bg,BackgroundTransparency=0.25,
		BorderSizePixel=0,Text="",PlaceholderText="paste JSON here, or enter a filesystem path",
		PlaceholderColor3=cl.dm,Font=Enum.Font.Gotham,TextSize=10,TextColor3=cl.tx,
		ClearTextOnFocus=false,MultiLine=true,TextWrapped=true,
		TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top})
	X.mk("UIPadding",X.configExternalBox,{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8),
		PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6)})
	X.mk("UICorner",X.configExternalBox,{CornerRadius=UDim.new(0,7)})
	X.mk("UIStroke",X.configExternalBox,{Color=cl.ln})
	local ext=X.mk("Frame",body,{Size=UDim2.new(1,-8,0,28),LayoutOrder=nextOrder(),
		BackgroundTransparency=1})
	button(ext,"[ load external ]",UDim2.fromOffset(0,2),UDim2.new(0.5,-3,0,24),function()
		X.loadExternalConfig(X.configExternalBox.Text)
	end)
	button(ext,"[ import as name ]",UDim2.new(0.5,3,0,2),UDim2.new(0.5,-3,0,24),function()
		X.importExternalConfig(X.configExternalBox.Text,X.configNameBox.Text)
	end)
	X.txt(body,{Size=UDim2.new(1,-8,0,32),LayoutOrder=nextOrder(),TextSize=9,
		TextColor3=cl.dm,TextWrapped=true,
		Text="Copy current JSON exports the active settings to your clipboard and mirrors it into the box above. "..
			"External configs are parsed as JSON only; no Lua code is executed; unknown option keys are ignored."})
end
function X.tryAutoLoadConfig()
	if X.bootProfileApplied then
		X.log("INFO","launcher profile active; persistent autoload skipped")
		return false
	end
	local name=X.getAutoConfig()
	if not name then return false end
	return X.loadConfig(name,true)
end
X.binds={
	{id="menu",label="TOGGLE MENU",default="RightShift",
		hint="show or hide this window",
		state=function() return _mv and "on" or "off" end,
		run=function() X.toggleMenu() end},
	{id="quiet",label="HIDE OVERLAY",default="",
		hint="hide every drawing at once without turning a module off",
		state=function()
			if X.layer and X.layer.Visible==false then return "hidden" end
			return "shown"
		end,
		run=function()
			X.quietHeld=not X.quietHeld
			X.applyOverlayVisibility()
												if not X.quietHeld and X.specQuiet then
				X.log("WARN","overlay still hidden: quiet_while_dead is holding it")
			else
				X.log("INFO","overlay "..(X.quietHeld and "hidden" or "shown"))
			end
		end},
}
X.bindKey={}
for _,bind in ipairs(X.binds) do X.bindKey[bind.id]=bind.default end
X.menuDefaultKeys={RightShift=true,Insert=true,Home=true}
X.menuDefaultSetActive=true
function X.toggleMenu()
	if X.cascadeWindow then
		if X.cascadeWindow.Minimized==true then
			_mv=true
		else
			_mv=not _mv
		end
		if X.ensureCascadeVisible then
			X.ensureCascadeVisible(true)
		else
			pcall(function() X.cascadeWindow.Visible=_mv end)
		end
		X.applyWindowEffects()
		if not _mv and X.skinPreviewPanel then
			X.skinPreviewPanel.Visible=false
		end
		if X.updateMobileControls then X.updateMobileControls() end
		return
	end
	_mv=not _mv
	X.menuTweenToken=(X.menuTweenToken or 0)+1
	local token=X.menuTweenToken
			if _mv and X.windowFolded then
		X.setWindowFolded(false,true)
	end
	if _mv then
		sl.Visible=true
		local base=X.applyScale()
		X.windowScale.Scale=base*0.94
		sl.BackgroundTransparency=0.12
		a4:Create(X.windowScale,TweenInfo.new(0.22,Enum.EasingStyle.Back,
			Enum.EasingDirection.Out),{Scale=base}):Play()
		a4:Create(sl,TweenInfo.new(0.14,Enum.EasingStyle.Quad),
			{BackgroundTransparency=0}):Play()
	else
		local base=X.windowEffectiveScale or X.applyScale()
		a4:Create(X.windowScale,TweenInfo.new(0.14,Enum.EasingStyle.Quint,
			Enum.EasingDirection.In),{Scale=base*0.96}):Play()
		a4:Create(sl,TweenInfo.new(0.14,Enum.EasingStyle.Quad),
			{BackgroundTransparency=0.12}):Play()
		_delay(0.14,function()
			if token~=X.menuTweenToken or _mv then return end
			sl.Visible=false
			sl.BackgroundTransparency=0
		end)
	end
	if X.updateMobileControls then X.updateMobileControls() end
end
function X.bindById(id)
	for _,bind in ipairs(X.binds) do
		if bind.id==id then return bind end
	end
	return nil
end
function X.bindCaption(id)
	if X.bindWaiting==id then return "press a key" end
	if id=="menu" and X.menuDefaultSetActive then return "RSHIFT / INS / HOME" end
	local key=X.bindKey[id]
	if key==nil or key=="" then return "unbound" end
	return string.upper(key)
end
function X.flushBindPaint()
	if X.footKey then
		X.footKey.Text=_mobile and "use the floating MENU button to show or hide this window"
			or "assign a menu key in Settings  /  Keys"
		X.footKey.TextColor3=cl.ac
	end
	for id,row in pairs(X.bindRows) do
		row.key.Text="["..X.bindCaption(id).."]"
		row.key.TextColor3=(X.bindWaiting==id) and cl.ac
			or ((X.bindKey[id]=="" or X.bindKey[id]==nil) and cl.dm or cl.tx)
	end
	for id,button in pairs(X.cascadeBindButtons or {}) do
		if type(button)=="table" and button.Type=="Button" then
			local instance=nil
			pcall(function() instance=button.__instance end)
			if not instance or instance.Parent then
				local label=button.Structures and button.Structures.Label
				X.setCascadeStructureText(label,X.bindCaption(id))
			end
		end
	end
	X.flushOptionBinds()
end
function X.paintBinds()
	X.bindPaintPending=true
end
X.gameKeys={W=true,A=true,S=true,D=true,Space=true,LeftShift=true,
	LeftControl=true,R=true,E=true,Q=true,F=true,G=true,B=true,Tab=true,
	One=true,Two=true,Three=true,Four=true,Five=true}
function X.setBind(id,keyName)
	for other,key in pairs(X.bindKey) do
		if other~=id and key==keyName and keyName~="" then
			X.bindKey[other]=""
			local bind=X.bindById(other)
			X.log("WARN",(bind and bind.label or other).." unbound: key taken")
		end
	end
	if keyName~="" then
		for key,bound in pairs(X.optionBindKey) do
			if bound==keyName then X.optionBindKey[key]="" end
		end
	end
	X.bindKey[id]=keyName
	if id=="menu" then X.menuDefaultSetActive=false end
	if id~="menu" and keyName~="" and X.menuDefaultSetActive
		and X.menuDefaultKeys[keyName] then
		X.menuDefaultSetActive=false
	end
	X.bindWaiting=nil
	X.paintBinds()
	local bind=X.bindById(id)
	X.log("INFO",(bind and bind.label or id).." -> "..X.bindCaption(id))
	if X.gameKeys[keyName] then
		X.log("WARN",keyName.." is used by the game as well; both will fire")
	end
end
function X.buildKeyRows()
	if not X.keyHost then return end
	for _,child in ipairs(X.keyHost:GetChildren()) do
		if child:IsA("GuiObject") then child:Destroy() end
	end
	table.clear(X.bindRows)
	for order,bind in ipairs(X.binds) do
		local row=X.mk("Frame",X.keyHost,{Size=UDim2.new(1,-8,0,26),
			BackgroundTransparency=1,LayoutOrder=order})
		X.txt(row,{Size=UDim2.new(1,-340,0,26),Position=UDim2.fromOffset(10,0),
			Text=string.lower(bind.label),TextSize=12,TextColor3=cl.tx})
		X.txt(row,{Size=UDim2.fromOffset(110,26),Position=UDim2.new(1,-326,0,0),
			Text=bind.hint,TextSize=9,TextColor3=cl.dm,
			TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.AtEnd})
		local key=X.mk("TextButton",row,{Size=UDim2.fromOffset(124,22),
			Position=UDim2.new(1,-206,0.5,-11),BackgroundColor3=cl.bg,
			BackgroundTransparency=0.35,BorderSizePixel=0,
			Text="",Font=Enum.Font.Gotham,TextSize=11,TextColor3=cl.tx,
			AutoButtonColor=false})
		X.mk("UICorner",key,{CornerRadius=UDim.new(0,7)})
		X.mk("UIStroke",key,{Color=cl.ln})
		local value=X.txt(row,{Size=UDim2.fromOffset(66,26),
			Position=UDim2.new(1,-72,0,0),Text="[ "..bind.state().." ]",
			TextSize=11,TextXAlignment=Enum.TextXAlignment.Right})
		X.bindRows[bind.id]={key=key,value=value}
		key.MouseButton1Click:Connect(function()
			X.optionBindWaiting=nil
			X.bindWaiting=(X.bindWaiting==bind.id) and nil or bind.id
			X.paintBinds()
			if X.bindWaiting then
												pcall(function()
					local box=a3:GetFocusedTextBox()
					if box then box:ReleaseFocus() end
				end)
				X.hint("press a key for "..bind.label..
					", escape to cancel, backspace to unbind")
			end
		end)
		key.MouseEnter:Connect(function()
			key.BackgroundTransparency=0.1
			X.hint("click to rebind: "..bind.hint)
		end)
		key.MouseLeave:Connect(function()
			key.BackgroundTransparency=0.35
			X.hint(nil)
		end)
	end
	local reset=X.mk("TextButton",X.keyHost,{Size=UDim2.new(1,-8,0,22),
		BackgroundColor3=cl.bg,BackgroundTransparency=0.3,BorderSizePixel=0,
		LayoutOrder=#X.binds+1,Text="[ reset every key ]",Font=Enum.Font.Gotham,
		TextSize=11,TextColor3=cl.dm,AutoButtonColor=false})
	X.mk("UIStroke",reset,{Color=cl.ln})
	reset.MouseButton1Click:Connect(function()
		for _,bind in ipairs(X.binds) do X.bindKey[bind.id]=bind.default end
		X.menuDefaultSetActive=true
		for key,default in pairs(X.optionBindDefault) do
			X.optionBindKey[key]=default
		end
		X.bindWaiting=nil
		X.optionBindWaiting=nil
		X.paintBinds()
		X.log("INFO","every key back to its default")
	end)
	reset.MouseEnter:Connect(function()
		reset.TextColor3=cl.ac
		X.hint("put every shortcut back on the key it shipped with")
	end)
	reset.MouseLeave:Connect(function()
		reset.TextColor3=cl.dm
		X.hint(nil)
	end)
	X.paintBinds()
end
function _pressName(input)
	local code=input.KeyCode
	if code and code~=Enum.KeyCode.Unknown then return code.Name end
	local kind=input.UserInputType
	if kind==Enum.UserInputType.MouseButton1
		or kind==Enum.UserInputType.MouseButton2
		or kind==Enum.UserInputType.MouseButton3 then
		return kind.Name
	end
	return nil
end
_connect(a3.InputBegan,function(input,processed)
	if not _on then return end
	local name=_pressName(input)
	if not name then return end
	if X.bindWaiting then
		local id=X.bindWaiting
		if name=="Escape" then
			X.bindWaiting=nil
			X.paintBinds()
		elseif name=="Backspace" or name=="Delete" then
			X.setBind(id,"")
		else
			X.setBind(id,name)
		end
		return
	end
	if X.optionBindWaiting then
		local key=X.optionBindWaiting
		if name=="Escape" then
			X.optionBindWaiting=nil
			X.paintOptionBinds()
		elseif name=="Backspace" or name=="Delete" then
			X.setOptionBind(key,"")
		else
			X.setOptionBind(key,name)
		end
		return
	end
							if a3:GetFocusedTextBox() then return end
	if processed and input.UserInputType~=Enum.UserInputType.Keyboard then return end
	for _,bind in ipairs(X.binds) do
		local matched=X.bindKey[bind.id]==name
		if bind.id=="menu" and X.menuDefaultSetActive then
			matched=X.menuDefaultKeys[name]==true
		end
		if matched then
			pcall(bind.run)
			X.paintBinds()
			return
		end
	end
	for key,bound in pairs(X.optionBindKey) do
		if bound==name and bound~="" then
			local def=X.optionDefs[key]
			if def and def.kind=="bool" and type(f[key])=="boolean" then
				local mode=X.activationEligible[key] and (X.optionBindMode[key] or "Toggle")
					or "Toggle"
				if mode=="Hold" or mode=="Always" then f[key]=true
				else f[key]=not f[key] end
																X.runtimeCacheUntil=0
				if def.onSet then pcall(def.onSet,f[key]) end
				local refresh=_toggle_refreshers[key]
				if refresh then refresh() end
				X.log("INFO",key.." = "..tostring(f[key]).." ["..name.."]")
			elseif def and def.kind=="action" and def.run then
				pcall(def.run)
			end
			X.paintOptionBinds()
			return
		end
	end
end)
_connect(a3.InputEnded,function(input)
	if not _on then return end
	local name=_pressName(input)
	if not name then return end
	for key,bound in pairs(X.optionBindKey) do
		if bound==name and bound~="" and X.optionBindMode[key]=="Hold" then
			local def=X.optionDefs[key]
			if def and def.kind=="bool" and f[key]==true then
				f[key]=false
				X.runtimeCacheUntil=0
				if def.onSet then pcall(def.onSet,false) end
				local refresh=_toggle_refreshers[key]
				if refresh then refresh() end
				X.paintOptionBinds()
			end
			return
		end
	end
end)
X.paintBinds()
X.tryAutoLoadConfig()
do
	local selectedTheme=__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_THEME")
	if type(selectedTheme)=="string" and X.themes[selectedTheme] then
		f.theme=selectedTheme
		X.applyTheme()
	end
end
X.startAutomaticTelemetry()
_ul=nil
_ul=function()
	if _unloaded then return true,{alreadyUnloaded=true,errors={},residual={}} end
	if _unloading then return false,{alreadyUnloading=true,errors={"unload already in progress"}} end
	_unloading=true
	_on=false
	local errors={}
	local function phase(label,callback)
		local ok,err=pcall(callback)
		if not ok then errors[#errors+1]=label..": "..tostring(err) end
		return ok
	end
	phase("hide interface",function()
		if X.showScope then X.showScope(X.scopeNativeActive==true) end
		if X.showScopeCross then X.showScopeCross(false) end
		if g then g.Enabled=false end
	end)
	phase("stop schedulers",function()
		pcall(function() a2:UnbindFromRenderStep(_r1) end)
		pcall(function() a2:UnbindFromRenderStep(_r2) end)
		for index=#_connections,1,-1 do
			local connection=_connections[index]
			if connection then pcall(function() connection:Disconnect() end) end
			_connections[index]=nil
		end
		local unloadingThread=coroutine.running()
		for thread in pairs(_delayed_tasks) do
			if thread~=unloadingThread then pcall(task.cancel,thread) end
			_delayed_tasks[thread]=nil
		end
		for _,connection in pairs(_reload_watches) do
			pcall(function() connection:Disconnect() end)
		end
		table.clear(_reload_watches)
	end)
	phase("disable features",function()
		X.eachOption(function(def)
			if type(f[def.key])=="boolean" then f[def.key]=false end
		end)
		f.cf=70;f.hf=70
		f.grade="Off";f.weather="Off";f.matmode="Off"
		f.vmlook=false
		f.vmwmat="Off";f.vmwcoloron=false
		f.vmamat="Off";f.vmacoloron=false
		f.vmgmat="Off";f.vmgcoloron=false
		f.vmkmat="Off";f.vmkcoloron=false
		dg=false;_sh=false
		for name in pairs(_backend_attempts) do _backend_attempts[name]=0 end
	end)
	phase("feature teardown",function()
		if type(X.unload)=="function" then
			local ok,err=pcall(X.unload)
			if not ok then errors[#errors+1]="feature unload: "..tostring(err) end
		end
		for key,revert in pairs(X.teardown or {}) do
			local ok,err=pcall(revert)
			if not ok then errors[#errors+1]="teardown "..tostring(key)..": "..tostring(err) end
			X.teardown[key]=nil
		end
	end)
	phase("restore input",function()
		pcall(function() X.setGameInput(true) end)
		pcall(function() X.holdGameKeys(false) end)
		pcall(function() X.holdMovement(false) end)
		pcall(function() X.sinkWheel(false) end)
		pcall(function() X.setGameplayInputBlock(false) end)
		pcall(function() X.setNativeInputBlock(false) end)
		pcall(function() X.setCursor(false) end)
		pcall(X.releaseInterfaceInput)
	end)
	phase("restore game state",function()
		pcall(X.releaseFovLock)
		pcall(_remove_spread_backend)
		pcall(_restore_reload_tracks)
		pcall(_restore_noclip)
		if X.ncMv2Queries then table.clear(X.ncMv2Queries) end
		pcall(_restore_camera_fov)
		pcall(_restore_movement_velocity)
		pcall(X.resetBhopAutoJump)
		pcall(_restore_camera_viewmodels)
		pcall(_restore_tp_character)
		pcall(X.restoreViewmodelNearPlane)
		for _,recorder in ipairs({X.skinRec,X.coverRec,X.knifeRec,
			X.matRec,X.worldRec}) do
			pcall(function() recorder.restore() end)
		end
		pcall(X.dropCovers)
		pcall(X.dropInfoTags)
		pcall(X.restoreSkinHooks)
	end)
	phase("restore hooks",function()
		for index=#M.hookRestores,1,-1 do
			local restore=M.hookRestores[index]
			local ok,err=pcall(restore)
			if not ok then errors[#errors+1]="hook "..tostring(index)..": "..tostring(err) end
			M.hookRestores[index]=nil
		end
		table.clear(M.cleanModules)
		table.clear(M.hookCleanValues)
		table.clear(M.propertyEventMasks)
		table.clear(M.propertySignalInfo)
		table.clear(M.jumpReadMasks)
	end)
	phase("destroy visuals",function()
		for _,entry in pairs(_ec) do pcall(function() _destroy_esp(entry) end) end
		table.clear(_ec)
		if _chamsHost and _chamsHost.Parent then _chamsHost:Destroy() end
		_chamsHost=nil
	end)
	phase("destroy interface",function()
		if X.closeCascadeBugReport then pcall(X.closeCascadeBugReport) end
		if X.cascadeApp then
			if X.cascadeWindow then
				pcall(function()
					X.cascadeWindow.UIBlur=false
					X.cascadeWindow.Dropshadow=false
				end)
			end
			local root=X.cascadeApp.__instance or X.cascadeApp
			if root and root.Destroy then pcall(function() root:Destroy() end) end
			X.cascadeApp=nil
		end
		X.cascadeWindow=nil
		X.cascadeLibrary=nil
		X.cascadeControls=nil
		X.cascadeBindButtons=nil
		X.ensureCascadeVisible=nil
		if X.cascadeHostGui then
			pcall(function() X.cascadeHostGui:Destroy() end)
			X.cascadeHostGui=nil
		end
		if g and g.Parent then pcall(function() g:Destroy() end) end
		g=nil
	end)
	phase("destroy dock",function()
		local dockApi=__javorEnv and rawget(__javorEnv,"__javor_control_dock")
		if type(dockApi)=="table" and type(dockApi.Destroy)=="function" then
			pcall(function() dockApi:Destroy() end)
		end
		if __javorEnv and rawget(__javorEnv,"__javor_control_dock")==dockApi then
			rawset(__javorEnv,"__javor_control_dock",nil)
		end
	end)
	phase("destroy owned instances",function() X.destroyOwnedInstances() end)
	local residual={connections=0,tasks=0,hooks=0,instances=0}
	phase("audit residuals",function()
		for _,connection in pairs(_connections) do
			local connected=false
			pcall(function() connected=connection.Connected==true end)
			if connected then residual.connections+=1 end
		end
		for thread in pairs(_delayed_tasks) do
			if thread~=coroutine.running() then residual.tasks+=1 end
		end
		residual.hooks=#M.hookRestores
		for instance in pairs(X.ownedInstances or {}) do
			local parented=false
			pcall(function() parented=instance.Parent~=nil end)
			if parented then residual.instances+=1 end
		end
	end)
	phase("release bridges",function()
		if __javorEnv and __javorEnv[__javorRuntimeKey]==_ul then
			__javorEnv[__javorRuntimeKey]=nil
		end
		if __javorEnv and rawget(__javorEnv,"__JAVOR_MAIN_UI_OWNER")==X.mainUiOwner then
			rawset(__javorEnv,"__JAVOR_MAIN_UI_READY",nil)
			rawset(__javorEnv,"__JAVOR_MAIN_UI_ERROR",nil)
			rawset(__javorEnv,"__JAVOR_MAIN_UI_OWNER",nil)
		end
		if __javorEnv and rawget(__javorEnv,"__JAVOR_MAIN_REVEAL")==X.mainRevealBridge then
			rawset(__javorEnv,"__JAVOR_MAIN_REVEAL",nil)
		end
		if __javorEnv and rawget(__javorEnv,"__JAVOR_MAIN_TOGGLE")==X.mainToggleBridge then
			rawset(__javorEnv,"__JAVOR_MAIN_TOGGLE",nil)
		end
		if __javorEnv and __javorEnv.javor_spectate_diag==X.spectateDiagnosticCommand then
			__javorEnv.javor_spectate_diag=nil
		end
		if __javorEnv and rawget(__javorEnv,"__JAVOR_LOADER_BRIDGE")==__javorBridge then
			rawset(__javorEnv,"__JAVOR_LOADER_BRIDGE",nil)
		end
		if type(__javorChunkEnv)=="table" and
			rawget(__javorChunkEnv,"__JAVOR_LOADER_BRIDGE")==__javorBridge then
			rawset(__javorChunkEnv,"__JAVOR_LOADER_BRIDGE",nil)
		end
		if __javorEnv then rawset(__javorEnv,"__JAVOR_MAIN_UI_HOLD",nil) end
	end)
	_unloaded=true
	_unloading=false
	local clean=#errors==0 and residual.connections==0 and residual.tasks==0
		and residual.hooks==0 and residual.instances==0
	return clean,{errors=errors,residual=residual}
end
X.unloadNow=_ul
if __javorEnv then __javorEnv[__javorRuntimeKey]=_ul end
ub.MouseButton1Click:Connect(_ul)
X.winBtn3.MouseButton1Click:Connect(function()
	if X.window.Visible then X.toggleMenu() end
	X.log("INFO","window closed; "..X.bindCaption("menu").." brings it back")
end)
function _weapon_scope_state()
	local weapon=X.weapon
	local valid=type(weapon)=="table" and weapon.IsDestroyed~=true and
		weapon.IsEquipped==true
	local kind=valid and _scope_weapon_kind(weapon) or nil
	local name=valid and weapon.Name or X.equippedName()
	if not kind then
		if name=="AWP" or name=="SSG 08" then
			kind="SniperScope"
		elseif name=="AUG" or name=="SG 553" or name=="SG553" then
			kind="AutomaticScope"
		end
	end
	local increment=valid and tonumber(weapon.CurrentScopeIncrement) or nil
	local known=valid and kind~=nil
	local active=known and (weapon.IsAiming==true or (increment or 0)>0 or
		weapon.IsSniperScoped==true) or false
			local replicated=lp:GetAttribute("ScopeIncrement")
	if kind and type(replicated)=="number" and not known then
		increment=replicated
		known=true
		active=replicated>0
	end
	if lp:GetAttribute("IsSniperScoped")==true then
		kind="SniperScope"
		known=true
		active=true
		if not increment or increment<1 then increment=1 end
	end
	return active,kind,math.max(tonumber(increment) or 0,0),known,name
end
_scope_hidden={}
_scope_gui=nil
function _scope_gui_now()
	local gui=lp:FindFirstChildOfClass("PlayerGui")
	if gui~=_scope_gui then
		for item in pairs(_scope_hidden) do
			if item.Parent then pcall(function() item.Visible=true end) end
		end
		table.clear(_scope_hidden)
		X.scopeParts=nil
		_scope_gui=gui
	end
	return gui
end
function _scope_container_now()
	local gui=_scope_gui_now()
	if not gui then return nil end
	local cached=X.scopeParts
	if typeof(cached)=="Instance" and cached.Parent and cached:IsDescendantOf(gui) and
		cached:FindFirstChild("Blur") and cached:FindFirstChild("Sharp") then
		return cached
	end
	X.scopeParts=nil
	for _,item in ipairs(gui:GetDescendants()) do
		if item:IsA("GuiObject") then
			local blur=item:FindFirstChild("Blur")
			local sharp=item:FindFirstChild("Sharp")
			if blur and sharp and blur:IsA("ImageLabel") and sharp:IsA("ImageLabel") then
				X.scopeParts=item
				return item
			end
		end
	end
	return nil
end
function X.noteScopeBaseline()
	_scope_gui_now()
end
function _hide_scope_overlay()
	local item=_scope_container_now()
	if not item then return false end
	_scope_hidden[item]=true
	if item.Visible then pcall(function() item.Visible=false end) end
	return true
end
X.scopeCross=nil
function X.showScopeCross(want,fullScreen)
	if not want then
		if X.scopeCross then X.scopeCross.Visible=false end
		return
	end
	if not X.scopeCross or not X.scopeCross.Parent then
		local holder=X.mk("Frame",X.layer,{Name=X.rname(),
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromScale(1,1),
			BackgroundTransparency=1,ZIndex=9})
						X.mk("Frame",holder,{Name=X.rname(),AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,0,0,1),
			BorderSizePixel=0,BackgroundColor3=Color3.new(0,0,0),ZIndex=9})
		X.mk("Frame",holder,{Name=X.rname(),AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0,1,1,0),
			BorderSizePixel=0,BackgroundColor3=Color3.new(0,0,0),ZIndex=9})
		X.mk("Frame",holder,{Name=X.rname(),AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,0,0,1),
			BorderSizePixel=0,BackgroundColor3=Color3.new(0,0,0),ZIndex=10})
		X.mk("Frame",holder,{Name=X.rname(),AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0,1,1,0),
			BorderSizePixel=0,BackgroundColor3=Color3.new(0,0,0),ZIndex=10})
		local dot=X.mk("Frame",holder,{Name=X.rname(),
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(2,2),BorderSizePixel=0,
			BackgroundColor3=Color3.new(0,0,0),ZIndex=11})
		X.mk("UICorner",dot,{CornerRadius=UDim.new(1,0)})
		X.scopeCross=holder
	end
	X.scopeCross.Size=fullScreen and UDim2.fromScale(1,1) or UDim2.fromOffset(24,24)
	X.scopeCross.Visible=true
end
function X.showScope(wantVisible)
	if wantVisible==nil then wantVisible=true end
	if next(_scope_hidden)==nil then return end
	for item in pairs(_scope_hidden) do
										if wantVisible and item.Parent then pcall(function() item.Visible=true end) end
	end
	table.clear(_scope_hidden)
end
X.renderFrameCounter=0
function X.settingEnabled(k)
	return f[k]==true
end
function X.cameraPipelineWanted()
	return f.nr or f.tp or f.fpscope or f.fpnoscope or f.tpnoscope or
		f.chair or f.crring or X.noScopeHookActive==true or X.fovUserSet==true or
		math.abs((tonumber(f.cf) or 70)-70)>0.001
end
do
	-- Motor6D.Transform is batched immediately before physics. A RenderStep write
	-- is too late for that batch and is overwritten by Animator on the following
	-- frame before it can ever become visible. PreSimulation runs after animation
	-- evaluation and before the Motor6D batch, so the visual rotation survives.
	local signal=nil
	pcall(function() signal=a2.PreSimulation end)
	local steppedFallback=false
	if not signal then signal=a2.Stepped;steppedFallback=true end
	_connect(signal,function(first,second)
		if not _on then return end
		if not X.runtimeActive() then
			if X.fxSelfRotationJoint then pcall(X.dropSelfRotation) end
			return
		end
		local dt=steppedFallback and second or first
		local character=lp.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		X.stepSelfRotation(tonumber(dt) or 0,character,root)
	end)
end
do
	-- Held fire must stay independent from RenderStep. GUI, ESP and camera work can
	-- skip render frames, but shooting cadence should remain tied to Heartbeat.
	_connect(a2.Heartbeat,function()
		if not _on or not X.runtimeActive() then return end
		local weapon=X.weapon
		local held=_sh or (type(weapon)=="table" and weapon.IsFireHeld==true)
		if not held or X.blocked() then
			X.heldFireProbeAt=0
			return
		end
		if X.fireCooldownBypass() then
			local now=os.clock()
			if now<(X.heldFireProbeAt or 0) then return end
			X.heldFireProbeAt=now+1/120
			X.pullTrigger()
		elseif f.hvh and _sh then
			X.resumeNativeHeldFire()
		end
	end)
end
a2:BindToRenderStep(_r1,Enum.RenderPriority.Character.Value+1,function(dt)
	if not _on then return end
	if not X.runtimeActive() then return end
	X.renderFrameCounter=X.renderFrameCounter+1
	cm=workspace.CurrentCamera
	local now=tick()
			if f.nr and not _nr_ready and
		_backend_attempts.weapon<_backend_max_attempts and
		now>=_weapon_retry_at then
		_weapon_retry_at=tick()+1
		_try_backend("weapon",_install_weapon_backends)
	end
	if X.settingEnabled("sp") and not _hk_speed and tick()>=_movement_retry_at then
		_movement_retry_at=tick()+1
		pcall(_install_movement_backend)
	end
				X.refreshPlayers()
	if X.taskDue("status_text",os.clock(),X.perf.status) then
		local pt={}
		if f.e then table.insert(pt,"E") end
		if f.nr then
			table.insert(pt,_nr_ready and "R" or
				(_backend_attempts.weapon>=_backend_max_attempts and "R!" or "R?"))
		end
		if f.bh then table.insert(pt,"B") end
		if X.settingEnabled("sp") then table.insert(pt,_hk_speed and "V" or "V?") end
		if X.settingEnabled("ns") then
									table.insert(pt,X.bulletHooked and "NS*" or "NS?")
		end
		if f.rl then
			table.insert(pt,X.weaponBound and ("RRx"..f.rs) or "RR?")
		end
		if X.settingEnabled("nc") then table.insert(pt,"N") end
		if X.settingEnabled("aa") then table.insert(pt,"A") end
		local speed=0
		local speedCharacter=lp.Character
		local speedRoot=speedCharacter and speedCharacter:FindFirstChild("HumanoidRootPart")
		if speedRoot then
			local velocity
			pcall(function() velocity=X.velocityOf(speedCharacter,speedRoot) end)
			if typeof(velocity)=="Vector3" then
				speed=Vector3.new(velocity.X,0,velocity.Z).Magnitude
			end
		end
		table.insert(pt,string.format("SPD %.1f",speed))
		X.status(pt)
		hd.Text=table.concat(pt," ")
	end
	local ch=lp.Character
	local hm=ch and ch:FindFirstChildOfClass("Humanoid")
	local rt=ch and ch:FindFirstChild("HumanoidRootPart")
		X.localSnapshotCharacter=ch
	X.localSnapshotHumanoid=hm
	X.localSnapshotRoot=rt
	if f.rl then pcall(_step_reload,X.weapon) end
	if f.ir or f.ia then pcall(M.stepAmmo,X.weapon) end
	if ch and rt then
		if X.simHooked then
			X.resetBhopAutoJump()
		else
			X.stepBhopAutoJump(hm)
		end
		local noclipReady=X.settingEnabled("nc")
		if noclipReady and not _nc_on then
			_enable_noclip(ch)
			X.scheduler.next.noclip_guard=os.clock()+
				X.backgroundInterval(X.perf.noclipGuard)
		elseif noclipReady and _nc_on then
			if _nc_character~=ch then
				_enable_noclip(ch)
				X.scheduler.next.noclip_guard=os.clock()+
					X.backgroundInterval(X.perf.noclipGuard)
			elseif X.taskDue("noclip_guard",os.clock(),X.perf.noclipGuard) then
				_enable_noclip(ch)
			end
		elseif not noclipReady and _nc_on then
			_restore_noclip()
		end
	else
		X.resetBhopAutoJump()
	end
	X.step1(dt,ch,hm,rt)
end)
a2:BindToRenderStep(_r2,Enum.RenderPriority.Last.Value+1,function(dt)
	if not _on then return end
	local active=X.runtimeActive()
	if not active then
		if X.runtimeWasActive then
									pcall(X.releaseFovLock)
			pcall(_restore_camera_fov)
			pcall(_restore_camera_viewmodels)
			pcall(_restore_tp_character)
			pcall(function() X.showScope(X.scopeNativeActive==true) end)
			pcall(function() X.showScopeCross(false) end)
			X.scopeActive=false
			X.scopeNativeActive=false
			X.scopeCustomReticle=false
			X.scopeWroteFov=nil
												pcall(_de)
			if X.sensBase then
				pcall(function() a3.MouseDeltaSensitivity=X.sensBase end)
				X.sensBase=nil;X.sensWrote=nil
			end
		end
		X.runtimeWasActive=false
		X.coldIdleStep(dt)
		return
	end
	X.runtimeWasActive=true
	cm=workspace.CurrentCamera
	if not cm then return end
	if f.nr then _apply_no_recoil() end
	local ch=lp.Character
	local hm,rt
	if ch==X.localSnapshotCharacter then
		hm=X.localSnapshotHumanoid
		rt=X.localSnapshotRoot
	else
		hm=ch and ch:FindFirstChildOfClass("Humanoid")
		rt=ch and ch:FindFirstChild("HumanoidRootPart")
	end
				local cameraWanted=X.cameraPipelineWanted()
	if not cameraWanted and not X.cameraPipelineWasActive then
		X.step2(dt,ch,hm,rt)
		return
	end
	X.cameraPipelineWasActive=cameraWanted
	local ownView=X.ownView()
	local safeFov=math.clamp(tonumber(f.cf) or 70,50,120)
	if f.cf~=safeFov then f.cf=safeFov end
				local gameFov=math.clamp(tonumber(cm.FieldOfView) or 70,1,140)
				local nativeScopeSignal,scopeKind,scopeIncrement,scopeStateKnown,scopeWeaponName=
		_weapon_scope_state()
	if X.noScopeHookActive and X.noScopeSniperWanted(X.noScopeHookWeapon) then
		nativeScopeSignal=true
		scopeKind="SniperScope"
		scopeStateKnown=true
		local hookedWeapon=X.noScopeHookWeapon
		scopeWeaponName=type(hookedWeapon)=="table" and hookedWeapon.Name or
			scopeWeaponName
		local hookedIncrement=type(hookedWeapon)=="table" and
			tonumber(hookedWeapon.CurrentScopeIncrement) or nil
		scopeIncrement=math.max(hookedIncrement or scopeIncrement or 1,1)
	end
	nativeScopeSignal=nativeScopeSignal==true
				if not nativeScopeSignal and not (scopeKind and not scopeStateKnown) and
		gameFov>45 and not X.scopeActive and
		type(X.scopeWroteFov)~="number" then
		X.nativeBaseFov=gameFov
	end
					local scopeBase=math.clamp(tonumber(X.nativeBaseFov) or 70,1,140)
	local baseWasOurs=type(X.baseWroteFov)=="number" and
		math.abs(gameFov-X.baseWroteFov)<0.05
	local fovScopeSignal=(not scopeStateKnown) and (not baseWasOurs) and
		gameFov<scopeBase-8
					if not nativeScopeSignal and type(X.scopeWroteFov)=="number" and
		math.abs(gameFov-X.scopeWroteFov)<0.01 then
		fovScopeSignal=false
	end
	local weaponScoped=nativeScopeSignal or fovScopeSignal
	if weaponScoped and not scopeKind then
						scopeKind=gameFov>42 and "AutomaticScope" or "SniperScope"
	end
							local sniperNoScopeWeapon=scopeWeaponName=="AWP" or
		scopeWeaponName=="SSG 08" or scopeWeaponName=="SSG-007"
	X.fpNoScopeActive=ownView and (not f.tp) and f.fpnoscope and weaponScoped and
		(scopeKind=="AutomaticScope" or
			(scopeKind=="SniperScope" and sniperNoScopeWeapon))
	X.tpNoScopeActive=ownView and f.tp and f.tpnoscope and weaponScoped and
		(scopeKind=="AutomaticScope" or
			(scopeKind=="SniperScope" and sniperNoScopeWeapon))
			local tpScoped=ownView and f.tp and weaponScoped and
		(f.tpscope or X.tpNoScopeActive)
	local fpScoped=ownView and (not f.tp) and f.fpscope and weaponScoped and
		not X.fpNoScopeActive
	local customScoped=tpScoped or fpScoped or X.fpNoScopeActive or X.tpNoScopeActive
	local sniperMask=weaponScoped and scopeKind=="SniperScope"
	local hideScope=sniperMask and (tpScoped or X.fpNoScopeActive or X.tpNoScopeActive or
		(fpScoped and not f.fpscopeoverlay))
	local overlayActuallyHidden=false
	if hideScope then
		overlayActuallyHidden=_hide_scope_overlay()==true
	else
		X.showScope(sniperMask)
		if not sniperMask then X.noteScopeBaseline() end
	end
											X.scopeActive=weaponScoped
	X.scopeNativeActive=sniperMask
				X.scopeCustomReticle=((X.fpNoScopeActive or X.tpNoScopeActive) and sniperMask) or
		(scopeKind=="AutomaticScope" and tpScoped) or
		(hideScope and overlayActuallyHidden and
			(X.fpNoScopeActive or X.tpNoScopeActive or not f.chair))
	X.showScopeCross(X.scopeCustomReticle,
		(X.fpNoScopeActive or X.tpNoScopeActive) and sniperMask and sniperNoScopeWeapon)
																						local deep=customScoped and scopeKind=="SniperScope" and
		(scopeIncrement>=2 or (scopeIncrement==0 and gameFov<=21))
	local zoom=1
	if X.tpNoScopeActive then
		zoom=1
	elseif tpScoped then
		zoom=math.clamp(tonumber(deep and f.tpzoom2 or f.tpzoom) or 1,1,6)
	elseif fpScoped then
		zoom=math.clamp(tonumber(deep and f.fpzoom2 or f.fpzoom) or 1,1,10)
	end
	local wantFov=safeFov
	if customScoped and zoom>1.001 then
		wantFov=math.clamp(safeFov/zoom,8,120)
	end
			local ownsFov=(not weaponScoped or customScoped) and
		((f.tp and ownView) or X.fovUserSet or f.cf~=70 or customScoped)
	if ownsFov then
						local sensitivityBefore=tonumber(a3.MouseDeltaSensitivity) or 0
								X.releaseFovLock()
		if math.abs(gameFov-wantFov)>0.001 then _set_camera_fov(cm,wantFov) end
																																								local live=sensitivityBefore
		if live>0 and (X.sensWrote==nil or math.abs(live-X.sensWrote)>1e-4) then
			X.sensBase=live*70/gameFov
		end
		local wanted=(wantFov/70)*(X.sensBase or live)
		local current=tonumber(a3.MouseDeltaSensitivity) or live
		if wanted>0 and math.abs(current-wanted)>1e-4 then
			pcall(function() a3.MouseDeltaSensitivity=wanted end)
		end
		X.sensWrote=wanted
	else
		X.releaseFovLock()
		if X.sensBase then
									pcall(function()
				a3.MouseDeltaSensitivity=(gameFov/70)*X.sensBase
			end)
			X.sensBase=nil
			X.sensWrote=nil
		end
		X.applyFov(cm,safeFov,weaponScoped)
	end
	X.scopeWroteFov=customScoped and wantFov or nil
	X.baseWroteFov=(ownsFov and not customScoped) and wantFov or nil
	local tpActive=ownView and f.tp and not X.freecamOn and
		(not weaponScoped or tpScoped) and rt and _character_alive(ch,hm)
	if tpActive then
		X.setTpOrbitOwnership(cm,f.tpfree)
		X.tpHold=false
		_hide_camera_viewmodels()
		_show_tp_character(ch)
										local rawCf=cm.CFrame
		local headPart=ch:FindFirstChild("Head")
		local eyePosition=headPart and headPart.Position or
			(rt.Position+Vector3.new(0,tp.h,0))
		local hp=f.aa and (rt.Position+Vector3.new(0,tp.h,0)) or eyePosition
												local cf=rawCf
		if f.tpfree and X.tpOrbitAimLook then
			cf=CFrame.lookAt(eyePosition,eyePosition+X.tpOrbitAimLook,
				X.tpOrbitAimUp or Vector3.yAxis)
		elseif _tp_active_last or (rawCf.Position-eyePosition).Magnitude>3.25 then
			cf=CFrame.lookAt(eyePosition,eyePosition+rawCf.LookVector,rawCf.UpVector)
		end
		X.eyeCFrame=cf
		local viewCf=cf
										local stableView=f.tpfree or f.aa
		if stableView then
			if f.tpfree and not _mv and not a3:GetFocusedTextBox() then
				pcall(function() a3.MouseBehavior=Enum.MouseBehavior.LockCenter end)
			end
			if X.tpOrbitYaw==nil or X.tpOrbitPitch==nil then
				local pitch,yaw=cf:ToOrientation()
				X.tpOrbitPitch=pitch
				X.tpOrbitYaw=yaw
			end
			local delta=X.tpMouseDelta or Vector2.zero
			X.tpMouseDelta=Vector2.zero
									if delta.Magnitude<0.001 then
				pcall(function() delta=a3:GetMouseDelta() end)
			end
			X.tpOrbitYaw=X.tpOrbitYaw-delta.X*0.004
			X.tpOrbitPitch=math.clamp(X.tpOrbitPitch-delta.Y*0.004,
				math.rad(-80),math.rad(80))
			viewCf=CFrame.fromOrientation(X.tpOrbitPitch,X.tpOrbitYaw,0)
		else
			X.tpMouseDelta=Vector2.zero
			X.tpOrbitYaw=nil
			X.tpOrbitPitch=nil
		end
		local ld=viewCf.LookVector
		local rd=viewCf.RightVector
																																																local push=1
		if wantFov<safeFov-0.001 then
			push=math.clamp(math.tan(math.rad(safeFov*0.5))/
				math.tan(math.rad(wantFov*0.5)),1,4)
		end
		local standoff=tp.d*push
		local rp=_tp_raycast_params
		table.clear(_tp_raycast_ignore)
		if ch then _tp_raycast_ignore[#_tp_raycast_ignore+1]=ch end
		if cm then _tp_raycast_ignore[#_tp_raycast_ignore+1]=cm end
		rp.FilterDescendantsInstances=_tp_raycast_ignore
																		local clear=workspace:Raycast(hp,-ld*standoff,rp)
		if clear then
			standoff=math.max((clear.Position-hp).Magnitude-0.3,0.5)
		end
		local lateral=f.tpfree and 0 or tp.s*(standoff/math.max(tp.d,0.01))
		if push>1.001 and not f.tpfree then
																																																local part=math.clamp(tonumber(f.tpshoulder) or 0.5,0,0.9)
			local reach=standoff*math.tan(math.rad(wantFov*0.5)*part)
			lateral=(tp.s>=0) and reach or -reach
		end
		local cp=hp-ld*standoff+rd*lateral
						local tr=workspace:Raycast(hp,cp-hp,rp)
		if tr then cp=tr.Position+(hp-cp).Unit*0.3 end
								local now=tick()
		if now>=_tp_focus_next then
			_tp_focus_next=now+0.125
			local focusResult=workspace:Raycast(hp,ld*tp.zmax,rp)
			local measured=focusResult and (focusResult.Position-hp).Magnitude or tp.zmax
			measured=math.clamp(measured,tp.zmin,tp.zmax)
			if math.abs(measured-_tp_focus_target)>=2 then
				_tp_focus_target=measured
			end
		end
		local focusDt=math.min(dt,1/30)
		local desiredStep=(_tp_focus_target-_tp_focus)*(1-math.exp(-8*focusDt))
		local maxStep=300*focusDt
		_tp_focus=_tp_focus+math.clamp(desiredStep,-maxStep,maxStep)
														local focus=f.tpfree and hp or (hp+ld*_tp_focus)
		if (focus-cp).Magnitude>0.05 then
			local placed=CFrame.lookAt(cp,focus,viewCf.UpVector)
			if placed.Position.X==placed.Position.X then
				cm.CFrame=placed
				X.tpCFrame=placed
				X.tpHold=true
				local overlay=X.customModelOverlays and X.customModelOverlays[lp]
				if overlay then
					pcall(X.updateCustomModelCameraFade,lp,overlay,placed.Position)
				end
			end
		end
		_wt=true
		_tp_active_last=true
	else
		X.setTpOrbitOwnership(cm,false)
		local stillThirdPerson=f.tp and not X.freecamOn and
			(not X.scopeActive or f.tpscope or f.tpnoscope)
		if not stillThirdPerson and X.customModelOverlays and
			X.customModelOverlays[lp] and X.restoreCustomPlayer then
			pcall(X.restoreCustomPlayer,lp)
		end
										if _wt or _vm_desc_connection or _tp_char_desc_connection or
			_viewmodels_hidden() then
			_restore_camera_viewmodels()
			_restore_tp_character()
			_wt=false
		end
		local exitEye=X.eyeCFrame
		local exitHead=ch and ch:FindFirstChild("Head")
		if exitEye and exitHead then
			exitEye=CFrame.lookAt(exitHead.Position,
				exitHead.Position+exitEye.LookVector,exitEye.UpVector)
		end
		if _tp_active_last and exitEye and cm and not X.freecamOn and
			_character_alive(ch,hm) then
			pcall(function() cm.CFrame=exitEye end)
		end
		X.tpHold=false
		X.tpCFrame=nil
		X.eyeCFrame=nil
		X.tpOrbitYaw=nil
		X.tpOrbitPitch=nil
		_tp_active_last=false
		_tp_focus=tp.z
		_tp_focus_target=tp.z
		_tp_focus_next=0
																if _wt or _vm_desc_connection or _tp_char_desc_connection or
			_viewmodels_hidden() then
			_restore_camera_viewmodels()
			_restore_tp_character()
			_wt=false
		end
	end
		X.step2(dt,ch,hm,rt)
end)

-- Run 2D projection from the late render signal. BloxStrike's spectate
-- controller updates its Scriptable camera outside the bound camera pipeline;
-- this connection is created afterwards and observes the displayed CFrame.
local espLateRender=a2.PreRender or a2.RenderStepped
if espLateRender then
	_connect(espLateRender,function()
		if _on and (f.e or _esp_enabled_last) then X.finalEspStep() end
	end)
end

-- Cascade is compiled once by the launcher and shared through its bridge. The
-- main script owns only its App instances; feature state remains in f/options.
function X.installCascadeUI()
	if _mobile or X.cascadeApp then
		return false
	end
	local bridgeAppearance=type(__javorBridge)=="table" and __javorBridge.Appearance or nil
	local latestTheme=type(bridgeAppearance)=="table" and bridgeAppearance.theme
		or (__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_THEME"))
	if type(latestTheme)=="string" and X.themes[latestTheme] then f.theme=latestTheme end
	local selectedBase,selectedAccent=tostring(f.theme or ""):match("^(%S+)%s+(.+)$")
	if selectedBase=="Dark" or selectedBase=="Light" then f.uibase=selectedBase end
	if selectedAccent then f.uiaccent=selectedAccent end
	local bootAppearance=type(bridgeAppearance)=="table" and bridgeAppearance
		or (__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_APPEARANCE"))
	if type(bootAppearance)=="table" then
		X.launcherSetupComplete=bootAppearance.setup_complete~=false
		f.uilaunchalways=bootAppearance.show_every_time==true
		X.menuStyle=bootAppearance.menu_style=="Legacy" and "Legacy" or "Cascade"
		f.uimenustyle=X.menuStyle
		f.uiscale=math.clamp(tonumber(bootAppearance.scale) or tonumber(f.uiscale) or 1,0.7,1.3)
		f.uialpha=math.clamp(tonumber(bootAppearance.transparency) or tonumber(f.uialpha) or 0,0,0.6)
		f.uiblur=bootAppearance.blur==true
		f.uishadow=bootAppearance.shadow~=false
	end
	local sharedLibrary=type(__javorBridge)=="table" and __javorBridge.UiLibrary or nil
	local Cascade=type(sharedLibrary)=="table" and sharedLibrary.Module or nil
	if type(sharedLibrary)~="table" or sharedLibrary.Name~="Cascade"
		or sharedLibrary.Version~=__javorCascadeVersion
		or type(Cascade)~="table" or type(Cascade.New)~="function" then
		X.log("ERROR","Cascade UI bridge is missing or incompatible")
		return false
	end

	X.legacyOptionBindButtons={}
	for key,button in pairs(X.optionBindButtons or {}) do
		X.legacyOptionBindButtons[key]=button
	end
	X.cascadeLibrary=Cascade
	X.cascadeControls={}
	X.cascadeBindButtons={}
	X.cascadeSyncing=false
	local legacyTheme={
		Blue="Dark Blue",Maple="Dark Orange",Ice="Light Blue",
		Violet="Dark Purple",Mono="Dark Graphite",Lime="Dark Green",
	}
	if legacyTheme[f.theme] then f.theme=legacyTheme[f.theme] end
	local themePresets={
		["Dark Red"]={base="Dark",accent="Red"},
		["Dark Blue"]={base="Dark",accent="Blue"},
		["Dark Graphite"]={base="Dark",accent="Graphite"},
		["Dark Purple"]={base="Dark",accent="Purple"},
		["Dark Green"]={base="Dark",accent="Green"},
		["Dark Orange"]={base="Dark",accent="Orange"},
		["Dark Pink"]={base="Dark",accent="Pink"},
		["Dark Yellow"]={base="Dark",accent="Yellow"},
		["Light Red"]={base="Light",accent="Red"},
		["Light Blue"]={base="Light",accent="Blue"},
		["Light Graphite"]={base="Light",accent="Graphite"},
		["Light Purple"]={base="Light",accent="Purple"},
		["Light Green"]={base="Light",accent="Green"},
		["Light Orange"]={base="Light",accent="Orange"},
		["Light Pink"]={base="Light",accent="Pink"},
		["Light Yellow"]={base="Light",accent="Yellow"},
	}
	local initial=themePresets[f.theme] or themePresets["Dark Red"]
	local App=Cascade.New({
		WindowPill=true,
		Theme=Cascade.Themes[initial.base],
		Accent=Cascade.Accents[initial.accent],
		DisplayOrder=10002,
	})
	X.cascadeApp=App
	local cascadeRoot=App.__instance or App
	X.own(cascadeRoot)
	-- Keep Cascade's complete tree under the parent selected by Cascade itself.
	-- Reparenting its internal Scale frame detached the visible window from the
	-- protected ScreenGui used by some executors, even though AbsoluteSize still
	-- reported a valid rectangle.
	pcall(function()
		cascadeRoot.Name="JavorMain"
		cascadeRoot.DisplayOrder=350
		cascadeRoot.Enabled=not __javorUiHeld()
	end)

	function X.cascadeApplyTheme()
		local app=X.cascadeApp
		local preset=themePresets[f.theme] or themePresets["Dark Red"]
		if not app or not preset then return end
		app.Theme=Cascade.Themes[preset.base]
		app.Accent=Cascade.Accents[preset.accent]
		_defer(function()
			if X.applyAlpha then pcall(X.applyAlpha) end
		end)
	end

	local Window=App:Window({
		Title="javor",
		Subtitle="bloxstrike  /  cascade",
		Searching=true,
		Draggable=true,
		Resizable=true,
		CanExit=false,
		CanMinimize=true,
		CanZoom=true,
		-- The main window is prepared behind the loader. Cascade's blur lives in
		-- Lighting, so disabling only its ScreenGui would still draw glass early.
		Dropshadow=not __javorUiHeld() and
			(type(bootAppearance)~="table" or bootAppearance.shadow~=false),
		UIBlur=not __javorUiHeld() and type(bootAppearance)=="table"
			and bootAppearance.blur==true,
		Size=UDim2.fromOffset(860,560),
	})
	X.cascadeWindow=Window
	local cascadeHost=Window.Structures and Window.Structures.Scale
		and Window.Structures.Scale.Parent
	local cascadeOriginalParent=cascadeRoot.Parent
	local function ensureCascadeVisible(force)
		if X.cascadeApp~=App or X.cascadeWindow~=Window then return end
		pcall(function()
			local held=not force and __javorUiHeld()
			local visible=not held and _mv==true
			-- Never split or migrate Cascade's instance tree after construction.
			-- Its own ProtectUI path is the same path used successfully by the loader.
			if cascadeRoot.Parent==nil and cascadeOriginalParent then
				cascadeRoot.Parent=cascadeOriginalParent
			end
			cascadeRoot.Enabled=not held
			cascadeRoot.DisplayOrder=350
			if cascadeHost then
				cascadeHost.Visible=visible
			end
			Window.Visible=visible
			local body=Window.Structures and Window.Structures.Body
			if body then body.Visible=visible end
			if visible and Window.Minimized==true then Window.Minimized=false end
			if visible then X.applyScale() end
			Window.UIBlur=visible and f.uiblur==true
			Window.Dropshadow=visible and f.uishadow~=false
		end)
	end
	X.ensureCascadeVisible=ensureCascadeVisible
	ensureCascadeVisible()
	_defer(ensureCascadeVisible)
	_delay(0.45,ensureCascadeVisible)
	_delay(1,ensureCascadeVisible)
	local cascadeWindowControls=Window.Structures and Window.Structures.WindowControls
	local cascadeZoomButton=cascadeWindowControls and cascadeWindowControls.Zoom
	if cascadeZoomButton and cascadeZoomButton.MouseButton1Click then
		cascadeZoomButton.MouseButton1Click:Connect(function()
			_defer(function()
				if X.cascadeWindow then X.applyScale() end
			end)
		end)
	end

	local function caption(value)
		value=tostring(value or "option")
		return string.gsub(value,"_"," ")
	end
	local function copyArray(source)
		local result={}
		for index,value in ipairs(source or {}) do result[index]=value end
		return result
	end
	local function sameArray(one,two)
		if type(one)~="table" or type(two)~="table" or #one~=#two then return false end
		for index,value in ipairs(one) do
			if two[index]~=value then return false end
		end
		return true
	end
	local function dynamicValues(def)
		local values={}
		if type(def.options)=="function" then
			local ok,result=pcall(def.options)
			if ok and type(result)=="table" then values=result end
		elseif type(def.values)=="table" then
			values=def.values
		end
		if #values==0 then values={def.empty or "none"} end
		return copyArray(values)
	end
	local function valuesFor(def)
		if def.kind=="dyn" then return dynamicValues(def) end
		if def.kind=="color" then return copyArray(X.paletteOrder or {}) end
		return copyArray(def.values or {})
	end
	local function currentValue(def)
		if def.kind=="dyn" and type(def.get)=="function" then
			local ok,value=pcall(def.get)
			if ok then return value end
		end
		return f[def.key]
	end
	local function snapNumber(def,value)
		value=tonumber(value) or tonumber(def.min) or 0
		local minimum=tonumber(def.min) or 0
		local maximum=tonumber(def.max) or 100
		local step=tonumber(def.step) or 1
		value=math.clamp(value,minimum,maximum)
		if step>0 then value=minimum+math.floor(((value-minimum)/step)+0.5)*step end
		return math.clamp(value,minimum,maximum)
	end
	local function changed(def,value)
		if X.cascadeSyncing then return end
		if def.kind=="num" then value=snapNumber(def,value) end
		if def.kind=="bool" and value==false and
			X.optionBindMode[def.key]=="Always" then
			-- An explicit click on the switch must always be able to turn a feature
			-- off; it also leaves Always so the mode cannot immediately fight it.
			X.optionBindMode[def.key]="Toggle"
			X.paintOptionBinds()
		end
		local previous=currentValue(def)
		if previous==value then return end
		if def.kind=="dyn" then
			if type(def.set)=="function" then pcall(def.set,value) end
		else
			f[def.key]=value
		end
		X.runtimeCacheUntil=0
		if def.onSet then
			local ok,err=pcall(def.onSet,value)
			if not ok then
				X.log("ERROR",tostring(def.key).." transition failed: "..tostring(err))
			end
		end
		-- Some feature callbacks intentionally normalise related state. Reflect the
		-- final model on the next scheduler turn, after the input event has finished.
		_defer(function()
			if not _unloaded and X.cascadeSync then X.cascadeSync() end
		end)
		if f.uilog then X.log("INFO",tostring(def.key).." = "..tostring(value)) end
	end
	local pendingChanges={}
	local pendingChangeOrder={}
	local changeFlushScheduled=false
	local function queueChanged(def,value,labelText,valueLabel)
		local key=def.key or def
		if pendingChanges[key]==nil then pendingChangeOrder[#pendingChangeOrder+1]=key end
		pendingChanges[key]={def=def,value=value,
			labelText=labelText,valueLabel=valueLabel}
		if changeFlushScheduled then return end
		changeFlushScheduled=true
		_defer(function()
			changeFlushScheduled=false
			local batch=pendingChanges
			local order=pendingChangeOrder
			pendingChanges={}
			pendingChangeOrder={}
			for _,key in ipairs(order) do
				local entry=batch[key]
				if entry.valueLabel and entry.labelText then
					X.setCascadeStructureText(entry.valueLabel,entry.labelText)
				end
				changed(entry.def,entry.value)
			end
		end)
	end
	local function describe(def)
		local hint=def.hint
		if def.kind=="num" and def.unit and def.unit~="" then
			hint=(hint and (hint.."  ·  ") or "").."unit: "..caption(def.unit)
		end
		return hint
	end
	local function titledRow(form,title,subtitle,searchIndex)
		local row=form:Row({SearchIndex=searchIndex or (tostring(title).." "..tostring(subtitle or ""))})
		row:Left():TitleStack({Title=caption(title)})
		return row
	end
	local function remember(def,control,kind,values,valueLabel)
		if def.key and control then
			X.cascadeControls[def.key]={
				def=def,control=control,kind=kind or def.kind,values=values,
				valueLabel=valueLabel,
				modelValue=currentValue(def),
			}
		end
		return control
	end
	local function numberText(def,value)
		value=snapNumber(def,value)
		if def.key=="uiscale" or def.key=="uialpha" then
			return tostring(math.floor(value*100+0.5)).."%"
		end
		local step=tonumber(def.step) or 1
		if step>=1 then return string.format("%.0f",value) end
		if step>=0.1 then return string.format("%.1f",value) end
		return string.format("%.2f",value)
	end
	local function addInlineBind(row,def)
		if type(def.key)~="string" or def.kind~="bool"
			or not X.activationEligible[def.key] then return end
		local modes={"Toggle","Hold","Always"}
		local currentMode=X.optionBindMode[def.key] or "Toggle"
		local modeControl
		modeControl=row:Right():PullDownButton({
			Options=modes,Value=table.find(modes,currentMode) or 1,Label=currentMode,
			ValueChanged=function(self,index)
				local mode=self.Options and self.Options[index] or "Toggle"
				_defer(function()
					local label=self.Structures and self.Structures.CurrentTab
					X.setCascadeStructureText(label,mode)
					X.setOptionBindMode(def.key,mode)
				end)
			end,
		})
		X.optionBindModeControls[def.key]=modeControl
		local button
		button=row:Right():Button({
			Label=X.optionBindCaption(def.key),State="Secondary",
			Size=UDim2.fromOffset(70,23),
			Pushed=function()
				X.bindWaiting=nil
				X.optionBindWaiting=(X.optionBindWaiting==def.key) and nil or def.key
				X.paintOptionBinds()
			end,
		})
		X.optionBindButtons[def.key]=button
	end
	local function buildControl(form,def)
		local row=titledRow(form,def.label or def.key,describe(def),
			tostring(def.label or def.key).." "..tostring(def.hint or ""))
		if def.kind=="bool" then
			addInlineBind(row,def)
			return remember(def,row:Right():Toggle({
				Value=f[def.key]==true,
				ValueChanged=function(_,value) queueChanged(def,value==true) end,
			}),"bool")
		elseif def.kind=="num" then
			local initial=snapNumber(def,currentValue(def))
			local valueLabel=row:Right():Label({
				Text=numberText(def,initial),TextSize=13,
				TextXAlignment=Enum.TextXAlignment.Right,
				Size=UDim2.fromOffset(58,23),
			})
			local slider=row:Right():Slider({
				Minimum=tonumber(def.min) or 0,
				Maximum=tonumber(def.max) or 100,
				Value=initial,
				ValueChanged=function(_,value)
					queueChanged(def,value,numberText(def,value),valueLabel)
				end,
			})
			return remember(def,slider,"num",nil,valueLabel)
		elseif def.kind=="list" or def.kind=="color" or def.kind=="dyn" then
			local values=valuesFor(def)
			if #values==0 then values={"none"} end
			local selected=table.find(values,currentValue(def)) or 1
			local popup=row:Right():PullDownButton({
				Options=values,
				Value=selected,
				Label=caption(values[selected]),
				ValueChanged=function(self,index)
					local value=self.Options and self.Options[index]
					if value~=nil then
						local label=self.Structures and self.Structures.CurrentTab
						queueChanged(def,value,caption(value),label)
					end
				end,
			})
			return remember(def,popup,def.kind,copyArray(values))
		elseif def.kind=="action" then
			addInlineBind(row,def)
			return row:Right():Button({
				Label=def.buttonLabel or "Run",State="Primary",
				Pushed=function()
					if type(def.run)=="function" then
						_defer(function()
							local ok,err=pcall(def.run)
							if not ok then X.log("ERROR",tostring(def.key)..": "..tostring(err)) end
						end)
					end
				end,
			})
		end
	end
	local function addButton(row,label,state,callback)
		return row:Right():Button({Label=label,State=state or "Secondary",
			Pushed=function() _defer(callback) end})
	end
	local configName=X.configSelected or "default"
	local configJson=""
	local function buildConfigTools(form)
		local saved=X.listConfigs()
		local empty=#saved==0
		local pickerOptions=empty and {"No saved configs"} or saved
		local selectedIndex=table.find(saved,configName) or 1
		local pickerRow=titledRow(form,"saved config","selecting a profile applies it immediately")
		local configPicker
		local nameField
		local autoToggle
		local syncingPicker=false
		local syncingAuto=false
		configPicker=pickerRow:Right():PullDownButton({
			Options=pickerOptions,Value=selectedIndex,
			Label=empty and "No saved configs" or pickerOptions[selectedIndex],
			ValueChanged=function(self,index)
				if syncingPicker or empty then return end
				local selected=self.Options and self.Options[index]
				if not selected then return end
				_defer(function()
					configName=X.configName(selected)
					X.configSelected=configName
					local label=self.Structures and self.Structures.CurrentTab
					X.setCascadeStructureText(label,configName)
					if nameField then pcall(function() nameField.Value=configName end) end
					X.loadConfig(configName)
				end)
			end,
		})
		addButton(pickerRow,"Delete","Destructive",function()
			if empty then return end
			X.deleteConfig(configName)
		end)
		local nameRow=titledRow(form,"save current as","create or overwrite a local profile")
		nameField=nameRow:Right():TextField({
			Value=configName,Placeholder="default",
			ValueChanged=function(_,value)
				configName=X.configName(value)
				X.configSelected=configName
			end,
		})
		addButton(nameRow,"Save","Primary",function()
			if X.saveConfig(configName) and X.cascadeRefreshConfigs then
				X.cascadeRefreshConfigs()
			end
		end)
		local autoRow=titledRow(form,"load on startup","automatically apply the selected profile next launch")
		autoToggle=autoRow:Right():Toggle({
			Value=X.getAutoConfig()==X.configName(configName),
			ValueChanged=function(_,value)
				if syncingAuto then return end
				_defer(function() X.setAutoConfig(value and configName or nil) end)
			end,
		})
		local function refreshChoices()
			saved=X.listConfigs()
			empty=#saved==0
			pickerOptions=empty and {"No saved configs"} or saved
			syncingPicker=true
			configPicker.Options=pickerOptions
			configName=X.configName(X.configSelected or configName)
			if not empty and not table.find(saved,configName) then
				configName=pickerOptions[1]
				X.configSelected=configName
			end
			local index=table.find(saved,configName) or 1
			local pickerLabel=configPicker.Structures and configPicker.Structures.CurrentTab
			X.setCascadeStructureText(pickerLabel,
				empty and "No saved configs" or pickerOptions[index])
			if configPicker.Value~=index then configPicker.Value=index end
			syncingPicker=false
			if nameField.Value~=configName then nameField.Value=configName end
			local auto=X.getAutoConfig()
			syncingAuto=true
			autoToggle.Value=auto==configName
			syncingAuto=false
		end
		X.cascadeRefreshConfigs=refreshChoices
		local jsonRow=titledRow(form,"import JSON","paste JSON or a filesystem path; it is saved and applied")
		X.cascadeJsonField=jsonRow:Right():TextField({
			Value=configJson,Placeholder="Paste JSON or file path",
			ValueChanged=function(_,value)
				configJson=tostring(value or "")
				X.cascadeJsonText=configJson
			end,
		})
		addButton(jsonRow,"Import","Secondary",function()
			X.importExternalConfig(X.cascadeJsonText or configJson,configName)
		end)
		refreshChoices()
	end
	local function buildSystemBindTools(form)
		for _,bind in ipairs(X.binds or {}) do
			local row=titledRow(form,bind.label,bind.hint)
			local button
			button=row:Right():Button({
				Label=X.bindCaption(bind.id),State="Secondary",
				Size=UDim2.fromOffset(112,23),
				Pushed=function()
					X.optionBindWaiting=nil
					X.bindWaiting=(X.bindWaiting==bind.id) and nil or bind.id
					X.paintBinds()
				end,
			})
			X.cascadeBindButtons[bind.id]=button
		end
		local clearRow=titledRow(form,"clear all binds","remove system and feature binds")
		addButton(clearRow,"Clear all","Secondary",function()
			for _,bind in ipairs(X.binds or {}) do X.bindKey[bind.id]="" end
			X.menuDefaultSetActive=false
			for key in pairs(X.optionBindKey or {}) do X.optionBindKey[key]="" end
			for key in pairs(X.optionBindMode or {}) do X.setOptionBindMode(key,"Toggle") end
			X.bindWaiting=nil
			X.optionBindWaiting=nil
			X.paintBinds()
		end)
	end
	local categories={
		{label="combat",icon="scope",ids={"aimbot","trigger","weapon"}},
		{label="rage",icon="bolt",ids={"rage"}},
		{label="visuals",icon="eye",ids={"esp","radar","entities"}},
		{label="world",icon="globe",ids={"nades","effects","studio"}},
		{label="movement",icon="figureRun",ids={"movement"}},
		{label="camera",icon="camera",ids={"camera"}},
		{label="skins",icon="paintbrush",ids={"skins"}},
		{label="settings",icon="gear",ids={"config"}},
	}
	local sidebar=Window:Section({Title="JAVOR",Disclosure=false,Expanded=true})
	local tabsByModule={}
	for index,category in ipairs(categories) do
		local tab=sidebar:Tab({
			Title=category.label,
			Icon=Cascade.Symbols[category.icon],
			Selected=index==1,
		})
		category.tab=tab
		for _,moduleId in ipairs(category.ids) do tabsByModule[moduleId]=tab end
		local activeId=category.ids[1]
		local tabBody=tab.Structures and tab.Structures.Body
		if tabBody and tabBody.MouseButton1Click then
			tabBody.MouseButton1Click:Connect(function()
				_defer(function()
					X.active=activeId
					if activeId~="skins" and X.skinPreviewPanel and X.hideSkinPreview then
						X.hideSkinPreview()
					end
				end)
			end)
		end
		if index==1 then X.active=activeId end
	end
	for _,module in ipairs(X.modules) do
		local tab=tabsByModule[module.id]
		if tab then
			for _,group in ipairs(module.groups or {}) do
				local merged=module.id~="movement" and module.id~="camera" and
					module.id~="skins" and module.id~="config"
				local title=merged and (caption(module.label).."  /  "..caption(group.title))
					or caption(group.title)
				local pageSection=tab:PageSection({Title=title,Subtitle=group.note or group.hint})
				local form=pageSection:Form()
				for _,def in ipairs(group.rows or {}) do buildControl(form,def) end
				if group.title=="configs" then
					buildConfigTools(form)
				elseif group.title=="keys" then
					buildSystemBindTools(form)
				elseif group.title=="messages" then
					titledRow(form,"runtime log","messages remain available in the executor console")
				elseif group.title=="interface" then
					local unloadRow=titledRow(form,"session","remove Javor and restore changed state")
					addButton(unloadRow,"Unload","Destructive",function()
						if X.unloadNow then _defer(X.unloadNow) end
					end)
				end
			end
		end
	end
	-- Cascade's stock search only inspects the currently mounted page. Route a
	-- query through the complete module index first, then let Cascade filter the
	-- matching category normally.
	local cascadeSearch=Window.Structures and Window.Structures.Titlebar
		and Window.Structures.Titlebar.SearchField
		and Window.Structures.Titlebar.SearchField.Field
	if cascadeSearch then
		local routingSearch=false
		local routePending=false
		local function repairSearchLayout()
			local content=Window.Structures and Window.Structures.Content
			local scrolling=content and content:FindFirstChildOfClass("ScrollingFrame")
			if not scrolling then return end
			for _,item in ipairs(scrolling:GetDescendants()) do
				if item:IsA("GuiObject") and item.Visible and
					type(item:GetAttribute("SearchIndex"))=="string" then
					item.AutomaticSize=Enum.AutomaticSize.Y
					local parent=item.Parent
					local depth=0
					while parent and parent~=scrolling and depth<4 do
						if parent:IsA("GuiObject") then
							parent.AutomaticSize=Enum.AutomaticSize.Y
							parent.ClipsDescendants=false
						end
						parent=parent.Parent
						depth+=1
					end
				end
			end
			scrolling.AutomaticCanvasSize=Enum.AutomaticSize.Y
			scrolling.CanvasPosition=Vector2.zero
		end
		cascadeSearch:GetPropertyChangedSignal("Text"):Connect(function()
			if routingSearch or routePending then return end
			local query=string.lower(tostring(cascadeSearch.Text or ""))
			if query=="" then return end
			routePending=true
			_defer(function()
				local ok,err=pcall(function()
					local targetCategory,targetModule
					for _,category in ipairs(categories) do
						for _,moduleId in ipairs(category.ids) do
							local module=X.moduleById(moduleId)
							if module and X.moduleMatches(module,query)>0 then
								if category.tab and category.tab.Selected==true then
									targetCategory,targetModule=category,module
									break
								elseif not targetCategory then
									targetCategory,targetModule=category,module
								end
							end
						end
						if targetCategory and targetCategory.tab.Selected==true then break end
					end
					if not targetCategory or not targetCategory.tab then return end
					if targetCategory.tab.Selected==true then
						repairSearchLayout()
						return
					end
					routingSearch=true
					-- Re-applying the query after the tab transition makes Cascade rebuild
					-- visibility from the newly mounted page rather than the previous one.
					cascadeSearch.Text=""
					targetCategory.tab.Selected=true
					X.active=targetModule and targetModule.id or targetCategory.ids[1]
					cascadeSearch.Text=query
					routingSearch=false
					repairSearchLayout()
				end)
				routingSearch=false
				routePending=false
				if not ok and X.log then X.log("ERROR","search failed: "..tostring(err)) end
			end)
		end)
	end

	function X.closeCascadeBugReport()
		local app=X.cascadeBugReportApp
		X.cascadeBugReportApp=nil
		if not app then return end
		local root=app.__instance or app
		if typeof(root)=="Instance" then pcall(function() root:Destroy() end) end
	end
	function X.openCascadeBugReport()
		X.closeCascadeBugReport()
		if X.queueBugReportTelemetry then X.queueBugReportTelemetry() end
		local preset=themePresets[f.theme] or themePresets["Dark Red"]
		local ReportApp=Cascade.New({
			WindowPill=false,
			Theme=Cascade.Themes[preset.base],
			Accent=Cascade.Accents[preset.accent],
		})
		X.cascadeBugReportApp=ReportApp
		local reportRoot=ReportApp.__instance or ReportApp
		X.own(reportRoot)
		pcall(function()
			reportRoot.Name="JavorBugReport"
			reportRoot.DisplayOrder=700
			reportRoot.Enabled=true
		end)
		local ReportWindow=ReportApp:Window({
			Title="Report a bug",
			Searching=false,Draggable=true,Resizable=false,
			CanExit=true,CanMinimize=false,CanZoom=false,
			Dropshadow=true,UIBlur=true,Size=UDim2.fromOffset(540,330),
		})
		local section=ReportWindow:Section({Title="JAVOR",Disclosure=false,Expanded=true})
		local tab=section:Tab({Title="Bug report",Icon=Cascade.Symbols.ladybug,Selected=true})
		local page=tab:PageSection({Title=""})
		local form=page:Form()
		local copyRow=form:Row({SearchIndex="copy work data script diagnostics"})
		copyRow:Left():Label({Text="Work data",TextSize=14})
		copyRow:Right():Button({Label="COPY WORK DATA OF SCRIPT",State="Primary",
			Pushed=function()
				_defer(function()
					local ok=X.copyWorkData and X.copyWorkData()
					ReportApp:Notification({App="JAVOR",Title=ok and "Work data copied" or "Copy failed",
						Subtitle=ok and "Paste it into the report form." or "Clipboard API is unavailable.",
						Duration=4})
				end)
			end})
		local spectateRow=form:Row({SearchIndex="copy spectate diagnostic player models"})
		spectateRow:Left():Label({Text="Spectate data",TextSize=14})
		spectateRow:Right():Button({Label="COPY SPECTATE DATA",State="Primary",
			Pushed=function()
				_defer(function()
					local ok=X.copySpectateDiagnostics and X.copySpectateDiagnostics()
					ReportApp:Notification({App="JAVOR",
						Title=ok and "Spectate data copied" or "Copy failed",
						Subtitle=ok and "Send the copied JSON for analysis."
							or "Clipboard API is unavailable.",Duration=4})
				end)
			end})
		local linkRow=form:Row({SearchIndex="copy report link google form"})
		linkRow:Left():Label({Text="Google Form",TextSize=14})
		linkRow:Right():Button({Label="Copy report link",State="Secondary",
			Pushed=function() _defer(X.copyReportLink) end})
		return true
	end

	function X.cascadeSync()
		if not X.cascadeApp or X.cascadeSyncing then return end
		X.cascadeSyncing=true
		local firstError
		for key,record in pairs(X.cascadeControls) do
			local ok,err=pcall(function()
				local def,control=record.def,record.control
				local optionsChanged=false
				if record.kind=="dyn" then
					local values=valuesFor(def)
					if not sameArray(values,record.values) then
						record.values=copyArray(values)
						control.Options=values
						optionsChanged=true
					end
				end
				local wanted=currentValue(def)
				if record.kind=="bool" then
					wanted=wanted==true
					if control.Value~=wanted then control.Value=wanted end
				elseif record.kind=="num" then
					wanted=snapNumber(def,wanted)
					if control.Value~=wanted then control.Value=wanted end
					if record.valueLabel then record.valueLabel.Text=numberText(def,wanted) end
				else
					-- Push a selection into the control only when its backing model changed
					-- externally (for example after loading a config).
					if optionsChanged or record.modelValue~=wanted then
						record.modelValue=wanted
						local index=table.find(record.values or {},wanted) or 1
						local label=control.Structures and control.Structures.CurrentTab
						X.setCascadeStructureText(label,
							caption((record.values or {})[index] or wanted or "none"))
						if control.Value~=index then control.Value=index end
					end
				end
			end)
			if not ok and not firstError then
				firstError=tostring(key)..": "..tostring(err)
			end
		end
		-- Never leave the input guard latched because one stale/dynamic control failed.
		X.cascadeSyncing=false
		if firstError and firstError~=X.cascadeLastSyncError then
			X.cascadeLastSyncError=firstError
			X.log("ERROR","interface sync failed: "..firstError)
		elseif not firstError then
			X.cascadeLastSyncError=nil
		end
		if X.cascadeWindow and X.cascadeWindow.Minimized~=true then
			local scale=X.cascadeWindow.Structures and X.cascadeWindow.Structures.Scale
			local wanted=X.cascadeWindow.Maximized==true and 1
				or math.clamp(tonumber(f.uiscale) or 1,0.7,1.3)
			if scale and math.abs((scale.Scale or 1)-wanted)>0.001 then scale.Scale=wanted end
		end
		if X.mark then X.mark.Visible=f.uiwater==true end
	end

	_mv=true
	X.cascadeApplyTheme()
	X.applyScale()
	X.applyAlpha()
	X.cascadeSync()
	ensureCascadeVisible()
	task.wait()
	ensureCascadeVisible()
	local visualBody=Window.Structures and Window.Structures.Body
	local visualSize=visualBody and visualBody.AbsoluteSize or Vector2.zero
	local visualPosition=visualBody and visualBody.AbsolutePosition or Vector2.zero
	local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.zero
	local onScreen=visualSize.X>100 and visualSize.Y>100
		and visualPosition.X<viewport.X and visualPosition.Y<viewport.Y
		and visualPosition.X+visualSize.X>0 and visualPosition.Y+visualSize.Y>0
	local held=__javorUiHeld()
	assert(cascadeRoot.Parent~=nil and cascadeHost
		and cascadeHost:IsDescendantOf(cascadeRoot) and visualBody
		and (held or (cascadeRoot.Enabled~=false and Window.Visible~=false
			and visualBody.Visible~=false and onScreen)),
		("Cascade visual state invalid: root=%s enabled=%s window=%s body=%s size=%.0fx%.0f pos=%.0f,%.0f viewport=%.0fx%.0f")
			:format(tostring(cascadeRoot.Parent),tostring(cascadeRoot.Enabled),
				tostring(Window.Visible),tostring(visualBody and visualBody.Visible),
				visualSize.X,visualSize.Y,visualPosition.X,visualPosition.Y,viewport.X,viewport.Y))
	-- Keep Legacy alive until the complete Cascade bridge is installed, so a
	-- late executor-specific failure can still fall back without reloading.
	local function applyBootAppearance()
		local currentAppearance=type(__javorBridge)=="table" and __javorBridge.Appearance or nil
		local themeName=type(currentAppearance)=="table" and currentAppearance.theme
			or (__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_THEME"))
		if type(themeName)=="string" and X.themes[themeName] then f.theme=themeName end
		local currentBase,currentAccent=tostring(f.theme or ""):match("^(%S+)%s+(.+)$")
		if currentBase=="Dark" or currentBase=="Light" then f.uibase=currentBase end
		if currentAccent then f.uiaccent=currentAccent end
		local appearance=type(currentAppearance)=="table" and currentAppearance
			or (__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_APPEARANCE"))
		if type(appearance)=="table" then
			X.launcherSetupComplete=appearance.setup_complete~=false
			f.uilaunchalways=appearance.show_every_time==true
			f.uiscale=math.clamp(tonumber(appearance.scale) or tonumber(f.uiscale) or 1,0.7,1.3)
			f.uialpha=math.clamp(tonumber(appearance.transparency) or tonumber(f.uialpha) or 0,0,0.6)
			f.uiblur=appearance.blur==true
			f.uishadow=appearance.shadow~=false
		end
		X.cascadeApplyTheme()
		X.applyScale()
		X.applyAlpha()
		if __javorUiHeld() then
			-- UIBlur is not a child-visibility effect; keep it explicitly dormant
			-- until the loader has been confirmed and released.
			pcall(function()
				X.cascadeWindow.UIBlur=false
				X.cascadeWindow.Dropshadow=false
			end)
		else
			X.applyWindowEffects()
		end
		X.cascadeSync()
	end
	X.mainApplyAppearance=applyBootAppearance
	X.mainReveal=function()
		if _unloaded then error("runtime already unloaded",0) end
		applyBootAppearance()
		_mv=true
		if g then g.Enabled=true end
		ensureCascadeVisible(true)
		return true
	end
	X.mainHide=function()
		if _unloaded then return false end
		_mv=false
		ensureCascadeVisible(true)
		X.applyWindowEffects()
		if X.updateMobileControls then X.updateMobileControls() end
		return true
	end
	local function loaderIsPresent()
		local roots={cascadeRoot.Parent,cascadeOriginalParent,lp:FindFirstChildOfClass("PlayerGui")}
		pcall(function() roots[#roots+1]=gethui() end)
		pcall(function() roots[#roots+1]=game:GetService("CoreGui") end)
		local checked={}
		for _,root in ipairs(roots) do
			if typeof(root)=="Instance" and not checked[root] then
				checked[root]=true
				local ok,found=pcall(root.FindFirstChild,root,"JavorLoader",true)
				if ok and found~=cascadeRoot and found and found:IsA("ScreenGui")
					and found.Enabled~=false then
					return true
				end
			end
		end
		return false
	end
	_spawn(function()
		local revision=-1
		local sawLoader=loaderIsPresent()
		while not _unloaded do
			if type(__javorBridge)=="table" then
				local nextRevision=tonumber(__javorBridge.Revision) or 0
				if nextRevision~=revision then
					revision=nextRevision
					pcall(applyBootAppearance)
				end
			end
			local loaderPresent=loaderIsPresent()
			if loaderPresent then
				sawLoader=true
			else
				local bridgeReleased=type(__javorBridge)=="table"
					and __javorBridge.Released==true
				if sawLoader or bridgeReleased or not __javorUiHeld() then break end
			end
			task.wait(0.05)
		end
		if not _unloaded then pcall(X.mainReveal) end
	end)
	pcall(X.log,"SUCCESS",held and "Cascade interface prepared behind loader"
		or "Cascade interface attached")
	if sl then
		sl:Destroy()
		sl=nil
		X.window=nil
		X.windowScale=nil
	end
	X.legacyOptionBindButtons=nil
	if X.mobileToggle then X.mobileToggle.Visible=false end
	if X.mobileAimButton then X.mobileAimButton.Visible=false end
	return true
end

local startupAppearance=type(__javorBridge)=="table" and __javorBridge.Appearance or
	(__javorEnv and rawget(__javorEnv,"__JAVOR_BOOT_APPEARANCE"))
X.menuStyle=type(startupAppearance)=="table" and
	(startupAppearance.menu_style=="Legacy" and "Legacy" or "Cascade") or
	(X.menuStyle or "Cascade")
if _mobile then
	-- Cascade's desktop window is intentionally not constructed on touch-only
	-- clients. Use the responsive legacy renderer and its floating MENU control.
	X.menuStyle="Legacy"
	f.uimenustyle="Legacy"
end
local cascadeStarted,cascadeReady=true,true
X.mainUiOwner={}
local function publishMainReveal()
	if type(__javorEnv)~="table" then return end
	X.mainRevealBridge=X.mainRevealBridge or function()
		if type(X)=="table" and type(X.mainReveal)=="function" then
			return X.mainReveal()
		end
		return false,"reveal unavailable"
	end
	X.mainToggleBridge=X.mainToggleBridge or function(forceVisible)
		if type(X)~="table" then return false,"runtime unavailable" end
		if forceVisible==true then
			if type(X.mainReveal)=="function" then
				local ok,result=pcall(X.mainReveal)
				if not ok then return false,tostring(result) end
				return result~=false
			end
			return false,"reveal unavailable"
		end
		if forceVisible==false then
			if type(X.mainHide)=="function" then
				local ok,result=pcall(X.mainHide)
				if not ok then return false,tostring(result) end
				return result~=false
			end
			return false,"hide unavailable"
		end
		if type(X.toggleMenu)=="function" then
			X.toggleMenu()
			return true
		end
		return false,"toggle unavailable"
	end
	rawset(__javorEnv,"__JAVOR_MAIN_REVEAL",X.mainRevealBridge)
	rawset(__javorEnv,"__JAVOR_MAIN_TOGGLE",X.mainToggleBridge)
	rawset(__javorEnv,"__JAVOR_MAIN_UI_OWNER",X.mainUiOwner)
end
local function attachLegacyInterface(reason)
	X.menuStyle="Legacy"
	f.uimenustyle="Legacy"
	local function revealLegacy()
		if _unloaded then error("runtime already unloaded",0) end
		_mv=true
		if g then
			if g.Parent==nil then
				local playerGui=lp and lp:FindFirstChildOfClass("PlayerGui")
				if playerGui then pcall(function() g.Parent=playerGui end) end
			end
			pcall(function()
				g.ResetOnSpawn=false
				g.IgnoreGuiInset=true
				g.DisplayOrder=10000
				g.Enabled=true
			end)
		end
		if sl then
			pcall(function()
				if g and sl.Parent~=g then sl.Parent=g end
				local camera=workspace.CurrentCamera
				local viewport=camera and camera.ViewportSize or Vector2.zero
				local size=sl.AbsoluteSize
				local position=sl.AbsolutePosition
				local offscreen=viewport.X>0 and viewport.Y>0 and
					(position.X+size.X<24 or position.Y+size.Y<24 or
					 position.X>viewport.X-24 or position.Y>viewport.Y-24)
				if offscreen then
					sl.AnchorPoint=Vector2.new(0.5,0.5)
					sl.Position=UDim2.fromScale(0.5,0.5)
				end
				sl.Visible=true
			end)
		end
		if X.applyScale then pcall(X.applyScale) end
		if X.updateMobileControls then pcall(X.updateMobileControls) end
		if _mobile and X.mobileToggle then
			pcall(function()
				local externalDock=X.externalMenuDock()
				X.mobileToggle.Active=not externalDock
				X.mobileToggle.Visible=not externalDock
				X.mobileToggle.ZIndex=120
			end)
		end
		return g~=nil and g.Parent~=nil and g.Enabled~=false
	end
	X.mainReveal=revealLegacy
	X.mainHide=function()
		if _unloaded then return false end
		_mv=false
		if sl then pcall(function() sl.Visible=false end) end
		if X.updateMobileControls then pcall(X.updateMobileControls) end
		return true
	end
	publishMainReveal()
	_spawn(function()
		while _on and __javorUiHeld() do task.wait(0.05) end
		if _on and not _unloaded then
			for _,delaySeconds in ipairs(_mobile and {0,0.12,0.35,0.8,1.5,3}
				or {0,0.15,0.45}) do
				if delaySeconds>0 then task.wait(delaySeconds) end
				if _unloaded or __javorUiHeld() then break end
				local ok,visible=pcall(X.mainReveal)
				if ok and visible and not _mobile then break end
			end
		end
	end)
	X.log(reason and "WARNING" or "SUCCESS",reason and
		("Cascade unavailable; Legacy fallback attached: "..tostring(reason)) or
		(_mobile and "Mobile interface attached" or
			"Legacy interface selected by launcher"))
end
if X.menuStyle=="Legacy" then
	attachLegacyInterface()
else
	cascadeStarted,cascadeReady=pcall(X.installCascadeUI)
	if not cascadeStarted or cascadeReady~=true then
		local fallbackReason=cascadeStarted and "interface returned unavailable"
			or tostring(cascadeReady)
		pcall(function()
			local app=X.cascadeApp
			local root=app and (app.__instance or app)
			if root and root.Destroy then root:Destroy() end
		end)
		X.cascadeApp=nil
		X.cascadeWindow=nil
		X.cascadeLibrary=nil
		X.cascadeControls=nil
		X.cascadeBindButtons={}
		X.cascadeJsonField=nil
		X.cascadeRefreshConfigs=nil
		X.cascadeApplyTheme=nil
		X.ensureCascadeVisible=nil
		X.openCascadeBugReport=nil
		X.closeCascadeBugReport=nil
		if X.legacyOptionBindButtons then
			X.optionBindButtons=X.legacyOptionBindButtons
		end
		X.legacyOptionBindButtons=nil
		X.optionBindModeControls={}
		attachLegacyInterface(fallbackReason)
		cascadeStarted,cascadeReady=true,true
	end
end
-- Publish the control bridge for both renderers. Previously only the Legacy
-- fallback registered it, leaving the loader unable to recover a hidden
-- Cascade window even though the main chunk had completed successfully.
publishMainReveal()
if __javorEnv then
	rawset(__javorEnv,"__JAVOR_MAIN_UI_OWNER",X.mainUiOwner)
	rawset(__javorEnv,"__JAVOR_MAIN_UI_READY",true)
	rawset(__javorEnv,"__JAVOR_MAIN_UI_ERROR",nil)
end

X.maskPropertyReads=false
if X.maskPropertyReads then M.installPropertyOverrides() end
_spawn(function()
				local claimed={}
	for _,bind in ipairs(X.binds or {}) do
		local bound=X.bindKey and X.bindKey[bind.id]
		if type(bound)=="string" and bound~="" then
			if claimed[bound] then X.bindKey[bind.id]="" else claimed[bound]=true end
		end
	end
	if X.menuDefaultSetActive then
		for bound in pairs(X.menuDefaultKeys or {}) do claimed[bound]=true end
	end
	local optionKeys={}
	for key in pairs(X.optionBindKey or {}) do optionKeys[#optionKeys+1]=key end
	table.sort(optionKeys)
	for _,key in ipairs(optionKeys) do
		local bound=X.optionBindKey[key]
		if type(bound)=="string" and bound~="" then
			if claimed[bound] then X.optionBindKey[key]="" else claimed[bound]=true end
		end
	end
end)
return {
	__javor_main_contract="cascade-v95",
	__javor_main_ui_ready=cascadeStarted and cascadeReady==true,
	__javor_main_ui_error=cascadeStarted
		and (cascadeReady==true and nil or "Cascade interface returned unavailable")
		or tostring(cascadeReady),
	}
	end
	local environmentBase=type(__javorChunkEnv)=="table" and __javorChunkEnv
		or (type(__javorEnv)=="table" and __javorEnv or _G)
	local environmentSetter=type(setfenv)=="function" and setfenv or nil
	if environmentSetter and type(environmentBase)=="table" then
		local isolated=setmetatable({}, {__index=environmentBase})
		local applied=pcall(environmentSetter,__javorBody,isolated)
		if applied then __javorRuntimeEnvironment=isolated end
	end
	return __javorBody()
end)
if __javorEnv and rawget(__javorEnv,__javorStartingKey)==__javorStartingToken then
	rawset(__javorEnv,__javorStartingKey,nil)
end
if not __javorMainOk then
	if type(__javorEmergencyCleanup)=="function" then pcall(__javorEmergencyCleanup) end
	if __javorEnv then
		rawset(__javorEnv,"__JAVOR_MAIN_UI_READY",false)
		rawset(__javorEnv,"__JAVOR_MAIN_UI_ERROR",tostring(__javorMainStatus))
	end
	error(__javorMainStatus,0)
end
return __javorMainStatus

