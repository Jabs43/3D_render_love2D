require("lib.helperfunctions")
require("lib.globals")

mesh_cube={
    tris={
    -- Top
    { p1={x=-1.5, y=1.5, z=-1.5}, p2={x=-1.5, y=1.5, z=1.5}, p3={x=1.5, y=1.5, z=1.5} },
    { p1={x=-1.5, y=1.5, z=-1.5}, p2={x=1.5, y=1.5, z=1.5}, p3={x=1.5, y=1.5, z=-1.5} },

    -- Bottom
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=-1.5, z=1.5}, p3={x=-1.5, y=-1.5, z=-1.5} },
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=-1.5, z=-1.5}, p3={x=1.5, y=-1.5, z=-1.5} },

    -- West 
    { p1={x=-1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=1.5, z=1.5}, p3={x=-1.5, y=1.5, z=-1.5} },
    { p1={x=-1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=1.5, z=-1.5}, p3={x=-1.5, y=-1.5, z=-1.5} },

    -- North
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=1.5, y=1.5, z=1.5}, p3={x=-1.5, y=1.5, z=1.5} },
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=1.5, z=1.5}, p3={x=-1.5, y=-1.5, z=1.5} },

    -- East
    { p1={x=1.5, y=-1.5, z=-1.5}, p2={x=1.5, y=1.5, z=-1.5}, p3={x=1.5, y=1.5, z=1.5} },
    { p1={x=1.5, y=-1.5, z=-1.5}, p2={x=1.5, y=1.5, z=1.5}, p3={x=1.5, y=-1.5, z=1.5} },

    -- South
    { p1={x=-1.5, y=-1.5, z=-1.5}, p2={x=-1.5, y=1.5, z=-1.5}, p3={x=1.5, y=1.5, z=-1.5} },
    { p1={x=-1.5, y=-1.5, z=-1.5}, p2={x=1.5, y=1.5, z=-1.5}, p3={x=1.5, y=-1.5, z=-1.5} }
    
    }
}

mesh_cube1={
    tris={
    -- South
    { p1={x=-1.5, y=-1.5, z=-1.5}, p2={x=-1.5, y=1.5, z=-1.5}, p3={x=1.5, y=1.5, z=-1.5} },
    { p1={x=-1.5, y=-1.5, z=-1.5}, p2={x=1.5, y=1.5, z=-1.5}, p3={x=1.5, y=-1.5, z=-1.5} },

    -- East
    { p1={x=1.5, y=-1.5, z=-1.5}, p2={x=1.5, y=1.5, z=-1.5}, p3={x=1.5, y=1.5, z=1.5} },
    { p1={x=1.5, y=-1.5, z=-1.5}, p2={x=1.5, y=1.5, z=1.5}, p3={x=1.5, y=-1.5, z=1.5} },

    -- North
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=1.5, y=1.5, z=1.5}, p3={x=-1.5, y=1.5, z=1.5} },
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=1.5, z=1.5}, p3={x=-1.5, y=-1.5, z=1.5} },

    -- West 
    { p1={x=-1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=1.5, z=1.5}, p3={x=-1.5, y=1.5, z=-1.5} },
    { p1={x=-1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=1.5, z=-1.5}, p3={x=-1.5, y=-1.5, z=-1.5} },

    -- Top
    { p1={x=-1.5, y=1.5, z=-1.5}, p2={x=-1.5, y=1.5, z=1.5}, p3={x=1.5, y=1.5, z=1.5} },
    { p1={x=-1.5, y=1.5, z=-1.5}, p2={x=1.5, y=1.5, z=1.5}, p3={x=1.5, y=1.5, z=-1.5} },

    -- Bottom
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=-1.5, z=1.5}, p3={x=-1.5, y=-1.5, z=-1.5} },
    { p1={x=1.5, y=-1.5, z=1.5}, p2={x=-1.5, y=-1.5, z=-1.5}, p3={x=1.5, y=-1.5, z=-1.5} }
    
    }
}

obj_3D_wpos={x=0,y=0,z=1000}

local theta_points = 10
local phi_points = 10

local theta_spacing = PI/theta_points
local phi_spacing = PI/phi_points


