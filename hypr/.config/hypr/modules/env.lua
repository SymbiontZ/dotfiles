local home = os.getenv("HOME")
local path = os.getenv("PATH") or ""
local bin  = home .. "/.local/bin"

-- Adds bin it if not loaded
if not path:find(bin, 1, true) then
    hl.env("PATH", bin .. ":" .. path)
end
