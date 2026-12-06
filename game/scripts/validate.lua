-- game/에서 실행: lua scripts/validate.lua
local required = {
    "AGENTS.md", "README.md", "CHANGELOG.md", ".gitignore",
    "docs/GAME_DESIGN.md", "docs/DEMO_TUTORIAL.md", "docs/DATA_DESIGN.md",
    "docs/BALANCE.md", "docs/DEVELOPMENT_LOG.md", "docs/KNOWN_ISSUES.md",
    "systems/.gitkeep", "states/.gitkeep", "data/.gitkeep",
    "ui/.gitkeep", "assets/.gitkeep",
    "tests/run.lua", "tests/test_slot.lua", "tests/test_human.lua",
    "tests/test_angel.lua", "tests/test_isolation.lua",
    "tests/test_progression.lua", "tests/test_integration.lua",
    "scripts/validate.lua",
}

local missing = 0
for _, path in ipairs(required) do
    local file = io.open(path, "rb")
    if file then
        file:close()
    else
        io.stderr:write("MISSING " .. path .. "\n")
        missing = missing + 1
    end
end

if missing > 0 then
    os.exit(1)
end
io.write("Project structure OK (" .. #required .. " files). Gameplay and data validation are not implemented.\n")
