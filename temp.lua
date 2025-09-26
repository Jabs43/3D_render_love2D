--|Class system|--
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

function GameObject:is_solid(ox,oy)
    return solid_at(self.x+self.hitbox.x+ox,self.y+self.hitbox.y+oy,self.hitbox.w,self.hitbox.h)
end

function GameObject:move(dx,dy)
    self.pos.x = self.pos.x + dx 
    self.pos.y = self.pos.y + dy
end

-- Player class inherits from GameObject
Player = setmetatable({},{__index = GameObject})
Player.__index = Player 
Player.name = "player"

-- Player constructor
function Player:new(x,y)
    local obj = GameObject.new(self,x,y)
    obj.pathx=0
    obj.pathy=0
    obj.was_on_gr=false
    obj.minimap=false
    obj.max_hp=100
    obj.hp=obj.max_hp
    obj.f,obj.bouy,obj.spr,obj.fuel=2,0.01,16,100
    setmetatable(obj,self)--set Player as metatable for this instance
    return obj
end

function Player:update()
    camx,camy=appr(camx,self.x-64,2),appr(camy,self.y-64,2)
    camera(camx,camy)
    --/physics/
    self.spd.y+=(grv-self.bouy)
    self.spd.x*=drag
    self.spd.y*=drag 
    self.hit = nil
    for mob in all(mobs) do
     if aabb(this,mob) then
      self.hit=mob
      break -- optional: stop on first hit
     end
    end
    if self.hit then
     self.hp-=1
     if self.hp<=0 then self.hp=self.max_hp end
     init_effect(sparks,self.x,self.y)
     add_float("-1",self.x,self.y,8)
    end
    dbg1=self.hit and "true" or "false"
    --/bubble efc/
    if abs(self.spd.y)>0.3 or abs(self.spd.x)>0.3 then 
        init_effect(bubbles,self.x,self.y) 
    end
    --/controls/
    if self.fuel>0 then 
     if btnp(⬆️) then self.spd.y-=self.f end 
     if btnp(⬇️) then self.spd.y+=self.f end 
     if btn(➡️) then self.fuel-=2 self.spd.x+=self.f/3 end 
     if btn(⬅️) then self.fuel-=2 self.spd.x-=self.f/3 end 
    end
    --/minimap/
    self.minimap=btn(❎)
    --/re-fuel/ 
    if self.fuel<100 then 
        self.fuel+=1  
        if self.fuel>=100 then self.fuel=100 end
    end
end

function Player:draw()
    local dx=sgn(this.spd.x)
    local xflip=dx>0
    --rectfill2(this.x,this.y,this.hitbox.w,this.hitbox.h,2)
    spr(this._spr,this.x,this.y,2,2,xflip) 
end

-- Fish class inherits from GameObject
Fish = setmetatable({},{__index = GameObject})
Fish.__index = Fish 
Fish.name = "fish"

-- Player constructor
function Fish:new(x,y)
    local obj = GameObject.new(self,x,y)
    obj.following,obj.pathx,obj.pathy,obj.hitbox=false,{},{},{x=0,y=0,w=4,h=4}
    obj.r_angle,obj.t,obj.last_tilex,obj.last_tiley=1,0,0,0
    obj.rx,obj.ry,obj.ru,obj.rv,obj.rco={},{},{},{},{}
    obj.nx,obj.ny={},{}
    obj.segs,obj.seg_len,obj.bouy=20,2,.01
	for i=1,obj.segs do
     add(obj.rx,obj.x+i*obj.seg_len)
     add(obj.ry,obj.y)
     add(obj.ru,0)
     add(obj.rv,0)
     add(obj.rco,14)
	 -- seg colour
	 add(obj.rco,14)
	end
    setmetatable(obj,self)--set Player as metatable for this instance
    return obj
end

function Fish:update()
    if self.pathx[1] then 
        self.following=true
    else 
        self.following=false
    end
    --//fish ai//--
    Fish:ai()
    --/hit wall behaviour
    --//calcs velocities and collision//--
    self.rx[1]=self.x
    self.ry[1]=self.y
    Fish:ani_fish()
end

function Fish:draw()
    local dx,dy=self.rx[1]-self.rx[2],self.ry[1]-self.ry[2]
    local head_xflip=dx<0
    local head_angle=self.r_angle*360
    local xoff=head_xflip and 6 or 2
    if #self.pathx<4 and #self.pathx>1 then 
        head_spr=6 
    else
        head_spr=(head_angle>60 and head_angle<=120) and 3 or (head_angle>190 and 4 or 2)
    end
    --draw_path_debug(this.pathx,this.pathy,this.visited,this.ox,this.oy)
    for i=1,self.segs do 
    -- used a sin wave to generate body shape
    -- r = radius | a = amplitude
    -- b = frequency | x = independent var
    -- c = horiz phase shift | d = vertic phase shift
    -- r = a * sin(b(x - c)) + d
        r=abs(5*sin((1.020)*(i+2)+1))
        circfill(self.rx[i],self.ry[i],r,self.rco[i])
        circfill(self.rx[i],self.ry[i],1,12)
    end
    --line(self.x,self.y,self.x+10*cos(self.r_angle),self.y+10*sin(self.r_angle),8)
    line()
    palt(0,false)
    palt(12,true)
    spr(head_spr,self.x-xoff,self.y-3,1,1,head_xflip)
    --rectfill2(this.x,this.y,this.hitbox.w,this.hitbox.h,12)
    palt()
    --circfill(this.x,this.y,2,12)
    --line(50,30,50+10*cos(this.r_angle),30+10*sin(this.r_angle),5)
    --r_sine_wave(this.x,this.y,this.r_angle,100,this.amp,this.fr,time(),128,8) 
end

function Fish:ani_body(_dt)
    local DT = _dt
    local o = self
    -- physics/collision
    for i=1,o.segs do 
        local x,y=o.rx[i],o.ry[i]
        local u,v=o.ru[i]*DRAG,o.rv[i]*DRAG
        v=v+(GRV-o.bouy)*DT -- acceleration in px/s²
        -- future collision go here
        o.nx[i],o.ny[i]=x+u*DT,y+v*DT
    end
    -- constraint solver
    local l = o.seg_len 
    for s=1,o.segs do 
        local dx,dy=o.nx[s]-o.pos.x,o.ny[s]-o.pos.y 
        local d=math.max(math.sqrt(dx*dx+dy*dy)/(l*s),1)
        o.nx[s]=o.pos.x+dx/d o.ny[s]=o.pos.y+dy/d 
        for i=s+s,o.segs,s do 
            local x1,y1=o.nx[i],o.ny[i]
            local x0,y0=o.nx[i-s],o.ny[i-s]
            dx,dy=x1-x0,y1-y0
            d=math.max(math.sqrt(dx*dx+dy*dy)/(l*s),1)
            dx=dx/d 
            dy=dy/d 
            local cx,cy=x1+x0,y1+y0 
            o.nx[i],o.nx[i-s]=(cx+dx)/2,(cx-dx)/2
            o.ny[i],o.ny[i-s]=(cy+dy)/2,(cy-dy)/2
        end
    end
    -- applying updates
    for i=1,o.segs do 
        local x,y=o.nx[i],o.ny[i]
        o.ru[i]=(x-o.rx[i])/DT
        o.rv[i]=(y-o.ry[i])/DT
        o.rx[i],o.ry[i]=x,y
    end
end