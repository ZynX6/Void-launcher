-- Void Launcher v1.0
local screen = "home"
local message = "Void Launcher"
local toast = ""
local toastTime = 0
local editingName = false
local scroll = 0

local versions = {
  "26.4.1","26.4","26.3","26.2","26.1",
  "1.21.11","1.21.10","1.21.8","1.21.4","1.21.1",
  "1.20.6","1.20.4","1.20.1","1.19.4","1.18.2",
  "1.16.5","1.12.2","1.8.9",
}

local data = {
  version = "26.3",
  username = "VoidPlayer",
  ram = 2048,
  theme = 1,
  renderer = "OpenGL ES 3",
  fullscreen = true,
}

local themes = {
  {name="Void Purple", bg={0.05,0.02,0.10}, btn={0.45,0.20,0.90}, play={0.20,0.80,0.35}},
  {name="Void Black",  bg={0.02,0.02,0.02}, btn={0.28,0.28,0.32}, play={0.20,0.80,0.35}},
  {name="Void Blue",   bg={0.02,0.05,0.15}, btn={0.10,0.40,0.95}, play={0.20,0.80,0.35}},
  {name="Void Red",    bg={0.12,0.02,0.03}, btn={0.85,0.15,0.25}, play={0.20,0.80,0.35}},
  {name="Void Green",  bg={0.02,0.10,0.05}, btn={0.15,0.65,0.35}, play={0.45,0.20,0.90}},
}

local renderers = {"OpenGL ES 3", "OpenGL ES 2", "Vulkan", "Zink"}
local buttons = {}

local function saveData()
  local text = table.concat({
    data.version, data.username, tostring(data.ram),
    tostring(data.theme), data.renderer, tostring(data.fullscreen)
  }, "\n")
  love.filesystem.write("void_save.txt", text)
end

local function loadData()
  if not love.filesystem.getInfo("void_save.txt") then return end
  local lines = {}
  for line in love.filesystem.lines("void_save.txt") do
    table.insert(lines, line)
  end
  data.versio
