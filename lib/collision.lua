function aabb(a,b)
    return a.x+a.hitbox.x<b.x+b.hitbox.x+b.hitbox.w and 
           a.x+a.hitbox.x+a.hitbox.w>b.x+b.hitbox.x and 
           a.y+a.hitbox.y<b.y+b.hitbox.y+b.hitbox.h and 
           a.y+a.hitbox.y+a.hitbox.h>b.y+b.hitbox.y 
end