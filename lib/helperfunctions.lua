palette = {
    {140,143,174,255},
    {88,69,99,255},
    {62,33,55,255},
    {154,99,72,255},
    {215,155,125,255},
    {245,237,186,255},
    {192,199,65,255},
    {100,125,52,255},
    {228,148,58,255},
    {157,48,59,255},
    {210,100,113,255},
    {112,55,127,255},
    {126,196,193,255},
    {52,133,157,255},
    {23,67,75,255},
    {31,14,28,255}
}

function _setColour(col)
    local colour = palette[col]
    local red = colour[1]
    local green = colour[2]
    local blue = colour[3]
    local alpha = colour[4]

    return love.graphics.setColor(red/255,green/255,blue/255,alpha/255)
end

function _clear(col)
    local colour = palette[col]
    local red = colour[1]
    local green = colour[2]
    local blue = colour[3]
    local alpha = colour[4]

    return love.graphics.clear(red/255,green/255,blue/255,alpha/255,true,true)
end

function calc_hypotenuse(x,y,x2,y2)
    local delta_x = x - x2
    local delta_y = y - y2
    return math.sqrt(delta_x*delta_x + delta_y*delta_y)
end

function blankmatrix(width,height,val)
    local _val = val~=nil and val or 0
    local grid={}
    for x=0,width do 
        grid[x]={}
        for y=0,height do 
            grid[x][y]=_val
        end
    end
    return grid
end

function normal(p1x,p1y,p1z,p2x,p2y,p2z,p3x,p3y,p3z)
  local ux,uy,uz = p2x-p1x, p2y-p1y, p2z-p1z
  local vx,vy,vz = p3x-p1x, p3y-p1y, p3z-p1z
  -- cross product
  local nx = uy*vz - uz*vy
  local ny = uz*vx - ux*vz
  local nz = ux*vy - uy*vx
  -- normalize
  local len = math.sqrt(nx*nx + ny*ny + nz*nz)
  if len == 0 then
    return 0, 0, 0
  end

  return nx/len, ny/len, nz/len
end


function all(t)
    local i = 0 -- Current idex, init to 0
    local n = #t -- Table size
    return function()
        i = i + 1 -- increment index by 1
        if i<=n then 
            return t[i] -- Return the element at current index
        else 
            return nil -- No more elements
        end
    end
end
