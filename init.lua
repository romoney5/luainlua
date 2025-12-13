local loadstring = dofile("Loadstring.lua")

--player as input, lua source, load a lua for it (allows for hooks and commands to be added)
local function LuaInLua_Run(player, src, loading)
	local chunk, msg = loadstring(src)
	
	if chunk
		chunk()
	else
		error(msg)
	end
end

rawset(_G, "LuaInLua_Run", LuaInLua_Run)

-- run(nil, [[
--   local my_var = leveltime
--   print(my_var)
-- ]])

-- print(loadstring, loadstring([[print("ep")]]))

-- loadstring([[print("ep")]])()
-- run(nil, "print(67)") --but can it do math?

COM_AddCommand("runlua", run, takis_locallyloading and COM_LOCAL or COM_ADMIN)
run(nil, [[print(a&1)]])--()
run(nil, [[local a = 4 a = $ + 1 print(a)]])--()