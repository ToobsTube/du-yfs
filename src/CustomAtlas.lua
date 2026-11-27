-- Lets the user pick which atlas YFS loads, via the "Edit Lua Parameters" menu.
-- Must be required before universe/Universe, which does require("atlas").
-- A file in autoconf/custom/ (e.g. "myAtlas" for autoconf/custom/myAtlas.lua) is put
-- in package.loaded["atlas"] so that require returns it instead of the game's atlas.

CustomAtlas = "atlas" --export: Atlas file to load (atlas = game default, or a file name in autoconf/custom/)

local name = tostring(CustomAtlas or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("%.lua$", "")

if name ~= "" and name ~= "atlas" then
    local candidates = { name }
    if not name:find("/", 1, true) then
        table.insert(candidates, 1, "autoconf/custom/" .. name)
    end

    local loaded = false
    for _, path in ipairs(candidates) do
        local ok, res = pcall(require, path)
        if ok and type(res) == "table" and type(res[0]) == "table" then
            package.loaded["atlas"] = res
            system.print("[YFS] Loaded custom atlas: " .. path)
            loaded = true
            break
        end
    end

    if not loaded then
        system.print("[YFS] WARNING: Custom atlas '" .. name .. "' not found or invalid, using default atlas")
    end
end
