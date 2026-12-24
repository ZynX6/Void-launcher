local v={"26.4.1","26.3","26.2","1.21.11","1.20.1","1.16.5","1.8.9"}
local i=2
local t=1
local msg="Void Launcher"
local c={{.05,.02,.1},{0,0,0},{.02,.05,.15},{.12,.02,.03}}
local b={{.45,.2,.9},{.3,.3,.35},{.1,.4,.95},{.85,.15,.25}}
local btns={}
local function add(s,y,f,p)
btns[#btns+1]={s=s,y=y,f=f,p=p}
end
local function build()
btns={}
local h=love.graphics.getHeight()*.4
add("PLAY",h,function()msg="Starting "..v[i]end,1)
add("Version: "..v[i],h+80,function()i=i%#v+1 end)
add("Theme "..t,h+160,function()t=t%4+1 end)
end
function love.load()build()end
function love.update()build()end
function love.draw()
local W=love.graphics.getWidth()
love.graphics.clear(c[t])
love.graphics.setColor(1,1,1)
love.graphics.printf(msg,0,60,W,"center",0,3,3)
love.graphics.printf("VoidPlayer | "..v[i],0,130,W,"center",0,1.5,1.5)
for _,x in ipairs(btns)do
if x.p then love.graphics.setColor(.2,.8,.35)else love.graphics.setColor(b[t])end
love.graphics.rectangle("fill",W/2-150,x.y,300,60,12,12)
love.graphics.setColor(1,1,1)
love.graphics.printf(x.s,W/2-150,x.y+18,300,"center",0,1.6,1.6)
end
end
function love.touchpressed(_,x,y)
local W=love.graphics.getWidth()
for _,z in ipairs(btns)do
if x>W/2-150 and x<W/2+150 and y>z.y and y<z.y+60 then z.f()end
end
end
function love.mousepressed(x,y)love.touchpressed(0,x,y)end
