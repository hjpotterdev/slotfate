-- 회귀 테스트가 구현되기 전에는 성공을 보고하지 않는다.
local cases = {
    "test_slot.lua",
    "test_human.lua",
    "test_angel.lua",
    "test_isolation.lua",
    "test_progression.lua",
    "test_integration.lua",
}

local pending = 0
for _, filename in ipairs(cases) do
    local case = dofile("tests/" .. filename)
    if type(case) ~= "table" or case.status ~= "implemented" or type(case.run) ~= "function" then
        io.stderr:write("PENDING " .. filename .. "\n")
        pending = pending + 1
    else
        local ok, err = pcall(case.run)
        if not ok then
            io.stderr:write("FAIL " .. filename .. ": " .. tostring(err) .. "\n")
            pending = pending + 1
        else
            io.write("PASS " .. filename .. "\n")
        end
    end
end

if pending > 0 then
    io.stderr:write(tostring(pending) .. " test(s) pending or failed\n")
    os.exit(1)
end
io.write("All tests passed\n")
