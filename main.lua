local config = require("config")
local events = require("events")
local endings = require("endings")

local fonts = {}
local state = "ready"
local age
local stats
local grid
local activeEvent
local resultMessage
local lifeRecord
local ending
local spinTimer
local spinTick
local matchedSymbols

local function clamp(value)
    return math.max(0, math.min(100, value))
end

local function resetGame()
    age = config.life.startAge
    stats = {}
    for key, data in pairs(config.stats) do
        stats[key] = data.initial
    end
    grid = {}
    for i = 1, 9 do grid[i] = "행운" end
    activeEvent = nil
    resultMessage = nil
    lifeRecord = {}
    ending = nil
    matchedSymbols = {}
    spinTimer = 0
    spinTick = 0
    state = "ready"
end

local function randomSymbol()
    local symbols = config.slots.symbols
    return symbols[love.math.random(1, #symbols)]
end

local function findMatches()
    local lines = {
        {1, 2, 3}, {4, 5, 6}, {7, 8, 9},
        {1, 4, 7}, {2, 5, 8}, {3, 6, 9},
        {1, 5, 9}, {3, 5, 7}
    }
    local matches = {}
    for _, line in ipairs(lines) do
        local a, b, c = grid[line[1]], grid[line[2]], grid[line[3]]
        if a == b and b == c then
            matches[a] = true
        end
    end
    return matches
end

local function chooseEvent()
    local matches = findMatches()
    matchedSymbols = {}
    for symbol in pairs(matches) do table.insert(matchedSymbols, symbol) end

    local candidates = {}
    for _, event in ipairs(events) do
        if age >= event.minAge and age <= event.maxAge then
            if event.symbol == "일반" then
                table.insert(candidates, event)
            else
                for _, symbol in ipairs(matchedSymbols) do
                    if event.symbol == symbol then table.insert(candidates, event) end
                end
            end
        end
    end

    if #candidates == 0 then
        for _, event in ipairs(events) do
            if event.symbol == "일반" and age >= event.minAge and age <= event.maxAge then
                table.insert(candidates, event)
            end
        end
    end

    activeEvent = candidates[love.math.random(1, #candidates)]
end

local function determineEnding()
    table.sort(endings, function(a, b) return a.priority > b.priority end)
    for _, endingData in ipairs(endings) do
        if endingData.condition(stats) then
            ending = endingData
            state = "ending"
            return
        end
    end
end

local function startSpin()
    if state ~= "ready" then return end
    state = "spinning"
    spinTimer = config.slots.spinDuration
    spinTick = 0
end

local function makeChoice(choiceIndex)
    if state ~= "event" or not activeEvent then return end
    local choice = activeEvent.choices[choiceIndex]
    for key, amount in pairs(choice.effects) do
        stats[key] = clamp(stats[key] + amount)
    end

    resultMessage = choice.result
    table.insert(lifeRecord, 1, {
        age = age,
        title = activeEvent.title,
        choice = choice.text,
        result = choice.result
    })
    if #lifeRecord > 8 then table.remove(lifeRecord) end
    state = "result"

    if stats.health <= config.stats.health.min then
        determineEnding()
    elseif age >= config.life.endAge then
        determineEnding()
    end
end

local function nextYear()
    if state ~= "result" then return end
    if stats.health <= 0 or age >= config.life.endAge then
        determineEnding()
        return
    end
    age = age + 1
    activeEvent = nil
    resultMessage = nil
    matchedSymbols = {}
    state = "ready"
end

local function inside(x, y, box)
    return x >= box.x and x <= box.x + box.w and y >= box.y and y <= box.y + box.h
end

local function drawWrapped(text, x, y, width, align)
    love.graphics.printf(text, x, y, width, align or "left")
end

local function drawButton(text, x, y, w, h, enabled, font)
    local mx, my = love.mouse.getPosition()
    local hover = enabled and inside(mx, my, {x=x, y=y, w=w, h=h})
    love.graphics.setColor(hover and 0.29 or 0.18, hover and 0.38 or 0.24, hover and 0.48 or 0.35, 1)
    love.graphics.rectangle("fill", x, y, w, h, 10, 10)
    love.graphics.setColor(0.72, 0.79, 0.82, 1)
    love.graphics.rectangle("line", x, y, w, h, 10, 10)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(font or fonts.small)
    love.graphics.printf(text, x + 12, y + (h - (font or fonts.small):getHeight()) / 2, w - 24, "center")
end

local function drawStat(key, x, y, color)
    local data = config.stats[key]
    love.graphics.setFont(fonts.small)
    love.graphics.setColor(0.82, 0.86, 0.88, 1)
    love.graphics.print(data.name, x, y)
    love.graphics.setColor(0.10, 0.13, 0.16, 1)
    love.graphics.rectangle("fill", x + 48, y + 2, 92, 16, 7, 7)
    love.graphics.setColor(color)
    love.graphics.rectangle("fill", x + 48, y + 2, 92 * stats[key] / 100, 16, 7, 7)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf(tostring(stats[key]), x + 48, y + 1, 92, "center")
end

function love.load()
    local koreanFont = "C:/Windows/Fonts/malgun.ttf"
    if love.filesystem.getInfo(koreanFont) then
        fonts.title = love.graphics.newFont(koreanFont, 30)
        fonts.medium = love.graphics.newFont(koreanFont, 20)
        fonts.small = love.graphics.newFont(koreanFont, 16)
        fonts.tiny = love.graphics.newFont(koreanFont, 13)
    else
        fonts.title = love.graphics.newFont(30)
        fonts.medium = love.graphics.newFont(20)
        fonts.small = love.graphics.newFont(16)
        fonts.tiny = love.graphics.newFont(13)
    end
    love.math.setRandomSeed(os.time())
    resetGame()
end

function love.update(dt)
    if state == "spinning" then
        spinTimer = spinTimer - dt
        spinTick = spinTick - dt
        if spinTick <= 0 then
            for i = 1, 9 do grid[i] = randomSymbol() end
            spinTick = config.slots.spinInterval
        end
        if spinTimer <= 0 then
            for i = 1, 9 do grid[i] = randomSymbol() end
            chooseEvent()
            state = "event"
        end
    end
end

function love.draw()
    love.graphics.setBackgroundColor(0.055, 0.075, 0.095, 1)

    if state == "ending" then
        love.graphics.setFont(fonts.title)
        love.graphics.setColor(0.95, 0.78, 0.42, 1)
        love.graphics.printf("인생의 마지막 장", 0, 55, 1280, "center")
        love.graphics.setFont(fonts.medium)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.printf(ending.title, 0, 145, 1280, "center")
        love.graphics.setFont(fonts.small)
        drawWrapped(ending.story, 280, 205, 720, "center")

        love.graphics.setFont(fonts.medium)
        love.graphics.printf("최종 나이: " .. age .. "세", 0, 275, 1280, "center")
        local labels = {{"money","돈"},{"health","건강"},{"mental","심리"},{"relationship","관계"}}
        local startX = 390
        for i, item in ipairs(labels) do
            love.graphics.printf(item[2] .. " " .. stats[item[1]], startX + (i - 1) * 125, 330, 110, "center")
        end

        love.graphics.setFont(fonts.small)
        love.graphics.printf("인생 기록", 180, 390, 920, "left")
        love.graphics.setFont(fonts.tiny)
        for i, record in ipairs(lifeRecord) do
            if i > 6 then break end
            love.graphics.printf(record.age .. "세 · " .. record.title .. " — " .. record.choice, 180, 420 + (i - 1) * 28, 920, "left")
        end
        drawButton("다시 시작하기 (R)", 490, 650, 300, 48, true)
        return
    end

    love.graphics.setFont(fonts.title)
    love.graphics.setColor(0.95, 0.78, 0.42, 1)
    love.graphics.print("LIFE ROULETTE", 40, 24)
    love.graphics.setFont(fonts.medium)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf(age .. "세", 1070, 28, 150, "right")

    drawStat("money", 40, 82, {0.30, 0.72, 0.42, 1})
    drawStat("health", 330, 82, {0.30, 0.62, 0.88, 1})
    drawStat("mental", 620, 82, {0.82, 0.45, 0.78, 1})
    drawStat("relationship", 910, 82, {0.94, 0.67, 0.32, 1})

    love.graphics.setColor(0.11, 0.15, 0.19, 1)
    love.graphics.rectangle("fill", 40, 145, 410, 510, 16, 16)
    love.graphics.setColor(0.28, 0.34, 0.39, 1)
    love.graphics.rectangle("line", 40, 145, 410, 510, 16, 16)

    love.graphics.setFont(fonts.small)
    love.graphics.setColor(0.78, 0.83, 0.85, 1)
    love.graphics.printf("운명의 슬롯", 40, 162, 410, "center")

    local cell = 106
    local gap = 10
    local startX = 75
    local startY = 205
    for i = 1, 9 do
        local row = math.floor((i - 1) / 3)
        local col = (i - 1) % 3
        local x = startX + col * (cell + gap)
        local y = startY + row * (cell + gap)
        love.graphics.setColor(0.20, 0.25, 0.29, 1)
        love.graphics.rectangle("fill", x, y, cell, cell, 10, 10)
        love.graphics.setColor(0.46, 0.52, 0.56, 1)
        love.graphics.rectangle("line", x, y, cell, cell, 10, 10)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.setFont(fonts.small)
        love.graphics.printf(grid[i], x + 5, y + 42, cell - 10, "center")
    end

    if state == "ready" then
        drawButton("운명의 슬롯 돌리기", 95, 592, 300, 48, true)
    elseif state == "spinning" then
        drawButton("회전 중...", 95, 592, 300, 48, false)
    else
        drawButton("결과 확정됨", 95, 592, 300, 48, false)
    end

    love.graphics.setColor(0.11, 0.15, 0.19, 1)
    love.graphics.rectangle("fill", 470, 145, 770, 510, 16, 16)
    love.graphics.setColor(0.28, 0.34, 0.39, 1)
    love.graphics.rectangle("line", 470, 145, 770, 510, 16, 16)

    if state == "ready" then
        love.graphics.setFont(fonts.medium)
        love.graphics.setColor(0.78, 0.83, 0.85, 1)
        love.graphics.printf("새로운 한 해가 시작됐다", 470, 215, 770, "center")
        love.graphics.setFont(fonts.small)
        love.graphics.setColor(1, 1, 1, 1)
        drawWrapped("슬롯을 돌려 올해의 운명을 결정하세요.", 545, 275, 620, "center")
    elseif state == "spinning" then
        love.graphics.setFont(fonts.medium)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.printf("운명이 빙글빙글...", 470, 260, 770, "center")
    elseif activeEvent then
        love.graphics.setFont(fonts.tiny)
        love.graphics.setColor(0.95, 0.78, 0.42, 1)
        if #matchedSymbols > 0 then
            love.graphics.printf("특별 조합: " .. table.concat(matchedSymbols, ", "), 500, 170, 710, "left")
        end

        love.graphics.setFont(fonts.medium)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.printf(activeEvent.title, 500, 205, 710, "left")
        love.graphics.setFont(fonts.small)
        drawWrapped(activeEvent.description, 500, 250, 710, "left")

        if state == "event" then
            drawButton(activeEvent.choices[1].text, 500, 385, 710, 60, true, fonts.medium)
            drawButton(activeEvent.choices[2].text, 500, 458, 710, 60, true, fonts.medium)
        elseif state == "result" then
            love.graphics.setFont(fonts.small)
            love.graphics.setColor(0.82, 0.88, 0.90, 1)
            drawWrapped(resultMessage, 500, 385, 710, "center")
            drawButton("다음 해로", 500, 505, 710, 60, true, fonts.medium)
        end
    end

    love.graphics.setFont(fonts.tiny)
    love.graphics.setColor(0.50, 0.58, 0.62, 1)
    love.graphics.print("인생 기록", 470, 668)
    if #lifeRecord > 0 then
        love.graphics.setColor(0.78, 0.82, 0.84, 1)
        love.graphics.print(lifeRecord[1].age .. "세 · " .. lifeRecord[1].title, 540, 668)
    end
end

function love.mousepressed(x, y, button)
    if button ~= 1 then return end

    if state == "ending" then
        if inside(x, y, {x=490, y=650, w=300, h=48}) then resetGame() end
        return
    end

    if state == "ready" and inside(x, y, {x=95, y=592, w=300, h=48}) then
        startSpin()
    elseif state == "event" then
        if inside(x, y, {x=500, y=385, w=710, h=60}) then makeChoice(1)
        elseif inside(x, y, {x=500, y=458, w=710, h=60}) then makeChoice(2) end
    elseif state == "result" and inside(x, y, {x=500, y=505, w=710, h=60}) then
        nextYear()
    end
end

function love.keypressed(key)
    if key == "r" then
        resetGame()
    elseif key == "escape" then
        love.event.quit()
    end
end