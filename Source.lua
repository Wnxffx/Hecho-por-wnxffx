-- Asegúrate de ejecutar el script en un entorno seguro y legal

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Funciones de movimiento
function correrRapido()
    humanoid.WalkSpeed = 100 -- Aumenta la velocidad de caminata
end

function normalizarVelocidad()
    humanoid.WalkSpeed = 16 -- Velocidad normal
end

function saltarAlto()
    humanoid.JumpPower = 150 -- Aumenta el poder de salto
end

function normalizarSalto()
    humanoid.JumpPower = 50 -- Poder de salto normal
end

function volar()
    local bodyFly = Instance.new("BodyVelocity")
    bodyFly.Velocity = Vector3.new(0, 50, 0) -- Velocidad de vuelo
    bodyFly.MaxForce = Vector3.new(4000, 4000, 4000) -- Fuerza máxima
    bodyFly.Parent = character.HumanoidRootPart

    -- Volar hasta que se desactive
    while true do
        wait(0.1)
        if not bodyFly.Parent then break end
    end
end

function desactivarVuelo()
    for _, v in pairs(character.HumanoidRootPart:GetChildren()) do
        if v:IsA("BodyVelocity") then
            v:Destroy()
        end
    end
end

-- Crear botones en la interfaz
local ScreenGui = Instance.new("ScreenGui")
local runButton = Instance.new("TextButton")
local jumpButton = Instance.new("TextButton")
local flyButton = Instance.new("TextButton")

ScreenGui.Parent = player:WaitForChild("PlayerGui")

-- Configuración del botón de correr
runButton.Size = UDim2.new(0, 200, 0, 50)
runButton.Position = UDim2.new(0.1, 0, 0.1, 0)
runButton.Text = "Correr Rápido"
runButton.Parent = ScreenGui

runButton.MouseButton1Click:Connect(function()
    correrRapido()
end)

-- Configuración del botón de saltar alto
jumpButton.Size = UDim2.new(0, 200, 0, 50)
jumpButton.Position = UDim2.new(0.1, 0, 0.3, 0)
jumpButton.Text = "Saltar Alto"
jumpButton.Parent = ScreenGui

jumpButton.MouseButton1Click:Connect(function()
    saltarAlto()
    wait(2) -- Dura 2 segundos
    normalizarSalto()
end)

-- Configuración del botón de volar
flyButton.Size = UDim2.new(0, 200, 0, 50)
flyButton.Position = UDim2.new(0.1, 0, 0.5, 0)
flyButton.Text = "Volando"
flyButton.Parent = ScreenGui

flyButton.MouseButton1Click:Connect(function()
    volar()
end)

-- Ejemplo para desactivar vuelo (puedes añadir otro botón para esto)
player.AncestryChanged:Connect(function(_, parent)
    if not parent then
        desactivarVuelo()
    end
end)
