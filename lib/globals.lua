PI = 3.14
PIXELS_PER_METER=70
GRV = 9.8*PIXELS_PER_METER
ACCUMULATOR = 0
FIXED_DT = 1/60
BUTTON_HEIGHT = 30
VIRTUAL_WIDTH, VIRTUAL_HEIGHT = 1920,1080 --fixed game resolution
DIST_TO_CAM = 2
--[[ 3D camera settings ]]
fNear = 0.01
fFar = 100000.0
fFov = 90
fAspectRatio = VIRTUAL_HEIGHT / VIRTUAL_WIDTH
fFovRad = math.rad(fFov)
--[[ Window settings ]]
WINDOW_WIDTH, WINDOW_HEIGHT = love.window.getDesktopDimensions()
WINDOW_WIDTH, WINDOW_HEIGHT = WINDOW_WIDTH * 0.5, WINDOW_HEIGHT * 0.5 --make the window a bit smaller than the screen
Pico_font = love.graphics.newFont("pico-8.ttf", 24)

lights = {
    3,
    16,
    16,
    16,
    3,
    4,
    5,
    6
}


--[[ Class system ]]
GameObject = {}
objects = {} --table of obj instances
GameObject.__index = GameObject--establish inheritence

function GameObject:new(x,y)
    local obj = {
        _class = self,
        pos = {x=x,y=y},
        vol = {x=0,y=0},
        hitbox = {x=0,y=0,w=8,h=8},
        solid = true,
        collideable = true
    }
    setmetatable(obj, self)
    return obj
end

function GameObject:move(dx,dy)
    self.pos.x = self.pos.x + dx 
    self.pos.y = self.pos.y + dy
end
