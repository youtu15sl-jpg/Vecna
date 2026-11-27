-- =====================================================================
-- HK_00A_DiagnosticoAPIs | Projeto Hawkins | ETAPA 0 | Tipo: Script
-- Local: ServerScriptService (alternativa: Workspace > Hawkins > _Scripts)
-- Testa bibliotecas, sintaxe, servicos, classes, propriedades e a
-- comunicacao entre scripts no Studio Lite. NAO constroi o mapa.
-- Objetos de teste ficam em X=2400 Z=2400 e sao apagados no final.
-- Pode rodar varias vezes sem duplicar nada. Sintaxe: Lua 5.1.
-- =====================================================================

local VERSAO = "HK_00A_DiagnosticoAPIs v1.0"
local PREFIXO = "[HK][Diag-A] "
local nOK, nFalha = 0, 0
local falhas, res = {}, {}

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

-- Executa f() protegido. Falha se der erro ou se f() retornar false.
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

local function definirValor(pasta, classe, nome, valor)
	local v = pasta:FindFirstChild(nome)
	if not v then
		v = Instance.new(classe)
		v.Name = nome
		v.Parent = pasta
	end
	v.Value = valor
end

print(PREFIXO .. "================ " .. VERSAO .. " ================")
info("Versao Lua: " .. tostring(_VERSION))
pcall(function() info("Local deste script: " .. script:GetFullName()) end)
pcall(function()
	local rs = game:GetService("RunService")
	info("Servidor=" .. tostring(rs:IsServer()) .. "  Cliente=" .. tostring(rs:IsClient()))
end)

-- ------------------------------------------------------------ 1. Bibliotecas
local funcoes = {
	{"task.wait", function() return task.wait end}, {"task.spawn", function() return task.spawn end},
	{"Random.new", function() return Random.new end}, {"math.noise", function() return math.noise end},
	{"math.clamp", function() return math.clamp end}, {"os.clock", function() return os.clock end},
	{"typeof", function() return typeof end}, {"table.find", function() return table.find end},
	{"table.clear", function() return table.clear end}, {"string.split", function() return string.split end},
}
for _, item in ipairs(funcoes) do
	testar("Biblioteca", item[1], function()
		if type(item[2]()) ~= "function" then error("ausente") end
	end)
end
testar("Biblioteca", "Random:NextNumber", function()
	return tostring(math.floor(Random.new(42):NextNumber() * 1000))
end)

-- ------------------------------------------------------------ 2. Sintaxe moderna
if type(loadstring) == "function" then
	local sintaxes = {
		{"Sintaxe +=", "local x = 1 x += 1 return x"},
		{"Sintaxe continue", "for i = 1, 2 do if i == 1 then continue end end return 1"},
		{"Sintaxe interpolacao", "local a = 1 return `v{a}`"},
		{"Sintaxe if-expressao", "local a = if true then 1 else 2 return a"},
		{"Sintaxe iteracao generalizada", "for k, v in {1} do end return 1"},
		{"Sintaxe divisao //", "return 7 // 2"},
		{"Sintaxe tipos", "local x: number = 1 return x"},
	}
	for _, s in ipairs(sintaxes) do
		testar("Sintaxe", s[1], function()
			local f, erro = loadstring(s[2])
			if not f then error(erro) end
			f()
		end)
	end
else
	info("loadstring indisponivel: sintaxe moderna nao testavel. Usaremos Lua 5.1.")
end

-- ------------------------------------------------------------ 3. Servicos
local servicos = {"Workspace", "Lighting", "Players", "RunService", "ServerScriptService",
	"ServerStorage", "ReplicatedStorage", "TweenService", "MaterialService",
	"CollectionService", "Debris", "SoundService", "StarterGui"}
for _, nome in ipairs(servicos) do
	testar("Servico", nome, function() return game:GetService(nome) ~= nil end)
end

-- ------------------------------------------------------------ 4. Classes
local classes = {"Part", "WedgePart", "CornerWedgePart", "TrussPart", "Model", "Folder",
	"BoolValue", "IntValue", "StringValue", "SpecialMesh", "PointLight", "SpotLight",
	"SurfaceLight", "ParticleEmitter", "Fire", "Smoke", "Beam", "Attachment", "Atmosphere",
	"Sky", "Clouds", "ColorCorrectionEffect", "BloomEffect", "SunRaysEffect",
	"DepthOfFieldEffect", "Decal", "Texture", "SurfaceGui", "BillboardGui", "TextLabel",
	"Sound", "SpawnLocation", "BindableEvent", "ModuleScript"}
for _, c in ipairs(classes) do
	testar("Classe", c, function() Instance.new(c):Destroy() end)
end