function precompute_torus(r1,r2)
    local pi2 = 2*PI
    local torus_mesh = {}
    local torus_rings = {}
    for ti=0,(pi2),theta_spacing do 
        local ring = {}
        for phi=0,(pi2),phi_spacing do 
            local x = (r2 - r1 * math.cos(ti)) * math.cos(phi)
            local y = (r2 - r1 * math.cos(ti)) * math.sin(phi)
            local z = r1 * math.sin(ti)
            ring[#ring+1] = {x=x,y=y,z=z}
        end
        torus_rings[#torus_rings+1] = ring
    end

    local function build_faces(torus_rings)
        local tris = {}
        local ring_count = #torus_rings
        for i=1,ring_count do 
            local ring = torus_rings[i]
            local next_ring = torus_rings[(i%ring_count)+1]
            local point_count = #ring 
            for j=1,point_count do
                local p1 = ring[j]
                local p2 = ring[(j%point_count)+1]
                local p3 = next_ring[j]
                local p4 = next_ring[(j%point_count)+1]
                tris[#tris+1] = {p1=p1,p2=p2,p3=p4}
                tris[#tris+1] = {p1=p1,p2=p4,p3=p3}
            end
        end
        return tris
    end

    torus_mesh.tris = build_faces(torus_rings)
    return torus_mesh
end

function precompute_sphere(r)
    local pi2 = 2*PI
    local sphere_mesh = {}
    local sphere_rings = {}
    for ti=0,PI,theta_spacing do 
        local ring = {}
        for phi=0,(pi2),phi_spacing do 
            local x = r * math.sin(ti) * math.cos(phi)
            local y = r * math.sin(ti) * math.sin(phi)
            local z = r * math.cos(ti)
            ring[#ring+1] = {x=x,y=y,z=z}
        end
        sphere_rings[#sphere_rings+1] = ring
    end

    local function build_faces(_sphere_rings)
        local tris = {}
        local ring_count = #_sphere_rings
        for i=1,ring_count-1 do 
            local ring = _sphere_rings[i]
            local next_ring = _sphere_rings[i+1]
            local point_count = #ring 
            for j=1,point_count do
                local p1 = ring[j]
                local p2 = ring[(j%point_count)+1]
                local p3 = next_ring[j]
                local p4 = next_ring[(j%point_count)+1]
                if i == 1 then 
                    -- Top pole is a triangle (degenerate quad)
                    tris[#tris+1] = {p1=p1,p2=p4,p3=p3}
                    --tris[#tris+1] = {p1=p1,p2=p4,p3=p3}
                elseif i == ring_count-1 then 
                    -- Bottom pole is a triangle
                    tris[#tris+1] = {p1=p1,p2=p2,p3=p4}
                    tris[#tris+1] = {p1=p1,p2=p4,p3=p3}
                else
                    tris[#tris+1] = {p1=p1,p2=p2,p3=p4}
                    tris[#tris+1] = {p1=p1,p2=p4,p3=p3}
                end
            end
        end
        return tris
    end

    sphere_mesh.tris = build_faces(sphere_rings)
    return sphere_mesh
end


function scale_mesh(mesh, multy)
    local new_mesh = { tris = {} } -- flat table like original
    for i=1,#mesh.tris do 
        local tri = mesh.tris[i]

        local sp1 = {x = tri.p1.x * multy, y = tri.p1.y * multy, z = tri.p1.z * multy}
        local sp2 = {x = tri.p2.x * multy, y = tri.p2.y * multy, z = tri.p2.z * multy}
        local sp3 = {x = tri.p3.x * multy, y = tri.p3.y * multy, z = tri.p3.z * multy}

        new_mesh.tris[#new_mesh.tris+1] = {p1=sp1, p2=sp2, p3=sp3}
    end
    return new_mesh
end

function build_tris(mesh)
    local new_mesh = { tris = {} }
    local tri_count = 0.33 * #mesh
    for i=1,tri_count,3 do 
        -- convert mesh vec1 vec2 vec3 into p1 p2 p3 => tris
    end
end

-- choose how far to move the mesh away from camera so z>0 for projection
local camera_distance = 10000

function rotation_matrix(ax, ay, az)
    local cx, sx = math.cos(ax), math.sin(ax)
    local cy, sy = math.cos(ay), math.sin(ay)
    local cz, sz = math.cos(az), math.sin(az)

    return {
        cy*cz,  -cx*sz + sx*sy*cz,  sx*sz + cx*sy*cz,
        cy*sz,   cx*cz + sx*sy*sz, -sx*cz + cx*sy*sz,
          -sy,              sx*cy,             cx*cy
    }
end

function rotate_vec(vx,vy,vz, m)
    return
         (m[1]*vx + m[2]*vy + m[3]*vz),
         (m[4]*vx + m[5]*vy + m[6]*vz),
         (m[7]*vx + m[8]*vy + m[9]*vz)
end

function projection_matrix(ww,wh)
    local fAspectR = ww / wh
    local f = 1.0 / math.tan(fFovRad * 0.5)
    return {
        f / fAspectR,  0,                             0,   0,
                   0,  f,                             0,   0,
                   0,  0,           fFar/(fFar - fNear), 1.0,
                   0,  0,(-fFar * fNear)/(fFar - fNear),   0
    }
end

function ortho_matrix(left,right,bottom,top,near,far)
    return {
        2/(right-left), 0, 0, -(right+left)/(right-left),
        0, 2/(top-bottom), 0, -(top+bottom)/(top-bottom),
        0, 0, -2/(far-near), -(far+near)/(far-near),
        0,0,0,1
    }
end

function project_to_screen(x,y,z,m,ww,wh)
    local px = x*m[1] + y*m[2] + z*m[3] + m[4]
    local py = x*m[5] + y*m[6] + z*m[7] + m[8]
    local pz = x*m[9] + y*m[10]+ z*m[11]+ m[12]
    local pw = x*m[13]+ y*m[14]+ z*m[15]+ 1*m[16]

    if pw ~= 0 then
        px, py, pz = px/pw, py/pw, pz/pw
    end

    local sx = (px * 0.5 + 0.5) * ww
    local sy = (py * 0.5 + 0.5) * wh
    return sx, sy, pz
end


local function depth_cmp(a,b) return a.z > b.z end
function draw_mesh_transformed1(mesh, r_matrix, p_matrix, ww, wh, shader)
    love.graphics.setShader(shader)

    -- Send quad data to shader(GPU)
    shader:send("num_lights", 2)
    shader:send("lights[0].position",{
        0,
        -1000000,
        -100
    })
    shader:send("lights[0].diffuse",{
        10/255, 220/255, 200/255
    })
    shader:send("lights[0].power", 3)
    shader:send("lights[1].position",{
        0,
        10000000,
        -100
    })
    shader:send("lights[1].diffuse",{
        200/255, 200/255, 200/255
    })
    shader:send("lights[1].power", 0.5)

    local drawlist = {}

    for _, tri in ipairs(mesh.tris) do
        -- rotate copies
        local p1x,p1y,p1z = rotate_vec(tri.p1.x,tri.p1.y,tri.p1.z, r_matrix)
        local p2x,p2y,p2z = rotate_vec(tri.p2.x,tri.p2.y,tri.p2.z, r_matrix)
        local p3x,p3y,p3z = rotate_vec(tri.p3.x,tri.p3.y,tri.p3.z, r_matrix)

        -- translate the mesh away from camera so points have positive z
        p1z = p1z + camera_distance
        p2z = p2z + camera_distance
        p3z = p3z + camera_distance

        --[[ Backface culling in view-space
             only calc tris in view ]]
        local nx,ny,nz = normal(p1x,p1y,p1z, p2x,p2y,p2z, p3x,p3y,p3z)
        local viewVec = {x=0, y=0, z=-1} -- camera looks down -Z in view space
        local dot = nx*viewVec.x + ny*viewVec.y + nz*viewVec.z
        if dot < 0 then
            -- project to NDC
            local s1x,s1y = project_to_screen(p1x,p1y,p1z, p_matrix, ww, wh)
            local s2x,s2y = project_to_screen(p2x,p2y,p2z, p_matrix, ww, wh)
            local s3x,s3y = project_to_screen(p3x,p3y,p3z, p_matrix, ww, wh)

            local avgz = (p1z + p2z + p3z) / 3

            drawlist[#drawlist+1] = {
                p1x=s1x, p1y=s1y, p1z=p1z,
                p2x=s2x, p2y=s2y, p2z=p2z,
                p3x=s3x, p3y=s3y, p3z=p3z,
                world1={x=p1x,y=p1y,z=p1z},
                world2={x=p2x,y=p2y,z=p2z},
                world3={x=p3x,y=p3y,z=p3z},
                z=avgz
            }
        end
    end

    -- Sort FAR => NEAR so painter draws back-to-front
    table.sort(drawlist, depth_cmp)

    -- Draw sorted triangles
    for i=1,#drawlist do 
        local t = drawlist[i]
        local nx,ny,nz = normal(
           t.world1.x, t.world1.y, t.world1.z,
           t.world2.x, t.world2.y, t.world2.z,
           t.world3.x, t.world3.y, t.world3.z
        )
        shader:send("fragNormal",{
            nx, ny, nz
        })
        shader:send("fragPos",{
            t.world1.x, t.world1.y, t.world1.z
        })
        _setColour(12)
        love.graphics.polygon("fill", 
            t.p1x, t.p1y, 
            t.p2x, t.p2y, 
            t.p3x, t.p3y)
        --[[_setColour(10)--pale orange
        love.graphics.line(t.p1x, t.p1y, t.p2x, t.p2y)
        --_setColour(12)--purple
        love.graphics.line(t.p1x, t.p1y, t.p3x, t.p3y)
        --_setColour(15)--blue
        love.graphics.line(t.p2x, t.p2y, t.p3x, t.p3y)]]
    end
    love.graphics.setShader()
end

local function depth_cmp(a,b) return a.z > b.z end
function draw_mesh_transformed2(mesh, r_matrix, p_matrix, ww, wh, shader)
    love.graphics.setShader(shader)
    shader:send("iResolution",{ww, wh})

    local drawlist = {}
    local verts = {}

    for _, tri in ipairs(mesh.tris) do
        -- pack triangles vertices into flat array for raymarch shader
        verts[#verts+1] = tri.p1.x
        verts[#verts+1] = tri.p1.y
        verts[#verts+1] = tri.p1.z

        verts[#verts+1] = tri.p2.x
        verts[#verts+1] = tri.p2.y
        verts[#verts+1] = tri.p2.z
        
        verts[#verts+1] = tri.p3.x
        verts[#verts+1] = tri.p3.y
        verts[#verts+1] = tri.p3.z


        -- rotate copies
        local p1x,p1y,p1z = rotate_vec(tri.p1.x,tri.p1.y,tri.p1.z, r_matrix)
        local p2x,p2y,p2z = rotate_vec(tri.p2.x,tri.p2.y,tri.p2.z, r_matrix)
        local p3x,p3y,p3z = rotate_vec(tri.p3.x,tri.p3.y,tri.p3.z, r_matrix)

        -- translate the mesh away from camera so points have positive z
        p1z = p1z + camera_distance
        p2z = p2z + camera_distance
        p3z = p3z + camera_distance

        --[[ Backface culling in view-space
             only calc tris in view ]]
        local nx,ny,nz = normal(p1x,p1y,p1z, p2x,p2y,p2z, p3x,p3y,p3z)
        local viewVec = {x=0, y=0, z=-1} -- camera looks down -Z in view space
        local dot = nx*viewVec.x + ny*viewVec.y + nz*viewVec.z
        if dot < 0 then
            -- project to NDC
            local s1x,s1y = project_to_screen(p1x,p1y,p1z, p_matrix, ww, wh)
            local s2x,s2y = project_to_screen(p2x,p2y,p2z, p_matrix, ww, wh)
            local s3x,s3y = project_to_screen(p3x,p3y,p3z, p_matrix, ww, wh)

            local avgz = (p1z + p2z + p3z) / 3

            drawlist[#drawlist+1] = {
                p1x=s1x, p1y=s1y, p1z=p1z,
                p2x=s2x, p2y=s2y, p2z=p2z,
                p3x=s3x, p3y=s3y, p3z=p3z,
                world1={x=p1x,y=p1y,z=p1z},
                world2={x=p2x,y=p2y,z=p2z},
                world3={x=p3x,y=p3y,z=p3z},
                z=avgz
            }
        end
    end

    -- Sort FAR => NEAR so painter draws back-to-front
    table.sort(drawlist, depth_cmp)

    -- Draw sorted triangles
    for i=1,#drawlist do 
        local t = drawlist[i]
        local nx,ny,nz = normal(
           t.world1.x, t.world1.y, t.world1.z,
           t.world2.x, t.world2.y, t.world2.z,
           t.world3.x, t.world3.y, t.world3.z
        )
        _setColour(1)
        love.graphics.polygon("fill", 
            t.p1x, t.p1y, 
            t.p2x, t.p2y, 
            t.p3x, t.p3y)
        --[[_setColour(10)--pale orange
        love.graphics.line(t.p1x, t.p1y, t.p2x, t.p2y)
        --_setColour(12)--purple
        love.graphics.line(t.p1x, t.p1y, t.p3x, t.p3y)
        --_setColour(15)--blue
        love.graphics.line(t.p2x, t.p2y, t.p3x, t.p3y)]]
    end
    love.graphics.setShader()
end