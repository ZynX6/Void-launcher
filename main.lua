local screen="home"
local versions={"26.4.1","26.3","26.2","1.21.11","1.21.4","1.20.1","1.19.4","1.16.5","1.12.2","1.8.9"}
local vi=2
local theme=1
local ram=2048
local msg="Void Launcher"
local themes={
{bg={0.05,0.02,0.1},btn={0.45,0.2,0.9}},
{bg={0.02,0.02,0.02},btn={0.3,0.3,0.35}},
{bg={0.02,0.05,0.15},btn={0.1,0.4,0.95}},
{bg={0.12,0.02,0.03},btn={0.85,0.15,0.25}},
}
local buttons={}
local function add(text,y,action,play)
table.insert(buttons,{text=text,x=love.graphics.getWidth()/2-150,y=y,w=300,h=60,action=action,play=play})
end
local function build()
buttons={}
local H=love.graphics.getHeight()
if screen=="home" then
add("PLAY",H*0.4,function() msg="Starting "..versions[vi] end,true)
add("Version: "..versions[vi],H*0.4+80,function() screen="versions" end)
add("Settings",H*0.4+160,function() screen="settings" end)
elseif screen=="versions" then
for i,v in ipairs(versions) do
add(v,140+i*65,function() vi=i screen="home" msg="Void Launcher" end)
end
else
add("Theme "..theme,240,function() theme=theme%#themes+1 end)
add("RAM: "..ram.." MB",320,function() ram=ram>=4096 and 1024 or ram+512 end)
add("Back",400,function() screen="home" end)
end
end
function love.load() build() end
function love.update() build() end
function love.draw()
local th=themes
local versions={"26.4.1","26.3","26.2","1.21.11","1.21.4","1.20.1","1.19.4","1.16.5","1.12.2","1.8.9"}
local vi=2
local theme=1
local ram=2048
local msg="Void Launcher"
local themes={
{bg={0.05,0.02,0.1},btn={0.45,0.2,0.9}},
{bg={0.02,0.02,0.02},btn={0.3,0.3,0.35}},
{bg={0.02,0.05,0.15},btn={0.1,0.4,0.95}},
{bg={0.12,0.02,0.03},btn={0.85,0.15,0.25}},
}
local buttons={}
local function add(text,y,action,play)
table.insert(buttons,{text=text,x=love.graphics.getWidth()/2-150,y=y,w=300,h=60,action=action,play=play})
end
local function build()
buttons={}
local H=love.graphics.getHeight()
if screen=="home" then
add("PLAY",H*0.4,function() msg="Starting "..versions[vi] end,true)
add("Version: "..versions[vi],H*0.4+80,function() screen="versions" end)
add("Settings",H*0.4+160,function() screen="settings" end)
elseif screen=="versions" then
for i,v in ipairs(versions) do
add(v,140+i*65,function() vi=i screen="home" msg="Void Launcher" end)
end
else
add("Theme "..theme,240,function() theme=theme%#themes+1 end)
add("RAM: "..ram.." MB",320,function() ram=ram>=4096 and 1024 or ram+512 end)
add("Back",400,function() screen="home" end)
end
end
function love.load() build() end
function love.update() build() end
function love.draw()
local th=themes[theme]
local W=love.graphics.getWidth()
love.graphics.clear(th.bg)
love.graphics.setColor(1,1,1)
love.graphics.printf(msg,0,60,W,"center",0,3,3)
love.graphics.printf("VoidPlayer | "..versions[vi],0,130,W,"center",0,1.5,1.5)
for if b.play then love.graphics.setColor(0.2,0.8,0.35) else love.graphics.setColor(th.btn) end
love.graphics.rectangle("fill",b.x,b.y,b.w,b.h,12,12)
love.graphics.setColor(1,1,1)
love.graphics.printf(b.text,b.x,b.y+18,b.w,"center",0,1.6,1.6)
end
end
function love.touchpressed(id,x,y)
for _,b in ipairs(buttons) do
if x>b.x and x<b.x+b.w and y>b.y and y<b.y+b.h then b.action() end
end
end
function love.mousepressed(x,y) love.touchpressed(0,x,y) end
