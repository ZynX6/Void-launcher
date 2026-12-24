local W,H=0,0
local screen="menu"
local versions={"26.3","26.2","26.1","1.21.11","1.21.8","1.20.1"}
local vi=1
local theme=1
local ram=2
local progress=0
local name="VoidPlayer"
local themes={{0.02,0.05,0.15},{0.1,0.02,0.18},{0.02,0.12,0.08},{0.15,0.05,0.02}}
function love.load()
love.keyboard.setTextInput(false)
end
function btn(x,y,w,h,text,col)
love.graphics.setColor(col)
love.graphics.rectangle("fill",x,y,w,h,18,18)
love.graphics.setColor(1,1,1)
love.graphics.printf(text,x,y+h/2-10,w,"center")
end
function love.draw()
W,H=love.graphics.getDimensions()
local bg=themes[theme]
love.graphics.clear(bg[1],bg[2],bg[3])
love.graphics.setColor(1,1,1)
love.graphics.printf("VOID LAUNCHER",0,H*0.08,W,"center")
love.graphics.printf(name.." | "..versions[vi],0,H*0.15,W,"center")
local bw=W*0.8
local bx=W*0.1
if screen=="menu" then
btn(bx,H*0.32,bw,70,"PLAY",{0.15,0.75,0.3})
btn(bx,H*0.32+90,bw,70,"Version: "..versions[vi],{0.1,0.4,0.95})
btn(bx,H*0.32+180,bw,70,"RAM: "..ram.." GB",{0.1,0.4,0.95})
btn(bx,H*0.32+270,bw,70,"Theme "..theme,{0.1,0.4,0.95})
elseif screen=="launch" then
love.graphics.printf("Launching Minecraft "..versions[vi].." ...",0,H*0.4,W,"center")
love.graphics.setColor(0.3,0.3,0.3)
love.graphics.rectangle("fill",bx,H*0.5,bw,25,10,10)
love.graphics.setColor(0.15,0.75,0.3)
love.graphics.rectangle("fill",bx,H*0.5,bw*progress,25,10,10)
love.graphics.setColor(1,1,1)
love.graphics.printf(math.floor(progress*100).."%",0,H*0.5+40,W,"center")
if progress>=1 then
love.graphics