-- ------------------------------------------------------------ 5. Propriedades e materiais
local pastaHawkins = obterPasta(workspace, "Hawkins")
local pastaEstado = obterPasta(pastaHawkins, "_Estado")
local antigo = pastaHawkins:FindFirstChild("_DiagTempA")
if antigo then antigo:Destroy() end
local temp = obterPasta(pastaHawkins, "_DiagTempA")

local P = Vector3.new(2400, 700, 2400)
local peca = Instance.new("Part")
peca.Anchored = true
peca.Size = Vector3.new(10, 1, 10)
peca.Position = P
peca.Parent = temp

testar("Propriedade", "Part.CanQuery", function() peca.CanQuery = true end)
testar("Propriedade", "Part.CanTouch", function() peca.CanTouch = false end)
testar("Propriedade", "Part.CastShadow", function() peca.CastShadow = false end)
testar("Propriedade", "Atributos", function()
	peca:SetAttribute("HK", 7)
	return peca:GetAttribute("HK") == 7
end)
local materiais = {"Asphalt", "Brick", "WoodPlanks", "Slate", "CorrodedMetal", "CrackedLava",
	"Concrete", "RoofShingles", "Plaster", "ClayRoofTiles", "Cardboard"}
for _, m in ipairs(materiais) do
	testar("Material", m, function() peca.Material = Enum.Material[m] end)
end
testar("Propriedade", "Model:PivotTo", function()
	local mod = Instance.new("Model")
	local p2 = peca:Clone()
	p2.Parent = mod
	mod.PrimaryPart = p2
	mod.Parent = temp
	mod:PivotTo(CFrame.new(P + Vector3.new(0, 20, 0)))
	return math.abs(p2.Position.Y - (P.Y + 20)) < 0.1
end)
testar("Propriedade", "SpecialMesh elipsoide", function()
	local sm = Instance.new("SpecialMesh")
	sm.MeshType = Enum.MeshType.Sphere
	sm.Scale = Vector3.new(1, 0.6, 1)
	sm.Parent = peca:Clone()
end)
pcall(function() info("Workspace.StreamingEnabled = " .. tostring(workspace.StreamingEnabled)) end)
pcall(function() info("Lighting.Technology = " .. tostring(game:GetService("Lighting").Technology)) end)
pcall(function() info("Workspace.Gravity = " .. tostring(workspace.Gravity)) end)
pcall(function() info("Use2022Materials = " .. tostring(game:GetService("MaterialService").Use2022Materials)) end)

-- ------------------------------------------------------------ 6. Raycast em Part
testar("Raycast", "workspace:Raycast (Part)", function()
	local r = workspace:Raycast(P + Vector3.new(0, 10, 0), Vector3.new(0, -20, 0), RaycastParams.new())
	return r ~= nil and r.Instance == peca
end)
testar("Raycast", "FindPartOnRay (legado)", function()
	return workspace:FindPartOnRayWithIgnoreList(Ray.new(P + Vector3.new(0, 10, 0), Vector3.new(0, -20, 0)), {}) == peca
end)
temp:Destroy()

-- ------------------------------------------------------------ 7. Comunicacao entre scripts
testar("Comunicacao", "_G (escrita)", function()
	_G.HK_DIAG = {versao = VERSAO, momento = os.clock()}
	return _G.HK_DIAG ~= nil
end)
local modulo = nil
pcall(function() modulo = script.Parent:FindFirstChild("HK_ModuloTeste") end)
if not modulo then
	pcall(function() modulo = game:GetService("ServerScriptService"):FindFirstChild("HK_ModuloTeste") end)
end
if modulo then
	testar("Comunicacao", "require(ModuleScript)", function()
		local m = require(modulo)
		return m.mensagem == "HK_OK" and m.somar(2, 3) == 5
	end)
else
	registrar("Comunicacao", "require(ModuleScript)", false, "HK_ModuloTeste nao encontrado ao lado deste script")
end

-- ------------------------------------------------------------ 8. Resultado para os outros scripts
local lista = {}
for i = 1, math.min(#falhas, 8) do table.insert(lista, falhas[i]) end
local textoFalhas = "nenhuma"
if #lista > 0 then textoFalhas = table.concat(lista, ", ") end
definirValor(pastaEstado, "StringValue", "E00A_Resumo", "APIs OK: " .. nOK .. "  FALHAS: " .. nFalha .. "  (" .. textoFalhas .. ")")
definirValor(pastaEstado, "BoolValue", "E00A_RequireOK", res["require(ModuleScript)"] == true)
definirValor(pastaEstado, "BoolValue", "E00A_RaycastOK", res["workspace:Raycast (Part)"] == true)
definirValor(pastaEstado, "BoolValue", "E00A_Diagnostico", true)
print(PREFIXO .. string.format("CONCLUIDO | OK: %d | FALHAS: %d", nOK, nFalha))
