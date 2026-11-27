-- =====================================================================
-- HK_00C_DiagnosticoTerreno | Projeto Hawkins | ETAPA 0 | Tipo: Script
-- Local: o MESMO lugar do HK_00A_DiagnosticoAPIs
-- Testa o Terrain por script, mede a velocidade do aparelho, gera as
-- recomendacoes e mostra um PAINEL no mundo com o resumo da Etapa 0.
-- Testes de terreno ficam em X=2400 Y=400 Z=2400 e sao apagados no fim.
-- Pode rodar varias vezes sem duplicar nada. Sintaxe: Lua 5.1.
-- =====================================================================

local VERSAO = "HK_00C_DiagnosticoTerreno v1.0"
local PREFIXO = "[HK][Diag-C] "
local nOK, nFalha = 0, 0
local falhas, res = {}, {}

local espera = wait
pcall(function()
	if type(task) == "table" and type(task.wait) == "function" then espera = task.wait end
end)

local function info(texto)
	print(PREFIXO .. "INFO  | " .. tostring(texto))
end

local function registrar(cat, nome, ok, detalhe)
	res[nome] = ok
	local linha = "FALHA | "
	if ok then
		nOK = nOK + 1
		linha = "OK    | "
	else
		nFalha = nFalha + 1
		table.insert(falhas, nome)
	end
	linha = PREFIXO .. linha .. cat .. " | " .. nome
	if detalhe ~= nil and tostring(detalhe) ~= "" then linha = linha .. " -> " .. tostring(detalhe) end
	print(linha)
end

local function testar(cat, nome, f)
	local ok, ret = pcall(f)
	local detalhe = ""
	if not ok then detalhe = ret elseif type(ret) == "string" then detalhe = ret end
	registrar(cat, nome, ok and ret ~= false, detalhe)
end

local function obterPasta(pai, nome)
	local p = pai:FindFirstChild(nome)
	if not p then
		p = Instance.new("Folder")
		p.Name = nome
		p.Parent = pai
	end
	return p
end

print(PREFIXO .. "================ " .. VERSAO .. " ================")
local pastaHawkins = obterPasta(workspace, "Hawkins")
local pastaEstado = obterPasta(pastaHawkins, "_Estado")
local terreno = workspace.Terrain
local P = Vector3.new(2400, 400, 2400)
local ROCHA = Enum.Material.Rock

-- ------------------------------------------------------------ 1. Funcoes do Terrain
testar("Terrain", "FillBlock", function() terreno:FillBlock(CFrame.new(P), Vector3.new(8, 8, 8), ROCHA) end)
testar("Terrain", "FillBall", function() terreno:FillBall(P + Vector3.new(20, 0, 0), 4, ROCHA) end)
testar("Terrain", "FillWedge", function()
	terreno:FillWedge(CFrame.new(P + Vector3.new(40, 0, 0)), Vector3.new(8, 8, 8), ROCHA)
end)
testar("Terrain", "FillCylinder", function()
	terreno:FillCylinder(CFrame.new(P + Vector3.new(60, 0, 0)), 8, 4, ROCHA)
end)
testar("Terrain", "Escavar com Air", function()
	terreno:FillBlock(CFrame.new(P + Vector3.new(60, 0, 0)), Vector3.new(4, 4, 4), Enum.Material.Air)
end)
testar("Terrain", "Get/SetMaterialColor", function()
	terreno:SetMaterialColor(Enum.Material.Grass, terreno:GetMaterialColor(Enum.Material.Grass))
end)
testar("Terrain", "ReadVoxels/WriteVoxels", function()
	local reg = Region3.new(P + Vector3.new(-8, 12, -8), P + Vector3.new(8, 28, 8)):ExpandToGrid(4)
	local mats, occ = terreno:ReadVoxels(reg, 4)
	local tam = mats.Size
	for x = 1, tam.X do
		for y = 1, tam.Y do
			for z = 1, tam.Z do
				mats[x][y][z] = Enum.Material.Basalt
				occ[x][y][z] = 1
			end
		end
	end
	terreno:WriteVoxels(reg, 4, mats, occ)
	return terreno:ReadVoxels(reg, 4)[1][1][1] == Enum.Material.Basalt
end)
testar("Terrain", "Clouds", function()
	local c = terreno:FindFirstChildOfClass("Clouds")
	if c then return "ja existe" end
	local novo = Instance.new("Clouds")
	novo.Parent = terreno
	novo:Destroy()
end)
testar("Raycast", "workspace:Raycast (Terrain)", function()
	local r = workspace:Raycast(P + Vector3.new(0, 50, 0), Vector3.new(0, -100, 0))
	return r ~= nil and r.Instance == terreno
end)

