local loadstring = dofile("Loadstring.lua")

--player as input, lua source, load a lua for it (allows for hooks and commands to be added)
local function LuaInLua_Run(player, src)
	local chunk, msg = loadstring(src)
	
	if chunk
		chunk()
	else
		error(msg)
	end
end

rawset(_G, "LuaInLua_Run", LuaInLua_Run)

COM_AddCommand("runlua", function(player, ...)
	LuaInLua_Run(player, table.concat({...}, " "))
end, takis_locallyloading and COM_LOCAL or COM_ADMIN)

--tests
LuaInLua_Run(nil, [[print(a&1)]])--()
LuaInLua_Run(nil, [[local a = 4 a = $ + 1 print(a)]])--()