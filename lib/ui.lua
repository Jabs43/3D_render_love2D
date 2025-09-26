require("lib.globals")
require("lib.helperfunctions")

local buttons = {}

local function newButton(text, fn)
    return {
        text = text,
        fn = fn,
        now = false,
        last = false
    }
end

function init_buttons()
    table.insert(buttons, newButton(
        "Start Game",
        function()
            print("Starting game")
        end))
    table.insert(buttons, newButton(
        "Load Game",
        function()
            print("Load game")
        end))
    table.insert(buttons, newButton(
        "Settings",
        function()
            print("goin to Settings menu")
        end))
    table.insert(buttons, newButton(
        "Exit",
        function()
            love.event.quit(0)
        end))
end

function draw_buttons(mx,my)
    if not mx or not my then mx, my = -math.huge, -math.huge end--makes sure that mx and my arent nil
    local button_w = VIRTUAL_WIDTH * (1/3)
    local margin = 10
    local total_h = (BUTTON_HEIGHT+margin) * #buttons
    local cursor_y = 0
    for i, button in ipairs(buttons) do 
        button.last = button.now
        local bx = (VIRTUAL_WIDTH*0.5)-(button_w*0.5)
        local by = (VIRTUAL_HEIGHT*0.5)-(total_h*0.5) + cursor_y
        local col = 3
        local hot = mx > bx and mx < bx + button_w and 
                    my > by and my < by + BUTTON_HEIGHT
        if hot then 
            col = 2
        end
        button.now = love.mouse.isDown(1)
        if button.now and not button.last and hot then 
            button.fn()
        end
        _setColour(col)
        love.graphics.rectangle(
            "fill",
            bx,
            by,
            button_w,
            BUTTON_HEIGHT,
            button_w/17,
            BUTTON_HEIGHT/5
        )
        _setColour(1)
        local textW = Pico_font:getWidth(button.text)
        local textH = Pico_font:getHeight(button.text)
        love.graphics.print(
            button.text,
            Pico_font,
            (VIRTUAL_WIDTH*0.5)-textW*0.5,
            by + textH * 0.5
        )
        cursor_y = cursor_y + (BUTTON_HEIGHT+margin)
    end
end

