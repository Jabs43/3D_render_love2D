require("lib.helperfunctions")
require("lib.globals")

-- Player class inherits from GameObject
Player = setmetatable({},{__index = GameObject})
Player.__index = Player 
Player.name = "player"

-- Player constructor
function Player:new(x,y)
    local obj = GameObject.new(self,x,y)
    obj.hp = 100 
    obj.spd = 2
    obj.size = 10
    obj.bouy = 0
    obj.segs = 100
    obj.seg_len = 4
    obj.nx = {}
    obj.ny = {}
    obj.rx = {}
    obj.ry = {}
    obj.ru = {}
    obj.rv = {}
    obj.sprite = love.graphics.newImage('sprites/slime.png')
    -- filling body tables
    for i=1,obj.segs do
        table.insert(obj.rx,obj.pos.x+i*obj.seg_len)
        table.insert(obj.ry,obj.pos.y)
        table.insert(obj.ru,0)
        table.insert(obj.rv,0)
    end
    setmetatable(obj,self)--set Player as metatable for this instance
    return obj
end

function Player:inputs()
    -- quit
    if love.keyboard.isDown("escape") then
        love.event.quit()
    end
    -- player controlls
    if love.keyboard.isDown("right") then
        self.pos.x = self.pos.x + self.spd
    elseif love.keyboard.isDown("left") then
        self.pos.x = self.pos.x - self.spd
    end
    if love.keyboard.isDown("down") then
        self.pos.y = self.pos.y + self.spd
    elseif love.keyboard.isDown("up") then
        self.pos.y = self.pos.y - self.spd
    end
end

function Player:ani_body(_dt)
    local DT = _dt
    local o = self

    -- 1. Physics integration (semi-implicit Euler)
    for i = 1, o.segs do
        local x, y = o.rx[i], o.ry[i]
        local u, v = o.ru[i] * DRAG, o.rv[i] * DRAG
        v = v + (GRV - o.bouy) * DT -- apply gravity

        -- store next predicted position
        o.nx[i], o.ny[i] = x + u * DT, y + v * DT
    end

    -- 2. Pin first segment to player position (root anchor)
    o.nx[1], o.ny[1] = o.pos.x, o.pos.y

    -- 3. Constraint solver (segment-to-segment only)
    local l = o.seg_len
    local iterations = 20 -- more iterations = less stretch
    for _ = 1, iterations do
        -- keep root fixed each pass
        o.nx[1], o.ny[1] = o.pos.x, o.pos.y

        for i = 2, o.segs do
            local x0, y0 = o.nx[i-1], o.ny[i-1]
            local x1, y1 = o.nx[i], o.ny[i]
            local dx, dy = x1 - x0, y1 - y0
            local dist = math.sqrt(dx*dx + dy*dy)

            if dist ~= 0 then
                local diff = (dist - l) / dist * 0.5
                dx, dy = dx * diff, dy * diff

                -- Move both ends (but leave root pinned)
                if i > 1 then
                    o.nx[i-1], o.ny[i-1] = x0 + dx, y0 + dy
                end
                o.nx[i], o.ny[i] = x1 - dx, y1 - dy
            end
        end
    end

    -- 4. Apply updates & recalculate velocities
    for i = 1, o.segs do
        local x, y = o.nx[i], o.ny[i]
        o.ru[i] = (x - o.rx[i]) / DT
        o.rv[i] = (y - o.ry[i]) / DT
        o.rx[i], o.ry[i] = x, y
    end
end