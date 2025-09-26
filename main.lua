io.stdout:setvbuf("no")
Push = require("lib.push")
lg = love.graphics
require("lib.helperfunctions")
require("lib.globals")
require("lib.render3D")
require("lib.player")
require("lib.ui")



function love.load()
-------------------------------------------------------
    --[[ Debbugger/Profiler code *start ]]--
-------------------------------------------------------
    love.profiler = require('profile') 
    love.profiler.start()
    -- Enable debugger 
    debugMode = false 
    if arg[#arg] == "release" then
        require("lldebugger").start()
        debugMode = true
    end
    -- overrides the love error handler
    local loveErrorhandler = love.errorhandler or love.errhand 
    function love.errorhandler(msg)
        if debugMode then 
            error(msg, 2)
        else 
            return loveErrorhandler(msg)
        end
    end
-------------------------------------------------------
    --[[ Debbugger/Profiler code *end ]]--
-------------------------------------------------------
    -- Sharpens game image:
    lg.setDefaultFilter("nearest","nearest", 1)
    -- applying game resolution
    Push:setupScreen(VIRTUAL_WIDTH,VIRTUAL_HEIGHT,WINDOW_WIDTH,WINDOW_HEIGHT,{
    fullscreen = false,
    vsync = false,
    resizable = true})

    rayShader = lg.newShader('lib/shaders/raymarching.glsl')
    normalShader = lg.newShader('lib/shaders/shader3d.glsl')

    mCube = scale_mesh(mesh_cube1, 10)
    mTorus = precompute_torus(15,20)
    mSphere = precompute_sphere(40)
    a = 1
    b = 1
    c = 1
    

    -- Sharpens game image:
    lg.setDefaultFilter("nearest","nearest", 1)


    player = Player:new(VIRTUAL_WIDTH/2,VIRTUAL_HEIGHT/2)
    table.insert(objects, player)
    init_buttons()

end

function love.resize(w,h)
    Push:resize(w,h)
end

-- Generate a report every 100 frames
love.frame = 0
function love.update(dt)
-------------------------------------------------------
    --[[ Debbugger/Profiler code *start ]]--
-------------------------------------------------------
    love.frame = love.frame + 1
    if love.frame%100 == 0 then 
        love.report = love.profiler.report(20)
        love.profiler.reset()
    end 
-------------------------------------------------------
    --[[ Debbugger/Profiler code *start ]]--
-------------------------------------------------------
    fps=love.timer.getFPS()
    ACCUMULATOR = ACCUMULATOR + dt
    DRAG=math.pow(0.95, ACCUMULATOR/1)
    while ACCUMULATOR >= FIXED_DT do 
        ACCUMULATOR = ACCUMULATOR - FIXED_DT
    end
    a = a + (.5*dt)
    b = b + (.5*dt)
    c = c + (.5*dt)
    --[[player:ani_body(FIXED_DT)]]
    player:inputs()
end


function love.draw()
    Push:start() 
        -- Set the font to custom font
        lg.setFont(Pico_font)

        -- game draw code here
        _clear(16)
        lg.setLineStyle("rough")

        local rotation_m = rotation_matrix(a, b, c)
        local projection_m = projection_matrix(VIRTUAL_WIDTH,VIRTUAL_HEIGHT)
        --local projection_m = ortho_matrix(-VIRTUAL_WIDTH, VIRTUAL_WIDTH, VIRTUAL_HEIGHT, -VIRTUAL_HEIGHT, fNear,fFar)
        local mDraw1 = mCube
        local mDraw2 = mSphere
        draw_mesh_transformed1(mDraw1, rotation_m, projection_m, VIRTUAL_WIDTH, VIRTUAL_HEIGHT, normalShader)

        --draw_buttons(mx,my)
    Push:finish()

    --[[ Debug screen prints ]]
    lg.setLineStyle("rough")
    local dbg_mode = debugMode and "true" or "false"
    _setColour(1)
    lg.print( "fps:" ..fps, 10, 12)
    lg.print( "num_pts:" ..(#mDraw1.tris*3), 10, 34)
    lg.print( "debug_mode:" ..dbg_mode, 10, 56)
    print(love.report or "Please wait...")

end