-- ------------------------------------------------------------ 2. Velocidade do aparelho
local tLua, tRuido, tParts, tFill = -1, -1, -1, -1
espera()
pcall(function()
	local t0, s = os.clock(), 0
	for i = 1, 200000 do s = s + i * 0.5 end
	tLua = os.clock() - t0
end)
espera()
pcall(function()
	local t0, s = os.clock(), 0
	for i = 1, 20000 do s = s + math.noise(i * 0.013, 0.5, i * 0.007) end
	tRuido = os.clock() - t0
end)
espera()
pcall(function()
	local t0, f = os.clock(), Instance.new("Folder")
	for i = 1, 300 do
		local p = Instance.new("Part")
		p.Anchored = true
		p.Size = Vector3.new(2, 2, 2)
		p.Position = P + Vector3.new((i % 20) * 3, 300, math.floor(i / 20) * 3)
		p.Material = Enum.Material.Brick
		p.Parent = f
	end
	f.Parent = workspace
	tParts = os.clock() - t0
	f:Destroy()
end)
espera()
pcall(function()
	local t0 = os.clock()
	for gx = 0, 19 do
		for gz = 0, 19 do
			local h = 6 + math.noise(gx * 0.2, gz * 0.2) * 4
			local cf = CFrame.new(P.X - 80 + gx * 8 + 4, P.Y - 40 + h / 2, P.Z + 100 + gz * 8 + 4)
			terreno:FillBlock(cf, Vector3.new(8, h, 8), Enum.Material.Grass)
		end
	end
	tFill = (os.clock() - t0) / 400
end)
info(string.format("Loop Lua 200k: %.3f s | math.noise 20k: %.3f s | 300 Parts: %.3f s", tLua, tRuido, tParts))
if tFill > 0 then
	info(string.format("FillBlock: %.5f s/chamada | mapa em 8 studs: ~%.0f s | em 16 studs: ~%.0f s",
		tFill, tFill * 65536, tFill * 16384))
end

-- ------------------------------------------------------------ 3. Limpeza dos testes
espera()
pcall(function()
	terreno:FillBlock(CFrame.new(P + Vector3.new(0, 0, 125)), Vector3.new(260, 140, 300), Enum.Material.Air)
end)

-- ------------------------------------------------------------ 4. Recomendacoes
-- Espera ate 30 s pelo HK_00A (para saber se require funcionou)
local inicio = os.clock()
while not pastaEstado:FindFirstChild("E00A_Diagnostico") and os.clock() - inicio < 30 do espera(0.5) end
local valorRequire = pastaEstado:FindFirstChild("E00A_RequireOK")
local resumoA = pastaEstado:FindFirstChild("E00A_Resumo")

local recs = {}
local function recomendar(t)
	table.insert(recs, t)
	info("RECOMENDACAO: " .. t)
end
if valorRequire == nil then recomendar("HK_00A nao rodou: conferir instalacao")
elseif valorRequire.Value then recomendar("Compartilhar codigo com ModuleScript")
else recomendar("Sem require: usar _G (ver HK_00B) ou Plano B") end
if res["ReadVoxels/WriteVoxels"] then recomendar("Terreno com WriteVoxels (rapido e suave)")
elseif tFill > 0 and tFill * 65536 < 90 then recomendar("Terreno FillBlock em celulas de 8 studs")
elseif tFill > 0 and tFill * 16384 < 90 then recomendar("Terreno FillBlock em celulas de 16 studs")
elseif tFill > 0 then recomendar("Terreno 16 studs + MODO_LEVE (aparelho lento)")
else recomendar("Terrain por script falhou: ver falhas de Terrain") end
if res["workspace:Raycast (Terrain)"] then recomendar("Assentar objetos com workspace:Raycast")
else recomendar("Assentar objetos pela grade de alturas") end

-- ------------------------------------------------------------ 5. Painel visivel no mundo
local pastaPainel = obterPasta(pastaHawkins, "_Diagnostico")
local velho = pastaPainel:FindFirstChild("PainelDiagnostico")
if velho then velho:Destroy() end
pcall(function()
	local painel = Instance.new("Part")
	painel.Name = "PainelDiagnostico"
	painel.Anchored = true
	painel.CanCollide = true
	painel.Size = Vector3.new(24, 14, 1)
	painel.CFrame = CFrame.new(0, 9, -30)
	painel.Color = Color3.fromRGB(25, 25, 30)
	painel.Material = Enum.Material.SmoothPlastic
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Back
	gui.Parent = painel
	local txt = Instance.new("TextLabel")
	txt.Size = UDim2.new(1, 0, 1, 0)
	txt.BackgroundTransparency = 1
	txt.TextColor3 = Color3.fromRGB(235, 235, 235)
	txt.TextScaled = true
	txt.TextXAlignment = Enum.TextXAlignment.Left
	txt.TextYAlignment = Enum.TextYAlignment.Top
	local textoFalhas = "nenhuma"
	if #falhas > 0 then textoFalhas = table.concat(falhas, ", ") end
	local textoA = "HK_00A: sem resultado"
	if resumoA then textoA = resumoA.Value end
	txt.Text = "ETAPA 0 - DIAGNOSTICO\n" .. textoA .. "\nTerreno OK: " .. nOK .. "  FALHAS: " .. nFalha ..
		" (" .. textoFalhas .. ")\n\n" .. table.concat(recs, "\n") ..
		string.format("\n\nFillBlock: %.5f s  |  300 Parts: %.2f s", tFill, tParts)
	txt.Parent = gui
	painel.Parent = pastaPainel
end)

-- ------------------------------------------------------------ 6. Sinal de etapa concluida
local flag = pastaEstado:FindFirstChild("E00C_Diagnostico")
if not flag then
	flag = Instance.new("BoolValue")
	flag.Name = "E00C_Diagnostico"
	flag.Parent = pastaEstado
end
flag.Value = true
print(PREFIXO .. string.format("CONCLUIDO | OK: %d | FALHAS: %d", nOK, nFalha))
