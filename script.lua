
local VERSAO_SCRIPT = "v57 VOID ANCHOR + KARMA SPAM"

print("==================================")
print("[VECNA] SCRIPT INICIANDO " .. VERSAO_SCRIPT)
print("==================================")

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local runService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local UIS = game:GetService("UserInputService")
local Debris = game:GetService("Debris")

_G.IntroMetaAtiva = true

local function tocarIntroMetaDominiun()
	local TweenServiceIM    = game:GetService("TweenService")
	local SoundServiceIM    = game:GetService("SoundService")
	local ContentProviderIM = game:GetService("ContentProvider")

	local function getTargetIM()
		local okHui, hui = pcall(function() return gethui and gethui() end)
		if okHui and hui then return hui end
		local okC, cg = pcall(function() return game:GetService("CoreGui") end)
		return (okC and cg) or playerGui
	end

	local LETRAS_IMAGENS = {
		M = 92257665200369, E = 126430178782020, T = 117996148129242, A = 108737450277750,
		D = 87567240974547, O = 132952416185827, ["Í"] = 139661122799746,
		N = 124353822895005, I = 92277165519921, U = 70483826926860,
	}
	local SOM_ID = 9046476113

	local CONFIG = {
		inicio = {
			{char="M", anim="FADE-IN",   vel=6.30, dir="→", tam=6.40},
			{char="E", anim="ZOOM-OUT",  vel=6.10, dir="←", tam=1.89},
			{char="T", anim="DESCER",    vel=5.50, dir="→", tam=4.70, cortFim=0.5},
			{char="A", anim="SLIDE-DIR", vel=6.50, dir="←", tam=3.00},
		},
		frase = {
			{char="M", tX=0.3070, tY=0.3450, tam=0.960, grupo="META"},
			{char="E", tX=0.4520, tY=0.3450, tam=0.840, grupo="META"},
			{char="T", tX=0.5720, tY=0.3450, tam=0.870, grupo="META"},
			{char="A", tX=0.6870, tY=0.3450, tam=0.900, grupo="META"},
			{char="D", tX=0.1500, tY=0.6600, tam=1.310, grupo="DOM"},
			{char="O", tX=0.2900, tY=0.6600, tam=1.020, grupo="DOM"},
			{char="M", tX=0.4100, tY=0.6550, tam=1.000, grupo="DOM"},
			{char="Í", tX=0.5000, tY=0.6200, tam=1.160, grupo="DOM"},
			{char="N", tX=0.5750, tY=0.6450, tam=0.980, grupo="DOM"},
			{char="I", tX=0.6550, tY=0.6450, tam=0.980, grupo="DOM"},
			{char="U", tX=0.7300, tY=0.6500, tam=1.000, grupo="DOM"},
			{char="N", tX=0.8400, tY=0.6450, tam=1.150, grupo="DOM"},
		},
		listraMeta = {x=0.4700, y=0.1450, comprimento=0.5600, anchor={0.5,0.5}, espessura=4, anim="CRESCER-CENTRO", vel=4.20},
		listraD    = {x=0.0870, y=0.5090, comprimento=0.0700, anchor={1,0.5},   espessura=5, anim="CRESCER-PONTA",  vel=4.00},
		listraN    = {x=0.8980, y=0.5140, comprimento=0.0800, anchor={0,0.5},   espessura=6, anim="CRESCER-PONTA",  vel=4.20},
	}

	local function mkImg(char, parent, size, position)
		local img = Instance.new("ImageLabel")
		img.AnchorPoint = Vector2.new(0.5, 0.5)
		img.Position = position or UDim2.fromScale(0.5, 0.5)
		img.Size = size or UDim2.fromScale(1, 1)
		img.BackgroundTransparency = 1
		img.Image = "rbxassetid://" .. (LETRAS_IMAGENS[char] or 0)
		img.ScaleType = Enum.ScaleType.Fit
		img.ResampleMode = Enum.ResamplerMode.Pixelated
		img.Parent = parent
		return img
	end

	pcall(function()
		local lista = {}
		for _, id in pairs(LETRAS_IMAGENS) do table.insert(lista, "rbxassetid://" .. id) end
		table.insert(lista, "rbxassetid://" .. SOM_ID)
		ContentProviderIM:PreloadAsync(lista)
	end)

	local function animacaoLetraImagem(char, container, mode, totalDuration, direction, cortFim)
		local assetId = LETRAS_IMAGENS[char]
		if not assetId then return end
		cortFim = cortFim or 0
		totalDuration = math.max(1, totalDuration - cortFim)
		local img
		local animDur = totalDuration + 3

		if mode == "FADE-IN" then
			img = mkImg(char, container); img.ImageTransparency = 1
			TweenServiceIM:Create(img, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {ImageTransparency = 0}):Play()
		elseif mode == "CAMERA-H" then
			local masc = Instance.new("Frame"); masc.Size = UDim2.fromScale(1, 1)
			masc.BackgroundTransparency = 1; masc.ClipsDescendants = true; masc.Parent = container
			img = Instance.new("ImageLabel"); img.AnchorPoint = Vector2.new(0.5, 0.5)
			img.Size = UDim2.fromScale(1, 1); img.BackgroundTransparency = 1
			img.Image = "rbxassetid://" .. assetId; img.ScaleType = Enum.ScaleType.Fit
			img.ResampleMode = Enum.ResamplerMode.Pixelated; img.Parent = masc
			if direction == "→" then
				img.Position = UDim2.fromScale(-0.5, 0.5)
				TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Position = UDim2.fromScale(1.5, 0.5)}):Play()
			else
				img.Position = UDim2.fromScale(1.5, 0.5)
				TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Position = UDim2.fromScale(-0.5, 0.5)}):Play()
			end
		elseif mode == "ZOOM-OUT" then
			img = mkImg(char, container, UDim2.fromScale(3.5, 3.5))
			TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Size = UDim2.fromScale(0.4, 0.4)}):Play()
		elseif mode == "SUBIR" then
			img = mkImg(char, container, UDim2.fromScale(1, 1), UDim2.fromScale(0.5, 1.5))
			TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Position = UDim2.fromScale(0.5, -0.5)}):Play()
		elseif mode == "DESCER" then
			img = mkImg(char, container, UDim2.fromScale(1, 1), UDim2.fromScale(0.5, -0.5))
			TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Position = UDim2.fromScale(0.5, 1.5)}):Play()
		elseif mode == "SLIDE-ESQ" then
			img = mkImg(char, container, UDim2.fromScale(1, 1), UDim2.fromScale(1.5, 0.5))
			TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Position = UDim2.fromScale(-0.5, 0.5)}):Play()
		elseif mode == "SLIDE-DIR" then
			img = mkImg(char, container, UDim2.fromScale(1, 1), UDim2.fromScale(-0.5, 0.5))
			TweenServiceIM:Create(img, TweenInfo.new(animDur, Enum.EasingStyle.Linear), {Position = UDim2.fromScale(1.5, 0.5)}):Play()
		end

		if img then
			img.ImageColor3 = Color3.fromRGB(255, 255, 255)
			local infoP = TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
			TweenServiceIM:Create(img, infoP, {ImageColor3 = Color3.fromRGB(255, 180, 180)}):Play()
		end
		local tempoAteFade = math.max(0.1, totalDuration - 2)
		task.wait(tempoAteFade)
		if img and img.Parent then
			TweenServiceIM:Create(img, TweenInfo.new(1, Enum.EasingStyle.Quad), {ImageTransparency = 1}):Play()
			task.wait(1)
		end
	end

	local function criarListraFrame(parent)
		local fundo = Instance.new("Frame")
		fundo.AnchorPoint = Vector2.new(0.5, 0.5); fundo.Position = UDim2.fromScale(0.5, 0.5)
		fundo.Size = UDim2.fromScale(1, 1); fundo.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		fundo.BorderSizePixel = 0; fundo.Parent = parent
		local stroke = Instance.new("UIStroke", fundo)
		stroke.Color = Color3.fromRGB(255, 20, 45); stroke.Thickness = 2
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		return fundo
	end

	local function animarListra(container, cfg)
		if cfg.anim == "CRESCER-CENTRO" then
			container.AnchorPoint = Vector2.new(0.5, 0.5)
			container.Size = UDim2.new(0, 0, 0, cfg.espessura)
			TweenServiceIM:Create(container, TweenInfo.new(cfg.vel, Enum.EasingStyle.Quad),
				{Size = UDim2.new(cfg.comprimento, 0, 0, cfg.espessura)}):Play()
		elseif cfg.anim == "CRESCER-PONTA" then
			container.Size = UDim2.new(0, 0, 0, cfg.espessura)
			TweenServiceIM:Create(container, TweenInfo.new(cfg.vel, Enum.EasingStyle.Quad),
				{Size = UDim2.new(cfg.comprimento, 0, 0, cfg.espessura)}):Play()
		end
	end

	local CANCELOU = false
	local target = getTargetIM()
	pcall(function()
		local prev = target:FindFirstChild("IntroMetaD")
		if prev then prev:Destroy() end
	end)

	local gui = Instance.new("ScreenGui")
	gui.Name = "IntroMetaD"; gui.IgnoreGuiInset = true
	gui.DisplayOrder = 9999999
	pcall(function() gui.Parent = target end)

	local bg = Instance.new("Frame", gui)
	bg.Size = UDim2.fromScale(1, 1); bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	bg.BorderSizePixel = 0

	local btnPular = Instance.new("TextButton", gui)
	btnPular.AnchorPoint = Vector2.new(1, 1)
	btnPular.Position = UDim2.new(1, -20, 1, -30)
	btnPular.Size = UDim2.fromOffset(130, 40)
	btnPular.BackgroundColor3 = Color3.fromRGB(0, 0, 0); btnPular.BackgroundTransparency = 0.4
	btnPular.Text = "PULAR INTRO ▶"; btnPular.Font = Enum.Font.GothamBold
	btnPular.TextSize = 13; btnPular.TextColor3 = Color3.fromRGB(255, 255, 255)
	Instance.new("UICorner", btnPular).CornerRadius = UDim.new(0, 4)
	local strokeBP = Instance.new("UIStroke", btnPular)
	strokeBP.Color = Color3.fromRGB(255, 255, 255); strokeBP.Thickness = 1.5; strokeBP.Transparency = 0.3

	local som = Instance.new("Sound"); som.SoundId = "rbxassetid://" .. SOM_ID
	som.Volume = 1.5; som.Parent = SoundServiceIM
	pcall(function() som:Play() end)

	local function pular()
		if CANCELOU then return end
		CANCELOU = true
		pcall(function() som:Stop() som:Destroy() end)
		TweenServiceIM:Create(bg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
		for _, child in ipairs(bg:GetDescendants()) do
			if child:IsA("ImageLabel") then
				TweenServiceIM:Create(child, TweenInfo.new(0.5), {ImageTransparency = 1}):Play()
			elseif child:IsA("Frame") then
				TweenServiceIM:Create(child, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
			elseif child:IsA("UIStroke") then
				TweenServiceIM:Create(child, TweenInfo.new(0.5), {Transparency = 1}):Play()
			end
		end
		task.wait(0.6)
		gui:Destroy()
	end
	btnPular.MouseButton1Click:Connect(pular)

	for _, c in ipairs(CONFIG.inicio) do
		if CANCELOU then _G.IntroMetaAtiva = false return end
		local vpY = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y) or 720
		local sizePx = math.floor(vpY * c.tam)
		local cont = Instance.new("Frame")
		cont.AnchorPoint = Vector2.new(0.5, 0.5); cont.Position = UDim2.fromScale(0.5, 0.5)
		cont.Size = UDim2.fromOffset(sizePx, sizePx); cont.BackgroundTransparency = 1; cont.Parent = bg
		animacaoLetraImagem(c.char, cont, c.anim, c.vel, c.dir, c.cortFim)
		if cont then cont:Destroy() end
	end
	if CANCELOU then _G.IntroMetaAtiva = false return end

	local labels = {}
	local vpY = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y) or 720
	local idxM_Meta = 1
	local jaPos = {[7]=true, [9]=true, [11]=true, [12]=true}
	local mDomTX = CONFIG.frase[7].tX; local mDomTY = CONFIG.frase[7].tY
	local startScale = 4.5
	local zc = Instance.new("Frame")
	zc.AnchorPoint = Vector2.new(0.5, 0.5)
	zc.Position = UDim2.fromScale(0.5 + (0.5 - mDomTX) * startScale, 0.5 + (0.5 - mDomTY) * startScale)
	zc.Size = UDim2.fromScale(1, 1); zc.BackgroundTransparency = 1; zc.Parent = bg
	local us = Instance.new("UIScale", zc); us.Scale = startScale

	local linfo = {}
	for idx, dados in ipairs(CONFIG.frase) do
		local baseSize = idx <= 4 and 0.46 or 0.30
		local letraSize = math.floor(vpY * baseSize * dados.tam)
		local img = Instance.new("ImageLabel")
		img.AnchorPoint = Vector2.new(0.5, 0.5); img.Size = UDim2.fromOffset(letraSize, letraSize)
		img.BackgroundTransparency = 1; img.Image = "rbxassetid://" .. (LETRAS_IMAGENS[dados.char] or 0)
		img.ScaleType = Enum.ScaleType.Fit; img.ResampleMode = Enum.ResamplerMode.Pixelated
		if jaPos[idx] then
			img.Position = UDim2.new(dados.tX, 0, dados.tY, 0)
		else
			local ex, ey
			if idx == 2 then ex, ey = -0.6, -0.6
			elseif idx == 3 then ex, ey = 1.6, -0.6
			elseif idx == 4 then ex, ey = 1.6, -0.6
			elseif idx == 5 then ex, ey = -0.6, 0.5
			elseif idx == 6 then ex, ey = 0.2, 1.6
			elseif idx == 8 then ex, ey = 0.5, 1.6
			elseif idx == 10 then ex, ey = 0.6, 1.6
			else
				ex = (dados.tX < 0.5) and -0.6 or 1.6
				ey = idx <= 4 and -0.6 or 1.6
			end
			img.Position = UDim2.new(ex, 0, ey, 0)
		end
		img.Parent = zc
		linfo[idx] = {img = img, tX = dados.tX, tY = dados.tY}
		table.insert(labels, img)
	end

	TweenServiceIM:Create(us, TweenInfo.new(12, Enum.EasingStyle.Linear), {Scale = 0.85}):Play()
	TweenServiceIM:Create(zc, TweenInfo.new(5.5, Enum.EasingStyle.Quad), {Position = UDim2.fromScale(0.5, 0.5)}):Play()

	local infoPiscaChegando = TweenInfo.new(2.0, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
	for _, info in pairs(linfo) do
		if info.img then
			info.img.ImageColor3 = Color3.fromRGB(255, 255, 255)
			TweenServiceIM:Create(info.img, infoPiscaChegando, {ImageColor3 = Color3.fromRGB(255, 180, 180)}):Play()
		end
	end

	TweenServiceIM:Create(linfo[idxM_Meta].img, TweenInfo.new(3.5, Enum.EasingStyle.Quad),
		{Position = UDim2.new(linfo[idxM_Meta].tX, 0, linfo[idxM_Meta].tY, 0)}):Play()
	task.wait(1.0)
	if CANCELOU then _G.IntroMetaAtiva = false return end

	for idx, info in pairs(linfo) do
		if not jaPos[idx] and idx ~= idxM_Meta then
			TweenServiceIM:Create(info.img, TweenInfo.new(7, Enum.EasingStyle.Quad),
				{Position = UDim2.new(info.tX, 0, info.tY, 0)}):Play()
		end
	end
	task.wait(7.5)
	if CANCELOU then _G.IntroMetaAtiva = false return end

	local listras = {}
	for _, key in ipairs({"listraMeta", "listraD", "listraN"}) do
		local cfg = CONFIG[key]
		local cont = Instance.new("Frame")
		cont.AnchorPoint = Vector2.new(cfg.anchor[1], cfg.anchor[2])
		cont.Position = UDim2.new(cfg.x, 0, cfg.y, 0)
		cont.Size = UDim2.new(0, 0, 0, cfg.espessura)
		cont.BackgroundTransparency = 1
		cont.Parent = zc
		criarListraFrame(cont)
		table.insert(listras, {container = cont, cfg = cfg})
	end

	animarListra(listras[1].container, listras[1].cfg)
	task.wait(listras[1].cfg.vel + 0.4)
	if CANCELOU then _G.IntroMetaAtiva = false return end

	animarListra(listras[2].container, listras[2].cfg)
	animarListra(listras[3].container, listras[3].cfg)
	task.wait(listras[3].cfg.vel + 0.4)
	if CANCELOU then _G.IntroMetaAtiva = false return end

	local todosElementos = {}
	for _, img in ipairs(labels) do
		if img and img.Parent then table.insert(todosElementos, img) end
	end
	for _, lst in ipairs(listras) do
		for _, c in ipairs(lst.container:GetDescendants()) do
			if c:IsA("ImageLabel") or c:IsA("Frame") or c:IsA("UIStroke") then
				table.insert(todosElementos, c)
			end
		end
	end

	local function piscar(transp, dur)
		for _, el in ipairs(todosElementos) do
			if el and el.Parent then
				if el:IsA("ImageLabel") then
					TweenServiceIM:Create(el, TweenInfo.new(dur), {ImageTransparency = transp}):Play()
				elseif el:IsA("UIStroke") then
					TweenServiceIM:Create(el, TweenInfo.new(dur), {Transparency = transp}):Play()
				elseif el:IsA("Frame") then
					TweenServiceIM:Create(el, TweenInfo.new(dur), {BackgroundTransparency = transp}):Play()
				end
			end
		end
	end
	piscar(1, 0.08); task.wait(0.1)
	piscar(0, 0.08); task.wait(0.15)
	piscar(1, 0.08); task.wait(0.1)
	piscar(0, 0.08); task.wait(0.4)
	if CANCELOU then _G.IntroMetaAtiva = false return end

	task.wait(1)
	if CANCELOU then _G.IntroMetaAtiva = false return end

	for _, el in ipairs(todosElementos) do
		if el and el.Parent then
			if el:IsA("ImageLabel") then
				TweenServiceIM:Create(el, TweenInfo.new(2), {ImageTransparency = 1}):Play()
			elseif el:IsA("UIStroke") then
				TweenServiceIM:Create(el, TweenInfo.new(2), {Transparency = 1}):Play()
			elseif el:IsA("Frame") then
				TweenServiceIM:Create(el, TweenInfo.new(2), {BackgroundTransparency = 1}):Play()
			end
		end
	end
	TweenServiceIM:Create(som, TweenInfo.new(2), {Volume = 0}):Play()
	task.wait(2)

	task.wait(1)

	pcall(function() som:Stop() som:Destroy() end)
	gui:Destroy()

	_G.IntroMetaAtiva = false
end
task.spawn(tocarIntroMetaDominiun)

local DISTANCIA_MAPA = 100000
local MAX_PARTES_DUPLICAR = 999999999
local LOTE_DUPLICACAO = 600
local TEMPO_ENTRE_LOTES = 0.03

local TEXTURA_ARVORE = "rbxassetid://5658246419"
local TEXTURA_PREDIO = "rbxassetid://9438114310"
local TEXTURA_GRAMA = "rbxassetid://2147195320"
local TEXTURA_GLOBAL = "rbxassetid://1117504214"
local TEXTURA_AGUA = "rbxassetid://1535388147"
local VIDRO_TRINCADO = "rbxassetid://1268322547"
local THUNDER_SOUND_ID = "4086060202"
local MAPA_RAIO = 1000
local ARANHA_DISTANCIA = 1100

local ativo = false
local duplicando = false
local cancelarDuplicacao = false
local mapaCopia = nil
local conns = {}
local objetos = {}
local nuvensParts = {}
local morcegos = {}
local aranhaModel = nil
local cabecaParts = {}
local pivotCabecaPos = nil
local direcaoFrente = nil
local seguirAranhaConn = nil
local texturasMapa = {}
local coresMapa = {}
local vinhasParts = {}
local pontosVinhas = {}
local lightingOriginal = {}
local skyOriginal = nil
local flashCC = nil
local chromaticCC = nil
local blurEffect = nil
local brilhoAtual = 1.5
local posicaoOriginalPlayer = nil
local OFFSET_TELEPORTE = Vector3.new(DISTANCIA_MAPA, 0, 0)

local COR_MORCEGO = Color3.fromRGB(35, 30, 32)
local COR_ASA = Color3.fromRGB(25, 20, 22)
local COR_NEON = Color3.fromRGB(220, 20, 20)
local COR_INATIVO = Color3.fromRGB(60, 60, 60)
local COR_ESCURO = Color3.fromRGB(10, 0, 0)
local FONT_ST = Enum.Font.Antique
local SOM_GUINCHO = "131625335"
local SOM_RUGIDO = "9069546509"
local NUM_BATS = 30
local INTERVALO_ATAQUE = 5
local HP_BAT = 8000
local DANO_BAT = 15000
local RAIO_DETECCAO_VINHA = 12
local TORNADO_BASE_RAIO = 8
local TORNADO_TOPO_RAIO = 35
local TORNADO_ALTURA = 70
local TORNADO_NIVEIS = 10
local POR_NIVEL = 6
local CEU_ALTURA = 180
local PCT_DESFAZER = 0.17
local FUMACA_CAMADAS = 14
local FUMACA_POR_CAMADA = 10
local TIMEOUT_TORNADO = 8
local DELAY_FUMACA = 2
local FADE_FUMACA_IN = 3
local FADE_FUMACA_OUT = 4
local QTD_QUEIMA_INICIAL = 10
local INTERVALO_QUEIMA = 1.2
local RAIO_TOCHA_QUEIMA = 40

local demobatsAtivo = false
local demobats = {}
_G.demobatsListaVecna = demobats
local detectouPlayer = false
local proximoAtaque = 0
local grudados = {}
local arranqueGui = nil
local arrancando = false
local segurandoArranque = false
local progressoArranque = 0
local fumacaParts = {}
local tornadoFormado = false
local respawnAgendado = false
local tornadoCompleto = false
local tempoInicioTornado = 0
local fumacaTransparencia = 1
local fumacaAlvoTransp = 1
local desfazendo = false
local tochaTool = nil
local proximaQueima = 0
local primeiraQueima = true
local tempoT = 0
local heartbeatDemobats = nil

local function ehPersonagem(p)
	local pai = p.Parent
	local prof = 0
	while pai and pai ~= workspace and prof < 6 do
		if pai:IsA("Model") then
			if pai:FindFirstChildOfClass("Humanoid") then
				if pai:FindFirstChild("HumanoidRootPart") or pai:FindFirstChild("Head") then
					return true
				end
			end
			for _, pl in pairs(game:GetService("Players"):GetPlayers()) do
				if pl.Character == pai then return true end
			end
		end
		pai = pai.Parent
		prof = prof + 1
	end
	return false
end

local function deveDuplicarParte(p)
	if not p:IsA("BasePart") then return false end
	if player.Character and p:IsDescendantOf(player.Character) then return false end
	if ehPersonagem(p) then return false end
	return true
end

local function duplicarMapa(callbackProgresso, callbackFinal)
	duplicando = true
	cancelarDuplicacao = false

	print("=== FILTROS DE DUPLICACAO ===")
	print("- Personagens (player/NPC): IGNORA")
	print("- TUDO MAIS: DUPLICA (sem filtro)")
	print("- Limite max: "..MAX_PARTES_DUPLICAR)
	print("=============================")

	local pastaCopia = Instance.new("Folder", workspace)
	pastaCopia.Name = "VecnaMapaCopia"
	mapaCopia = pastaCopia

	local partesPraDuplicar = {}
	for _, p in pairs(workspace:GetDescendants()) do
		if deveDuplicarParte(p) then
			table.insert(partesPraDuplicar, p)
			if #partesPraDuplicar >= MAX_PARTES_DUPLICAR then break end
		end
	end

	local total = #partesPraDuplicar
	print("Comecando duplicacao de "..total.." partes...")
	if callbackProgresso then callbackProgresso(0, total) end

	local duplicadas = 0
	for i = 1, total, LOTE_DUPLICACAO do
		if cancelarDuplicacao then
			print("Duplicacao CANCELADA pelo usuario")
			break
		end
		local fim = math.min(i + LOTE_DUPLICACAO - 1, total)
		for j = i, fim do
			local p = partesPraDuplicar[j]
			if p and p.Parent then
				pcall(function()
					local clone = p:Clone()
					for _, child in pairs(clone:GetDescendants()) do
						if child:IsA("Script") or child:IsA("LocalScript") or child:IsA("ModuleScript") then
							child:Destroy()
						end
					end
					clone.Anchored = true
					clone.CanCollide = p.CanCollide
					clone.CFrame = clone.CFrame + OFFSET_TELEPORTE
					clone.Parent = pastaCopia
					duplicadas = duplicadas + 1
				end)
			end
		end
		if callbackProgresso then callbackProgresso(duplicadas, total) end
		task.wait(TEMPO_ENTRE_LOTES)
	end

	duplicando = false
	print("DUPLICACAO COMPLETA: "..duplicadas.."/"..total.." partes copiadas")
	if lblProgresso then
		task.delay(1.5, function() if lblProgresso then lblProgresso.Visible = false end end)
	end
	if callbackFinal then callbackFinal(duplicadas) end
end

local function ehCorVerde(c)
	if c.G < 0.08 then return false end
	if c.G <= c.R then return false end
	if c.G <= c.B then return false end
	return true
end

local function ehCorMarromTronco(c)
	if c.R < 0.15 or c.R > 0.55 then return false end
	if c.G > c.R * 0.85 then return false end
	if c.B > c.R * 0.7 then return false end
	return true
end

local function ehParteDeArvore(p)
	if not p:IsA("BasePart") then return false end
	local s = p.Size
	if math.max(s.X, s.Y, s.Z) > 50 then return false end
	return ehCorVerde(p.Color) or ehCorMarromTronco(p.Color)
end

local function ehVidro(p)
	if p.Material == Enum.Material.Glass then return true end
	if p.Material == Enum.Material.ForceField then return true end
	if p.Transparency > 0.2 and p.Transparency < 0.95 then
		local c = p.Color
		if c.B > c.R and c.B > 0.3 then return true end
		if c.R > 0.5 and c.G > 0.5 and c.B > 0.5 then return true end
	end
	return false
end

local function ehAgua(p)
	if p.Material == Enum.Material.Water then return true end
	local c = p.Color
	if c.B > c.R + 0.1 and c.B > c.G - 0.1 and p.Transparency > 0.15 and p.Transparency < 0.95 then
		local s = p.Size
		if s.Y < math.min(s.X, s.Z) * 0.3 then return true end
	end
	return false
end

local function ehSuperficieDeGrama(p)
	if not p:IsA("BasePart") then return false end
	local s = p.Size
	if s.Y >= math.min(s.X, s.Z) * 0.5 then return false end
	if math.max(s.X, s.Z) < 10 then return false end
	if p.Material == Enum.Material.Grass or p.Material == Enum.Material.LeafyGrass then return true end
	if ehCorVerde(p.Color) then return true end
	return false
end

local function ehParteDePredio(p)
	if not p:IsA("BasePart") then return false end
	local s = p.Size
	local maxDim = math.max(s.X, s.Y, s.Z)
	if maxDim < 8 or maxDim > 250 then return false end
	if p.Material == Enum.Material.Grass or p.Material == Enum.Material.LeafyGrass then return false end
	local c = p.Color
	if c.G > c.R and c.G > c.B and c.G > 0.15 then return false end
	return true
end

local function aplicarTexturasNaCopia()
	if not mapaCopia or not mapaCopia.Parent then return end
	local count = 0
	for _, p in pairs(mapaCopia:GetDescendants()) do
		if p:IsA("BasePart") then
			local tipoAplicado = nil

			if ehAgua(p) then
				table.insert(coresMapa, {part = p, color = p.Color, material = p.Material, transparency = p.Transparency})
				pcall(function()
					p.Color = Color3.fromRGB(20, 5, 5)
					p.Material = Enum.Material.Glass
					p.Transparency = 0.35
				end)
				for _, face in ipairs({"Top", "Front"}) do
					local tex = Instance.new("Texture", p)
					tex.Face = Enum.NormalId[face]
					tex.Texture = TEXTURA_AGUA
					tex.StudsPerTileU = 8
					tex.StudsPerTileV = 8
					tex.Color3 = Color3.fromRGB(80, 20, 20)
					tex.Transparency = 0.15
					table.insert(texturasMapa, tex)
				end
				tipoAplicado = "agua"
			elseif ehSuperficieDeGrama(p) then
				table.insert(coresMapa, {part = p, color = p.Color, material = p.Material, transparency = p.Transparency})
				pcall(function()
					p.Color = Color3.fromRGB(75, 70, 65)
					p.Material = Enum.Material.Slate
				end)
				for _, face in ipairs({"Top", "Front"}) do
					local tex = Instance.new("Texture", p)
					tex.Face = Enum.NormalId[face]
					tex.Texture = TEXTURA_GRAMA
					tex.StudsPerTileU = 5
					tex.StudsPerTileV = 5
					tex.Color3 = Color3.fromRGB(120, 110, 105)
					tex.Transparency = 0.1
					table.insert(texturasMapa, tex)
				end
				tipoAplicado = "grama"
			elseif ehParteDeArvore(p) then
				table.insert(coresMapa, {part = p, color = p.Color, material = p.Material, transparency = p.Transparency})
				pcall(function()
					p.Color = Color3.fromRGB(95, 100, 110)
					p.Material = Enum.Material.Slate
				end)
				for _, face in ipairs({"Top", "Front"}) do
					local tex = Instance.new("Texture", p)
					tex.Face = Enum.NormalId[face]
					tex.Texture = TEXTURA_ARVORE
					tex.StudsPerTileU = 4
					tex.StudsPerTileV = 4
					tex.Color3 = Color3.fromRGB(140, 150, 165)
					tex.Transparency = 0.05
					table.insert(texturasMapa, tex)
				end
				tipoAplicado = "arvore"
			elseif ehVidro(p) then
				table.insert(coresMapa, {part = p, color = p.Color, material = p.Material, transparency = p.Transparency})
				pcall(function()
					p.Color = Color3.fromRGB(70, 75, 85)
					p.Material = Enum.Material.Glass
					p.Transparency = 0.4
				end)
				for _, face in ipairs({"Top", "Front"}) do
					local tex = Instance.new("Texture", p)
					tex.Face = Enum.NormalId[face]
					tex.Texture = VIDRO_TRINCADO
					tex.StudsPerTileU = 3
					tex.StudsPerTileV = 3
					tex.Color3 = Color3.fromRGB(180, 180, 200)
					tex.Transparency = 0.3
					table.insert(texturasMapa, tex)
				end
				tipoAplicado = "vidro"
			elseif ehParteDePredio(p) then
				table.insert(coresMapa, {part = p, color = p.Color, material = p.Material, transparency = p.Transparency})
				pcall(function()
					local cOrig = p.Color
					local mistura = 0.6
					p.Color = Color3.new(
						cOrig.R * (1 - mistura) + 0.4 * mistura,
						cOrig.G * (1 - mistura) + 0.4 * mistura,
						cOrig.B * (1 - mistura) + 0.4 * mistura
					)
					p.Material = Enum.Material.Slate
				end)
				for _, face in ipairs({"Top", "Front"}) do
					local tex = Instance.new("Texture", p)
					tex.Face = Enum.NormalId[face]
					tex.Texture = TEXTURA_PREDIO
					tex.StudsPerTileU = 6
					tex.StudsPerTileV = 6
					tex.Color3 = Color3.fromRGB(110, 100, 95)
					tex.Transparency = 0.15
					table.insert(texturasMapa, tex)
				end
				tipoAplicado = "predio"
			end

			for _, face in ipairs({"Top", "Front"}) do
				local tex = Instance.new("Texture", p)
				tex.Face = Enum.NormalId[face]
				tex.Texture = TEXTURA_GLOBAL
				tex.StudsPerTileU = 10
				tex.StudsPerTileV = 10
				tex.Color3 = Color3.fromRGB(180, 165, 155)
				tex.Transparency = 0.6
				table.insert(texturasMapa, tex)
			end
			count = count + 1
			if count % 200 == 0 then task.wait() end
		end
	end
	print("Texturas aplicadas em "..count.." partes da copia")
end

local function fadeVermelhoTela(duracao, intensidade)
	local gui = playerGui:FindFirstChild("MundoInvertidoFinal")
	if not gui then return end
	local flash = Instance.new("Frame", gui)
	flash.Name = "FlashTransicao"
	flash.Size = UDim2.new(1, 0, 1, 0)
	flash.Position = UDim2.new(0, 0, 0, 0)
	flash.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
	flash.BorderSizePixel = 0
	flash.BackgroundTransparency = 1
	flash.ZIndex = 999
	TweenService:Create(flash, TweenInfo.new(duracao * 0.3, Enum.EasingStyle.Quad), {
		BackgroundTransparency = 1 - intensidade
	}):Play()
	task.wait(duracao * 0.3)
	TweenService:Create(flash, TweenInfo.new(duracao * 0.7, Enum.EasingStyle.Quad), {
		BackgroundTransparency = 1
	}):Play()
	task.delay(duracao, function() if flash and flash.Parent then flash:Destroy() end end)
end

local function shakeCamera(duracao, intensidade)
	local camera = workspace.CurrentCamera
	local tempo = 0
	local conn
	conn = runService.Heartbeat:Connect(function(dt)
		tempo = tempo + dt
		if tempo >= duracao then
			conn:Disconnect()
			return
		end
		local fadeoff = 1 - (tempo / duracao)
		local sx = (math.random() - 0.5) * intensidade * fadeoff
		local sy = (math.random() - 0.5) * intensidade * fadeoff
		local sz = (math.random() - 0.5) * intensidade * fadeoff
		camera.CFrame = camera.CFrame * CFrame.new(sx, sy, sz)
	end)
end

local function animacaoTeleporte(ativando, callback)
	if not chromaticCC then
		chromaticCC = Instance.new("ColorCorrectionEffect")
		chromaticCC.Name = "VecnaChromatic"
		chromaticCC.Saturation = 0
		chromaticCC.Brightness = 0
		chromaticCC.Contrast = 0
		chromaticCC.Parent = Lighting
	end
	if not blurEffect then
		blurEffect = Instance.new("BlurEffect")
		blurEffect.Name = "VecnaBlur"
		blurEffect.Size = 0
		blurEffect.Parent = Lighting
	end

	TweenService:Create(chromaticCC, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
		Saturation = -0.5, Contrast = 0.6, Brightness = -0.1,
		TintColor = Color3.fromRGB(255, 255, 255)
	}):Play()

	TweenService:Create(blurEffect, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
		Size = 56
	}):Play()

	task.spawn(function() shakeCamera(2.0, 4) end)

	pcall(function()
		local somPortalTeleporte = Instance.new("Sound")
		somPortalTeleporte.SoundId = "rbxassetid://18984779445"
		somPortalTeleporte.Volume = 1.8
		somPortalTeleporte.PlaybackSpeed = 0.85
		somPortalTeleporte.Parent = SoundService
		somPortalTeleporte:Play()
		game:GetService("Debris"):AddItem(somPortalTeleporte, 5)
	end)

	task.wait(1.2)

	if callback then callback() end

	task.wait(0.3)

	TweenService:Create(chromaticCC, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {
		Saturation = -0.15, Contrast = 0.4, Brightness = 0,
		TintColor = Color3.fromRGB(255, 255, 255)
	}):Play()
	TweenService:Create(blurEffect, TweenInfo.new(1.5, Enum.EasingStyle.Quad), {
		Size = 0
	}):Play()

	task.wait(1.5)
end

local function teleportarPlayer(offset)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	hrp.CFrame = hrp.CFrame + offset
end

local function aplicarBrilho()
	if not ativo then return end
	Lighting.Brightness = brilhoAtual
	local fator = brilhoAtual / 4
	Lighting.Ambient = Color3.fromRGB(
		math.min(255, math.floor(85 * fator)),
		math.min(255, math.floor(85 * fator)),
		math.min(255, math.floor(95 * fator))
	)
	Lighting.OutdoorAmbient = Color3.fromRGB(
		math.min(255, math.floor(140 * fator)),
		math.min(255, math.floor(140 * fator)),
		math.min(255, math.floor(150 * fator))
	)
end

local CELL_SIZE = 50
local gridVinhas = {}

local function adicionarPontoVinhaNoGrid(vpos)
	local cx = math.floor(vpos.X / CELL_SIZE)
	local cz = math.floor(vpos.Z / CELL_SIZE)
	local key = cx .. "_" .. cz
	if not gridVinhas[key] then gridVinhas[key] = {} end
	table.insert(gridVinhas[key], vpos)
end

local function ehBarreiraOuSkybox(part)
	if not part then return true end
	if math.max(part.Size.X, part.Size.Y, part.Size.Z) > 800 then return true end
	if part.Transparency >= 0.99 then return true end
	return false
end

local function raycastNaCopia(origem, direcao)
	if not mapaCopia then return nil end
	local ignorar = {player.Character}
	for tentativa = 1, 8 do
		local ray = Ray.new(origem, direcao)
		local hit, hitPos, hitNormal = workspace:FindPartOnRayWithIgnoreList(ray, ignorar)
		if not hit then return nil end
		if not hit:IsDescendantOf(mapaCopia) then
			table.insert(ignorar, hit)
		elseif ehBarreiraOuSkybox(hit) then
			table.insert(ignorar, hit)
		else
			return hit, hitPos, hitNormal
		end
	end
	return nil
end

local function criarVinhaSuperficie(posInicial, normalSuperficie, grossuraBase)
	grossuraBase = grossuraBase or (math.random(80, 220) / 100)
	local segmentos = math.random(10, 22)
	local pos = posInicial
	local normal = normalSuperficie
	local refUp = Vector3.new(0, 1, 0)
	if math.abs(normal.Y) > 0.9 then refUp = Vector3.new(1, 0, 0) end
	local dir = normal:Cross(refUp).Unit
	local angIni = math.rad(math.random(0, 360))
	local cos, sin = math.cos(angIni), math.sin(angIni)
	dir = (dir * cos + normal:Cross(dir) * sin).Unit

	local pontosDestaVinha = {{pos = pos, normal = normal, grossura = grossuraBase}}

	for i = 1, segmentos do
		local progSeg = i / segmentos
		local fator = 1 - (progSeg * 0.4) + (math.sin(progSeg * math.pi * 2) * 0.15)
		local grossura = grossuraBase * fator
		grossura = math.max(grossura, 0.2)

		local comprimento = math.random(18, 32) / 10
		local proximaPos = pos + dir * comprimento

		local hit, hitPos, hitNormal = raycastNaCopia(proximaPos + normal * 3, -normal * 8)
		if hit and hitPos then
			proximaPos = hitPos + hitNormal * (grossura / 2 + 0.05)
			normal = hitNormal
		else
			local hit2, hitPos2, hitNormal2 = raycastNaCopia(proximaPos + dir * 0.5, dir * 3)
			if hit2 and hitPos2 then
				proximaPos = hitPos2 + hitNormal2 * (grossura / 2 + 0.05)
				normal = hitNormal2
				dir = -dir
			else
				break
			end
		end

		local meio = (pos + proximaPos) / 2
		local segDir = (proximaPos - pos)
		if segDir.Magnitude < 0.1 then break end
		if segDir.Magnitude > 10 then break end

		local seg = Instance.new("Part")
		seg.Anchored = true
		seg.CanCollide = false
		seg.Material = Enum.Material.Slate
		seg.Color = Color3.fromRGB(15 + math.random(0, 10), 5 + math.random(0, 5), 5 + math.random(0, 5))
		seg.Shape = Enum.PartType.Cylinder
		seg.Size = Vector3.new(segDir.Magnitude, grossura, grossura)
		seg.CFrame = CFrame.new(meio, proximaPos) * CFrame.Angles(0, math.rad(90), 0)
		seg.Parent = mapaCopia
		table.insert(vinhasParts, seg)

		if i > 1 and i % 3 == 0 then
			local junta = Instance.new("Part")
			junta.Anchored = true
			junta.CanCollide = false
			junta.Material = Enum.Material.Slate
			junta.Color = Color3.fromRGB(20, 8, 8)
			junta.Shape = Enum.PartType.Ball
			local tamJunta = grossura * 1.25
			junta.Size = Vector3.new(tamJunta, tamJunta, tamJunta)
			junta.Position = pos
			junta.Parent = mapaCopia
			table.insert(vinhasParts, junta)
		end

		table.insert(pontosVinhas, proximaPos)
		adicionarPontoVinhaNoGrid(proximaPos)
		table.insert(pontosDestaVinha, {pos = proximaPos, normal = normal, grossura = grossura})
		pos = proximaPos

		local angCurva = math.rad(math.random(-35, 35))
		local cosC, sinC = math.cos(angCurva), math.sin(angCurva)
		dir = (dir * cosC + normal:Cross(dir) * sinC).Unit
	end

	if #pontosDestaVinha > 5 then
		local numRamos = math.random(0, 2)
		for r = 1, numRamos do
			local idxRamo = math.random(2, #pontosDestaVinha - 1)
			local pontoRamo = pontosDestaVinha[idxRamo]
			task.spawn(function()
				local grossuraRamo = pontoRamo.grossura * (math.random(50, 80) / 100)
				local posRamo = pontoRamo.pos
				local normalRamo = pontoRamo.normal
				local refU = Vector3.new(0, 1, 0)
				if math.abs(normalRamo.Y) > 0.9 then refU = Vector3.new(1, 0, 0) end
				local dirRamo = normalRamo:Cross(refU).Unit
				local angR = math.rad(math.random(0, 360))
				dirRamo = (dirRamo * math.cos(angR) + normalRamo:Cross(dirRamo) * math.sin(angR)).Unit

				for s = 1, math.random(4, 9) do
					local progR = s / 9
					local grR = grossuraRamo * (1 - progR * 0.5)
					grR = math.max(grR, 0.15)
					local compR = math.random(10, 20) / 10
					local proxR = posRamo + dirRamo * compR
					local h, hp, hn = raycastNaCopia(proxR + normalRamo * 2, -normalRamo * 5)
					if h and hp then
						proxR = hp + hn * (grR / 2 + 0.05)
						normalRamo = hn
					else
						break
					end
					local segDirR = proxR - posRamo
					if segDirR.Magnitude < 0.1 or segDirR.Magnitude > 8 then break end

					local segR = Instance.new("Part")
					segR.Anchored = true
					segR.CanCollide = false
					segR.Material = Enum.Material.Slate
					segR.Color = Color3.fromRGB(15, 5, 5)
					segR.Shape = Enum.PartType.Cylinder
					segR.Size = Vector3.new(segDirR.Magnitude, grR, grR)
					segR.CFrame = CFrame.new((posRamo + proxR)/2, proxR) * CFrame.Angles(0, math.rad(90), 0)
					segR.Parent = mapaCopia
					table.insert(vinhasParts, segR)
					table.insert(pontosVinhas, proxR)
					adicionarPontoVinhaNoGrid(proxR)
					posRamo = proxR
					local ang2 = math.rad(math.random(-40, 40))
					dirRamo = (dirRamo * math.cos(ang2) + normalRamo:Cross(dirRamo) * math.sin(ang2)).Unit
				end
			end)
		end
	end

	return pontosDestaVinha
end

local function acharPontoEmSuperficie(centro)
	for tentativa = 1, 5 do
		local tipo = math.random(1, 4)
		local origem, direcao
		if tipo == 1 then
			local ang = math.random() * math.pi * 2
			local dist = math.sqrt(math.random()) * MAPA_RAIO
			origem = Vector3.new(centro.X + math.cos(ang) * dist, centro.Y + 400, centro.Z + math.sin(ang) * dist)
			direcao = Vector3.new(0, -2000, 0)
		elseif tipo == 2 then
			local ang = math.random() * math.pi * 2
			local dist = math.sqrt(math.random()) * MAPA_RAIO
			origem = Vector3.new(centro.X + math.cos(ang) * dist, centro.Y - 50, centro.Z + math.sin(ang) * dist)
			direcao = Vector3.new(0, 500, 0)
		else
			local ang = math.random() * math.pi * 2
			local dist = math.sqrt(math.random()) * MAPA_RAIO
			local alturaOff = math.random(-30, 100)
			origem = Vector3.new(centro.X + math.cos(ang) * dist, centro.Y + alturaOff, centro.Z + math.sin(ang) * dist)
			local angDir = math.random() * math.pi * 2
			direcao = Vector3.new(math.cos(angDir) * 200, math.random(-20, 20), math.sin(angDir) * 200)
		end
		local hit, hitPos, hitNormal = raycastNaCopia(origem, direcao)
		if hit and hitPos and hitNormal then
			return hitPos, hitNormal
		end
	end
	return nil
end

local function gerarVinhasNaCopia(quantidade)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return 0 end
	local centro = hrp.Position + OFFSET_TELEPORTE
	local geradas = 0

	while geradas < quantidade do
		local hitPos, hitNormal = acharPontoEmSuperficie(centro)
		if not hitPos then
			if geradas % 50 == 0 then task.wait() end
		else
			local grossuraCluster = math.random(150, 280) / 100
			local pontosClusterAtual = criarVinhaSuperficie(hitPos + hitNormal * 0.1, hitNormal, grossuraCluster)
			geradas = geradas + 1

			if pontosClusterAtual and #pontosClusterAtual > 3 then
				local numVizinhas = math.random(1, 3)
				for v = 1, numVizinhas do
					if geradas >= quantidade then break end
					local pt = pontosClusterAtual[math.random(2, #pontosClusterAtual)]
					if pt then
						local grossuraViz = grossuraCluster * (math.random(40, 70) / 100)
						criarVinhaSuperficie(pt.pos, pt.normal, grossuraViz)
						geradas = geradas + 1
					end
				end
			end

			if geradas % 80 == 0 then task.wait() end
		end
	end
	return geradas
end

local function criarAranhaColossal()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local posPlayer = hrp.Position + OFFSET_TELEPORTE
	local lookPlayer = hrp.CFrame.LookVector
	local centroAranhaPos = Vector3.new(
		posPlayer.X + lookPlayer.X * ARANHA_DISTANCIA,
		posPlayer.Y,
		posPlayer.Z + lookPlayer.Z * ARANHA_DISTANCIA
	)
	direcaoFrente = (Vector3.new(posPlayer.X, 0, posPlayer.Z) - Vector3.new(centroAranhaPos.X, 0, centroAranhaPos.Z)).Unit
	local centroX, centroY, centroZ = centroAranhaPos.X, centroAranhaPos.Y, centroAranhaPos.Z

	print("[VECNA] Devorador criado em: "..tostring(centroAranhaPos))

	local model = Instance.new("Model", workspace)
	model.Name = "VecnaAranhaColossal"
	aranhaModel = model
	local humAranha = Instance.new("Humanoid", model)
	humAranha.MaxHealth = 50000000
	humAranha.Health = 50000000
	humAranha.DisplayName = "Devorador de Mentes"
	humAranha.HealthDisplayDistance = 0
	humAranha.NameDisplayDistance = 0
	humAranha.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
	humAranha.RequiresNeck = false
	humAranha.WalkSpeed = 0
	humAranha.JumpPower = 0
	local COR = Color3.fromRGB(40, 15, 15)
	local MAT = Enum.Material.SmoothPlastic
	local corpoY = centroY + 480
	local function frenteVec(d) return direcaoFrente * d end
	local corpoCentro = Vector3.new(centroX, corpoY, centroZ)
	local function frenteVec(d) return direcaoFrente * d end
	local corpoCentro = Vector3.new(centroX, corpoY, centroZ)

	local corpoMain = Instance.new("Part", model)
	corpoMain.Shape = Enum.PartType.Ball
	corpoMain.Size = Vector3.new(380, 180, 400)
	corpoMain.Material = MAT
	corpoMain.Color = COR
	corpoMain.CanCollide = false
	corpoMain.Anchored = true
	corpoMain.CastShadow = false
	corpoMain.Position = corpoCentro

	local corpoTopo = Instance.new("Part", model)
	corpoTopo.Shape = Enum.PartType.Ball
	corpoTopo.Size = Vector3.new(230, 150, 240)
	corpoTopo.Material = MAT
	corpoTopo.Color = COR
	corpoTopo.CanCollide = false
	corpoTopo.Anchored = true
	corpoTopo.CastShadow = false
	corpoTopo.Position = corpoCentro + Vector3.new(0, 70, 0) + frenteVec(50)

	pivotCabecaPos = corpoCentro + Vector3.new(0, 50, 0) + frenteVec(90)

	local luzAranha = Instance.new("PointLight", corpoMain)
	luzAranha.Color = Color3.fromRGB(220, 40, 40)
	luzAranha.Range = 800
	luzAranha.Brightness = 8
	task.spawn(function()
		while aranhaModel and aranhaModel.Parent do
			TweenService:Create(luzAranha, TweenInfo.new(1.2), {Brightness = 12}):Play()
			task.wait(1.2)
			TweenService:Create(luzAranha, TweenInfo.new(1.2), {Brightness = 7}):Play()
			task.wait(1.2)
		end
	end)

	local luzCabeca = Instance.new("PointLight", corpoTopo)
	luzCabeca.Color = Color3.fromRGB(255, 60, 60)
	luzCabeca.Range = 700
	luzCabeca.Brightness = 7

	local function adicionarAuraFumaca(parte, tamanho, taxa)
		if not parte then return end
		local att = Instance.new("Attachment", parte)
		local em = Instance.new("ParticleEmitter", att)
		em.Texture = "rbxasset://textures/particles/smoke_main.dds"
		em.Rate = taxa or 20
		em.Lifetime = NumberRange.new(2, 4)
		em.Speed = NumberRange.new(2, 8)
		em.SpreadAngle = Vector2.new(180, 180)
		em.Color = ColorSequence.new(Color3.fromRGB(10, 5, 10))
		em.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, tamanho * 0.4),
			NumberSequenceKeypoint.new(0.5, tamanho),
			NumberSequenceKeypoint.new(1, tamanho * 1.3),
		})
		em.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.3),
			NumberSequenceKeypoint.new(0.5, 0.5),
			NumberSequenceKeypoint.new(1, 1),
		})
		em.Rotation = NumberRange.new(0, 360)
		em.RotSpeed = NumberRange.new(30, 90)
	end

	adicionarAuraFumaca(corpoMain, 60, 30)
	adicionarAuraFumaca(corpoTopo, 50, 25)

	local angulos = {math.rad(-150), math.rad(-110), math.rad(-70), math.rad(70), math.rad(110), math.rad(150)}
	local function bezier(t, p0, p1, p2, p3)
		local u = 1 - t
		return u^3 * p0 + 3 * u^2 * t * p1 + 3 * u * t^2 * p2 + t^3 * p3
	end
	local function rotPos(a, r)
		local cos, sin = math.cos(a), math.sin(a)
		local fX, fZ = direcaoFrente.X, direcaoFrente.Z
		return Vector3.new((fX * cos - fZ * sin) * r, 0, (fX * sin + fZ * cos) * r)
	end

	for i, angRel in ipairs(angulos) do
		local p0 = corpoCentro + rotPos(angRel, 80) + Vector3.new(0, 40, 0)
		local p1 = corpoCentro + rotPos(angRel, 450) + Vector3.new(0, 420, 0)
		local p2 = corpoCentro + rotPos(angRel, 900) + Vector3.new(0, -100, 0)
		local p3 = corpoCentro + rotPos(angRel, 1200) + Vector3.new(0, -corpoY + centroY, 0)
		local numSegs = 75
		local pontoAnt = p0
		for s = 1, numSegs do
			local t = s / numSegs
			local pAtual = bezier(t, p0, p1, p2, p3)
			local comp = (pAtual - pontoAnt).Magnitude
			local meio = (pontoAnt + pAtual) / 2
			local prog = (s - 1) / (numSegs - 1)
			local grossBase = 75 * (1 - prog) ^ 1.4 + 1.5
			local protub = math.sin(prog * math.pi * 6) * grossBase * 0.06
			local gross = grossBase + protub
			local seg = Instance.new("Part", model)
			seg.Size = Vector3.new(comp + 1.5, gross, gross)
			seg.Material = MAT
			seg.Color = COR
			seg.CanCollide = false
			seg.Anchored = true
			seg.CastShadow = false
			seg.Shape = Enum.PartType.Cylinder
			seg.CFrame = CFrame.new(meio, pAtual) * CFrame.Angles(0, math.rad(90), 0)
			if s == 15 or s == 30 or s == 45 or s == 60 then
				adicionarAuraFumaca(seg, gross * 1.5, 12)
			end
			if s % 12 == 0 then
				local raio = Instance.new("ParticleEmitter", seg)
				raio.Texture = "rbxasset://textures/particles/sparkles_main.dds"
				raio.Rate = 1.5
				raio.Lifetime = NumberRange.new(0.3, 0.7)
				raio.Speed = NumberRange.new(2, 6)
				raio.SpreadAngle = Vector2.new(180, 180)
				raio.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 80, 80)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 5, 5)),
				})
				raio.Size = NumberSequence.new({
					NumberSequenceKeypoint.new(0, gross * 0.3),
					NumberSequenceKeypoint.new(1, 0.1),
				})
				raio.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(1, 1),
				})
				raio.LightEmission = 1
				raio.LightInfluence = 0
			end
			pontoAnt = pAtual
		end
		local garra = Instance.new("Part", model)
		garra.Size = Vector3.new(12, 3, 3)
		garra.Material = MAT
		garra.Color = COR
		garra.CanCollide = false
		garra.Anchored = true
		garra.CastShadow = false
		garra.Shape = Enum.PartType.Cylinder
		garra.CFrame = CFrame.new(p3) * CFrame.Angles(0, math.rad(90), 0)
	end

	cabecaParts = {}
	local angPesc = math.rad(70)
	local compPesc = 200
	local fimPesc = Vector3.new(0, compPesc * math.cos(angPesc), compPesc * math.sin(angPesc))
	local pescoco = Instance.new("Part", model)
	pescoco.Size = Vector3.new(compPesc, 32, 32)
	pescoco.Material = MAT
	pescoco.Color = COR
	pescoco.CanCollide = false
	pescoco.Anchored = true
	pescoco.CastShadow = false
	pescoco.Shape = Enum.PartType.Cylinder
	table.insert(cabecaParts, {part = pescoco, tipo = "pescoco", inicio = Vector3.new(0, 0, 0), fim = fimPesc})

	local numSegsC = 45
	local raioMaxC = 75
	local compC = 360
	local angIncC = math.rad(15)
	local dirAgulha = Vector3.new(0, math.cos(angIncC), -math.sin(angIncC))
	for s = 1, numSegsC do
		local prog = (s - 1) / (numSegsC - 1)
		local raio
		if prog < 0.2 then
			raio = raioMaxC * (0.85 + (prog / 0.2) * 0.15)
		elseif prog < 0.6 then
			local pp = (prog - 0.2) / 0.4
			raio = raioMaxC * (1 - pp * 0.55)
		else
			local pp = (prog - 0.6) / 0.4
			raio = raioMaxC * 0.45 * (1 - pp) ^ 2 + 0.3
		end
		raio = math.max(raio, 0.3)
		local off = fimPesc + dirAgulha * (prog * compC)
		local seg = Instance.new("Part", model)
		seg.Shape = Enum.PartType.Ball
		seg.Size = Vector3.new(raio * 2, raio * 2 * 0.7, raio * 2)
		seg.Material = MAT
		seg.Color = COR
		seg.CanCollide = false
		seg.Anchored = true
		seg.CastShadow = false
		table.insert(cabecaParts, {part = seg, tipo = "cabeca", offset = off})
	end

	local agulha = Instance.new("Part", model)
	agulha.Shape = Enum.PartType.Ball
	agulha.Size = Vector3.new(2, 55, 1.5)
	agulha.Material = MAT
	agulha.Color = COR
	agulha.CanCollide = false
	agulha.Anchored = true
	agulha.CastShadow = false
	table.insert(cabecaParts, {part = agulha, tipo = "cabeca", offset = fimPesc + dirAgulha * (compC + 25)})

	local luzPart = Instance.new("Part", model)
	luzPart.Size = Vector3.new(1, 1, 1)
	luzPart.Transparency = 1
	luzPart.CanCollide = false
	luzPart.Anchored = true
	local luz = Instance.new("PointLight", luzPart)
	luz.Brightness = 3
	luz.Range = 500
	luz.Color = Color3.fromRGB(180, 20, 20)
	table.insert(cabecaParts, {part = luzPart, tipo = "cabeca", offset = fimPesc + dirAgulha * 30})

	local partesOriginais = {}
	for _, p in ipairs(model:GetDescendants()) do
		if p:IsA("BasePart") then
			partesOriginais[p] = p.Position
		end
	end

	local offsetCorpo = Vector3.new(0, 0, 0)
	local pivotCabecaPosBase = pivotCabecaPos

	task.spawn(function()
		local t = 0
		while aranhaModel and aranhaModel.Parent do
			t = t + 0.03
			local novoOff = Vector3.new(
				math.sin(t * 0.6) * 2,
				math.sin(t * 0.4) * 4,
				math.cos(t * 0.5) * 2
			)
			local delta = novoOff - offsetCorpo
			for parte, _ in pairs(partesOriginais) do
				if parte and parte.Parent then
					parte.Position = parte.Position + delta
				end
			end
			pivotCabecaPos = pivotCabecaPosBase + novoOff
			offsetCorpo = novoOff
			task.wait(0.05)
		end
	end)

	seguirAranhaConn = runService.Heartbeat:Connect(function()
		if not ativo then return end
		local c2 = player.Character
		local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
		if not h2 then return end
		local dirH = Vector3.new(h2.Position.X - pivotCabecaPos.X, 0, h2.Position.Z - pivotCabecaPos.Z)
		if dirH.Magnitude < 1 then return end
		dirH = dirH.Unit
		local alvoOp = Vector3.new(pivotCabecaPos.X - dirH.X * 100, pivotCabecaPos.Y, pivotCabecaPos.Z - dirH.Z * 100)
		local cfBase = CFrame.lookAt(pivotCabecaPos, alvoOp)
		for _, info in ipairs(cabecaParts) do
			if info.tipo == "cabeca" then
				info.part.CFrame = CFrame.new((cfBase * CFrame.new(info.offset)).Position)
			elseif info.tipo == "pescoco" then
				local iw = (cfBase * CFrame.new(info.inicio)).Position
				local fw = (cfBase * CFrame.new(info.fim)).Position
				info.part.CFrame = CFrame.new((iw + fw) / 2, fw) * CFrame.Angles(0, math.rad(90), 0)
			end
		end
	end)

	task.spawn(function()
		local anguloAtual = math.atan2(direcaoFrente.Z, direcaoFrente.X)
		while aranhaModel and aranhaModel.Parent do
			task.wait(0.5)
			local c2 = player.Character
			local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
			if h2 then
				local centroAtual = corpoMain.Position
				local dirParaPlayer = Vector3.new(h2.Position.X - centroAtual.X, 0, h2.Position.Z - centroAtual.Z)
				if dirParaPlayer.Magnitude >= 1 then
					local anguloDesejado = math.atan2(dirParaPlayer.Z, dirParaPlayer.X)
					local deltaAng = anguloDesejado - anguloAtual
					while deltaAng > math.pi do deltaAng = deltaAng - math.pi * 2 end
					while deltaAng < -math.pi do deltaAng = deltaAng + math.pi * 2 end
					if math.abs(deltaAng) >= 0.05 then
						local passos = 10
						for s = 1, passos do
							local angPasso = deltaAng / passos
							local cosA = math.cos(angPasso)
							local sinA = math.sin(angPasso)
							local centro = corpoMain.Position
							for _, p in ipairs(aranhaModel:GetDescendants()) do
								if p:IsA("BasePart") then
									local off = p.Position - centro
									local novoX = off.X * cosA - off.Z * sinA
									local novoZ = off.X * sinA + off.Z * cosA
									p.Position = Vector3.new(centro.X + novoX, p.Position.Y, centro.Z + novoZ)
								end
							end
							task.wait(0.05)
						end
						anguloAtual = anguloDesejado
						direcaoFrente = Vector3.new(math.cos(anguloAtual), 0, math.sin(anguloAtual))
					end
				end
			end
		end
	end)

	_G.teleportarDevoradorVecna = function()
		if not aranhaModel or not aranhaModel.Parent then return end

		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end

		local novoAng = math.random() * math.pi * 2
		local opcoes = {900, 1100, 1400}
		local distNova = opcoes[math.random(1, 3)]
		local posPlayer = hrp.Position
		local novaDir = Vector3.new(math.cos(novoAng), 0, math.sin(novoAng))
		local novoCentro = Vector3.new(
			posPlayer.X + novaDir.X * distNova,
			corpoMain.Position.Y,
			posPlayer.Z + novaDir.Z * distNova
		)

		local posAtual = corpoMain.Position

		if _G.brilhoCeuVecna then
			_G.brilhoCeuVecna(2.5, 1.2, Color3.fromRGB(255, 40, 40))
		end
		if _G.tocarTrovaoVecna then _G.tocarTrovaoVecna() end

		local flashAtras = Instance.new("Part")
		flashAtras.Anchored = true
		flashAtras.CanCollide = false
		flashAtras.Transparency = 1
		flashAtras.Size = Vector3.new(1, 1, 1)
		local dirParaPlayer = (Vector3.new(posPlayer.X, 0, posPlayer.Z) - Vector3.new(posAtual.X, 0, posAtual.Z)).Unit
		flashAtras.Position = posAtual + Vector3.new(-dirParaPlayer.X * 300, 200, -dirParaPlayer.Z * 300)
		flashAtras.Parent = workspace
		local plA = Instance.new("PointLight", flashAtras)
		plA.Color = Color3.fromRGB(255, 40, 40)
		plA.Brightness = 15
		plA.Range = 2000
		TweenService:Create(plA, TweenInfo.new(1.5), {Brightness = 0, Range = 500}):Play()
		Debris:AddItem(flashAtras, 2)

		task.spawn(function()
			local partes = {}
			for _, p in ipairs(aranhaModel:GetDescendants()) do
				if p:IsA("BasePart") then
					table.insert(partes, {part = p, origTrans = p.Transparency})
					local em = Instance.new("ParticleEmitter", p)
					em.Texture = "rbxasset://textures/particles/smoke_main.dds"
					em.Rate = 30
					em.Lifetime = NumberRange.new(0.8, 1.5)
					em.Speed = NumberRange.new(5, 15)
					em.SpreadAngle = Vector2.new(180, 180)
					em.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 30, 30)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 0, 0)),
					})
					em.Size = NumberSequence.new(8, 1)
					em.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.3),
						NumberSequenceKeypoint.new(1, 1),
					})
					Debris:AddItem(em, 3)
				end
			end
			for i = 1, 20 do
				local prog = i / 20
				for _, info in ipairs(partes) do
					if info.part and info.part.Parent then
						info.part.Transparency = info.origTrans + (1 - info.origTrans) * prog
					end
				end
				task.wait(0.1)
			end

			task.wait(1)

			local delta = novoCentro - posAtual
			for _, info in ipairs(partes) do
				if info.part and info.part.Parent then
					info.part.Position = info.part.Position + delta
				end
			end
			pivotCabecaPos = pivotCabecaPos + delta
			pivotCabecaPosBase = pivotCabecaPosBase + delta
			for parte, posOrig in pairs(partesOriginais) do
				partesOriginais[parte] = posOrig + delta
			end

			if _G.brilhoCeuVecna then
				_G.brilhoCeuVecna(2.5, 1.0, Color3.fromRGB(255, 40, 40))
			end
			if _G.tocarTrovaoVecna then _G.tocarTrovaoVecna() end

			local flashNovo = Instance.new("Part")
			flashNovo.Anchored = true
			flashNovo.CanCollide = false
			flashNovo.Transparency = 1
			flashNovo.Size = Vector3.new(1, 1, 1)
			local dirParaPlayer2 = (Vector3.new(posPlayer.X, 0, posPlayer.Z) - Vector3.new(novoCentro.X, 0, novoCentro.Z)).Unit
			flashNovo.Position = novoCentro + Vector3.new(-dirParaPlayer2.X * 300, 200, -dirParaPlayer2.Z * 300)
			flashNovo.Parent = workspace
			local plN = Instance.new("PointLight", flashNovo)
			plN.Color = Color3.fromRGB(255, 40, 40)
			plN.Brightness = 15
			plN.Range = 2000
			TweenService:Create(plN, TweenInfo.new(1.5), {Brightness = 0, Range = 500}):Play()
			Debris:AddItem(flashNovo, 2)

			for i = 1, 20 do
				local prog = 1 - (i / 20)
				for _, info in ipairs(partes) do
					if info.part and info.part.Parent then
						info.part.Transparency = info.origTrans + (1 - info.origTrans) * prog
					end
				end
				task.wait(0.1)
			end
			for _, info in ipairs(partes) do
				if info.part and info.part.Parent then
					info.part.Transparency = info.origTrans
				end
			end
		end)
	end

	task.spawn(function()
		task.wait(15)
		local segNoLocal = 0
		while aranhaModel and aranhaModel.Parent and ativo do
			task.wait(10)
			segNoLocal = segNoLocal + 10
			if segNoLocal >= 30 then
				if _G.teleportarDevoradorVecna then _G.teleportarDevoradorVecna() end
				segNoLocal = 0
			else
				if math.random() < 0.5 then
					if _G.teleportarDevoradorVecna then _G.teleportarDevoradorVecna() end
					segNoLocal = 0
				end
			end
		end
	end)
end

local function criarRaio(posImpacto, alturaCeu, duracaoCleanup, corCustom, intensoFlash)
	local corPrincipal = corCustom or {255, 255, 255}
	local corHalo = corCustom or {180, 200, 255}
	local corCore = {255, 255, 255}

	local raioPart = Instance.new("Part")
	raioPart.Anchored = true
	raioPart.CanCollide = false
	raioPart.Transparency = 1
	raioPart.Size = Vector3.new(1, 1, 1)
	raioPart.Position = posImpacto + Vector3.new(0, alturaCeu, 0)
	raioPart.Parent = workspace
	local groundPart = Instance.new("Part")
	groundPart.Anchored = true
	groundPart.CanCollide = false
	groundPart.Transparency = 1
	groundPart.Size = Vector3.new(1, 1, 1)
	groundPart.Position = posImpacto
	groundPart.Parent = workspace
	local att0 = Instance.new("Attachment", raioPart)
	local att1 = Instance.new("Attachment", groundPart)
	local curva0 = math.random(-40, 40)
	local curva1 = math.random(-40, 40)

	local beamHalo = Instance.new("Beam", workspace)
	beamHalo.Attachment0 = att0
	beamHalo.Attachment1 = att1
	beamHalo.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(corHalo[1], corHalo[2], corHalo[3])),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(corHalo[1] * 0.5, corHalo[2] * 0.5, corHalo[3] * 0.5)),
	})
	beamHalo.Width0 = 14
	beamHalo.Width1 = 4
	beamHalo.LightEmission = 1
	beamHalo.Transparency = NumberSequence.new(0.4)
	beamHalo.Segments = 16
	beamHalo.CurveSize0 = curva0
	beamHalo.CurveSize1 = curva1

	local beamMid = Instance.new("Beam", workspace)
	beamMid.Attachment0 = att0
	beamMid.Attachment1 = att1
	beamMid.Color = ColorSequence.new(Color3.fromRGB(corPrincipal[1], corPrincipal[2], corPrincipal[3]))
	beamMid.Width0 = 7
	beamMid.Width1 = 2
	beamMid.LightEmission = 1
	beamMid.Transparency = NumberSequence.new(0.1)
	beamMid.Segments = 16
	beamMid.CurveSize0 = curva0
	beamMid.CurveSize1 = curva1

	local beamCore = Instance.new("Beam", workspace)
	beamCore.Attachment0 = att0
	beamCore.Attachment1 = att1
	beamCore.Color = ColorSequence.new(Color3.fromRGB(corCore[1], corCore[2], corCore[3]))
	beamCore.Width0 = 3
	beamCore.Width1 = 0.8
	beamCore.LightEmission = 1
	beamCore.Transparency = NumberSequence.new(0)
	beamCore.Segments = 16
	beamCore.CurveSize0 = curva0
	beamCore.CurveSize1 = curva1

	local numRamos = math.random(2, 4)
	local beamsRamos = {}
	for r = 1, numRamos do
		local t = math.random(30, 70) / 100
		local posOrigemRamo = raioPart.Position:Lerp(groundPart.Position, t)
		local angRamo = math.random() * math.pi * 2
		local raioDesvio = math.random(15, 40)
		local altDesvio = math.random(-10, 20)
		local posFimRamo = posOrigemRamo + Vector3.new(math.cos(angRamo) * raioDesvio, altDesvio, math.sin(angRamo) * raioDesvio)

		local pRamo0 = Instance.new("Part")
		pRamo0.Anchored = true
		pRamo0.CanCollide = false
		pRamo0.Transparency = 1
		pRamo0.Size = Vector3.new(0.5, 0.5, 0.5)
		pRamo0.Position = posOrigemRamo
		pRamo0.Parent = workspace
		local pRamo1 = Instance.new("Part")
		pRamo1.Anchored = true
		pRamo1.CanCollide = false
		pRamo1.Transparency = 1
		pRamo1.Size = Vector3.new(0.5, 0.5, 0.5)
		pRamo1.Position = posFimRamo
		pRamo1.Parent = workspace
		local attR0 = Instance.new("Attachment", pRamo0)
		local attR1 = Instance.new("Attachment", pRamo1)

		local beamRamo = Instance.new("Beam", workspace)
		beamRamo.Attachment0 = attR0
		beamRamo.Attachment1 = attR1
		beamRamo.Color = ColorSequence.new(Color3.fromRGB(corPrincipal[1], corPrincipal[2], corPrincipal[3]))
		beamRamo.Width0 = 2.5
		beamRamo.Width1 = 0.3
		beamRamo.LightEmission = 1
		beamRamo.Transparency = NumberSequence.new(0.2)
		beamRamo.Segments = 8
		beamRamo.CurveSize0 = math.random(-25, 25)
		beamRamo.CurveSize1 = math.random(-25, 25)
		table.insert(beamsRamos, {beam = beamRamo, p0 = pRamo0, p1 = pRamo1})
	end

	local luzImpacto = Instance.new("PointLight", groundPart)
	luzImpacto.Color = Color3.fromRGB(corPrincipal[1], corPrincipal[2], corPrincipal[3])
	luzImpacto.Brightness = 8
	luzImpacto.Range = 25

	local spark = Instance.new("ParticleEmitter", groundPart)
	spark.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	spark.Rate = 0
	spark.Lifetime = NumberRange.new(0.6, 1.5)
	spark.Speed = NumberRange.new(10, 25)
	spark.SpreadAngle = Vector2.new(180, 180)
	spark.Color = ColorSequence.new(Color3.fromRGB(corPrincipal[1], corPrincipal[2], corPrincipal[3]))
	spark.Size = NumberSequence.new(2)
	spark.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(1, 1),
	})
	spark.LightEmission = 1
	spark.Acceleration = Vector3.new(0, -20, 0)
	spark:Emit(30)

	if intensoFlash then
		if _G.flashTelaVecna then _G.flashTelaVecna(intensoFlash, 0.3) end
		if _G.tocarTrovaoVecna then _G.tocarTrovaoVecna() end
	end

	task.wait(0.8)
	beamHalo.Transparency = NumberSequence.new(0.6)
	beamMid.Transparency = NumberSequence.new(0.3)
	beamCore.Transparency = NumberSequence.new(0.3)
	for _, r in pairs(beamsRamos) do r.beam.Transparency = NumberSequence.new(0.5) end
	luzImpacto.Brightness = 5
	task.wait(0.6)
	beamHalo.Transparency = NumberSequence.new(0.85)
	beamMid.Transparency = NumberSequence.new(0.6)
	beamCore.Transparency = NumberSequence.new(0.6)
	for _, r in pairs(beamsRamos) do r.beam.Transparency = NumberSequence.new(0.8) end
	TweenService:Create(luzImpacto, TweenInfo.new(2), {Brightness = 0, Range = 10}):Play()
	task.delay(duracaoCleanup or 6, function()
		if raioPart and raioPart.Parent then raioPart:Destroy() end
		if groundPart and groundPart.Parent then groundPart:Destroy() end
		for _, r in pairs(beamsRamos) do
			if r.p0 and r.p0.Parent then r.p0:Destroy() end
			if r.p1 and r.p1.Parent then r.p1:Destroy() end
		end
	end)
end

local function criarMorcego(pos)
	local model = Instance.new("Model", workspace)
	model.Name = "VecnaMorcego"
	local corpo = Instance.new("Part", model)
	corpo.Size = Vector3.new(0.6, 0.4, 1)
	corpo.Material = Enum.Material.SmoothPlastic
	corpo.Color = Color3.fromRGB(15, 5, 5)
	corpo.CanCollide = false
	corpo.Anchored = true
	corpo.Position = pos
	local asaE = Instance.new("Part", model)
	asaE.Size = Vector3.new(2, 0.05, 1.2)
	asaE.Material = Enum.Material.SmoothPlastic
	asaE.Color = Color3.fromRGB(18, 6, 6)
	asaE.CanCollide = false
	asaE.Anchored = true
	asaE.Transparency = 0.1
	local asaD = asaE:Clone()
	asaD.Parent = model
	return {model = model, corpo = corpo, asaE = asaE, asaD = asaD,
		raioOrbita = math.random(50, 200), velocidade = math.random(60, 120) / 100,
		anguloAtual = math.random() * math.pi * 2,
		alturaBase = pos.Y, fasebatida = math.random() * math.pi * 2}
end

local function criarMorcegos()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	for i = 1, 30 do
		local ang = math.random() * math.pi * 2
		local dist = math.random(80, 350)
		local altura = math.random(80, 220)
		table.insert(morcegos, criarMorcego(hrp.Position + Vector3.new(math.cos(ang) * dist, altura, math.sin(ang) * dist)))
	end
end

local function atualizarMorcegos(dt)
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	for _, m in pairs(morcegos) do
		if m.corpo and m.corpo.Parent then
			m.anguloAtual = m.anguloAtual + dt * m.velocidade
			local altura = m.alturaBase + math.sin(m.anguloAtual * 2) * 8
			local x = hrp.Position.X + math.cos(m.anguloAtual) * m.raioOrbita
			local z = hrp.Position.Z + math.sin(m.anguloAtual) * m.raioOrbita
			local cf = CFrame.new(Vector3.new(x, altura, z), Vector3.new(x, altura, z) + Vector3.new(-math.sin(m.anguloAtual), 0, math.cos(m.anguloAtual)))
			m.corpo.CFrame = cf
			m.fasebatida = m.fasebatida + dt * 12
			local ang = math.sin(m.fasebatida) * 0.6
			m.asaE.CFrame = cf * CFrame.new(-1.1, 0, 0) * CFrame.Angles(0, 0, ang)
			m.asaD.CFrame = cf * CFrame.new(1.1, 0, 0) * CFrame.Angles(0, 0, -ang)
		end
	end
end

local function criarNuvens()
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local posBase = hrp.Position + OFFSET_TELEPORTE
	for camada = 1, 3 do
		local alturaBase = 140 + (camada - 1) * 90
		for i = 1, 30 do
			local base = Instance.new("Part")
			base.Anchored = true
			base.CanCollide = false
			base.Transparency = 1
			base.Size = Vector3.new(1, 1, 1)
			local ang = math.random() * math.pi * 2
			local dist = math.random(30, 280)
			base.Position = posBase + Vector3.new(math.cos(ang) * dist, alturaBase + math.random(0, 60), math.sin(ang) * dist)
			base.Parent = workspace
			table.insert(nuvensParts, base)
			table.insert(objetos, base)
			local bb = Instance.new("BillboardGui", base)
			bb.Size = UDim2.new(0, math.random(700, 1200), 0, math.random(350, 600))
			bb.LightInfluence = 0
			local img = Instance.new("ImageLabel", bb)
			img.Size = UDim2.new(1, 0, 1, 0)
			img.BackgroundTransparency = 1
			img.Image = "rbxassetid://1095708"
			img.ImageColor3 = Color3.fromRGB(math.random(180, 230), math.random(40, 80), math.random(40, 70))
			img.ImageTransparency = 0.1
		end
	end
end

local function addCornerB(p, e) Instance.new("UICorner", p).CornerRadius = UDim.new(e or 1, 0) end
local function addStrokeB(p, c, t)
	local s = Instance.new("UIStroke", p)
	s.Color = c or COR_NEON
	s.Thickness = t or 2
	return s
end

local function getDano() return player:GetAttribute("damage") or 50000 end

local function darDanoPlayer(qtd)
	if _G.modoPacificoVecna then return end
	local ch = player.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return end
	local hpFake = player:GetAttribute("hpFake")
	if hpFake then
		player:SetAttribute("hpFake", math.max(0, hpFake - qtd))
	else
		pcall(function() hum.Health = hum.Health - qtd end)
	end
	local g = Instance.new("ScreenGui", playerGui)
	g.IgnoreGuiInset = true
	local f = Instance.new("Frame", g)
	f.Size = UDim2.new(1, 0, 1, 0)
	f.BackgroundColor3 = Color3.fromRGB(140, 0, 0)
	f.BackgroundTransparency = 0.7
	f.BorderSizePixel = 0
	TweenService:Create(f, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
	Debris:AddItem(g, 1)
end

local function criarPocaSangue(pos)
	local p = Instance.new("Part", workspace)
	p.Anchored = true
	p.CanCollide = false
	p.Material = Enum.Material.SmoothPlastic
	p.Color = Color3.fromRGB(80, 5, 5)
	p.Size = Vector3.new(0.1, 0.1, 0.1)
	p.Position = pos + Vector3.new(0, 0.05, 0)
	p.Shape = Enum.PartType.Cylinder
	p.Orientation = Vector3.new(0, 0, 90)
	TweenService:Create(p, TweenInfo.new(0.8), {Size = Vector3.new(0.1, 2.5 + math.random() * 1, 2.5 + math.random() * 1)}):Play()
	task.delay(4.5, function()
		if p and p.Parent then
			TweenService:Create(p, TweenInfo.new(0.5), {Transparency = 1}):Play()
		end
	end)
	Debris:AddItem(p, 5.5)
end

local function sangueParticulas(p, qtd)
	if not p or not p.Parent then return end
	local em = Instance.new("Part", workspace)
	em.Size = Vector3.new(0.2, 0.2, 0.2)
	em.Transparency = 1
	em.CanCollide = false
	em.Anchored = false
	em.Position = p.Position
	local w = Instance.new("Weld", em)
	w.Part0 = p
	w.Part1 = em
	local pe = Instance.new("ParticleEmitter", em)
	pe.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	pe.Rate = 0
	pe.Lifetime = NumberRange.new(0.5, 1.2)
	pe.Speed = NumberRange.new(5, 15)
	pe.SpreadAngle = Vector2.new(180, 180)
	pe.Color = ColorSequence.new(Color3.fromRGB(150, 10, 10))
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0.1)})
	pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
	pe.Acceleration = Vector3.new(0, -25, 0)
	pe:Emit(qtd or 15)
	Debris:AddItem(em, 2)
end

local function pisouEmVinha()
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	local pPos = hrp.Position
	if _G.paresPortaisVecna then
		for _, par in pairs(_G.paresPortaisVecna) do
			local q = par.invertido
			if q then local dx, dz = pPos.X - q.X, pPos.Z - q.Z if dx*dx + dz*dz < 144 then return false end end
			q = par.normal
			if q then local dx, dz = pPos.X - q.X, pPos.Z - q.Z if dx*dx + dz*dz < 144 then return false end end
		end
	end
	local raioSqr = RAIO_DETECCAO_VINHA * RAIO_DETECCAO_VINHA
	local cx = math.floor(pPos.X / CELL_SIZE)
	local cz = math.floor(pPos.Z / CELL_SIZE)
	for dcx = -1, 1 do
		for dcz = -1, 1 do
			local cell = gridVinhas[(cx + dcx) .. "_" .. (cz + dcz)]
			if cell then
				for _, vpos in pairs(cell) do
					local dy = math.abs(pPos.Y - vpos.Y)
					if dy < 8 then
						local dx = pPos.X - vpos.X
						local dz = pPos.Z - vpos.Z
						if (dx * dx + dz * dz) < raioSqr then return true end
					end
				end
			end
		end
	end
	return false
end

local function criarDemobat(pos)
	local m = Instance.new("Model", workspace)
	m.Name = "Demobat"

	local hrp = Instance.new("Part", m)
	hrp.Name = "HumanoidRootPart"
	hrp.Size = Vector3.new(2, 2, 2)
	hrp.Material = Enum.Material.SmoothPlastic
	hrp.Color = COR_MORCEGO
	hrp.CanCollide = false
	hrp.Transparency = 1
	hrp.Shape = Enum.PartType.Ball
	hrp.Anchored = true
	hrp.CFrame = CFrame.new(pos)

	local corpo = Instance.new("Part", m)
	corpo.Name = "Corpo"
	corpo.Size = Vector3.new(1.2, 1, 2.2)
	corpo.Material = Enum.Material.Slate
	corpo.Color = COR_MORCEGO
	corpo.CanCollide = false
	corpo.Massless = true
	corpo.Shape = Enum.PartType.Ball
	corpo.CFrame = hrp.CFrame
	local wc = Instance.new("Weld", corpo)
	wc.Part0 = hrp
	wc.Part1 = corpo
	wc.C0 = CFrame.new(0, 0, 0)
	wc.C1 = CFrame.new(0, 0, 0)

	local cab = Instance.new("Part", m)
	cab.Name = "Cabeca"
	cab.Size = Vector3.new(0.9, 0.9, 1)
	cab.Material = Enum.Material.Slate
	cab.Color = COR_MORCEGO
	cab.CanCollide = false
	cab.Massless = true
	cab.Shape = Enum.PartType.Ball
	cab.CFrame = hrp.CFrame * CFrame.new(0, 0.1, -1.5)
	local wcab = Instance.new("Motor6D", cab)
	wcab.Part0 = corpo
	wcab.Part1 = cab
	wcab.C0 = CFrame.new(0, 0.1, -1.1)
	wcab.C1 = CFrame.new(0, 0, 0.4)

	local petalas = {}
	local angs = {0, math.pi / 2, math.pi, math.pi * 1.5}
	for i, ang in ipairs(angs) do
		local pet = Instance.new("Part", m)
		pet.Size = Vector3.new(0.6, 1, 0.12)
		pet.Material = Enum.Material.Slate
		pet.Color = COR_MORCEGO
		pet.CanCollide = false
		pet.Massless = true
		pet.CFrame = cab.CFrame * CFrame.new(0, 0, -0.5)
		local wp = Instance.new("Motor6D", pet)
		wp.Part0 = cab
		wp.Part1 = pet
		local x = math.sin(ang) * 0.2
		local y = math.cos(ang) * 0.2
		wp.C0 = CFrame.new(x, y, -0.5) * CFrame.Angles(0, 0, -ang)
		wp.C1 = CFrame.new(0, -0.5, 0)
		table.insert(petalas, {motor = wp, ang = ang})
	end

	for d = 1, 8 do
		local dn = Instance.new("Part", m)
		dn.Size = Vector3.new(0.08, 0.32, 0.08)
		dn.Material = Enum.Material.SmoothPlastic
		dn.Color = Color3.fromRGB(245, 225, 180)
		dn.CanCollide = false
		dn.Massless = true
		dn.CFrame = cab.CFrame * CFrame.new(0, -0.3, -0.4)
		local wd = Instance.new("Weld", dn)
		wd.Part0 = cab
		wd.Part1 = dn
		local an = (d - 1) / 8 * math.pi * 2
		wd.C0 = CFrame.new(math.cos(an) * 0.3, -0.3, -0.4) * CFrame.Angles(math.rad(15), 0, 0)
	end

	for o = 1, 2 do
		local olho = Instance.new("Part", m)
		olho.Size = Vector3.new(0.15, 0.15, 0.15)
		olho.Material = Enum.Material.Neon
		olho.Color = Color3.fromRGB(255, 30, 30)
		olho.CanCollide = false
		olho.Massless = true
		olho.Shape = Enum.PartType.Ball
		olho.CFrame = cab.CFrame * CFrame.new(0, 0.2, -0.35)
		local wo = Instance.new("Weld", olho)
		wo.Part0 = cab
		wo.Part1 = olho
		local l = (o == 1) and -0.25 or 0.25
		wo.C0 = CFrame.new(l, 0.2, -0.35)
		local lz = Instance.new("PointLight", olho)
		lz.Color = Color3.fromRGB(255, 30, 30)
		lz.Brightness = 1.5
		lz.Range = 4
	end

	local asas = {}
	for w = 1, 2 do
		local l = (w == 1) and -1 or 1
		local asaUp = Instance.new("Part", m)
		asaUp.Size = Vector3.new(1.8, 0.08, 0.7)
		asaUp.Material = Enum.Material.SmoothPlastic
		asaUp.Color = COR_ASA
		asaUp.CanCollide = false
		asaUp.Massless = true
		asaUp.Transparency = 0.15
		asaUp.CFrame = corpo.CFrame * CFrame.new(l * 1.6, 0.2, 0)
		local was = Instance.new("Motor6D", asaUp)
		was.Part0 = corpo
		was.Part1 = asaUp
		was.C0 = CFrame.new(l * 0.7, 0.2, 0)
		was.C1 = CFrame.new(-l * 0.9, 0, 0)
		local asaDw = Instance.new("Part", m)
		asaDw.Size = Vector3.new(1.6, 0.08, 0.5)
		asaDw.Material = Enum.Material.SmoothPlastic
		asaDw.Color = COR_ASA
		asaDw.CanCollide = false
		asaDw.Massless = true
		asaDw.Transparency = 0.15
		asaDw.CFrame = asaUp.CFrame * CFrame.new(l * 2.6, 0, 0)
		local wad = Instance.new("Motor6D", asaDw)
		wad.Part0 = asaUp
		wad.Part1 = asaDw
		wad.C0 = CFrame.new(l * 1.8, 0, 0)
		wad.C1 = CFrame.new(-l * 0.8, 0, 0)
		table.insert(asas, {up = was, dw = wad, lado = l})
	end

	local cauda = {}
	local lastC = corpo
	local cfAtual = corpo.CFrame
	for c = 1, 8 do
		local seg = Instance.new("Part", m)
		local taper = 1 - (c - 1) * 0.08
		seg.Size = Vector3.new(0.25 * taper, 0.25 * taper, 0.55)
		seg.Material = Enum.Material.Slate
		seg.Color = COR_MORCEGO
		seg.CanCollide = false
		seg.Massless = true
		cfAtual = cfAtual * CFrame.new(0, 0, 0.55)
		seg.CFrame = cfAtual
		local ws = Instance.new("Motor6D", seg)
		ws.Part0 = lastC
		ws.Part1 = seg
		if c == 1 then
			ws.C0 = CFrame.new(0, 0, 1.1)
			ws.C1 = CFrame.new(0, 0, -0.27)
		else
			ws.C0 = CFrame.new(0, 0, 0.28)
			ws.C1 = CFrame.new(0, 0, -0.27)
		end
		table.insert(cauda, ws)
		lastC = seg
	end

	m.PrimaryPart = hrp

	local guincho = Instance.new("Sound", corpo)
	guincho.SoundId = "rbxassetid://" .. SOM_GUINCHO
	guincho.Volume = 0.4
	guincho.PlaybackSpeed = 1.5 + math.random() * 0.5
	guincho.RollOffMaxDistance = 120

	local tipoPatrulha = math.random(1, 3)
	return {model = m, hrp = hrp, corpo = corpo, cab = cab, petalas = petalas, asas = asas, cauda = cauda, hum = nil, guincho = guincho, hp = HP_BAT,
		faseAsa = math.random() * math.pi * 2, estado = "patrulha", grudado = false, fugindo = false, queimando = false, caindo = false, morto = false,
		offsetOrbita = math.random() * math.pi * 2, nivelTornado = 1, tipoPatrulha = tipoPatrulha,
		altOrbita = CEU_ALTURA + (math.random() - 0.5) * 60, raioOrbita = 80 + math.random() * 120,
		velPatrulha = 0.15 + math.random() * 0.4,
		centroPatrulhaX = (math.random() - 0.5) * 400, centroPatrulhaZ = (math.random() - 0.5) * 400,
		destRandomico = nil, ultimoDestino = 0, ultimaMordida = 0, rugido = nil}
end

local function abrirFlor(d, int)
	int = int or 1
	for _, p in ipairs(d.petalas) do
		local x = math.sin(p.ang) * 0.28
		local y = math.cos(p.ang) * 0.28
		local baseC0 = CFrame.new(x, y, -0.65) * CFrame.Angles(0, 0, -p.ang)
		local ajuste = CFrame.new(0, -0.3, 0.2) * CFrame.Angles(math.rad(-50 * int), math.rad(90), 0)
		pcall(function() p.motor.C0 = baseC0 * ajuste end)
	end
end

local function fecharFlor(d)
	for _, p in ipairs(d.petalas) do
		local x = math.sin(p.ang) * 0.28
		local y = math.cos(p.ang) * 0.28
		local baseC0 = CFrame.new(x, y, -0.65) * CFrame.Angles(0, 0, -p.ang)
		local ajuste = CFrame.new(0, -0.3, 0.2) * CFrame.Angles(0, math.rad(90), 0)
		pcall(function() p.motor.C0 = baseC0 * ajuste end)
	end
end

local function bateAsa(d, dt)
	d.faseAsa = d.faseAsa + dt * 18
	local s = math.sin(d.faseAsa)
	for _, a in ipairs(d.asas) do
		pcall(function()
			a.up.C0 = CFrame.new(a.lado * 0.7, 0.2, 0) * CFrame.Angles(0, 0, a.lado * s * 0.9)
			a.dw.C0 = CFrame.new(a.lado * 1.8, 0, 0) * CFrame.Angles(0, 0, a.lado * s * 0.6)
		end)
	end
end

local function ondularCauda(d, t)
	for i, c in ipairs(d.cauda) do
		local f = math.sin(t * 4 + i * 0.5) * 0.15
		pcall(function()
			if i == 1 then
				c.C0 = CFrame.new(0, 0, 1.1) * CFrame.Angles(f * 0.5, f, 0)
			else
				c.C0 = CFrame.new(0, 0, 0.28) * CFrame.Angles(f * 0.3, f * 0.7, 0)
			end
		end)
	end
end

local function morrerNoChao(d, posFinal)
	if d.morto then return end
	d.morto = true
	for i, g in pairs(grudados) do if g == d then table.remove(grudados, i) break end end
	d.grudado = false
	if d.rugido then pcall(function() d.rugido:Stop() d.rugido:Destroy() end) d.rugido = nil end
	pcall(function()
		d.hrp.Anchored = true
		d.hrp.CFrame = CFrame.new(posFinal + Vector3.new(0, 0.5, 0)) * CFrame.Angles(math.rad(math.random(-15, 15)), math.random() * math.pi * 2, math.rad(math.random(-15, 15)))
	end)
	for _, p in pairs(d.model:GetDescendants()) do
		if p:IsA("Fire") or p:IsA("ParticleEmitter") then p.Enabled = false end
		if p:IsA("PointLight") then p.Enabled = false end
	end
	criarPocaSangue(posFinal)
	sangueParticulas(d.corpo, 40)
	task.delay(5, function()
		if d.model and d.model.Parent then
			for _, p in pairs(d.model:GetDescendants()) do
				if p:IsA("BasePart") then TweenService:Create(p, TweenInfo.new(0.6), {Transparency = 1}):Play() end
			end
			task.wait(0.7)
			if d.model then d.model:Destroy() end
		end
		for i = #demobats, 1, -1 do if demobats[i] == d then table.remove(demobats, i) break end end
	end)
end

local function aplicarDanoNoBat(d, qtd)
	if d.hp <= 0 or d.morto then return end
	d.hp = math.max(0, d.hp - qtd)
	sangueParticulas(d.corpo, 10)
	pcall(function() d.corpo.Color = Color3.fromRGB(255, 80, 80) end)
	task.delay(0.1, function() if d.corpo and d.corpo.Parent and not d.queimando then pcall(function() d.corpo.Color = COR_MORCEGO end) end end)
	if d.hp <= 0 and not d.queimando and not d.caindo then
		d.caindo = true
		d.estado = "caindo"
		for i, g in pairs(grudados) do if g == d then table.remove(grudados, i) break end end
		d.grudado = false
		sangueParticulas(d.corpo, 25)
		task.spawn(function()
			local pos = d.hrp.Position
			local ry = Ray.new(pos, Vector3.new(0, -5000, 0))
			local _, posChao = workspace:FindPartOnRayWithIgnoreList(ry, {player.Character, d.model})
			if not posChao then
				posChao = pos + Vector3.new(0, -200, 0)
			end
			local velY = 0
			local rotX = math.random() * 0.5
			local rotZ = math.random() * 0.5
			local atual = pos
			while d.model and d.model.Parent and not d.morto do
				task.wait()
				velY = velY - 0.8
				atual = atual + Vector3.new(0, velY, 0)
				if atual.Y <= posChao.Y + 1 then
					atual = Vector3.new(atual.X, posChao.Y + 0.5, atual.Z)
					break
				end
				pcall(function()
					d.hrp.CFrame = CFrame.new(atual) * CFrame.Angles(rotX * tick(), 0, rotZ * tick())
				end)
			end
			if d.model and d.model.Parent then
				morrerNoChao(d, atual)
			end
		end)
	end
end

local function queimarECair(d)
	if d.queimando or d.hp <= 0 or d.morto then return end
	d.queimando = true
	d.caindo = true
	d.fugindo = true
	d.estado = "caindo"
	for i, g in pairs(grudados) do if g == d then table.remove(grudados, i) break end end
	d.grudado = false
	pcall(function()
		d.corpo.Color = Color3.fromRGB(50, 20, 20)
		for _, p in pairs(d.model:GetDescendants()) do
			if p:IsA("BasePart") then p.Color = Color3.fromRGB(60, 25, 15) end
		end
	end)
	local fogo = Instance.new("Fire", d.corpo)
	fogo.Heat = 15
	fogo.Size = 8
	fogo.Color = Color3.fromRGB(255, 140, 30)
	fogo.SecondaryColor = Color3.fromRGB(180, 40, 10)
	local lz = Instance.new("PointLight", d.corpo)
	lz.Color = Color3.fromRGB(255, 150, 40)
	lz.Brightness = 4
	lz.Range = 15
	local pe = Instance.new("ParticleEmitter", d.corpo)
	pe.Texture = "rbxasset://textures/particles/fire_main.dds"
	pe.Rate = 60
	pe.Lifetime = NumberRange.new(0.4, 1)
	pe.Speed = NumberRange.new(3, 8)
	pe.SpreadAngle = Vector2.new(180, 180)
	pe.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 180, 60)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 80, 30)), ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 20, 10))})
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2), NumberSequenceKeypoint.new(1, 0.1)})
	pe.LightEmission = 1
	local rugido = Instance.new("Sound", d.corpo)
	rugido.SoundId = "rbxassetid://" .. SOM_RUGIDO
	rugido.Volume = 2.5
	rugido.PlaybackSpeed = 1.4 + math.random() * 0.4
	rugido.Looped = true
	rugido.RollOffMaxDistance = 150
	d.rugido = rugido
	pcall(function() rugido:Play() end)
	pcall(function()
		d.hrp.Anchored = false
		d.hrp.AssemblyLinearVelocity = Vector3.new((math.random() - 0.5) * 15, 5, (math.random() - 0.5) * 15)
	end)
	task.spawn(function()
		local t = 0
		local pAterissagem = nil
		while d.model and d.model.Parent and not d.morto do
			task.wait(0.15)
			t = t + 0.15
			if d.hrp and d.hrp.Parent then
				local ry = Ray.new(d.hrp.Position, Vector3.new(0, -3, 0))
				local hit, p2 = workspace:FindPartOnRayWithIgnoreList(ry, {player.Character, d.model})
				if hit then pAterissagem = p2 break end
			end
			if t > 6 then pAterissagem = d.hrp and d.hrp.Position + Vector3.new(0, -1, 0) break end
		end
		if d.model and d.model.Parent and pAterissagem then morrerNoChao(d, pAterissagem) end
	end)
end

local function processarAtaqueToolBat(nt)
	if string.lower(nt) == "tocha de fogo" then return end
	local lw = string.lower(nt)
	local ehForte = string.find(lw, "throw") or string.find(lw, "domain")
	if not ehForte then return end
	local mt = string.find(lw, "throw") and 0.8 or 1.5
	local dn = getDano() * mt
	local cha = player.Character
	local hrp = cha and cha:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local atingidos = 0
	for _, d in pairs(demobats) do
		if d.model and d.model.Parent and d.hp > 0 and not d.morto then
			if (hrp.Position - d.hrp.Position).Magnitude < 100 then
				aplicarDanoNoBat(d, dn)
				atingidos = atingidos + 1
				if atingidos >= 10 then break end
			end
		end
	end
end

local function ligarToolBat(t)
	if not t:IsA("Tool") then return end
	if t:GetAttribute("_demobat") then return end
	if t.Name == "Tocha de Fogo" then return end
	t:SetAttribute("_demobat", true)
	pcall(function()
		t.Activated:Connect(function() processarAtaqueToolBat(t.Name) end)
	end)
end

local function setupToolsBat()
	pcall(function()
		local ch = player.Character
		if ch then
			pcall(function() ch.ChildAdded:Connect(function(c) task.wait(0.1) ligarToolBat(c) end) end)
			for _, c in pairs(ch:GetChildren()) do pcall(ligarToolBat, c) end
		end
		local bp = player:FindFirstChild("Backpack")
		if bp then
			pcall(function() bp.ChildAdded:Connect(function(c) task.wait(0.1) ligarToolBat(c) end) end)
			for _, c in pairs(bp:GetChildren()) do pcall(ligarToolBat, c) end
		end
	end)
end

local function criarFumacaTornado(centro)
	for _, f in pairs(fumacaParts) do if f and f.Parent then f:Destroy() end end
	fumacaParts = {}
	for cam2 = 1, FUMACA_CAMADAS do
		local progV = (cam2 - 1) / (FUMACA_CAMADAS - 1)
		local altura = progV * TORNADO_ALTURA
		local raio = TORNADO_BASE_RAIO + (TORNADO_TOPO_RAIO - TORNADO_BASE_RAIO) * progV
		if cam2 == FUMACA_CAMADAS then raio = raio * 1.3 altura = altura + 8 end
		if cam2 == FUMACA_CAMADAS - 1 then raio = raio * 1.15 end
		for i = 1, FUMACA_POR_CAMADA do
			local part = Instance.new("Part", workspace)
			part.Anchored = true
			part.CanCollide = false
			part.Transparency = 1
			part.Size = Vector3.new(0.5, 0.5, 0.5)
			part.Position = centro + Vector3.new(0, altura, 0)
			local pe = Instance.new("ParticleEmitter", part)
			pe.Texture = "rbxasset://textures/particles/smoke_main.dds"
			pe.Rate = 45
			pe.Lifetime = NumberRange.new(1.2, 2.2)
			pe.Speed = NumberRange.new(0.3, 1)
			pe.SpreadAngle = Vector2.new(6, 6)
			pe.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 30, 25)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(110, 15, 12)), ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 8, 5))})
			pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 5), NumberSequenceKeypoint.new(1, 7)})
			pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1)})
			pe.LightEmission = 0.15
			pe.Acceleration = Vector3.new(0, 0.3, 0)
			part.Name = "FumacaTornado"
			part:SetAttribute("camada", cam2)
			part:SetAttribute("idx", i)
			part:SetAttribute("alturaBase", altura)
			part:SetAttribute("raioCamada", raio)
			table.insert(fumacaParts, part)
		end
	end
	fumacaTransparencia = 1
	fumacaAlvoTransp = 1
end

local function limparFumacaTornado()
	for _, f in pairs(fumacaParts) do if f and f.Parent then f:Destroy() end end
	fumacaParts = {}
	fumacaTransparencia = 1
	fumacaAlvoTransp = 1
end

local function mostrarArranqueGui()
	if arranqueGui and arranqueGui.Parent then return end
	arranqueGui = Instance.new("ScreenGui", playerGui)
	arranqueGui.Name = "ArranqueGui"
	arranqueGui.IgnoreGuiInset = true
	arranqueGui.DisplayOrder = 9100
	local btn = Instance.new("TextButton", arranqueGui)
	btn.Size = UDim2.new(0, 220, 0, 90)
	btn.Position = UDim2.new(0.5, -110, 0.72, 0)
	btn.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
	btn.Text = "🦇 ARRANCAR\n(SEGURE)"
	btn.TextColor3 = Color3.fromRGB(255, 50, 50)
	btn.Font = FONT_ST
	btn.TextSize = 20
	addCornerB(btn, 0.2)
	addStrokeB(btn, COR_NEON, 3)
	local progBg = Instance.new("Frame", arranqueGui)
	progBg.Size = UDim2.new(0, 220, 0, 12)
	progBg.Position = UDim2.new(0.5, -110, 0.72, -18)
	progBg.BackgroundColor3 = Color3.fromRGB(40, 10, 10)
	progBg.BorderSizePixel = 0
	addCornerB(progBg, 0.5)
	local prog = Instance.new("Frame", arranqueGui)
	prog.Size = UDim2.new(0, 0, 0, 12)
	prog.Position = UDim2.new(0.5, -110, 0.72, -18)
	prog.BackgroundColor3 = COR_NEON
	prog.BorderSizePixel = 0
	addCornerB(prog, 0.5)
	btn.MouseButton1Down:Connect(function() segurandoArranque = true end)
	btn.MouseButton1Up:Connect(function() segurandoArranque = false end)
	arrancando = true
	progressoArranque = 0
	task.spawn(function()
		local dur = 2
		while arrancando and arranqueGui and arranqueGui.Parent do
			local dt = task.wait()
			if segurandoArranque then progressoArranque = math.min(dur, progressoArranque + dt)
			else progressoArranque = math.max(0, progressoArranque - dt * 0.5) end
			if prog and prog.Parent then prog.Size = UDim2.new(0, 220 * (progressoArranque / dur), 0, 12) end
			if progressoArranque >= dur then arrancando = false break end
		end
		if arranqueGui and arranqueGui.Parent then arranqueGui:Destroy() arranqueGui = nil end
		segurandoArranque = false
		progressoArranque = 0
		for _, d in pairs(grudados) do d.grudado = false d.estado = "tornado" end
		grudados = {}
	end)
end

local function lancarAtaque()
	if not detectouPlayer or #demobats == 0 or #grudados >= 1 then return end
	local livres = {}
	for _, d in pairs(demobats) do
		if d.model and d.model.Parent and not d.grudado and not d.fugindo and not d.queimando and not d.morto and d.hp > 0 and d.estado == "tornado" then
			table.insert(livres, d)
		end
	end
	if #livres == 0 then return end
	local d = livres[math.random(1, #livres)]
	d.estado = "atacando"
	task.spawn(function()
		if not d.model or not d.model.Parent or d.hp <= 0 then return end
		local ch2 = player.Character
		local hrp2 = ch2 and ch2:FindFirstChild("HumanoidRootPart")
		if not hrp2 then return end
		local destino = hrp2.Position + Vector3.new((math.random() - 0.5) * 1.5, (math.random() - 0.5) * 1.5, (math.random() - 0.5) * 1.5)
		local ini = tick()
		while d.model and d.model.Parent and d.hp > 0 do
			local dt = task.wait()
			if not d.hrp or not d.hrp.Parent then return end
			local at = d.hrp.Position
			local dir = destino - at
			local di = dir.Magnitude
			if di < 2 then break end
			if tick() - ini > 2.5 then break end
			pcall(function() d.hrp.CFrame = CFrame.new(at:Lerp(destino, dt * 5), destino) end)
		end
		if d.model and d.model.Parent and d.hp > 0 then
			d.grudado = true
			d.estado = "grudado"
			table.insert(grudados, d)
			abrirFlor(d, 1.2)
			if not arranqueGui then mostrarArranqueGui() end
			darDanoPlayer(DANO_BAT)
		end
	end)
end

local function atualizarDemobat(d, dt, t)
	if not d.model or not d.model.Parent or d.hp <= 0 or d.morto then return end
	bateAsa(d, dt)
	ondularCauda(d, t)
	pcall(function()
		if d.guincho and not d.guincho.IsPlaying and not d.queimando and math.random() < 0.005 then d.guincho:Play() end
	end)
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	if d.caindo then return end
	if d.grudado then
		local ang = d.offsetOrbita + t * 1.2
		local off = Vector3.new(math.cos(ang) * 1.5, math.sin(t * 2 + d.offsetOrbita) * 0.5 + 0.5, math.sin(ang) * 1.5)
		pcall(function() d.hrp.CFrame = CFrame.new(hrp.Position + off, hrp.Position) end)
		if t - d.ultimaMordida > 1.5 then
			d.ultimaMordida = t
			darDanoPlayer(DANO_BAT * 0.3)
			abrirFlor(d, 1.3)
			task.delay(0.3, function() if d.model and d.model.Parent then fecharFlor(d) end end)
		end
		return
	end
	if d.estado == "atacando" then return end
	if d.estado == "fugindo" then
		local destino = hrp.Position + Vector3.new(math.cos(d.offsetOrbita) * 300, CEU_ALTURA + 30, math.sin(d.offsetOrbita) * 300)
		local at = d.hrp.Position
		pcall(function() d.hrp.CFrame = CFrame.new(at:Lerp(destino, dt * 0.6), destino) end)
		return
	end
	if d.estado == "patrulha" then
		local destino
		if d.tipoPatrulha == 1 then
			local ang = d.offsetOrbita + t * 0.3
			local alt = d.altOrbita + math.sin(t * 0.8 + d.offsetOrbita) * 15
			destino = hrp.Position + Vector3.new(math.cos(ang) * d.raioOrbita, alt, math.sin(ang) * d.raioOrbita)
		elseif d.tipoPatrulha == 2 then
			if not d.destRandomico or t - d.ultimoDestino > 6 + math.random() * 4 then
				local ang = math.random() * math.pi * 2
				local dist = 80 + math.random() * 150
				d.destRandomico = hrp.Position + Vector3.new(math.cos(ang) * dist, CEU_ALTURA + (math.random() - 0.5) * 40, math.sin(ang) * dist)
				d.ultimoDestino = t
			end
			destino = d.destRandomico
		else
			local ang = d.offsetOrbita + t * d.velPatrulha
			local raio = d.raioOrbita * 1.5
			destino = Vector3.new(d.centroPatrulhaX + math.cos(ang) * raio, CEU_ALTURA + 30 + math.sin(t * 0.6 + d.offsetOrbita) * 20, d.centroPatrulhaZ + math.sin(ang) * raio)
			if (hrp.Position - Vector3.new(d.centroPatrulhaX, 0, d.centroPatrulhaZ)).Magnitude > 500 then
				d.centroPatrulhaX = hrp.Position.X + (math.random() - 0.5) * 400
				d.centroPatrulhaZ = hrp.Position.Z + (math.random() - 0.5) * 400
			end
		end
		local at = d.hrp.Position
		pcall(function() d.hrp.CFrame = CFrame.new(at:Lerp(destino, dt * 0.8), destino) end)
		return
	end
	if d.estado == "descendo" then
		local progV = (d.nivelTornado - 1) / (TORNADO_NIVEIS - 1)
		local altAlvo = progV * TORNADO_ALTURA
		local raioAlvo = TORNADO_BASE_RAIO + (TORNADO_TOPO_RAIO - TORNADO_BASE_RAIO) * progV
		local at = d.hrp.Position
		local ang = d.offsetOrbita + t * (1.5 + progV * 0.8)
		local destinoAlvo = hrp.Position + Vector3.new(math.cos(ang) * raioAlvo, altAlvo, math.sin(ang) * raioAlvo)
		local dir = destinoAlvo - at
		local di = dir.Magnitude
		pcall(function() d.hrp.CFrame = CFrame.new(at:Lerp(destinoAlvo, dt * 1.8), destinoAlvo) end)
		if di < 8 then d.estado = "tornado" end
		return
	end
	if d.estado == "tornado" then
		local progV = (d.nivelTornado - 1) / (TORNADO_NIVEIS - 1)
		local altAlvo = progV * TORNADO_ALTURA
		local raioAlvo = TORNADO_BASE_RAIO + (TORNADO_TOPO_RAIO - TORNADO_BASE_RAIO) * progV
		local velRot = tornadoCompleto and (5 + progV * 3) or (2.5 + progV * 1.5)
		local ang = d.offsetOrbita + t * velRot
		local altOsc = altAlvo + math.sin(t * 1.5 + d.offsetOrbita) * 1.5
		local raioOsc = raioAlvo + math.sin(t * 2 + d.offsetOrbita * 2) * 1
		local destino = hrp.Position + Vector3.new(math.cos(ang) * raioOsc, altOsc, math.sin(ang) * raioOsc)
		local at = d.hrp.Position
		pcall(function() d.hrp.CFrame = CFrame.new(at:Lerp(destino, dt * 12), destino) end)
		return
	end
end

local function spawnarDemobats()
	local ch, hrp
	for tentativa = 1, 30 do
		ch = player.Character
		hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hrp then break end
		task.wait(0.2)
	end
	if not hrp then
		warn("Demobats: HumanoidRootPart nao encontrado apos varias tentativas")
		return
	end
	print("Demobats: spawnando "..NUM_BATS.." no ceu...")
	for i = 1, NUM_BATS do
		local ang = math.random() * math.pi * 2
		local dist = 100 + math.random() * 200
		local pos = hrp.Position + Vector3.new(math.cos(ang) * dist, CEU_ALTURA + (math.random() - 0.5) * 50, math.sin(ang) * dist)
		local ok, d = pcall(criarDemobat, pos)
		if ok and d then
			d.offsetOrbita = ang
			table.insert(demobats, d)
		else
			warn("Erro ao criar demobat "..i..": "..tostring(d))
		end
		task.wait(0.02)
	end
	print("Demobats criados: " .. #demobats)
end

local function limparDemobats()
	for _, d in pairs(demobats) do
		if d.rugido then pcall(function() d.rugido:Stop() d.rugido:Destroy() end) end
		if d.model and d.model.Parent then d.model:Destroy() end
	end
	demobats = {}
	_G.demobatsListaVecna = demobats
	grudados = {}
	if arranqueGui and arranqueGui.Parent then arranqueGui:Destroy() arranqueGui = nil end
	limparFumacaTornado()
	tornadoFormado = false
	tornadoCompleto = false
	detectouPlayer = false
	desfazendo = false
end

local function iniciarTornado()
	if tornadoFormado then return end
	if _G.modoPacificoVecna then return end
	if _G.imunidadeVecna and tick() < _G.imunidadeVecna then return end
	tornadoFormado = true
	tornadoCompleto = false
	detectouPlayer = true
	desfazendo = false
	tempoInicioTornado = tempoT
	proximoAtaque = tempoT + 4
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if hrp then criarFumacaTornado(hrp.Position) end
	local idx = 0
	for _, d in pairs(demobats) do
		if not d.morto and not d.queimando and (d.estado == "patrulha" or d.estado == "fugindo") then
			d.estado = "descendo"
			d.nivelTornado = math.floor(idx / POR_NIVEL) + 1
			if d.nivelTornado > TORNADO_NIVEIS then d.nivelTornado = TORNADO_NIVEIS end
			local posNoNivel = idx % POR_NIVEL
			d.offsetOrbita = (posNoNivel / POR_NIVEL) * math.pi * 2 + (d.nivelTornado * 0.3)
			d.fugindo = false
			idx = idx + 1
		end
	end
	print("🌪️ Tornado iniciando!")
end

local function desfazerTornado()
	if desfazendo then return end
	desfazendo = true
	tornadoFormado = false
	tornadoCompleto = false
	detectouPlayer = false
	fumacaAlvoTransp = 1
	for _, d in pairs(demobats) do
		if not d.morto and not d.queimando and (d.estado == "tornado" or d.estado == "grudado" or d.estado == "atacando" or d.estado == "descendo") then
			d.grudado = false
			d.estado = "fugindo"
		end
	end
	grudados = {}
	if arranqueGui and arranqueGui.Parent then arranqueGui:Destroy() arranqueGui = nil end
	task.delay(FADE_FUMACA_OUT + 1, function() limparFumacaTornado() end)
	task.delay(10, function()
		for _, d in pairs(demobats) do
			if d.estado == "fugindo" and not d.queimando and not d.morto then
				d.estado = "patrulha"
				d.fugindo = false
			end
		end
		desfazendo = false
	end)
end

local function checarPctMortes()
	local vivos = 0
	for _, d in pairs(demobats) do if d.hp > 0 and not d.morto then vivos = vivos + 1 end end
	local mortos = NUM_BATS - vivos
	if mortos / NUM_BATS >= PCT_DESFAZER and tornadoFormado and not desfazendo then
		desfazerTornado()
	end
end

local function tochaEquipadaPertoDoTornado()
	if not tochaTool then return false end
	local ch = player.Character
	if not ch then return false end
	if not ch:FindFirstChild("Tocha de Fogo") then return false end
	if not tornadoFormado then return false end
	local hrp = ch:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	return true
end

local function queimarLote(qtd)
	local livres = {}
	for _, d in pairs(demobats) do
		if d.model and d.model.Parent and not d.queimando and not d.morto and d.hp > 0 and (d.estado == "tornado" or d.estado == "descendo") then
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hrp and (hrp.Position - d.hrp.Position).Magnitude < RAIO_TOCHA_QUEIMA then
				table.insert(livres, d)
			end
		end
	end
	for i = 1, math.min(qtd, #livres) do
		local idx = math.random(1, #livres)
		local d = livres[idx]
		table.remove(livres, idx)
		if d then task.spawn(function() task.wait(math.random() * 0.6) queimarECair(d) end) end
	end
end

local function darTocha()
	if tochaTool and tochaTool.Parent then return end
	local t = Instance.new("Tool")
	t.Name = "Tocha de Fogo"
	t.RequiresHandle = true
	t.CanBeDropped = false
	local h = Instance.new("Part")
	h.Name = "Handle"
	h.Size = Vector3.new(0.4, 2.2, 0.4)
	h.Material = Enum.Material.Wood
	h.Color = Color3.fromRGB(80, 40, 20)
	h.Parent = t
	local topo = Instance.new("Part")
	topo.Size = Vector3.new(0.7, 0.6, 0.7)
	topo.Material = Enum.Material.Neon
	topo.Color = Color3.fromRGB(255, 140, 30)
	topo.Shape = Enum.PartType.Ball
	topo.CanCollide = false
	topo.Massless = true
	topo.Parent = t
	local w = Instance.new("Weld")
	w.Part0 = h
	w.Part1 = topo
	w.C0 = CFrame.new(0, 1.2, 0)
	w.Parent = topo
	local fogo = Instance.new("Fire", topo)
	fogo.Heat = 15
	fogo.Size = 6
	fogo.Color = Color3.fromRGB(255, 160, 40)
	fogo.SecondaryColor = Color3.fromRGB(255, 40, 10)
	local lz = Instance.new("PointLight", topo)
	lz.Color = Color3.fromRGB(255, 160, 40)
	lz.Brightness = 4
	lz.Range = 20
	local pe = Instance.new("ParticleEmitter", topo)
	pe.Texture = "rbxasset://textures/particles/fire_main.dds"
	pe.Rate = 30
	pe.Lifetime = NumberRange.new(0.4, 0.9)
	pe.Speed = NumberRange.new(1, 3)
	pe.SpreadAngle = Vector2.new(20, 20)
	pe.Color = ColorSequence.new(Color3.fromRGB(255, 140, 30))
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.1)})
	pe.LightEmission = 1
	pe.Acceleration = Vector3.new(0, 3, 0)
	t.Parent = player.Backpack
	tochaTool = t
end

local function iniciarLoopDemobats()
	if heartbeatDemobats then return end
	local frameCount = 0
	local ultimaCheckVinha = 0
	heartbeatDemobats = runService.Heartbeat:Connect(function(dt)
		if not demobatsAtivo then return end
		tempoT = tempoT + dt
		frameCount = frameCount + 1
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hum.Health <= 0 and tornadoFormado then desfazerTornado() end
		if hrp and hum and not tornadoFormado and not desfazendo and (tempoT - ultimaCheckVinha) > 0.2 then
			ultimaCheckVinha = tempoT
			local estadoHum = hum:GetState()
			local pulando = estadoHum == Enum.HumanoidStateType.Jumping or estadoHum == Enum.HumanoidStateType.Freefall
			if pulando and pisouEmVinha() then iniciarTornado() end
		end
		if tornadoFormado and not tornadoCompleto then
			local todosNoTornado = true
			local algumExistente = false
			for _, d in pairs(demobats) do
				if d.model and d.model.Parent and not d.morto and not d.queimando then
					algumExistente = true
					if d.estado ~= "tornado" then todosNoTornado = false break end
				end
			end
			local tempoPassou = tempoT - tempoInicioTornado
			if algumExistente and (todosNoTornado or tempoPassou >= TIMEOUT_TORNADO) then
				if tempoPassou >= DELAY_FUMACA then
					tornadoCompleto = true
					fumacaAlvoTransp = 0.25
					proximoAtaque = tempoT + 2
				end
			end
		end
		if #fumacaParts > 0 then
			local taxa = dt / ((fumacaAlvoTransp < fumacaTransparencia) and FADE_FUMACA_IN or FADE_FUMACA_OUT)
			fumacaTransparencia = fumacaTransparencia + (fumacaAlvoTransp - fumacaTransparencia) * math.min(1, taxa * 3)
			local op = math.clamp(fumacaTransparencia, 0.2, 1)
			for _, f in pairs(fumacaParts) do
				if f and f.Parent then
					local pe = f:FindFirstChildOfClass("ParticleEmitter")
					if pe then pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, op), NumberSequenceKeypoint.new(0.5, op), NumberSequenceKeypoint.new(1, 1)}) end
				end
			end
		end
		if tornadoCompleto and tempoT >= proximoAtaque and #grudados < 1 then
			proximoAtaque = tempoT + INTERVALO_ATAQUE
			lancarAtaque()
		end
		if tochaEquipadaPertoDoTornado() then
			if tempoT >= proximaQueima then
				if primeiraQueima then
					proximaQueima = tempoT + INTERVALO_QUEIMA
					queimarLote(QTD_QUEIMA_INICIAL)
					primeiraQueima = false
				else
					proximaQueima = tempoT + INTERVALO_QUEIMA
					queimarLote(math.random(2, 4))
				end
			end
		else
			primeiraQueima = true
			proximaQueima = 0
		end
		if #demobats > 0 and tornadoFormado then checarPctMortes() end
		if hrp and #fumacaParts > 0 then
			for _, f in pairs(fumacaParts) do
				if f and f.Parent then
					local cam2 = f:GetAttribute("camada") or 1
					local idx = f:GetAttribute("idx") or 1
					local altB = f:GetAttribute("alturaBase") or 0
					local rC = f:GetAttribute("raioCamada") or TORNADO_BASE_RAIO
					local ang = (idx / FUMACA_POR_CAMADA) * math.pi * 2 + tempoT * (2.5 + cam2 * 0.15)
					pcall(function() f.Position = hrp.Position + Vector3.new(math.cos(ang) * rC, altB, math.sin(ang) * rC) end)
				end
			end
		end
		for i, d in pairs(demobats) do
			local skipFrame = (d.estado == "patrulha") and (i + frameCount) % 2 == 0
			if not skipFrame then
				pcall(function() atualizarDemobat(d, dt, tempoT) end)
			end
		end
		if tornadoFormado then
			local algum = false
			for _, d in pairs(demobats) do if d.model and d.model.Parent and not d.morto then algum = true break end end
			if not algum then
				tornadoFormado = false
				tornadoCompleto = false
				detectouPlayer = false
				if not respawnAgendado then
					respawnAgendado = true
					print("Todos demobats mortos - respawn em 15s")
					task.delay(15, function()
						respawnAgendado = false
						if not ativo then return end
						local ch3 = player.Character
						local hrp3 = ch3 and ch3:FindFirstChild("HumanoidRootPart")
						if not hrp3 then return end
						for _, d in pairs(demobats) do
							if d.model and d.model.Parent then pcall(function() d.model:Destroy() end) end
						end
						demobats = {}
						_G.demobatsListaVecna = demobats
						local posDestino = hrp3.Position
						print("=== RESPAWNANDO DEMOBATS ===")
						for i = 1, NUM_BATS do
							local ang = math.random() * math.pi * 2
							local dist = 100 + math.random() * 200
							local pos = posDestino + Vector3.new(math.cos(ang) * dist, CEU_ALTURA + (math.random() - 0.5) * 50, math.sin(ang) * dist)
							local ok, d = pcall(criarDemobat, pos)
							if ok and d then
								d.offsetOrbita = ang
								table.insert(demobats, d)
							end
							if i % 10 == 0 then task.wait() end
						end
						print("=== DEMOBATS RESPAWNADOS: " .. #demobats .. " ===")
					end)
				end
			end
		end
	end)
end

local function pararLoopDemobats()
	if heartbeatDemobats then heartbeatDemobats:Disconnect() heartbeatDemobats = nil end
end

local function limparTudo()
	for _, c in pairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
	for _, o in pairs(objetos) do if o and o.Parent then o:Destroy() end end
	objetos = {}
	for _, n in pairs(nuvensParts) do if n and n.Parent then n:Destroy() end end
	nuvensParts = {}
	for _, m in pairs(morcegos) do if m.model and m.model.Parent then m.model:Destroy() end end
	morcegos = {}
	for _, v in pairs(vinhasParts) do if v and v.Parent then v:Destroy() end end
	vinhasParts = {}
	pontosVinhas = {}
	gridVinhas = {}
	if seguirAranhaConn then seguirAranhaConn:Disconnect() seguirAranhaConn = nil end
	if aranhaModel and aranhaModel.Parent then aranhaModel:Destroy() end
	aranhaModel = nil
	cabecaParts = {}
	if mapaCopia and mapaCopia.Parent then mapaCopia:Destroy() end
	mapaCopia = nil
	texturasMapa = {}
	coresMapa = {}
	demobatsAtivo = false
	pararLoopDemobats()
	limparDemobats()
	if tochaTool and tochaTool.Parent then tochaTool:Destroy() end
	tochaTool = nil
end

local function ativarMundo(callbackProgresso)
	ativo = true
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp then
		posicaoOriginalPlayer = hrp.CFrame
	end

	lightingOriginal = {
		ambient = Lighting.Ambient, outdoor = Lighting.OutdoorAmbient,
		bright = Lighting.Brightness, clock = Lighting.ClockTime,
		fogEnd = Lighting.FogEnd, fogStart = Lighting.FogStart,
		fogColor = Lighting.FogColor, exposure = Lighting.ExposureCompensation,
		globalShadows = Lighting.GlobalShadows,
	}

	task.spawn(function()
		duplicarMapa(callbackProgresso, function(qtd)
			if cancelarDuplicacao then return end

			print("Aplicando texturas na copia...")
			aplicarTexturasNaCopia()

			criarAranhaColossal()
			criarNuvens()

			task.spawn(function()
				task.wait(0.5)
				print("Gerando vinhas no mapa copia...")
				gerarVinhasNaCopia(3500)
				print("Vinhas: "..#vinhasParts.." totais, "..#pontosVinhas.." pontos de deteccao")
			end)

			task.spawn(function()
				task.wait(0.5)
				for _, d in pairs(demobats) do
					if d.model and d.model.Parent then pcall(function() d.model:Destroy() end) end
				end
				demobats = {}
				_G.demobatsListaVecna = demobats

				local ch2 = player.Character
				local hrp2 = ch2 and ch2:FindFirstChild("HumanoidRootPart")
				if not hrp2 then
					warn("Sem hrp pra spawnar demobats!")
					return
				end
				local posDestino = hrp2.Position + OFFSET_TELEPORTE

				print("=== SPAWN DEMOBATS ===")
				print("Posicao destino: " .. tostring(posDestino))
				setupToolsBat()
				darTocha()

				for i = 1, NUM_BATS do
					local ang = math.random() * math.pi * 2
					local dist = 100 + math.random() * 200
					local pos = posDestino + Vector3.new(math.cos(ang) * dist, CEU_ALTURA + (math.random() - 0.5) * 50, math.sin(ang) * dist)
					local ok, d = pcall(criarDemobat, pos)
					if ok and d then
						d.offsetOrbita = ang
						table.insert(demobats, d)
					else
						warn("Erro demobat "..i..": "..tostring(d))
					end
					if i % 10 == 0 then task.wait() end
				end
				print("=== DEMOBATS CRIADOS: " .. #demobats .. " ===")
				demobatsAtivo = true
				iniciarLoopDemobats()
			end)

			task.wait(0.5)
			animacaoTeleporte(true, function()
				teleportarPlayer(OFFSET_TELEPORTE)
				task.wait(0.1)

			task.spawn(function()
				pcall(function()
					Lighting.GlobalShadows = false
					Lighting.ShadowSoftness = 0
				end)

				local count = 0
				for _, p in ipairs(workspace:GetDescendants()) do
					if p:IsA("BasePart") then
						pcall(function()
							p.CastShadow = false
							p.Reflectance = 0
						end)
						count = count + 1
						if count % 500 == 0 then task.wait() end
					end
				end

				for _, p in ipairs(workspace:GetDescendants()) do
					if p:IsA("ParticleEmitter") then
						pcall(function() p.Rate = p.Rate * 0.15 end)
					end
				end

				for _, l in ipairs(workspace:GetDescendants()) do
					if l:IsA("PointLight") or l:IsA("SpotLight") or l:IsA("SurfaceLight") then
						pcall(function()
							l.Shadows = false
							if l.Range > 30 then l.Range = l.Range * 0.7 end
						end)
					end
				end

				pcall(function()
					if workspace.StreamingEnabled then
						workspace.StreamingTargetRadius = math.min(workspace.StreamingTargetRadius, 192)
					end
				end)

				for _, mp in ipairs(workspace:GetDescendants()) do
					if mp:IsA("MeshPart") then
						pcall(function() mp.RenderFidelity = Enum.RenderFidelity.Performance end)
					end
				end

				local hrpAtual = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if hrpAtual then
					local posJogador = hrpAtual.Position
					for _, d in ipairs(workspace:GetDescendants()) do
						if (d:IsA("Decal") or d:IsA("Texture")) and d.Parent and d.Parent:IsA("BasePart") then
							local dist = (d.Parent.Position - posJogador).Magnitude
							if dist > 200 then
								pcall(function() d.Transparency = 1 end)
							end
						end
					end
				end

				pcall(function()
					settings().Rendering.QualityLevel = Enum.QualityLevel.Level02
				end)

				pcall(function()
					workspace.MeshPartHeadsAndAccessories = Enum.MeshPartHeadsAndAccessoriesMode.Disabled
				end)

				pcall(function()
					if Lighting.FogEnd > 400 then Lighting.FogEnd = 400 end
				end)

				if hrpAtual then
					local posJogador = hrpAtual.Position
					for _, tr in ipairs(workspace:GetDescendants()) do
						if tr:IsA("Trail") or tr:IsA("Beam") then
							local pai = tr.Parent
							if pai and pai:IsA("BasePart") then
								local dist = (pai.Position - posJogador).Magnitude
								if dist > 150 then
									pcall(function() tr.Enabled = false end)
								end
							end
						end
					end
				end

				for _, fx in ipairs(Lighting:GetChildren()) do
					if fx:IsA("BloomEffect") or fx:IsA("SunRaysEffect") or fx:IsA("DepthOfFieldEffect") then
						if not string.find(fx.Name or "", "Vecna") then
							pcall(function() fx.Enabled = false end)
						end
					end
				end

				if hrpAtual then
					local posJogador = hrpAtual.Position
					local contVinhas = 0
					for _, v in ipairs(workspace:GetDescendants()) do
						if v:IsA("BasePart") and (v.Name:find("Vinha") or v.Name:find("vinha")) then
							local dist = (v.Position - posJogador).Magnitude
							if dist > 180 then
								pcall(function()
									v.Transparency = 1
									v.CanCollide = false
								end)
								contVinhas = contVinhas + 1
								if contVinhas % 200 == 0 then task.wait() end
							end
						end
					end
				end

				if hrpAtual then
					local posJogador = hrpAtual.Position
					for _, p in ipairs(workspace:GetDescendants()) do
						if p:IsA("BasePart") and p.Size.Magnitude < 3 and not p.Anchored then
						elseif p:IsA("BasePart") and p.Size.Magnitude < 4 then
							local dist = (p.Position - posJogador).Magnitude
							if dist > 200 then
								pcall(function() p.Transparency = 1 end)
							end
						end
					end
				end

				pcall(function()
					if not _G.VEC_LimiteHeartbeat then
						_G.VEC_LimiteHeartbeat = true
					end
				end)

				pcall(function()
					settings().Physics.AllowSleep = true
				end)

				print("[VECNA] Modo Desempenho ULTRA+ aplicado")
			end)

			skyOriginal = Lighting:FindFirstChildOfClass("Sky")
				if skyOriginal then skyOriginal.Parent = nil end
				local sky = Instance.new("Sky")
				sky.Name = "VecnaSky"
				sky.SkyboxBk = "rbxassetid://156099636"
				sky.SkyboxDn = "rbxassetid://156099636"
				sky.SkyboxFt = "rbxassetid://156099636"
				sky.SkyboxLf = "rbxassetid://156099636"
				sky.SkyboxRt = "rbxassetid://156099636"
				sky.SkyboxUp = "rbxassetid://156099636"
				sky.StarCount = 0
				sky.SunAngularSize = 0
				sky.MoonAngularSize = 0
				sky.CelestialBodiesShown = false
				sky.Parent = Lighting
				local atmAntiga = Lighting:FindFirstChild("VecnaAtm")
				if atmAntiga then atmAntiga:Destroy() end
				local atm = Instance.new("Atmosphere")
				atm.Name = "VecnaAtm"
				atm.Density = 0.55
				atm.Offset = 0.15
				atm.Color = Color3.fromRGB(55, 80, 110)
				atm.Decay = Color3.fromRGB(20, 30, 45)
				atm.Glare = 0.3
				atm.Haze = 3.1
				atm.Parent = Lighting
				Lighting.ClockTime = 16
				Lighting.FogColor = Color3.fromRGB(47, 70, 95)
				Lighting.FogStart = 40
				Lighting.FogEnd = 600
				Lighting.Brightness = brilhoAtual
			end)

			task.spawn(function()
				task.wait(6)
				while ativo do
					task.wait(math.random(12, 20))
					if not ativo then break end
					local c2 = player.Character
					local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
					if h2 then
						local offX = math.random(-300, 300)
						local offZ = math.random(-300, 300)
						local posRaio = h2.Position + Vector3.new(offX, 20, offZ)
						task.spawn(function()
							criarRaio(posRaio, 200, 8, {255, 80, 80}, 0)
						end)
					end
				end
			end)

			task.spawn(function()
				task.wait(6)
				while ativo do
					task.wait(math.random(10, 18))
					if not ativo then break end
					if _G.brilhoCeuVecna then
						_G.brilhoCeuVecna(2.0, 0.5, Color3.fromRGB(255, 60, 60))
					end
					if _G.tocarTrovaoVecna then _G.tocarTrovaoVecna() end
				end
			end)

			task.spawn(function()
				while ativo do
					task.wait(math.random(6, 10))
					if not ativo or not pivotCabecaPos then break end
					local centroCorpo = Vector3.new(pivotCabecaPos.X, pivotCabecaPos.Y - 50, pivotCabecaPos.Z)
					local raiosNaAranha = math.random(1, 2)
					for r = 1, raiosNaAranha do
						task.spawn(function()
							local jitter = Vector3.new(math.random(-50, 50), math.random(-100, 50), math.random(-50, 50))
							criarRaio(centroCorpo + jitter, 700, 6, {255, 100, 100}, 0)
						end)
						task.wait(0.08)
					end
					for r = 1, math.random(1, 3) do
						task.spawn(function()
							local angR = math.random() * math.pi * 2
							local distR = math.random(120, 380)
							local centroAr = Vector3.new(pivotCabecaPos.X, pivotCabecaPos.Y - 450, pivotCabecaPos.Z)
							local posR = centroAr + Vector3.new(math.cos(angR) * distR, 0, math.sin(angR) * distR)
							criarRaio(posR, 600, 6, {255, 90, 90}, 0)
						end)
						task.wait(0.12)
					end
				end
			end)

			print("MUNDO INVERTIDO ATIVO!")
			_G.vecnaMundoAtivoVecna = true
			if _G.telaPortalVecna then _G.telaPortalVecna("Upside-down...") end
			if _G.iniciarNeveVecna then _G.iniciarNeveVecna() end
			task.delay(3, function()
				if _G.spawnLanternasVecna then _G.spawnLanternasVecna() end
			end)
		end)
	end)
end

local function desativarMundo()
	if duplicando then
		cancelarDuplicacao = true
		task.wait(0.5)
	end
	ativo = false
	_G.vecnaMundoAtivoVecna = false
	if _G.pararNeveVecna then _G.pararNeveVecna() end
	if _G.pararSomAmbienteVecna then _G.pararSomAmbienteVecna() end

	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if hrp and posicaoOriginalPlayer then
		hrp.CFrame = posicaoOriginalPlayer
	end
	limparTudo()
	flashCC = nil
	if chromaticCC then chromaticCC:Destroy() chromaticCC = nil end
	if blurEffect then blurEffect:Destroy() blurEffect = nil end
	local atual = Lighting:FindFirstChild("VecnaSky")
	if atual then atual:Destroy() end
	if skyOriginal then skyOriginal.Parent = Lighting; skyOriginal = nil end
	local cc = Lighting:FindFirstChild("VecnaCC")
	if cc then cc:Destroy() end
	local atm = Lighting:FindFirstChild("VecnaAtm")
	if atm then atm:Destroy() end
	if lightingOriginal.ambient then
		Lighting.Ambient = lightingOriginal.ambient
		Lighting.OutdoorAmbient = lightingOriginal.outdoor
		Lighting.Brightness = lightingOriginal.bright
		Lighting.ClockTime = lightingOriginal.clock
		Lighting.FogEnd = lightingOriginal.fogEnd
		Lighting.FogStart = lightingOriginal.fogStart
		Lighting.FogColor = lightingOriginal.fogColor
		if lightingOriginal.exposure then Lighting.ExposureCompensation = lightingOriginal.exposure end
		if lightingOriginal.globalShadows ~= nil then Lighting.GlobalShadows = lightingOriginal.globalShadows end
	end
	print("MUNDO INVERTIDO DESATIVADO - de volta ao mundo normal")
end
_G.desativarMundoVecna = desativarMundo
_G.ativarMundoVecna = function()
	ativarMundo(function(p) end)
end

if playerGui:FindFirstChild("MundoInvertidoFinal") then
	playerGui.MundoInvertidoFinal:Destroy()
end
local gui = Instance.new("ScreenGui", playerGui)
gui.Name = "MundoInvertidoFinal"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 99

local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 200, 0, 70)
btn.Position = UDim2.new(0.5, -100, 0, 20)
btn.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
btn.Text = "ATIVAR MUNDO INVERTIDO\n[" .. VERSAO_SCRIPT .. "]"
btn.TextColor3 = Color3.fromRGB(220, 20, 20)
btn.Font = Enum.Font.GothamBold
btn.TextScaled = true
btn.BorderSizePixel = 0
btn.Visible = false
btn.AutoButtonColor = false
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", btn)
stroke.Color = Color3.fromRGB(220, 20, 20)
stroke.Thickness = 2

local lblProgresso = Instance.new("TextLabel", gui)
lblProgresso.Size = UDim2.new(0, 280, 0, 30)
lblProgresso.Position = UDim2.new(0.5, -140, 0, 100)
lblProgresso.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
lblProgresso.BackgroundTransparency = 0.2
lblProgresso.Text = ""
lblProgresso.TextColor3 = Color3.fromRGB(255, 200, 200)
lblProgresso.Font = Enum.Font.GothamBold
lblProgresso.TextScaled = true
lblProgresso.Visible = false
Instance.new("UICorner", lblProgresso).CornerRadius = UDim.new(0, 8)

local function atualizarProgresso(atual, total)
	lblProgresso.Visible = true
	lblProgresso.Text = "DUPLICANDO MAPA: " .. atual .. "/" .. total
	if atual >= total - 10 then
		task.delay(2, function() if lblProgresso then lblProgresso.Visible = false end end)
	end
end

local btnArr, btnOx, btnOy = false, 0, 0
local btnMoveu = false
btn.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		btnArr = true
		btnMoveu = false
		btnOx = i.Position.X - btn.AbsolutePosition.X
		btnOy = i.Position.Y - btn.AbsolutePosition.Y
	end
end)
UIS.InputChanged:Connect(function(i)
	if btnArr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		btnMoveu = true
		btn.Position = UDim2.new(0, i.Position.X - btnOx, 0, i.Position.Y - btnOy)
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		if btnArr then
			btnArr = false
			if not btnMoveu then
				if not ativo then
					ativarMundo(atualizarProgresso)
					btn.Text = "DESATIVAR MUNDO INVERTIDO\n[" .. VERSAO_SCRIPT .. "]"
					btn.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
					stroke.Thickness = 3
				else
					desativarMundo()
					btn.Text = "ATIVAR MUNDO INVERTIDO\n[" .. VERSAO_SCRIPT .. "]"
					btn.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
					stroke.Thickness = 2
				end
			end
		end
	end
end)

local neveAtiva = false
local neveParts = {}
local lanternasParts = {}

local function montarSistemasAmbiente()

local function iniciarNeve()
	if neveAtiva then return end
	neveAtiva = true
	task.spawn(function()
		while neveAtiva and ativo do
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hrp then
				for i = 1, 25 do
					local floco = Instance.new("Part")
					floco.Anchored = false
					floco.CanCollide = false
					local tam = math.random(30, 55) / 100
					floco.Size = Vector3.new(tam, tam, tam)
					floco.Material = Enum.Material.SmoothPlastic
					floco.Color = Color3.fromRGB(80 + math.random(0, 30), 80 + math.random(0, 30), 85 + math.random(0, 30))
					floco.Transparency = 0.15
					local ang = math.random() * math.pi * 2
					local dist = math.random(10, 150)
					floco.Position = hrp.Position + Vector3.new(math.cos(ang) * dist, math.random(40, 110), math.sin(ang) * dist)
					local bv = Instance.new("BodyVelocity", floco)
					bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
					bv.Velocity = Vector3.new(math.random(-10, 10) / 10, -math.random(30, 50) / 10, math.random(-10, 10) / 10)
					floco.Parent = workspace
					table.insert(neveParts, floco)
					Debris:AddItem(floco, 12)
				end
				if #neveParts > 400 then
					for i = 1, 100 do
						if neveParts[i] and neveParts[i].Parent then neveParts[i]:Destroy() end
						neveParts[i] = nil
					end
				end
			end
			task.wait(0.1)
		end
		for _, p in pairs(neveParts) do if p and p.Parent then p:Destroy() end end
		neveParts = {}
	end)
end

local function pararNeve() neveAtiva = false end

local function criarLanterna(pos)
	local lanterna = Instance.new("Model")
	lanterna.Name = "Lanterna"

	local cabo = Instance.new("Part")
	cabo.Name = "Handle"
	cabo.Anchored = true
	cabo.CanCollide = false
	cabo.Size = Vector3.new(0.5, 0.8, 0.5)
	cabo.Shape = Enum.PartType.Cylinder
	cabo.Material = Enum.Material.Metal
	cabo.Color = Color3.fromRGB(45, 45, 50)
	cabo.CFrame = CFrame.new(pos + Vector3.new(0, 0.25, 0)) * CFrame.Angles(0, math.random() * math.pi * 2, math.rad(90))
	cabo.Parent = lanterna

	local lente = Instance.new("Part")
	lente.Name = "Lamp"
	lente.Anchored = true
	lente.CanCollide = false
	lente.Size = Vector3.new(0.45, 0.35, 0.6)
	lente.Shape = Enum.PartType.Cylinder
	lente.Material = Enum.Material.Neon
	lente.Color = Color3.fromRGB(255, 230, 170)
	lente.CFrame = cabo.CFrame * CFrame.new(0.55, 0, 0)
	lente.Parent = lanterna

	local luz = Instance.new("SpotLight", lente)
	luz.Color = Color3.fromRGB(255, 220, 150)
	luz.Range = 35
	luz.Brightness = 4
	luz.Angle = 90
	luz.Face = Enum.NormalId.Right

	lanterna.Parent = workspace
	table.insert(lanternasParts, lanterna)
	table.insert(objetos, lanterna)

	local cd = Instance.new("ClickDetector", cabo)
	cd.MaxActivationDistance = 18
	cd.MouseClick:Connect(function(pl)
		if pl ~= player then return end
		local tool = Instance.new("Tool")
		tool.Name = "Lanterna"
		tool.RequiresHandle = true
		tool.CanBeDropped = true

		local toolHandle = cabo:Clone()
		toolHandle.Name = "Handle"
		toolHandle.Anchored = false
		toolHandle.CanCollide = false
		toolHandle.Size = Vector3.new(0.5, 1.2, 0.5)
		toolHandle.Parent = tool

		local lampClone = lente:Clone()
		lampClone.Name = "Lamp"
		lampClone.Anchored = false
		lampClone.CanCollide = false
		lampClone.Parent = tool

		local weld = Instance.new("Weld", lampClone)
		weld.Part0 = toolHandle
		weld.Part1 = lampClone
		weld.C0 = CFrame.new(0, 0.6, 0)

		local luzTool = Instance.new("SpotLight", lampClone)
		luzTool.Color = Color3.fromRGB(255, 220, 150)
		luzTool.Range = 40
		luzTool.Brightness = 5
		luzTool.Angle = 80
		luzTool.Face = Enum.NormalId.Front

		tool.Parent = pl.Backpack
		lanterna:Destroy()
	end)

	task.spawn(function()
		while ativo and lanterna.Parent do
			luz.Brightness = 4
			lente.Material = Enum.Material.Neon
			lente.Color = Color3.fromRGB(255, 230, 170)
			task.wait(math.random(15, 30) / 10)
			for f = 1, math.random(4, 8) do
				luz.Brightness = 0
				lente.Material = Enum.Material.Metal
				lente.Color = Color3.fromRGB(50, 45, 35)
				task.wait(math.random(3, 10) / 100)
				luz.Brightness = 4
				lente.Material = Enum.Material.Neon
				lente.Color = Color3.fromRGB(255, 230, 170)
				task.wait(math.random(3, 10) / 100)
			end
			luz.Brightness = 0
			lente.Material = Enum.Material.Metal
			lente.Color = Color3.fromRGB(50, 45, 35)
			task.wait(math.random(5, 15) / 10)
		end
	end)
end

local function spawnLanternas()
	print("[VECNA] === spawnLanternas() CHAMADA ===")
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hrp then print("[VECNA] Sem hrp - aborta lanterna") return end
	local centro = hrp.Position
	print("[VECNA] Centro: "..tostring(centro))
	local criadas = 0
	for i = 1, 6 do
		task.spawn(function()
			for tentativa = 1, 20 do
				local ang = math.random() * math.pi * 2
				local dist = math.random(40, 300)
				local origem = Vector3.new(centro.X + math.cos(ang) * dist, centro.Y + 200, centro.Z + math.sin(ang) * dist)
				local ray = Ray.new(origem, Vector3.new(0, -2000, 0))
				local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {player.Character})
				if hit and hitPos then
					criarLanterna(hitPos + Vector3.new(0, 0.5, 0))
					criadas = criadas + 1
					print("[VECNA] Lanterna "..i.." criada em "..tostring(hitPos).." (hit em "..hit.Name..")")
					break
				end
			end
			if criadas == i then
			end
		end)
		task.wait(0.3)
	end
	task.wait(2)
	print("[VECNA] === Lanternas criadas: "..criadas.." de 6 ===")
end

local function flashTela(intensidade, duracao, cor)
end

local corOrigAtmFixa = Color3.fromRGB(55, 80, 110)
local decayOrigFixo = Color3.fromRGB(20, 30, 45)
local flashAtmTweenAtivo = nil

local function brilhoCeu(intensidade, duracao, cor)
	intensidade = intensidade or 1
	duracao = duracao or 0.4
	cor = cor or Color3.fromRGB(255, 60, 60)

	local atm = Lighting:FindFirstChild("VecnaAtm")
	if not atm then return end

	if not flashAtmTweenAtivo then
		corOrigAtmFixa = atm.Color
		decayOrigFixo = atm.Decay
	end

	if flashAtmTweenAtivo then
		pcall(function() flashAtmTweenAtivo:Cancel() end)
	end

	atm.Color = cor
	atm.Decay = cor

	flashAtmTweenAtivo = TweenService:Create(atm, TweenInfo.new(duracao * 1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Color = corOrigAtmFixa,
		Decay = decayOrigFixo,
	})
	flashAtmTweenAtivo:Play()

	flashAtmTweenAtivo.Completed:Connect(function()
		flashAtmTweenAtivo = nil
	end)
end

local function tocarTrovao()
	local s = Instance.new("Sound", workspace)
	s.SoundId = "rbxassetid://4086060202"
	s.Volume = 0.5
	pcall(function() s:Play() end)
	Debris:AddItem(s, 10)
end

_G.iniciarNeveVecna = iniciarNeve
_G.pararNeveVecna = pararNeve
_G.spawnLanternasVecna = spawnLanternas
_G.flashTelaVecna = flashTela
_G.tocarTrovaoVecna = tocarTrovao
_G.brilhoCeuVecna = brilhoCeu
_G.resetCorAtmVecna = function(novaCor, novoDecay)
	corOrigAtmFixa = novaCor
	decayOrigFixo = novoDecay
	if flashAtmTweenAtivo then
		pcall(function() flashAtmTweenAtivo:Cancel() end)
		flashAtmTweenAtivo = nil
	end
end

local sndAmbienteAtual
local sndExtraAmbiente
local ambienteAtivo = false
local AMBIENTE_IDS = {
	{id = "132928633092670", volume = 0.1},
}
local ambIdx = 1

local function iniciarSomAmbiente()
	if ambienteAtivo then return end
	ambienteAtivo = true
	pcall(function()
		if sndExtraAmbiente and sndExtraAmbiente.Parent then sndExtraAmbiente:Destroy() end
		sndExtraAmbiente = Instance.new("Sound", workspace)
		sndExtraAmbiente.Name = "VEC_AmbienteExtra"
		sndExtraAmbiente.SoundId = "rbxassetid://9112775414"
		sndExtraAmbiente.Volume = 0.1
		sndExtraAmbiente.Looped = true
		sndExtraAmbiente:Play()
	end)
	task.spawn(function()
		while ambienteAtivo do
			local atual = AMBIENTE_IDS[ambIdx]
			if sndAmbienteAtual and sndAmbienteAtual.Parent then
				pcall(function() sndAmbienteAtual:Stop() end)
				sndAmbienteAtual:Destroy()
			end
			sndAmbienteAtual = Instance.new("Sound", workspace)
			sndAmbienteAtual.SoundId = "rbxassetid://" .. atual.id
			sndAmbienteAtual.Volume = atual.volume
			sndAmbienteAtual.Looped = false
			sndAmbienteAtual.Name = "VecnaAmbiente"
			pcall(function() sndAmbienteAtual:Play() end)
			local terminou = false
			local conn = sndAmbienteAtual.Ended:Connect(function() terminou = true end)
			local tempoLimite = tick() + 120
			while ambienteAtivo and not terminou and tick() < tempoLimite do
				task.wait(0.3)
			end
			if conn then conn:Disconnect() end
			ambIdx = ambIdx + 1
			if ambIdx > #AMBIENTE_IDS then ambIdx = 1 end
		end
	end)
end

local function pararSomAmbiente()
	ambienteAtivo = false
	if sndAmbienteAtual and sndAmbienteAtual.Parent then
		pcall(function() sndAmbienteAtual:Stop() end)
		sndAmbienteAtual:Destroy()
		sndAmbienteAtual = nil
	end
	if sndExtraAmbiente and sndExtraAmbiente.Parent then
		pcall(function() sndExtraAmbiente:Stop() end)
		sndExtraAmbiente:Destroy()
		sndExtraAmbiente = nil
	end
end

_G.iniciarSomAmbienteVecna = iniciarSomAmbiente
_G.pararSomAmbienteVecna = pararSomAmbiente
_G.toggleSomAmbienteVecna = function()
	if ambienteAtivo then
		pararSomAmbiente()
		return false
	else
		iniciarSomAmbiente()
		return true
	end
end

print("[VECNA] Sistemas ambiente registrados: neve, lanternas, flash, trovao, brilho ceu, som ambiente")

end

montarSistemasAmbiente()

local sonsOriginais = {}
local sonsSilenciados = false
local function _ehSomNosso(s)
	local n = s.Name
	return (n:find("Vecna") ~= nil) or (n:sub(1, 4) == "VEC_")
end
local function _noInvertidoMute()
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	return hrp.Position.X > (DISTANCIA_MAPA * 0.5)
end
task.spawn(function()
	while true do
		task.wait(0.7)
		if _noInvertidoMute() then
			if not sonsSilenciados then
				sonsSilenciados = true
				if _G.iniciarSomAmbienteVecna then _G.iniciarSomAmbienteVecna() end
				print("[VECNA] Silenciando musica do jogo (mundo invertido)")
			end
			local locais = {workspace, game:GetService("SoundService")}
			pcall(function() table.insert(locais, game:GetService("ReplicatedStorage")) end)
			pcall(function() table.insert(locais, player:FindFirstChild("PlayerGui")) end)
			pcall(function() table.insert(locais, player:FindFirstChild("PlayerScripts")) end)
			pcall(function() table.insert(locais, game:GetService("CoreGui")) end)
			for _, loc in ipairs(locais) do
				if loc then
					for _, s in ipairs(loc:GetDescendants()) do
						if s:IsA("Sound") and s.Looped and not _ehSomNosso(s) then
							if sonsOriginais[s] == nil then sonsOriginais[s] = s.Volume end
							if s.Volume > 0 then pcall(function() s.Volume = 0 end) end
						end
					end
				end
			end
		elseif sonsSilenciados then
			sonsSilenciados = false
			for s, vol in pairs(sonsOriginais) do
				if s and s.Parent then pcall(function() s.Volume = vol end) end
			end
			sonsOriginais = {}
			if _G.pararSomAmbienteVecna then _G.pararSomAmbienteVecna() end
			print("[VECNA] Musica do jogo restaurada")
		end
	end
end)

local MINHA_MUSICA_ID = "84982469527937"
local MINHA_MUSICA_VOL = 0.35
local IDS_MUSICA_JOGO = {
	["3"] = true,
	["80189769432602"] = true,
}
local minhaAmbienteNormal = Instance.new("Sound")
minhaAmbienteNormal.Name = "VEC_MinhaAmbienteNormal"
minhaAmbienteNormal.SoundId = "rbxassetid://" .. MINHA_MUSICA_ID
minhaAmbienteNormal.Looped = true
minhaAmbienteNormal.Volume = 0
minhaAmbienteNormal.Parent = game:GetService("SoundService")

local volsOrigMusicaJogo = {}
local function _idDoSom(s)
	local sid = s.SoundId or ""
	return string.match(sid, "(%d+)")
end
local function _ehMusicaJogo(s)
	if not s or not s.Parent then return false end
	if s.Name == "VEC_MinhaAmbienteNormal" then return false end
	if _ehSomNosso(s) then return false end
	local n = _idDoSom(s)
	return n ~= nil and IDS_MUSICA_JOGO[n] == true
end

task.spawn(function()
	while true do
		local locais = { workspace, game:GetService("SoundService") }
		pcall(function() table.insert(locais, game:GetService("ReplicatedStorage")) end)
		pcall(function() table.insert(locais, player:FindFirstChild("PlayerGui")) end)
		pcall(function() table.insert(locais, player:FindFirstChild("PlayerScripts")) end)
		pcall(function() table.insert(locais, player.Character) end)
		for _, loc in ipairs(locais) do
			if loc then
				local ok, descs = pcall(function() return loc:GetDescendants() end)
				if ok then
					for _, s in ipairs(descs) do
						if s:IsA("Sound") and _ehMusicaJogo(s) then
							if volsOrigMusicaJogo[s] == nil then volsOrigMusicaJogo[s] = s.Volume end
							if s.Volume ~= 0 then pcall(function() s.Volume = 0 end) end
						end
					end
				end
			end
		end
		task.wait(0.5)
	end
end)

local fadeInRolando = false
task.spawn(function()
	while true do
		if not _G.IntroMetaAtiva then
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hrp then
				local noInvert = hrp.Position.X > (DISTANCIA_MAPA * 0.5)
				if noInvert then
					if minhaAmbienteNormal.IsPlaying then pcall(function() minhaAmbienteNormal:Stop() end) end
					minhaAmbienteNormal.Volume = 0
					fadeInRolando = false
				else
					if not minhaAmbienteNormal.IsPlaying then
						minhaAmbienteNormal.Volume = 0
						fadeInRolando = true
						pcall(function() minhaAmbienteNormal:Play() end)
						task.spawn(function()
							local tw = TweenService:Create(minhaAmbienteNormal,
								TweenInfo.new(8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
								{Volume = MINHA_MUSICA_VOL})
							tw:Play()
							tw.Completed:Connect(function() fadeInRolando = false end)
						end)
					elseif not fadeInRolando then
						minhaAmbienteNormal.Volume = MINHA_MUSICA_VOL
					end
				end
			end
		end
		task.wait(0.6)
	end
end)

local function montarAbaUnificada()
	local btnAba = Instance.new("TextButton", gui)
	btnAba.Size = UDim2.new(0, 25, 0, 25)
	btnAba.Position = UDim2.new(0, 8, 0, 200)
	btnAba.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
	btnAba.Text = "⚙️"
	btnAba.TextScaled = true
	btnAba.TextColor3 = Color3.fromRGB(220, 20, 20)
	btnAba.Font = Enum.Font.GothamBold
	btnAba.BorderSizePixel = 0
	btnAba.AutoButtonColor = false
	btnAba.Active = true
	btnAba.Visible = false
	Instance.new("UICorner", btnAba).CornerRadius = UDim.new(0.5, 0)
	local strkAba = Instance.new("UIStroke", btnAba)
	strkAba.Color = Color3.fromRGB(220, 20, 20)
	strkAba.Thickness = 2

	task.spawn(function()
		while true do
			task.wait(1)
			btnAba.Visible = (_G.vecnaMundoAtivoVecna == true)
		end
	end)

	local arrAba, oxAba, oyAba, movAba = false, 0, 0, false
	btnAba.InputBegan:Connect(function(i)
		movAba = false
	end)
	UIS.InputChanged:Connect(function(i)
	end)

	local painel = Instance.new("Frame", gui)
	painel.Size = UDim2.new(0, 280, 0, 280)
	painel.Position = UDim2.new(0.5, -140, 0.5, -140)
	painel.BackgroundColor3 = Color3.fromRGB(5, 8, 20)
	painel.BackgroundTransparency = 0.05
	painel.BorderSizePixel = 0
	painel.Visible = false
	painel.Active = true
	Instance.new("UICorner", painel).CornerRadius = UDim.new(0, 10)
	local strkP = Instance.new("UIStroke", painel)
	strkP.Color = Color3.fromRGB(120, 150, 220)
	strkP.Thickness = 2

	btnAba.MouseButton1Click:Connect(function()
		painel.Visible = not painel.Visible
	end)

	local h = Instance.new("Frame", painel)
	h.Size = UDim2.new(1, 0, 0, 32)
	h.BackgroundColor3 = Color3.fromRGB(25, 35, 70)
	h.BorderSizePixel = 0
	h.Active = true
	Instance.new("UICorner", h).CornerRadius = UDim.new(0, 10)

	local lblH = Instance.new("TextLabel", h)
	lblH.Size = UDim2.new(1, -40, 1, 0)
	lblH.Position = UDim2.new(0, 12, 0, 0)
	lblH.BackgroundTransparency = 1
	lblH.Text = "⚙️ AJUSTES"
	lblH.TextColor3 = Color3.fromRGB(220, 230, 255)
	lblH.Font = Enum.Font.GothamBold
	lblH.TextSize = 13
	lblH.TextXAlignment = Enum.TextXAlignment.Left

	local btnF = Instance.new("TextButton", h)
	btnF.Size = UDim2.new(0, 26, 0, 24)
	btnF.Position = UDim2.new(1, -32, 0, 4)
	btnF.Text = "✕"
	btnF.TextColor3 = Color3.fromRGB(255, 100, 100)
	btnF.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
	btnF.Font = Enum.Font.GothamBold
	btnF.TextSize = 12
	btnF.BorderSizePixel = 0
	Instance.new("UICorner", btnF).CornerRadius = UDim.new(0, 4)
	btnF.MouseButton1Click:Connect(function() painel.Visible = false end)

	local dragP, dxP, dyP = false, 0, 0
	h.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragP = true
			dxP = i.Position.X - painel.AbsolutePosition.X
			dyP = i.Position.Y - painel.AbsolutePosition.Y
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragP and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			painel.Position = UDim2.new(0, i.Position.X - dxP, 0, i.Position.Y - dyP)
		end
	end)

	local lblMus = Instance.new("TextLabel", painel)
	lblMus.Size = UDim2.new(1, -20, 0, 20)
	lblMus.Position = UDim2.new(0, 10, 0, 42)
	lblMus.BackgroundTransparency = 1
	lblMus.Text = "🎵 SOM AMBIENTE"
	lblMus.TextColor3 = Color3.fromRGB(180, 220, 255)
	lblMus.Font = Enum.Font.GothamBold
	lblMus.TextSize = 11
	lblMus.TextXAlignment = Enum.TextXAlignment.Left

	local musIdAtual = nil -- nil = off, "9040259834" ou "9048200662"

	local function trocarMusica(novoId)
		if _G.pararSomAmbienteVecna then _G.pararSomAmbienteVecna() end
		musIdAtual = novoId
		if novoId then
			task.spawn(function()
				task.wait(0.2)
				if _G.somMusEscolhida and _G.somMusEscolhida.Parent then
					pcall(function() _G.somMusEscolhida:Stop() end)
					_G.somMusEscolhida:Destroy()
				end
				local s = Instance.new("Sound", workspace)
				s.SoundId = "rbxassetid://" .. novoId
				s.Volume = (novoId == "9040259834") and 0.18 or 0.27
				s.Looped = true
				s.Name = "VecnaMusicaEscolhida"
				pcall(function() s:Play() end)
				_G.somMusEscolhida = s
			end)
		else
			if _G.somMusEscolhida and _G.somMusEscolhida.Parent then
				pcall(function() _G.somMusEscolhida:Stop() end)
				_G.somMusEscolhida:Destroy()
				_G.somMusEscolhida = nil
			end
		end
	end

	local btn1 = Instance.new("TextButton", painel)
	btn1.Size = UDim2.new(0, 80, 0, 32)
	btn1.Position = UDim2.new(0, 10, 0, 65)
	btn1.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
	btn1.Text = "Sombrio"
	btn1.TextColor3 = Color3.fromRGB(220, 230, 255)
	btn1.Font = Enum.Font.GothamBold
	btn1.TextSize = 11
	btn1.BorderSizePixel = 0
	Instance.new("UICorner", btn1).CornerRadius = UDim.new(0, 5)

	local btn2 = Instance.new("TextButton", painel)
	btn2.Size = UDim2.new(0, 80, 0, 32)
	btn2.Position = UDim2.new(0, 100, 0, 65)
	btn2.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
	btn2.Text = "Distante"
	btn2.TextColor3 = Color3.fromRGB(220, 230, 255)
	btn2.Font = Enum.Font.GothamBold
	btn2.TextSize = 11
	btn2.BorderSizePixel = 0
	Instance.new("UICorner", btn2).CornerRadius = UDim.new(0, 5)

	local btnOff = Instance.new("TextButton", painel)
	btnOff.Size = UDim2.new(0, 70, 0, 32)
	btnOff.Position = UDim2.new(0, 190, 0, 65)
	btnOff.BackgroundColor3 = Color3.fromRGB(60, 25, 25)
	btnOff.Text = "🔇 Off"
	btnOff.TextColor3 = Color3.fromRGB(255, 200, 200)
	btnOff.Font = Enum.Font.GothamBold
	btnOff.TextSize = 11
	btnOff.BorderSizePixel = 0
	Instance.new("UICorner", btnOff).CornerRadius = UDim.new(0, 5)

	local function atualizarBotoes()
		if musIdAtual == "9040259834" then
			btn1.BackgroundColor3 = Color3.fromRGB(60, 110, 170)
			btn2.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
			btnOff.BackgroundColor3 = Color3.fromRGB(60, 25, 25)
		elseif musIdAtual == "9048200662" then
			btn1.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
			btn2.BackgroundColor3 = Color3.fromRGB(60, 110, 170)
			btnOff.BackgroundColor3 = Color3.fromRGB(60, 25, 25)
		else
			btn1.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
			btn2.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
			btnOff.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
		end
	end

	btn1.MouseButton1Click:Connect(function() trocarMusica("9040259834") atualizarBotoes() end)
	btn2.MouseButton1Click:Connect(function() trocarMusica("9048200662") atualizarBotoes() end)
	btnOff.MouseButton1Click:Connect(function() trocarMusica(nil) atualizarBotoes() end)

	local lblBri = Instance.new("TextLabel", painel)
	lblBri.Size = UDim2.new(1, -20, 0, 20)
	lblBri.Position = UDim2.new(0, 10, 0, 115)
	lblBri.BackgroundTransparency = 1
	lblBri.Text = "☀️ BRILHO"
	lblBri.TextColor3 = Color3.fromRGB(180, 220, 255)
	lblBri.Font = Enum.Font.GothamBold
	lblBri.TextSize = 11
	lblBri.TextXAlignment = Enum.TextXAlignment.Left

	local lblValor = Instance.new("TextLabel", painel)
	lblValor.Size = UDim2.new(1, -20, 0, 20)
	lblValor.Position = UDim2.new(0, 10, 0, 138)
	lblValor.BackgroundTransparency = 1
	lblValor.Text = "Brilho: 1.5"
	lblValor.TextColor3 = Color3.fromRGB(255, 230, 150)
	lblValor.Font = Enum.Font.GothamBold
	lblValor.TextSize = 11
	lblValor.TextXAlignment = Enum.TextXAlignment.Left

	local sliderBg = Instance.new("Frame", painel)
	sliderBg.Size = UDim2.new(1, -30, 0, 16)
	sliderBg.Position = UDim2.new(0, 15, 0, 165)
	sliderBg.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	sliderBg.BorderSizePixel = 0
	Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(0, 5)

	local fill = Instance.new("Frame", sliderBg)
	fill.Size = UDim2.new(0.15, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
	fill.BorderSizePixel = 0
	Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 5)

	local knob = Instance.new("Frame", sliderBg)
	knob.Size = UDim2.new(0, 18, 0, 24)
	knob.Position = UDim2.new(0.15, -9, 0, -4)
	knob.BackgroundColor3 = Color3.fromRGB(255, 240, 180)
	knob.BorderSizePixel = 0
	Instance.new("UICorner", knob).CornerRadius = UDim.new(0.5, 0)

	local dragS = false
	local function aplicarBrilho(prog)
		prog = math.clamp(prog, 0, 1)
		local valor = prog * 10
		Lighting.Brightness = valor
		fill.Size = UDim2.new(prog, 0, 1, 0)
		knob.Position = UDim2.new(prog, -9, 0, -4)
		lblValor.Text = string.format("Brilho: %.1f", valor)
	end
	sliderBg.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragS = true
			local relX = (i.Position.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X
			aplicarBrilho(relX)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragS and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local relX = (i.Position.X - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X
			aplicarBrilho(relX)
		end
	end)

	local btn00 = Instance.new("TextButton", painel)
	btn00.Size = UDim2.new(0, 50, 0, 26)
	btn00.Position = UDim2.new(0, 15, 0, 195)
	btn00.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
	btn00.Text = "0.0"
	btn00.TextColor3 = Color3.fromRGB(220, 220, 255)
	btn00.Font = Enum.Font.GothamBold
	btn00.TextSize = 11
	btn00.BorderSizePixel = 0
	Instance.new("UICorner", btn00).CornerRadius = UDim.new(0, 4)
	btn00.MouseButton1Click:Connect(function() aplicarBrilho(0) end)

	local btn02 = Instance.new("TextButton", painel)
	btn02.Size = UDim2.new(0, 50, 0, 26)
	btn02.Position = UDim2.new(0, 70, 0, 195)
	btn02.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
	btn02.Text = "2"
	btn02.TextColor3 = Color3.fromRGB(220, 220, 255)
	btn02.Font = Enum.Font.GothamBold
	btn02.TextSize = 11
	btn02.BorderSizePixel = 0
	Instance.new("UICorner", btn02).CornerRadius = UDim.new(0, 4)
	btn02.MouseButton1Click:Connect(function() aplicarBrilho(0.2) end)

	local btn05 = Instance.new("TextButton", painel)
	btn05.Size = UDim2.new(0, 50, 0, 26)
	btn05.Position = UDim2.new(0, 125, 0, 195)
	btn05.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
	btn05.Text = "5"
	btn05.TextColor3 = Color3.fromRGB(220, 220, 255)
	btn05.Font = Enum.Font.GothamBold
	btn05.TextSize = 11
	btn05.BorderSizePixel = 0
	Instance.new("UICorner", btn05).CornerRadius = UDim.new(0, 4)
	btn05.MouseButton1Click:Connect(function() aplicarBrilho(0.5) end)

	local btn10 = Instance.new("TextButton", painel)
	btn10.Size = UDim2.new(0, 50, 0, 26)
	btn10.Position = UDim2.new(0, 180, 0, 195)
	btn10.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
	btn10.Text = "10"
	btn10.TextColor3 = Color3.fromRGB(220, 220, 255)
	btn10.Font = Enum.Font.GothamBold
	btn10.TextSize = 11
	btn10.BorderSizePixel = 0
	Instance.new("UICorner", btn10).CornerRadius = UDim.new(0, 4)
	btn10.MouseButton1Click:Connect(function() aplicarBrilho(1) end)

	local lblInfo = Instance.new("TextLabel", painel)
	lblInfo.Size = UDim2.new(1, -20, 0, 40)
	lblInfo.Position = UDim2.new(0, 10, 0, 232)
	lblInfo.BackgroundTransparency = 1
	lblInfo.Text = "Padrao: Tempestade Eletrica + Mar Profundo\nBrilho inicial: 0.0"
	lblInfo.TextColor3 = Color3.fromRGB(130, 150, 190)
	lblInfo.Font = Enum.Font.Gotham
	lblInfo.TextSize = 9
	lblInfo.TextWrapped = true
	lblInfo.TextXAlignment = Enum.TextXAlignment.Left

	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if arrAba then
				arrAba = false
				if not movAba then painel.Visible = not painel.Visible end
			end
			if dragP then dragP = false end
			if dragS then dragS = false end
		end
	end)

	atualizarBotoes()
end
local SHADER_PRESETS = {
	{nome = "Nenhum"},
	{nome = "Cinematografico", cc = {Contrast = 0.3, Saturation = 0.05, TintColor = Color3.fromRGB(255, 245, 230)}, bloom = {Intensity = 0.5, Size = 24, Threshold = 0.9}},
	{nome = "Realista HDR", cc = {Contrast = 0.15, Saturation = 0.2, Brightness = 0.01}, bloom = {Intensity = 0.45, Size = 22, Threshold = 0.88}},
	{nome = "Noir P&B", cc = {Saturation = -1, Contrast = 0.35, Brightness = -0.02}},
	{nome = "Hora Dourada", cc = {Contrast = 0.15, Saturation = 0.15, TintColor = Color3.fromRGB(255, 200, 140)}, bloom = {Intensity = 0.7, Size = 40, Threshold = 0.8}, sun = {Intensity = 0.1, Spread = 0.5}},
	{nome = "Lunar Frio", cc = {Saturation = -0.05, Brightness = 0.02, TintColor = Color3.fromRGB(175, 200, 255)}, bloom = {Intensity = 0.4, Size = 30, Threshold = 0.9}},
	{nome = "Terror Sangrento", cc = {Brightness = -0.12, Contrast = 0.35, Saturation = -0.15, TintColor = Color3.fromRGB(255, 140, 140)}},
	{nome = "Vivido", cc = {Saturation = 0.5, Contrast = 0.2}},
	{nome = "Sonho", cc = {Brightness = 0.06, Saturation = 0.05, Contrast = -0.05}, bloom = {Intensity = 1.2, Size = 56, Threshold = 0.7}},
	{nome = "Neon Cyberpunk", cc = {Contrast = 0.2, Saturation = 0.45, TintColor = Color3.fromRGB(230, 160, 255)}, bloom = {Intensity = 0.9, Size = 32, Threshold = 0.8}},
	{nome = "Apocalipse", cc = {Saturation = -0.5, Contrast = 0.25, Brightness = -0.05, TintColor = Color3.fromRGB(200, 210, 180)}},
	{nome = "Por do Sol", cc = {Contrast = 0.12, TintColor = Color3.fromRGB(255, 170, 110)}, bloom = {Intensity = 0.5, Size = 36, Threshold = 0.82}, sun = {Intensity = 0.18, Spread = 0.7}},
	{nome = "Pesadelo Gelido", cc = {Brightness = -0.08, Contrast = 0.2, Saturation = -0.3, TintColor = Color3.fromRGB(160, 185, 225)}},
	{nome = "Sepia Antigo", cc = {Saturation = -0.65, Contrast = -0.08, TintColor = Color3.fromRGB(255, 225, 175)}},
	{nome = "Dramatico", cc = {Contrast = 0.35, Saturation = 0.1}, bloom = {Intensity = 0.4, Size = 24, Threshold = 0.88}, sun = {Intensity = 0.08, Spread = 1}},
	{nome = "Pastel Sonhador", cc = {Saturation = -0.3, Brightness = 0.08, Contrast = -0.12}, bloom = {Intensity = 0.5, Size = 40, Threshold = 0.85}},
	{nome = "Radioativo", cc = {Contrast = 0.15, Saturation = 0.3, TintColor = Color3.fromRGB(200, 255, 170)}, bloom = {Intensity = 0.6, Size = 30, Threshold = 0.82}},
	{nome = "Mundo Invertido", cc = {Brightness = -0.06, Contrast = 0.2, Saturation = -0.2, TintColor = Color3.fromRGB(150, 170, 200)}, bloom = {Intensity = 0.5, Size = 40, Threshold = 0.85}},
	{nome = "Inferno", cc = {Contrast = 0.25, Saturation = 0.2, TintColor = Color3.fromRGB(255, 150, 90)}, bloom = {Intensity = 0.8, Size = 40, Threshold = 0.78}},
	{nome = "Cristalino", cc = {Contrast = 0.2, Saturation = 0.25, Brightness = 0.03}, bloom = {Intensity = 0.5, Size = 22, Threshold = 0.9}},
	{nome = "Ultra Vivido", cc = {Saturation = 0.7, Contrast = 0.3}, bloom = {Intensity = 0.6, Size = 26, Threshold = 0.85}},
}

local _shaderEfeitos = {}
local function limparShaderVecna()
	for _, e in ipairs(_shaderEfeitos) do pcall(function() if e and e.Parent then e:Destroy() end end) end
	_shaderEfeitos = {}
end
local function aplicarShaderVecna(preset)
	limparShaderVecna()
	if not preset then return end
	if preset.cc then
		local cc = Instance.new("ColorCorrectionEffect")
		cc.Name = "VEC_Shader_CC"
		for k, v in pairs(preset.cc) do pcall(function() cc[k] = v end) end
		cc.Parent = Lighting
		table.insert(_shaderEfeitos, cc)
	end
	if preset.bloom then
		local bl = Instance.new("BloomEffect")
		bl.Name = "VEC_Shader_Bloom"
		for k, v in pairs(preset.bloom) do pcall(function() bl[k] = v end) end
		bl.Parent = Lighting
		table.insert(_shaderEfeitos, bl)
	end
	if preset.sun then
		local sr = Instance.new("SunRaysEffect")
		sr.Name = "VEC_Shader_Sun"
		for k, v in pairs(preset.sun) do pcall(function() sr[k] = v end) end
		sr.Parent = Lighting
		table.insert(_shaderEfeitos, sr)
	end
end

local function montarPainelShaders()
	local btnSh = Instance.new("TextButton", gui)
	btnSh.Size = UDim2.new(0, 25, 0, 25)
	btnSh.Position = UDim2.new(0, 8, 0, 232)
	btnSh.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
	btnSh.Text = "🎨"
	btnSh.TextScaled = true
	btnSh.Font = Enum.Font.GothamBold
	btnSh.TextColor3 = Color3.fromRGB(220, 20, 20)
	btnSh.BorderSizePixel = 0
	btnSh.AutoButtonColor = false
	Instance.new("UICorner", btnSh).CornerRadius = UDim.new(0, 6)

	local painel = Instance.new("Frame", gui)
	painel.Size = UDim2.new(0, 240, 0, 320)
	painel.Position = UDim2.new(0.5, -120, 0.5, -160)
	painel.BackgroundColor3 = Color3.fromRGB(8, 6, 14)
	painel.BackgroundTransparency = 0.05
	painel.BorderSizePixel = 0
	painel.Visible = false
	painel.Active = true
	Instance.new("UICorner", painel).CornerRadius = UDim.new(0, 10)
	local strk = Instance.new("UIStroke", painel)
	strk.Color = Color3.fromRGB(120, 20, 20)
	strk.Thickness = 1.5

	local h = Instance.new("Frame", painel)
	h.Size = UDim2.new(1, 0, 0, 32)
	h.BackgroundColor3 = Color3.fromRGB(50, 12, 12)
	h.BorderSizePixel = 0
	h.Active = true
	Instance.new("UICorner", h).CornerRadius = UDim.new(0, 10)
	local lblH = Instance.new("TextLabel", h)
	lblH.Size = UDim2.new(1, -40, 1, 0)
	lblH.Position = UDim2.new(0, 12, 0, 0)
	lblH.BackgroundTransparency = 1
	lblH.Text = "🎨 SHADERS"
	lblH.TextColor3 = Color3.fromRGB(255, 220, 220)
	lblH.Font = Enum.Font.GothamBold
	lblH.TextSize = 13
	lblH.TextXAlignment = Enum.TextXAlignment.Left
	local btnX = Instance.new("TextButton", h)
	btnX.Size = UDim2.new(0, 26, 0, 24)
	btnX.Position = UDim2.new(1, -32, 0, 4)
	btnX.Text = "✕"
	btnX.TextColor3 = Color3.fromRGB(255, 100, 100)
	btnX.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
	btnX.Font = Enum.Font.GothamBold
	btnX.TextSize = 12
	btnX.BorderSizePixel = 0
	Instance.new("UICorner", btnX).CornerRadius = UDim.new(0, 4)
	btnX.MouseButton1Click:Connect(function() painel.Visible = false end)

	local scroll = Instance.new("ScrollingFrame", painel)
	scroll.Size = UDim2.new(1, -16, 1, -44)
	scroll.Position = UDim2.new(0, 8, 0, 38)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 5
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	local layout = Instance.new("UIListLayout", scroll)
	layout.Padding = UDim.new(0, 5)
	layout.SortOrder = Enum.SortOrder.LayoutOrder

	local botoes = {}
	local function destacar(sel)
		for b in pairs(botoes) do
			b.BackgroundColor3 = (b == sel) and Color3.fromRGB(120, 30, 30) or Color3.fromRGB(35, 20, 30)
		end
	end
	for i, preset in ipairs(SHADER_PRESETS) do
		local b = Instance.new("TextButton", scroll)
		b.Size = UDim2.new(1, -4, 0, 30)
		b.BackgroundColor3 = (preset.nome == "Realista HDR") and Color3.fromRGB(120, 30, 30) or Color3.fromRGB(35, 20, 30)
		b.Text = preset.nome
		b.TextColor3 = Color3.fromRGB(245, 225, 225)
		b.Font = Enum.Font.GothamBold
		b.TextSize = 12
		b.BorderSizePixel = 0
		b.LayoutOrder = i
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
		botoes[b] = true
		b.MouseButton1Click:Connect(function()
			aplicarShaderVecna((preset.nome == "Nenhum") and nil or preset)
			destacar(b)
		end)
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
	end)

	btnSh.MouseButton1Click:Connect(function() painel.Visible = not painel.Visible end)

	local drag, dx, dy = false, 0, 0
	h.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			drag = true
			dx = inp.Position.X - painel.AbsolutePosition.X
			dy = inp.Position.Y - painel.AbsolutePosition.Y
		end
	end)
	UIS.InputChanged:Connect(function(inp)
		if drag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			painel.Position = UDim2.new(0, inp.Position.X - dx, 0, inp.Position.Y - dy)
		end
	end)
	h.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then drag = false end
	end)
end

montarAbaUnificada()
montarPainelShaders()
pcall(function()
	for _, pr in ipairs(SHADER_PRESETS) do
		if pr.nome == "Realista HDR" then aplicarShaderVecna(pr) break end
	end
end)

local function montarHPDevorador()
	local frameDev = Instance.new("Frame", gui)
	frameDev.Size = UDim2.new(0, 240, 0, 50)
	frameDev.Position = UDim2.new(1, -260, 0, 80)
	frameDev.BackgroundColor3 = Color3.fromRGB(15, 5, 10)
	frameDev.BackgroundTransparency = 0.15
	frameDev.BorderSizePixel = 0
	frameDev.Visible = false
	Instance.new("UICorner", frameDev).CornerRadius = UDim.new(0, 8)
	local strkDev = Instance.new("UIStroke", frameDev)
	strkDev.Color = Color3.fromRGB(180, 30, 30)
	strkDev.Thickness = 2

	local lblNome = Instance.new("TextLabel", frameDev)
	lblNome.Size = UDim2.new(1, -10, 0, 18)
	lblNome.Position = UDim2.new(0, 5, 0, 3)
	lblNome.BackgroundTransparency = 1
	lblNome.Text = "👁️ DEVORADOR DE MENTES"
	lblNome.TextColor3 = Color3.fromRGB(255, 80, 80)
	lblNome.Font = Enum.Font.GothamBold
	lblNome.TextSize = 12
	lblNome.TextXAlignment = Enum.TextXAlignment.Left

	local hpBg = Instance.new("Frame", frameDev)
	hpBg.Size = UDim2.new(1, -10, 0, 18)
	hpBg.Position = UDim2.new(0, 5, 0, 26)
	hpBg.BackgroundColor3 = Color3.fromRGB(40, 10, 10)
	hpBg.BorderSizePixel = 0
	Instance.new("UICorner", hpBg).CornerRadius = UDim.new(0, 4)

	local hpFill = Instance.new("Frame", hpBg)
	hpFill.Size = UDim2.new(1, 0, 1, 0)
	hpFill.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
	hpFill.BorderSizePixel = 0
	Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0, 4)

	local lblHP = Instance.new("TextLabel", hpBg)
	lblHP.Size = UDim2.new(1, 0, 1, 0)
	lblHP.BackgroundTransparency = 1
	lblHP.Text = "50,000,000 / 50,000,000"
	lblHP.TextColor3 = Color3.fromRGB(255, 255, 255)
	lblHP.Font = Enum.Font.GothamBold
	lblHP.TextSize = 11
	lblHP.ZIndex = 2

	task.spawn(function()
		while true do
			task.wait(0.5)
			if aranhaModel and aranhaModel.Parent then
				local h = aranhaModel:FindFirstChildOfClass("Humanoid")
				if h then
					frameDev.Visible = true
					local prog = h.Health / h.MaxHealth
					hpFill.Size = UDim2.new(prog, 0, 1, 0)
					lblHP.Text = string.format("%s / %s",
						tostring(math.floor(h.Health)),
						tostring(math.floor(h.MaxHealth)))
				else
					frameDev.Visible = false
				end
			else
				frameDev.Visible = false
			end
		end
	end)
end

local function montarCombateDevorador()
	local combateAtivo = false
	local devoradorSumido = false

	local btnEnfrentar = Instance.new("TextButton", gui)
	btnEnfrentar.Size = UDim2.new(0, 180, 0, 50)
	btnEnfrentar.Position = UDim2.new(1, -200, 0, 140)
	btnEnfrentar.BackgroundColor3 = Color3.fromRGB(80, 10, 10)
	btnEnfrentar.Text = "⚔️ ENFRENTAR\nDEVORADOR"
	btnEnfrentar.TextColor3 = Color3.fromRGB(255, 200, 200)
	btnEnfrentar.Font = Enum.Font.GothamBold
	btnEnfrentar.TextSize = 12
	btnEnfrentar.BorderSizePixel = 0
	btnEnfrentar.AutoButtonColor = false
	Instance.new("UICorner", btnEnfrentar).CornerRadius = UDim.new(0, 8)
	local strkEnf = Instance.new("UIStroke", btnEnfrentar)
	strkEnf.Color = Color3.fromRGB(255, 50, 50)
	strkEnf.Thickness = 2

	local frameCombate = Instance.new("Frame", gui)
	frameCombate.Size = UDim2.new(1, 0, 1, 0)
	frameCombate.Position = UDim2.new(0, 0, 0, 0)
	frameCombate.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	frameCombate.BackgroundTransparency = 0.6
	frameCombate.BorderSizePixel = 0
	frameCombate.Visible = false
	frameCombate.ZIndex = 100

	local barraBg = Instance.new("Frame", frameCombate)
	barraBg.Size = UDim2.new(0, 600, 0, 50)
	barraBg.Position = UDim2.new(0.5, -300, 0.85, -25)
	barraBg.BackgroundColor3 = Color3.fromRGB(20, 5, 15)
	barraBg.BorderSizePixel = 0
	barraBg.ZIndex = 101
	Instance.new("UICorner", barraBg).CornerRadius = UDim.new(0, 8)
	local strkBar = Instance.new("UIStroke", barraBg)
	strkBar.Color = Color3.fromRGB(255, 255, 255)
	strkBar.Thickness = 2

	local fillPlayer = Instance.new("Frame", barraBg)
	fillPlayer.Size = UDim2.new(0.5, 0, 1, 0)
	fillPlayer.Position = UDim2.new(0, 0, 0, 0)
	fillPlayer.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
	fillPlayer.BorderSizePixel = 0
	fillPlayer.ZIndex = 102
	Instance.new("UICorner", fillPlayer).CornerRadius = UDim.new(0, 8)

	local fillDev = Instance.new("Frame", barraBg)
	fillDev.Size = UDim2.new(0.5, 0, 1, 0)
	fillDev.Position = UDim2.new(0.5, 0, 0, 0)
	fillDev.BackgroundColor3 = Color3.fromRGB(120, 30, 180)
	fillDev.BorderSizePixel = 0
	fillDev.ZIndex = 102
	Instance.new("UICorner", fillDev).CornerRadius = UDim.new(0, 8)

	local divisor = Instance.new("Frame", barraBg)
	divisor.Size = UDim2.new(0, 3, 1.4, 0)
	divisor.Position = UDim2.new(0.5, -1, -0.2, 0)
	divisor.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	divisor.BorderSizePixel = 0
	divisor.ZIndex = 103

	local lblBarra = Instance.new("TextLabel", barraBg)
	lblBarra.Size = UDim2.new(1, 0, 0, 25)
	lblBarra.Position = UDim2.new(0, 0, 0, -28)
	lblBarra.BackgroundTransparency = 1
	lblBarra.Text = "⚔️ DISPUTA MENTAL"
	lblBarra.TextColor3 = Color3.fromRGB(255, 200, 200)
	lblBarra.Font = Enum.Font.GothamBold
	lblBarra.TextSize = 18
	lblBarra.ZIndex = 103

	local frameBtns = Instance.new("Frame", frameCombate)
	frameBtns.Size = UDim2.new(0, 500, 0, 100)
	frameBtns.Position = UDim2.new(0.5, -250, 0.6, -50)
	frameBtns.BackgroundTransparency = 1
	frameBtns.ZIndex = 101

	local function iniciarCombate()
		if combateAtivo then return end
		if devoradorSumido then return end
		if not aranhaModel or not aranhaModel.Parent then return end
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hum or not hrp then return end

		combateAtivo = true
		btnEnfrentar.Visible = false

		hum.WalkSpeed = 0
		hum.JumpPower = 0
		hum.AutoRotate = false
		hrp.Anchored = true

		local cam = workspace.CurrentCamera
		cam.CameraType = Enum.CameraType.Scriptable

		local pontaBraco
		local segmentosBraco = {}
		local cameraConn

		local vignette = Instance.new("Frame", frameCombate)
		vignette.Size = UDim2.new(1, 0, 1, 0)
		vignette.Position = UDim2.new(0, 0, 0, 0)
		vignette.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		vignette.BackgroundTransparency = 1
		vignette.BorderSizePixel = 0
		vignette.ZIndex = 110

		local fumacaTela = {}
		for i = 1, 8 do
			local fum = Instance.new("ImageLabel", frameCombate)
			fum.Size = UDim2.new(0, 400, 0, 400)
			local positions = {
				{0, -200, 0, -200},
				{0.5, -200, 0, -200},
				{1, -200, 0, -200},
				{0, -200, 0.5, -200},
				{1, -200, 0.5, -200},
				{0, -200, 1, -200},
				{0.5, -200, 1, -200},
				{1, -200, 1, -200},
			}
			local p = positions[i]
			fum.Position = UDim2.new(p[1], p[2], p[3], p[4])
			fum.BackgroundTransparency = 1
			fum.Image = "rbxasset://textures/particles/smoke_main.dds"
			fum.ImageColor3 = Color3.fromRGB(15, 5, 15)
			fum.ImageTransparency = 1
			fum.ZIndex = 109
			table.insert(fumacaTela, fum)
		end

		local corpoMainRef
		if aranhaModel and aranhaModel.Parent then
			for _, p in ipairs(aranhaModel:GetChildren()) do
				if p:IsA("BasePart") and p.Size.X > 100 then
					corpoMainRef = p
					break
				end
			end
		end

		if corpoMainRef then
			task.spawn(function()
				task.wait(0.5)
				local OFFSETS_BRACOS = {
					Vector3.new(80, -40, 0),
					Vector3.new(-80, -40, 0),
				}
				local todosSegmentos = {}
				local destinoBraco = hrp.Position + Vector3.new(0, 5, 0)
				local NUM_SEGS = 30

				for bIdx, offsetLado in ipairs(OFFSETS_BRACOS) do
					local origemBraco = corpoMainRef.Position + offsetLado
					local segsBraco = {}

					task.spawn(function()
						for i = 1, NUM_SEGS do
							local prog = i / NUM_SEGS
							local pos = origemBraco:Lerp(destinoBraco, prog)
							local curva = math.sin(prog * math.pi) * 60
							local lateral = offsetLado.X / math.abs(offsetLado.X) * math.sin(prog * math.pi) * 30
							pos = pos + Vector3.new(lateral, curva, 0)

							local seg = Instance.new("Part", workspace)
							seg.Anchored = true
							seg.CanCollide = false
							seg.Transparency = 1
							seg.Size = Vector3.new(1, 1, 1)
							seg.Position = pos
							seg.Name = "BracoFumacaSeg"

							local attach = Instance.new("Attachment", seg)
							local em = Instance.new("ParticleEmitter", attach)
							em.Texture = "rbxasset://textures/particles/smoke_main.dds"
							em.Rate = 30
							em.Lifetime = NumberRange.new(0.8, 1.5)
							em.Speed = NumberRange.new(3, 8)
							em.SpreadAngle = Vector2.new(180, 180)
							em.Color = ColorSequence.new(Color3.fromRGB(10, 5, 10))
							local tamBase = 6 + prog * 6
							em.Size = NumberSequence.new({
								NumberSequenceKeypoint.new(0, tamBase),
								NumberSequenceKeypoint.new(1, tamBase * 1.5),
							})
							em.Transparency = NumberSequence.new({
								NumberSequenceKeypoint.new(0, 0.1),
								NumberSequenceKeypoint.new(0.6, 0.4),
								NumberSequenceKeypoint.new(1, 1),
							})
							em.Rotation = NumberRange.new(0, 360)
							em.RotSpeed = NumberRange.new(80, 180)

							table.insert(segmentosBraco, seg)
							table.insert(segsBraco, seg)
							task.wait(0.06)
						end
						todosSegmentos[bIdx] = {segs = segsBraco, origem = origemBraco, lateral = offsetLado.X}
					end)
				end

				task.wait(0.06 * NUM_SEGS + 0.3)

				if hrp.Parent then
					pontaBraco = Instance.new("Part", workspace)
					pontaBraco.Anchored = true
					pontaBraco.CanCollide = false
					pontaBraco.Transparency = 1
					pontaBraco.Size = Vector3.new(1, 1, 1)
					pontaBraco.Position = hrp.Position + Vector3.new(0, 6, 0)
					pontaBraco.Name = "PontaBracoFumaca"
					local attP = Instance.new("Attachment", pontaBraco)
					local emRosto = Instance.new("ParticleEmitter", attP)
					emRosto.Texture = "rbxasset://textures/particles/smoke_main.dds"
					emRosto.Rate = 150
					emRosto.Lifetime = NumberRange.new(0.5, 1)
					emRosto.Speed = NumberRange.new(10, 22)
					emRosto.SpreadAngle = Vector2.new(20, 20)
					emRosto.Color = ColorSequence.new(Color3.fromRGB(5, 0, 5))
					emRosto.Size = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 6),
						NumberSequenceKeypoint.new(1, 16),
					})
					emRosto.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0),
						NumberSequenceKeypoint.new(1, 0.6),
					})
					emRosto.Rotation = NumberRange.new(0, 360)
					emRosto.RotSpeed = NumberRange.new(120, 300)
					table.insert(segmentosBraco, pontaBraco)
				end

				task.spawn(function()
					local t = 0
					while combateAtivo do
						t = t + 0.05
						for bIdx, info in pairs(todosSegmentos) do
							for idx, seg in ipairs(info.segs) do
								if seg and seg.Parent then
									local prog = idx / NUM_SEGS
									local pos = info.origem:Lerp(destinoBraco, prog)
									local curva = math.sin(prog * math.pi) * 60
									local lateral = (info.lateral / math.abs(info.lateral)) * math.sin(prog * math.pi) * 30
									local onda = math.sin(t * 1.5 + prog * 4 + bIdx) * 8 * (1 - math.abs(prog - 0.5) * 2)
									pos = pos + Vector3.new(lateral + onda, curva + onda * 0.5, onda)
									seg.Position = pos
								end
							end
						end
						task.wait(0.05)
					end
				end)
			end)
		end

		local posOrigDevorador = nil
		if corpoMainRef then
			posOrigDevorador = {}
			for _, p in ipairs(aranhaModel:GetDescendants()) do
				if p:IsA("BasePart") then
					posOrigDevorador[p] = p.Position
				end
			end
		end

		local musSinistra = Instance.new("Sound", workspace)
		musSinistra.SoundId = "rbxassetid://9040259834"
		musSinistra.Volume = 0
		musSinistra.Looped = true
		musSinistra.Name = "MusicaSinistraCombate"
		pcall(function() musSinistra:Play() end)
		task.spawn(function()
			local volAlvo = 1.5
			for i = 1, 50 do
				if not combateAtivo then break end
				musSinistra.Volume = (i / 50) * volAlvo
				task.wait(0.2)
			end
		end)

		local modoCam = 1

		local btnCam = Instance.new("TextButton", frameCombate)
		btnCam.Size = UDim2.new(0, 140, 0, 35)
		btnCam.Position = UDim2.new(1, -160, 0, 80)
		btnCam.BackgroundColor3 = Color3.fromRGB(30, 40, 70)
		btnCam.Text = "📷 ANGULO 1/3"
		btnCam.TextColor3 = Color3.fromRGB(220, 230, 255)
		btnCam.Font = Enum.Font.GothamBold
		btnCam.TextSize = 12
		btnCam.BorderSizePixel = 0
		btnCam.ZIndex = 110
		Instance.new("UICorner", btnCam).CornerRadius = UDim.new(0, 6)
		btnCam.MouseButton1Click:Connect(function()
			modoCam = modoCam + 1
			if modoCam > 3 then modoCam = 1 end
			btnCam.Text = "📷 ANGULO "..modoCam.."/3"
		end)

		cameraConn = runService.RenderStepped:Connect(function()
			if not hrp.Parent then return end
			if not (corpoMainRef and corpoMainRef.Parent) then
				cam.CFrame = CFrame.new(hrp.Position + Vector3.new(0, 8, -10), hrp.Position + Vector3.new(0, 0, 1))
				return
			end
			local dirPraDev = (Vector3.new(corpoMainRef.Position.X, 0, corpoMainRef.Position.Z) - Vector3.new(hrp.Position.X, 0, hrp.Position.Z))
			if dirPraDev.Magnitude < 1 then return end
			dirPraDev = dirPraDev.Unit
			local olhoPos, alvo
			if modoCam == 1 then
				olhoPos = hrp.Position + Vector3.new(0, 8, 0) - Vector3.new(dirPraDev.X * 15, 0, dirPraDev.Z * 15)
				alvo = corpoMainRef.Position
			elseif modoCam == 2 then
				olhoPos = corpoMainRef.Position + Vector3.new(dirPraDev.X * 80, 30, dirPraDev.Z * 80)
				alvo = hrp.Position + Vector3.new(0, 5, 0)
			elseif modoCam == 3 then
				local perp = Vector3.new(-dirPraDev.Z, 0, dirPraDev.X)
				local meio = (hrp.Position + corpoMainRef.Position) / 2
				olhoPos = meio + perp * 250 + Vector3.new(0, 40, 0)
				alvo = meio
			end
			cam.CFrame = CFrame.new(olhoPos, alvo)
		end)

		task.spawn(function()
			if not corpoMainRef then return end
			local dirAprox = (Vector3.new(corpoMainRef.Position.X, 0, corpoMainRef.Position.Z) - Vector3.new(hrp.Position.X, 0, hrp.Position.Z)).Unit
			local destinoCentro = hrp.Position + Vector3.new(dirAprox.X * 500, 0, dirAprox.Z * 500)
			destinoCentro = Vector3.new(destinoCentro.X, corpoMainRef.Position.Y, destinoCentro.Z)
			local deltaTotal = destinoCentro - corpoMainRef.Position
			local distTotal = deltaTotal.Magnitude
			local PASSOS = 40
			local CADENCIA = 0.1
			for passo = 1, PASSOS do
				if not combateAtivo then break end
				local frac = 1 / PASSOS
				local mov = deltaTotal * frac
				local oscY = math.sin(passo * 0.8) * 8
				for _, p in ipairs(aranhaModel:GetDescendants()) do
					if p:IsA("BasePart") then
						p.Position = p.Position + mov + Vector3.new(0, oscY * frac, 0)
					end
				end
				if passo % 4 == 0 then
					task.spawn(function() shakeCamera(0.3, 1) end)
				end
				task.wait(CADENCIA)
			end
		end)

		local progresso = 0.5
		local terminou = false
		local venceu = false

		frameCombate.Visible = true

		local function atualizarBarra()
			fillPlayer.Size = UDim2.new(1 - progresso, 0, 1, 0)
			fillDev.Size = UDim2.new(progresso, 0, 1, 0)
			fillDev.Position = UDim2.new(1 - progresso, 0, 0, 0)
			local escurecimento = math.max(0, (progresso - 0.5) * 2)
			vignette.BackgroundTransparency = 1 - (escurecimento * 0.92)
			for _, fum in ipairs(fumacaTela) do
				fum.ImageTransparency = math.max(0, 1 - escurecimento * 1.3)
				local tam = 400 + escurecimento * 300
				fum.Size = UDim2.new(0, tam, 0, tam)
			end
		end

		task.spawn(function()
			while not terminou do
				task.wait(0.1)
				progresso = progresso + 0.012
				atualizarBarra()
				if progresso >= 1 then
					terminou = true
					venceu = false
				elseif progresso <= 0 then
					terminou = true
					venceu = true
				end
			end
		end)

		local botoesAtivos = {}
		local function spawnBotaoEnergia()
			if terminou then return end
			local btn = Instance.new("TextButton", frameBtns)
			btn.Size = UDim2.new(0, 70, 0, 70)
			local x = math.random(0, 430)
			local y = math.random(0, 30)
			btn.Position = UDim2.new(0, x, 0, y)
			btn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
			btn.Text = "⚡"
			btn.TextScaled = true
			btn.TextColor3 = Color3.fromRGB(255, 255, 255)
			btn.Font = Enum.Font.GothamBold
			btn.BorderSizePixel = 0
			btn.ZIndex = 105
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0.5, 0)
			local strkBtn = Instance.new("UIStroke", btn)
			strkBtn.Color = Color3.fromRGB(255, 200, 200)
			strkBtn.Thickness = 3
			table.insert(botoesAtivos, btn)

			btn.MouseButton1Click:Connect(function()
				progresso = math.max(0, progresso - 0.04)
				atualizarBarra()
				btn:Destroy()
			end)

			task.delay(2, function()
				if btn and btn.Parent then
					progresso = math.min(1, progresso + 0.02)
					atualizarBarra()
					btn:Destroy()
				end
			end)
		end

		task.spawn(function()
			while not terminou do
				spawnBotaoEnergia()
				task.wait(math.random(40, 80) / 100)
			end
		end)

		while not terminou do
			task.wait(0.1)
		end

		for _, b in ipairs(botoesAtivos) do
			if b and b.Parent then b:Destroy() end
		end

		if cameraConn then cameraConn:Disconnect() end
		cam.CameraType = Enum.CameraType.Custom

		if posOrigDevorador and aranhaModel and aranhaModel.Parent then
			for parte, posOrig in pairs(posOrigDevorador) do
				if parte and parte.Parent then
					parte.Position = posOrig
				end
			end
		end

		for _, seg in ipairs(segmentosBraco) do
			if seg and seg.Parent then seg:Destroy() end
		end

		if not venceu then
			vignette.BackgroundTransparency = 0
			for _, fum in ipairs(fumacaTela) do
				fum.ImageTransparency = 0
			end
			task.wait(1.5)
		end

		hum.WalkSpeed = 16
		hum.JumpPower = 50
		hum.AutoRotate = true
		hrp.Anchored = false

		if vignette and vignette.Parent then vignette:Destroy() end
		for _, fum in ipairs(fumacaTela) do
			if fum and fum.Parent then fum:Destroy() end
		end
		frameCombate.Visible = false

		if venceu then
			devoradorSumido = true
			if aranhaModel and aranhaModel.Parent then
				task.spawn(function()
					for i = 1, 30 do
						for _, p in ipairs(aranhaModel:GetDescendants()) do
							if p:IsA("BasePart") then
								p.Transparency = math.min(1, p.Transparency + 0.04)
							end
						end
						task.wait(0.05)
					end
					if aranhaModel and aranhaModel.Parent then
						aranhaModel:Destroy()
					end
				end)
			end
			local lblVit = Instance.new("TextLabel", gui)
			lblVit.Size = UDim2.new(0, 500, 0, 80)
			lblVit.Position = UDim2.new(0.5, -250, 0.4, -40)
			lblVit.BackgroundColor3 = Color3.fromRGB(20, 60, 20)
			lblVit.BackgroundTransparency = 0.2
			lblVit.Text = "🏆 VOCE VENCEU!\nDEVORADOR DESAPARECEU POR 10 MIN"
			lblVit.TextColor3 = Color3.fromRGB(200, 255, 200)
			lblVit.Font = Enum.Font.GothamBold
			lblVit.TextSize = 18
			Instance.new("UICorner", lblVit).CornerRadius = UDim.new(0, 10)
			Debris:AddItem(lblVit, 5)

			task.delay(600, function()
				devoradorSumido = false
				if ativo and not (aranhaModel and aranhaModel.Parent) then
					if criarAranhaColossal then
						pcall(criarAranhaColossal)
					end
				end
			end)
		else
			local lblDer = Instance.new("TextLabel", gui)
			lblDer.Size = UDim2.new(0, 500, 0, 80)
			lblDer.Position = UDim2.new(0.5, -250, 0.4, -40)
			lblDer.BackgroundColor3 = Color3.fromRGB(60, 10, 10)
			lblDer.BackgroundTransparency = 0.2
			lblDer.Text = "💀 SUA MENTE FOI DEVORADA"
			lblDer.TextColor3 = Color3.fromRGB(255, 100, 100)
			lblDer.Font = Enum.Font.GothamBold
			lblDer.TextSize = 22
			Instance.new("UICorner", lblDer).CornerRadius = UDim.new(0, 10)
			Debris:AddItem(lblDer, 4)
			if musSinistra and musSinistra.Parent then
				pcall(function() musSinistra:Stop() end)
				musSinistra:Destroy()
			end
			task.wait(0.5)
			if hum then hum.Health = 0 end
			task.wait(1.5)
			_G.devoradorPersisteVecna = true
			if _G.desativarMundoVecna then
				_G.desativarMundoVecna()
			end
		end

		if musSinistra and musSinistra.Parent then
			pcall(function() musSinistra:Stop() end)
			musSinistra:Destroy()
		end

		combateAtivo = false
		task.wait(2)
		if not devoradorSumido then
			btnEnfrentar.Visible = true
		end
	end

	btnEnfrentar.MouseButton1Click:Connect(iniciarCombate)
	btnEnfrentar.Visible = false
	_G.iniciarCombateDevoradorVecna = iniciarCombate

	task.spawn(function()
		while true do
			task.wait(2)
			btnEnfrentar.Visible = false
		end
	end)
end
montarCombateDevorador()

do
local btnDup = Instance.new("TextButton", gui)
btnDup.Size = UDim2.new(0, 55, 0, 55)
btnDup.Position = UDim2.new(0, 20, 0.5, -28)
btnDup.BackgroundColor3 = Color3.fromRGB(10, 30, 60)
btnDup.Text = "🔍"
btnDup.TextScaled = true
btnDup.TextColor3 = Color3.fromRGB(100, 200, 255)
btnDup.Font = Enum.Font.GothamBold
btnDup.BorderSizePixel = 0
btnDup.AutoButtonColor = false
btnDup.Active = true
btnDup.Visible = false
Instance.new("UICorner", btnDup).CornerRadius = UDim.new(0.5, 0)
local strokeDup = Instance.new("UIStroke", btnDup)
strokeDup.Color = Color3.fromRGB(100, 200, 255)
strokeDup.Thickness = 2

local btnDupArr, btnDupOx, btnDupOy = false, 0, 0
local btnDupMoveu = false
btnDup.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		btnDupArr = true
		btnDupMoveu = false
		btnDupOx = i.Position.X - btnDup.AbsolutePosition.X
		btnDupOy = i.Position.Y - btnDup.AbsolutePosition.Y
	end
end)
UIS.InputChanged:Connect(function(i)
	if btnDupArr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		btnDupMoveu = true
		btnDup.Position = UDim2.new(0, i.Position.X - btnDupOx, 0, i.Position.Y - btnDupOy)
	end
end)

local painelDup = Instance.new("Frame", gui)
painelDup.Size = UDim2.new(0, 380, 0, 480)
painelDup.Position = UDim2.new(0.5, -190, 0.5, -240)
painelDup.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
painelDup.BackgroundTransparency = 0.05
painelDup.BorderSizePixel = 0
painelDup.Visible = false
painelDup.Active = true
Instance.new("UICorner", painelDup).CornerRadius = UDim.new(0, 10)
local strokePainel = Instance.new("UIStroke", painelDup)
strokePainel.Color = Color3.fromRGB(100, 200, 255)
strokePainel.Thickness = 2

local headerDup = Instance.new("Frame", painelDup)
headerDup.Size = UDim2.new(1, 0, 0, 35)
headerDup.BackgroundColor3 = Color3.fromRGB(15, 35, 70)
headerDup.BorderSizePixel = 0
headerDup.Active = true
Instance.new("UICorner", headerDup).CornerRadius = UDim.new(0, 10)
local lblHeader = Instance.new("TextLabel", headerDup)
lblHeader.Size = UDim2.new(1, -45, 1, 0)
lblHeader.Position = UDim2.new(0, 10, 0, 0)
lblHeader.BackgroundTransparency = 1
lblHeader.Text = "🔍 DEBUG DUPLICACAO [" .. VERSAO_SCRIPT .. "]"
lblHeader.TextColor3 = Color3.fromRGB(150, 220, 255)
lblHeader.Font = Enum.Font.GothamBold
lblHeader.TextSize = 12
lblHeader.TextXAlignment = Enum.TextXAlignment.Left

local btnFecharDup = Instance.new("TextButton", headerDup)
btnFecharDup.Size = UDim2.new(0, 28, 0, 28)
btnFecharDup.Position = UDim2.new(1, -33, 0, 3)
btnFecharDup.Text = "✕"
btnFecharDup.TextColor3 = Color3.fromRGB(255, 100, 100)
btnFecharDup.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
btnFecharDup.Font = Enum.Font.GothamBold
btnFecharDup.TextSize = 14
btnFecharDup.BorderSizePixel = 0
Instance.new("UICorner", btnFecharDup).CornerRadius = UDim.new(0, 5)
btnFecharDup.MouseButton1Click:Connect(function() painelDup.Visible = false end)

local dragArr, dragOx, dragOy = false, 0, 0
headerDup.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragArr = true
		dragOx = i.Position.X - painelDup.AbsolutePosition.X
		dragOy = i.Position.Y - painelDup.AbsolutePosition.Y
	end
end)
UIS.InputChanged:Connect(function(i)
	if dragArr and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
		painelDup.Position = UDim2.new(0, i.Position.X - dragOx, 0, i.Position.Y - dragOy)
	end
end)
UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragArr = false end
end)

local btnAtualizar = Instance.new("TextButton", painelDup)
btnAtualizar.Size = UDim2.new(1, -10, 0, 28)
btnAtualizar.Position = UDim2.new(0, 5, 0, 40)
btnAtualizar.Text = "🔄 ATUALIZAR LISTA"
btnAtualizar.TextColor3 = Color3.fromRGB(200, 255, 220)
btnAtualizar.BackgroundColor3 = Color3.fromRGB(20, 60, 35)
btnAtualizar.Font = Enum.Font.GothamBold
btnAtualizar.TextSize = 12
btnAtualizar.BorderSizePixel = 0
Instance.new("UICorner", btnAtualizar).CornerRadius = UDim.new(0, 5)

local scrollDup = Instance.new("ScrollingFrame", painelDup)
scrollDup.Size = UDim2.new(1, -10, 1, -75)
scrollDup.Position = UDim2.new(0, 5, 0, 72)
scrollDup.BackgroundTransparency = 1
scrollDup.BorderSizePixel = 0
scrollDup.ScrollBarThickness = 4
scrollDup.ScrollBarImageColor3 = Color3.fromRGB(100, 200, 255)
scrollDup.CanvasSize = UDim2.new(0, 0, 0, 2000)

local lblDup = Instance.new("TextLabel", scrollDup)
lblDup.Size = UDim2.new(1, -10, 1, 0)
lblDup.Position = UDim2.new(0, 5, 0, 0)
lblDup.BackgroundTransparency = 1
lblDup.Text = "Aguardando duplicacao terminar..."
lblDup.TextColor3 = Color3.fromRGB(220, 240, 255)
lblDup.Font = Enum.Font.Code
lblDup.TextSize = 11
lblDup.TextXAlignment = Enum.TextXAlignment.Left
lblDup.TextYAlignment = Enum.TextYAlignment.Top
lblDup.RichText = true
lblDup.TextWrapped = true

local function escanearDuplicacao()
	local duplicado = {}
	local naoDup = {}

	local copiaPartes = {}
	if mapaCopia and mapaCopia.Parent then
		for _, p in pairs(mapaCopia:GetDescendants()) do
			if p:IsA("BasePart") then
				copiaPartes[#copiaPartes + 1] = p
			end
		end
	end

	for _, obj in pairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			if obj:IsDescendantOf(mapaCopia or workspace.Terrain) then
			elseif obj.Parent and (obj.Parent.Name == "VecnaAranhaColossal" or obj.Parent.Name == "Demobat" or obj.Name == "VecnaMapaCopia") then
			elseif obj.Parent and obj.Parent:IsA("Model") and obj.Parent:FindFirstChildOfClass("Humanoid") then
			else
				local pai = obj.Parent
				local nomePai = "(workspace root)"
				if pai and pai ~= workspace then
					nomePai = pai.Name
				end

				local foiFiltrado = false
				local motivo = ""

				if foiFiltrado then
					if not naoDup[nomePai] then naoDup[nomePai] = {count = 0, motivos = {}} end
					naoDup[nomePai].count = naoDup[nomePai].count + 1
					naoDup[nomePai].motivos[motivo] = (naoDup[nomePai].motivos[motivo] or 0) + 1
				else
					if not duplicado[nomePai] then duplicado[nomePai] = 0 end
					duplicado[nomePai] = duplicado[nomePai] + 1
				end
			end
		end
	end

	local total = 0
	for _, c in pairs(duplicado) do total = total + c end
	local totalNao = 0
	for _, info in pairs(naoDup) do totalNao = totalNao + info.count end

	local txt = string.format("==== DUPLICADO (%d partes) ====\n", total)

	local listaDup = {}
	for nome, count in pairs(duplicado) do table.insert(listaDup, {nome = nome, count = count}) end
	table.sort(listaDup, function(a, b) return a.count > b.count end)

	for _, item in ipairs(listaDup) do
		txt = txt .. string.format("  %s: %d\n", item.nome, item.count)
	end

	txt = txt .. string.format("\n==== NAO DUPLICADO (%d partes) ====\n", totalNao)

	local listaNao = {}
	for nome, info in pairs(naoDup) do table.insert(listaNao, {nome = nome, count = info.count, motivos = info.motivos}) end
	table.sort(listaNao, function(a, b) return a.count > b.count end)

	for _, item in ipairs(listaNao) do
		txt = txt .. string.format("  %s: %d\n", item.nome, item.count)
		for motivo, cnt in pairs(item.motivos) do
			txt = txt .. string.format("    > %s: %d\n", motivo, cnt)
		end
	end

	local linhas = 0
	for _ in txt:gmatch("\n") do linhas = linhas + 1 end
	scrollDup.CanvasSize = UDim2.new(0, 0, 0, linhas * 14 + 50)

	lblDup.Text = txt
	lblDup.RichText = false
	lblDup.Size = UDim2.new(1, -10, 0, linhas * 14 + 50)
end

UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		if btnDupArr then
			btnDupArr = false
			if not btnDupMoveu then
				painelDup.Visible = not painelDup.Visible
				if painelDup.Visible then escanearDuplicacao() end
			end
		end
	end
end)

btnAtualizar.MouseButton1Click:Connect(escanearDuplicacao)
end

player.CharacterAdded:Connect(function()
	task.wait(1)
	if demobatsAtivo then
		setupToolsBat()
		detectouPlayer = false
		tornadoFormado = false
		tornadoCompleto = false
		limparFumacaTornado()
		grudados = {}
		if arranqueGui and arranqueGui.Parent then arranqueGui:Destroy() arranqueGui = nil end
		for _, d in pairs(demobats) do
			if d.model and d.model.Parent and not d.queimando and not d.morto then
				d.estado = "patrulha"
				d.grudado = false
				d.fugindo = false
			end
		end
	end
end)

local function _bindMorteInvertido(char)
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then hum = char:WaitForChild("Humanoid", 5) end
	if hum then
		hum.Died:Connect(function()
			if _G.vecnaMundoAtivoVecna and _G.desativarMundoVecna then
				pcall(_G.desativarMundoVecna)
			end
		end)
	end
end
if player.Character then task.spawn(_bindMorteInvertido, player.Character) end
player.CharacterAdded:Connect(function(char) _bindMorteInvertido(char) end)

print("==========================================")
print("MUNDO INVERTIDO + DEMOBATS - " .. VERSAO_SCRIPT)
print("Clica no botao pra ativar")
print("Demobats: "..NUM_BATS.." (ativam ao pisar nas vinhas)")
print("Filtros: SO NPCs/players (resto duplica tudo)")
print("Max partes: "..MAX_PARTES_DUPLICAR.." (~infinito)")
print("Distancia mapa: "..DISTANCIA_MAPA)
print("Lote: "..LOTE_DUPLICACAO)
print("==========================================")

local function carregarSistemaDemogorgon()
local NIVEIS = {
	{nome = "Demogorgon I",   hp = 250000,    dano = 1000,   cor = Color3.fromRGB(155, 140, 115), escala = 1,    velocidade = 22, quantidade = 8},
	{nome = "Demogorgon II",  hp = 550000,   dano = 10000,  cor = Color3.fromRGB(120, 118, 112), escala = 1.15, velocidade = 24, quantidade = 6},
	{nome = "Demogorgon III", hp = 1100000,  dano = 100000, cor = Color3.fromRGB(135, 120, 95),  escala = 1.3,  velocidade = 26, quantidade = 4},
	{nome = "Demogorgon IV",  hp = 2200000,  dano = 250000, cor = Color3.fromRGB(95, 65, 45),    escala = 1.5,  velocidade = 28, quantidade = 3},
	{nome = "Demogorgon V",   hp = 4400000, dano = 500000, cor = Color3.fromRGB(115, 45, 40),   escala = 1.7,  velocidade = 30, quantidade = 2},
	{nome = "Demogorgon VI",  hp = 6600000, dano = 750000, cor = Color3.fromRGB(80, 40, 40),    escala = 1.9,  velocidade = 32, quantidade = 1},
	{nome = "Elite",          hp = 11000000, dano = 1000000,cor = Color3.fromRGB(70, 80, 90),    escala = 2.2,  velocidade = 34, quantidade = 1, solitario = true},
}

local COR_NEON = Color3.fromRGB(220, 20, 20)
local COR_VINHA = Color3.fromRGB(15, 5, 5)
local FONT_ST = Enum.Font.Antique
local RUGIDO = "9069546509"
local SOM_DEVORAR = "3744371091"

local demogorgons = {}
_G.demogorgonsListaVecna = demogorgons
local lobosMortos = {}
local carcacas = {}
local matilhas = {}
local sistemaDemoAtivo = false

local function esperarMundoInvertido()
	while not _G.vecnaMundoAtivoVecna do
		task.wait(1)
	end
end

local function addCorner(p, e)
	Instance.new("UICorner", p).CornerRadius = UDim.new(e or 1, 0)
end

local function addStroke(p, c, t)
	local s = Instance.new("UIStroke", p)
	s.Color = c or COR_NEON
	s.Thickness = t or 2
	return s
end

local function sangueParticulas(p, qtd)
	if not p or not p.Parent then return end
	local em = Instance.new("Part", workspace)
	em.Size = Vector3.new(0.2, 0.2, 0.2)
	em.Transparency = 1
	em.CanCollide = false
	em.Anchored = false
	em.Position = p.Position
	local w = Instance.new("Weld", em)
	w.Part0 = p
	w.Part1 = em
	local pe = Instance.new("ParticleEmitter", em)
	pe.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	pe.Rate = 0
	pe.Lifetime = NumberRange.new(0.5, 1.2)
	pe.Speed = NumberRange.new(5, 15)
	pe.SpreadAngle = Vector2.new(180, 180)
	pe.Color = ColorSequence.new(Color3.fromRGB(150, 10, 10))
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0.1)})
	pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
	pe.Acceleration = Vector3.new(0, -25, 0)
	pe:Emit(qtd or 20)
	Debris:AddItem(em, 2)
end

local function shakeCamera(d, i)
	local t = 0
	local c
	c = runService.Heartbeat:Connect(function(dt)
		t = t + dt
		if t >= d then c:Disconnect() return end
		local f = 1 - (t / d)
		camera.CFrame = camera.CFrame * CFrame.new((math.random() - 0.5) * i * f, (math.random() - 0.5) * i * f, 0)
	end)
end

local DENTES_MANUAIS_VECNA = {
	{lado="GengivaEsq", x=0.030, y=-0.483, z=0.321},
	{lado="GengivaEsq", x=0.030, y=-0.489, z=0.046},
	{lado="GengivaEsq", x=0.030, y=0.199,  z=0.183},
	{lado="GengivaEsq", x=0.030, y=0.069,  z=0.293},
	{lado="GengivaEsq", x=0.030, y=-0.219, z=0.236},
	{lado="GengivaEsq", x=0.030, y=0.571,  z=0.307},
	{lado="GengivaEsq", x=0.030, y=-0.205, z=-0.030},
	{lado="GengivaEsq", x=0.030, y=-0.403, z=0.045},
	{lado="GengivaEsq", x=0.030, y=-0.082, z=-0.024},
	{lado="GengivaEsq", x=0.030, y=-0.543, z=-0.022},
	{lado="GengivaEsq", x=0.030, y=-0.568, z=-0.116},
	{lado="GengivaEsq", x=0.030, y=-0.610, z=-0.014},
	{lado="GengivaEsq", x=0.030, y=-0.557, z=0.236},
	{lado="GengivaEsq", x=0.030, y=-0.049, z=0.228},
	{lado="GengivaDir", x=-0.030, y=-0.014, z=0.317},
	{lado="GengivaDir", x=-0.030, y=-0.210, z=0.033},
	{lado="GengivaDir", x=-0.030, y=-0.275, z=0.055},
	{lado="GengivaDir", x=-0.030, y=-0.742, z=-0.143},
	{lado="GengivaDir", x=-0.030, y=0.394,  z=0.264},
	{lado="GengivaDir", x=-0.030, y=0.107,  z=0.069},
	{lado="GengivaDir", x=-0.030, y=0.228,  z=0.179},
	{lado="GengivaDir", x=-0.030, y=-0.692, z=0.070},
	{lado="GengivaDir", x=-0.030, y=-0.511, z=0.059},
	{lado="GengivaDir", x=-0.030, y=-0.426, z=-0.176},
	{lado="GengivaDir", x=-0.030, y=-0.185, z=0.200},
	{lado="GengivaDir", x=-0.030, y=-0.460, z=0.272},
	{lado="GengivaDir", x=-0.030, y=-0.562, z=0.293},
	{lado="GengivaDir", x=-0.030, y=-0.690, z=-0.133},
}

local PETALA_ROT_X = math.rad(0)
local PETALA_ROT_Y = math.rad(90)
local PETALA_ROT_Z = math.rad(0)
local PETALA_POS_X = 0
local PETALA_POS_Y = -0.3
local PETALA_POS_Z = 0.2
local function criarPetala(m, wt, ang, E, CD, CG, CDE)
	local EF = _G.LabEscalaFlor or 0.85

	local pet = Instance.new("Part", m)
	pet.Name = "Petala"
	pet.Size = Vector3.new(0.1, 0.1, 0.1)
	pet.Transparency = 1
	pet.CanCollide = false
	pet.Massless = true
	local wp = Instance.new("Weld", pet)
	wp.Part0 = wt
	wp.Part1 = pet

	local x = math.sin(ang) * 0.28 * E
	local y = math.cos(ang) * 0.28 * E
	local baseC0 = CFrame.new(x, y, -0.65 * E) * CFrame.Angles(0, 0, -ang)
	local ajuste = CFrame.new(PETALA_POS_X, PETALA_POS_Y, PETALA_POS_Z)
		* CFrame.Angles(PETALA_ROT_X, PETALA_ROT_Y, PETALA_ROT_Z)
	wp.C0 = baseC0 * ajuste
	wp.C1 = CFrame.new(0, -0.7 * E, 0)

	local petE = Instance.new("WedgePart", m)
	petE.Name = "PetalaEsq"
	petE.Size = Vector3.new(0.12 * E * EF, 1.6 * E * EF, 0.7 * E * EF)
	petE.Material = Enum.Material.Slate
	petE.Color = CD
	petE.CanCollide = false
	petE.Massless = true
	local wE = Instance.new("Weld", petE)
	wE.Part0 = pet
	wE.Part1 = petE
	wE.C0 = CFrame.new(0, 0.8 * E * EF, -0.35 * E * EF)

	local petD = Instance.new("WedgePart", m)
	petD.Name = "PetalaDir"
	petD.Size = Vector3.new(0.12 * E * EF, 1.6 * E * EF, 0.7 * E * EF)
	petD.Material = Enum.Material.Slate
	petD.Color = CD
	petD.CanCollide = false
	petD.Massless = true
	local wD = Instance.new("Weld", petD)
	wD.Part0 = pet
	wD.Part1 = petD
	wD.C0 = CFrame.new(0, 0.8 * E * EF, 0.35 * E * EF) * CFrame.Angles(0, math.rad(180), 0)

	local genE = Instance.new("WedgePart", m)
	genE.Name = "GengivaEsq"
	genE.Size = Vector3.new(0.06 * E * EF, 1.55 * E * EF, 0.65 * E * EF)
	genE.Material = Enum.Material.SmoothPlastic
	genE.Color = CG
	genE.CanCollide = false
	genE.Massless = true
	local wgE = Instance.new("Weld", genE)
	wgE.Part0 = pet
	wgE.Part1 = genE
	wgE.C0 = CFrame.new(0.05 * E * EF, 0.8 * E * EF, -0.35 * E * EF)

	local genD = Instance.new("WedgePart", m)
	genD.Name = "GengivaDir"
	genD.Size = Vector3.new(0.06 * E * EF, 1.55 * E * EF, 0.65 * E * EF)
	genD.Material = Enum.Material.SmoothPlastic
	genD.Color = CG
	genD.CanCollide = false
	genD.Massless = true
	local wgD = Instance.new("Weld", genD)
	wgD.Part0 = pet
	wgD.Part1 = genD
	wgD.C0 = CFrame.new(0.05 * E * EF, 0.8 * E * EF, 0.35 * E * EF) * CFrame.Angles(0, math.rad(180), 0)

	local DENTES_FIXOS = {
		{lado=genE, x=0.030, y=-0.483, z=0.321},
		{lado=genE, x=0.030, y=-0.489, z=0.046},
		{lado=genE, x=0.030, y=0.199,  z=0.183},
		{lado=genE, x=0.030, y=0.069,  z=0.293},
		{lado=genE, x=0.030, y=-0.219, z=0.236},
		{lado=genE, x=0.030, y=0.571,  z=0.307},
		{lado=genE, x=0.030, y=-0.205, z=-0.030},
		{lado=genE, x=0.030, y=-0.403, z=0.045},
		{lado=genE, x=0.030, y=-0.082, z=-0.024},
		{lado=genE, x=0.030, y=-0.543, z=-0.022},
		{lado=genE, x=0.030, y=-0.568, z=-0.116},
		{lado=genE, x=0.030, y=-0.610, z=-0.014},
		{lado=genE, x=0.030, y=-0.557, z=0.236},
		{lado=genE, x=0.030, y=-0.049, z=0.228},
		{lado=genD, x=-0.030, y=-0.014, z=0.317},
		{lado=genD, x=-0.030, y=-0.210, z=0.033},
		{lado=genD, x=-0.030, y=-0.275, z=0.055},
		{lado=genD, x=-0.030, y=-0.742, z=-0.143},
		{lado=genD, x=-0.030, y=0.394,  z=0.264},
		{lado=genD, x=-0.030, y=0.107,  z=0.069},
		{lado=genD, x=-0.030, y=0.228,  z=0.179},
		{lado=genD, x=-0.030, y=-0.692, z=0.070},
		{lado=genD, x=-0.030, y=-0.511, z=0.059},
		{lado=genD, x=-0.030, y=-0.426, z=-0.176},
		{lado=genD, x=-0.030, y=-0.185, z=0.200},
		{lado=genD, x=-0.030, y=-0.460, z=0.272},
		{lado=genD, x=-0.030, y=-0.562, z=0.293},
		{lado=genD, x=-0.030, y=-0.690, z=-0.133},
	}
	for _, dt in ipairs(DENTES_FIXOS) do
		local d = Instance.new("Part", m)
		d.Size = Vector3.new(0.045 * E * EF, 0.08 * E * EF, 0.045 * E * EF)
		d.Material = Enum.Material.SmoothPlastic
		d.Color = CDE
		d.CanCollide = false
		d.Massless = true
		d.Name = "DenteFixo"
		local dw = Instance.new("Weld", d)
		dw.Part0 = dt.lado
		dw.Part1 = d
		dw.C0 = CFrame.new(dt.x * E * EF, dt.y * E * EF, dt.z * E * EF)
	end

	return wp, ang, pet
end

local function criarBarraHP(d)
	d.barraHP = nil
	d.barraFill = nil
end

local function atualizarBarraHP(d)
end

local function _atualizarBarraHP_dummy(d)
	if not d.barraHP or not d.barraHP.Parent then return end
	local p = d.hp / d.nivel.hp
	d.barraFill.Size = UDim2.new(p, 0, 1, 0)
	if p > 0.6 then
		d.barraFill.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
	elseif p > 0.3 then
		d.barraFill.BackgroundColor3 = Color3.fromRGB(255, 150, 30)
	else
		d.barraFill.BackgroundColor3 = Color3.fromRGB(255, 255, 30)
	end
end

local _demoAvatarBase = nil
local function _getAvatarBase()
    if _demoAvatarBase then return _demoAvatarBase end
    local mdl
    local ok = pcall(function()
        mdl = game:GetService("Players"):CreateHumanoidModelFromUserId(10037871581)
    end)
    if ok and mdl then
        local an = mdl:FindFirstChild("Animate")
        if an then an.Disabled = true end
        mdl.Parent = nil
        _demoAvatarBase = mdl
    end
    return _demoAvatarBase
end

local function criarDemogorgon(pos, idx)
    local nv = NIVEIS[idx]
    local E = nv.escala
    local EC = _G.LabEscalaCab or 1.3
    local CP = nv.cor
    local CPD = nv.cor
    local CG = Color3.fromRGB(85, 8, 8)
    local CDE = Color3.fromRGB(245, 230, 195)
    local CGR = Color3.fromRGB(15, 10, 8)
    local MAT = Enum.Material.Slate

    local base = _getAvatarBase()
    if not base then
        warn("[DEMO] avatar base indisponivel (ID 10037871581)")
        return nil
    end
    local m = base:Clone()
    m.Name = "Demogorgon_" .. nv.nome

    local hum = m:FindFirstChildOfClass("Humanoid")
    local hrp = m:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then m:Destroy() return nil end
    local scAnim = m:FindFirstChild("Animate")
    if scAnim then scAnim.Disabled = true end

    local scaleVec = Vector3.new(0.75 * E, 1.5 * E, 0.75 * E)
    for _, obj in ipairs(m:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.Size = obj.Size * scaleVec
        elseif obj:IsA("Motor6D") or obj:IsA("Weld") or obj:IsA("Motor") then
            pcall(function()
                obj.C0 = CFrame.new(obj.C0.Position * scaleVec) * obj.C0.Rotation
                obj.C1 = CFrame.new(obj.C1.Position * scaleVec) * obj.C1.Rotation
            end)
        end
    end

    hum.MaxHealth = nv.hp
    hum.Health = nv.hp
    hum.WalkSpeed = nv.velocidade * 0.3
    hum.JumpPower = 90
    hum.AutoRotate = true
    hum.BreakJointsOnDeath = false
    m.PrimaryPart = hrp
    m.Parent = workspace
    pcall(function() m:PivotTo(CFrame.new(pos + Vector3.new(0, 3 * E, 0))) end)

    local avatarHead = m:FindFirstChild("Head")
    local ts = m:FindFirstChild("Torso") or m:FindFirstChild("UpperTorso")
    local maoE = m:FindFirstChild("Left Arm") or m:FindFirstChild("LeftHand")
    local maoD = m:FindFirstChild("Right Arm") or m:FindFirstChild("RightHand")

    if avatarHead then
        avatarHead.Transparency = 1
        for _, ch in ipairs(avatarHead:GetChildren()) do
            if ch:IsA("Decal") or ch:IsA("Texture") then ch.Transparency = 1 end
        end
    end

    local EFlor = E * (_G.LabHeadBig or 1.6)
    local cabSize = Vector3.new(1.0 * EFlor * EC, 1.0 * EFlor * EC, 1.2 * EFlor * EC)
    local cab = Instance.new("Part", m)
    cab.Name = "CabecaDemo"
    cab.Size = cabSize
    cab.Material = MAT
    cab.Color = CP
    cab.CanCollide = false
    cab.Massless = true
    cab.Shape = Enum.PartType.Ball
    if avatarHead then cab.CFrame = avatarHead.CFrame end
    local wcab = Instance.new("WeldConstraint", cab)
    wcab.Part0 = avatarHead
    wcab.Part1 = cab

    local bb = Instance.new("BillboardGui", cab)
    bb.Name = "TagDemo"
    bb.Size = UDim2.new(0, 190, 0, 46)
    bb.StudsOffset = Vector3.new(0, cabSize.Y * 1.6 + 1.2, 0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = 220
    local lbl = Instance.new("TextLabel", bb)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextScaled = true
    lbl.TextColor3 = Color3.fromRGB(225, 35, 35)
    lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
    lbl.TextStrokeTransparency = 0.25
    lbl.Text = nv.nome
    for _, acc in ipairs(m:GetChildren()) do
        if acc:IsA("Accessory") then
            local at = acc.AccessoryType
            local hnd = acc:FindFirstChildWhichIsA("BasePart")
            if hnd and (at == Enum.AccessoryType.Hat or at == Enum.AccessoryType.Hair or at == Enum.AccessoryType.Face) then
                hnd.Transparency = 1
            end
        end
    end

	local cabFrente = Instance.new("Part", m)
	cabFrente.Name = "HeadFrente"
	cabFrente.Size = Vector3.new(1.0 * EFlor * EC, 1.0 * EFlor * EC, 0.6 * EFlor * EC)
	cabFrente.Material = Enum.Material.SmoothPlastic
	cabFrente.Color = Color3.fromRGB(85, 8, 8)
	cabFrente.CanCollide = false
	cabFrente.Massless = true
	cabFrente.Shape = Enum.PartType.Ball
	local wcabF = Instance.new("Weld", cabFrente)
	wcabF.Part0 = cab
	wcabF.Part1 = cabFrente
	wcabF.C0 = CFrame.new(0, 0, -0.3 * EFlor * EC)

	local nAneis = _G.LabAneisDentes or 1
	local CDE_dentes = Color3.fromRGB(245, 230, 195)
	for a = 1, nAneis do
		local pctR = 1 - (a - 1) * 0.08
		local raio = 0.45 * EFlor * EC * pctR
		local zPos = -0.15 * EFlor * EC - (a - 1) * 0.04 * EFlor * EC
		local nDentesAnel = math.max(8, math.floor(14 * pctR))
		for di = 1, nDentesAnel do
			local angD = (di - 1) * (math.pi * 2 / nDentesAnel)
			local dente = Instance.new("Part", m)
			local altura = (0.22 - a * 0.008) * EFlor * EC
			local grossura = (0.07 - a * 0.003) * EFlor * EC
			dente.Size = Vector3.new(grossura, altura, grossura)
			dente.Material = Enum.Material.SmoothPlastic
			dente.Color = CDE_dentes
			dente.CanCollide = false
			dente.Massless = true
			dente.Name = "DenteAnel"
			local mesh = Instance.new("SpecialMesh", dente)
			mesh.MeshType = Enum.MeshType.Wedge
			mesh.Scale = Vector3.new(1, 1, 1)
			local dw = Instance.new("Weld", dente)
			dw.Part0 = cabFrente
			dw.Part1 = dente
			local xD = math.sin(angD) * raio
			local yD = math.cos(angD) * raio
			dw.C0 = CFrame.new(xD, yD, zPos)
				* CFrame.Angles(0, 0, math.atan2(xD, yD) + math.pi)
				* CFrame.Angles(math.rad(-25 - a * 4), 0, 0)
		end
	end

	local petalas = {}
	local nPet = _G.LabQtdPetalas or 4
	local rotFlor = math.rad(_G.LabRotFlor or 0)
	for i = 1, nPet do
		local ang = (i - 1) * (math.pi * 2 / nPet) + rotFlor
		local wp, a, pet = criarPetala(m, cab, ang, EFlor, CPD, CG, CDE)
		table.insert(petalas, {motor = wp, ang = ang, pet = pet})
	end
	for _, pp in ipairs(petalas) do
		local raioF, altF = 0.2, -0.57
		local xF = math.sin(pp.ang) * raioF * EFlor
		local yF = math.cos(pp.ang) * raioF * EFlor
		local baseF = CFrame.new(xF, yF, altF * EFlor) * CFrame.Angles(0, 0, -pp.ang)
		local ajF = CFrame.new(0, -0.35 * EFlor, 0.7 * EFlor) * CFrame.Angles(math.rad(-50), math.rad(90), math.rad(-35))
		pcall(function() pp.motor.C0 = baseF * ajF end)
	end

    local partesFlor = {}
    for _, pr in ipairs(m:GetDescendants()) do
        if pr:IsA("BasePart") and (pr.Name == "HeadFrente" or pr.Name == "DenteAnel" or pr.Name == "GengivaEsq" or pr.Name == "GengivaDir") then
            pr.Transparency = 1
            table.insert(partesFlor, pr)
        end
    end

    for _, mao in ipairs({maoE, maoD}) do
        if mao then
            for gi = 1, 5 do
                local gar = Instance.new("Part", m)
                gar.Name = "Garra"
                gar.Size = Vector3.new(0.26 * E, 1.7 * E, 0.26 * E)
                gar.Material = Enum.Material.SmoothPlastic
                gar.Color = CGR
                gar.CanCollide = false
                gar.Massless = true
                local wg = Instance.new("Weld", gar)
                wg.Part0 = mao
                wg.Part1 = gar
                local aG = math.pi + (gi - 3) * 0.32
                wg.C0 = CFrame.new(math.sin(aG) * 0.33 * E, -mao.Size.Y * 0.5, math.cos(aG) * 0.33 * E) * CFrame.Angles(math.rad(20), 0, 0)
            end
        end
    end

    local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
    local function _carAnim(animId, loop)
        local an = Instance.new("Animation")
        an.AnimationId = "rbxassetid://" .. animId
        local ok, tr = pcall(function() return animator:LoadAnimation(an) end)
        if ok and tr then tr.Looped = loop return tr end
        return nil
    end
    local animAndar = _carAnim("10047132404", true)
    local animCorrer = _carAnim("107901865123042", true)
    local animPular = _carAnim("105416799911737", false)
    if animAndar then pcall(function() animAndar:Play() end) end

    local rug = Instance.new("Sound", ts or hrp)
    rug.Name = "VEC_Rugido"
    rug.SoundId = "rbxassetid://" .. RUGIDO
    rug.Volume = 2.5
    rug.PlaybackSpeed = 0.9 / E
    rug.RollOffMaxDistance = 300

    local function _dummyMotor()
        local p = Instance.new("Part", m)
        p.Transparency = 1
        p.CanCollide = false
        p.Massless = true
        p.Size = Vector3.new(0.05, 0.05, 0.05)
        local mo = Instance.new("Motor6D", p)
        mo.Part0 = hrp
        mo.Part1 = p
        return mo
    end

    local d = {
        model = m, hrp = hrp, torsoInf = ts, coluna = ts, torsoSup = ts, pescoco = cab, cabeca = cab, partesFlor = partesFlor, escalaFlor = EFlor,
        hum = hum, petalas = petalas, bracoUps = {_dummyMotor(), _dummyMotor()}, pernaUps = {_dummyMotor(), _dummyMotor()}, rugido = rug,
        ultimoAtaque = 0, ultimoPasso = 0, faseAndar = math.random() * math.pi * 2,
        atacando = false, estado = "neutro",
        nivel = nv, idxNivel = idx, hp = nv.hp, escala = E,
        wcol = _dummyMotor(), wpe = _dummyMotor(), wts = _dummyMotor(), wcab = _dummyMotor(),
        fome = 0, ultimaRefeicao = tick(), ultimoSono = tick() - math.random(0, 1500),
        dormindo = false, comendo = false, alvoComida = nil,
        ultimaPos = hrp.Position, presoTimer = 0,
        solitario = nv.solitario or false,
        animAndar = animAndar, animCorrer = animCorrer, animPular = animPular,
    }
    criarBarraHP(d)
    return d
end

_G.criarDemogorgonVecna = criarDemogorgon

print("[DEMO] Funcao criarDemogorgon registrada")

local function criarLoboMorto(pos)
	local m = Instance.new("Model", workspace)
	m.Name = "LoboMorto"

	local rotY = math.random() * math.pi * 2

	local corpo = Instance.new("Part", m)
	corpo.Name = "Corpo"
	corpo.Size = Vector3.new(4, 1.4, 1.6)
	corpo.Material = Enum.Material.Fabric
	corpo.Color = Color3.fromRGB(240, 240, 235)
	corpo.Anchored = true
	corpo.CanCollide = false
	corpo.Shape = Enum.PartType.Cylinder
	corpo.CFrame = CFrame.new(pos + Vector3.new(0, 0.7, 0)) * CFrame.Angles(0, rotY, math.rad(90))

	local cab = Instance.new("Part", m)
	cab.Name = "Cabeca"
	cab.Size = Vector3.new(1.4, 1.2, 1.5)
	cab.Material = Enum.Material.Fabric
	cab.Color = Color3.fromRGB(235, 235, 230)
	cab.Anchored = true
	cab.CanCollide = false
	cab.CFrame = corpo.CFrame * CFrame.new(0, 2.3, 0) * CFrame.Angles(0, 0, math.rad(-90))

	local focinho = Instance.new("Part", m)
	focinho.Size = Vector3.new(0.6, 0.6, 1.0)
	focinho.Material = Enum.Material.Fabric
	focinho.Color = Color3.fromRGB(40, 40, 40)
	focinho.Anchored = true
	focinho.CanCollide = false
	focinho.CFrame = cab.CFrame * CFrame.new(0, 0, 1.0)

	for i = 1, 2 do
		local orelha = Instance.new("Part", m)
		orelha.Size = Vector3.new(0.3, 0.6, 0.4)
		orelha.Material = Enum.Material.Fabric
		orelha.Color = Color3.fromRGB(220, 220, 215)
		orelha.Anchored = true
		orelha.CanCollide = false
		local offset = (i == 1) and -0.4 or 0.4
		orelha.CFrame = cab.CFrame * CFrame.new(offset, 0.7, -0.3) * CFrame.Angles(math.rad(-15), 0, 0)
	end

	local sangueMain = Instance.new("Part", m)
	sangueMain.Name = "Sangue"
	sangueMain.Size = Vector3.new(7, 0.05, 5.5)
	sangueMain.Material = Enum.Material.Glass
	sangueMain.Color = Color3.fromRGB(95, 5, 5)
	sangueMain.Position = pos + Vector3.new(0, 0.03, 0)
	sangueMain.Anchored = true
	sangueMain.CanCollide = false
	sangueMain.Transparency = 0.1
	sangueMain.Shape = Enum.PartType.Cylinder
	sangueMain.CFrame = CFrame.new(sangueMain.Position) * CFrame.Angles(0, rotY, math.rad(90))

	for i = 1, 5 do
		local mancha = Instance.new("Part", m)
		local sz = math.random(15, 25) / 10
		mancha.Size = Vector3.new(sz, 0.04, sz)
		mancha.Material = Enum.Material.Glass
		mancha.Color = Color3.fromRGB(80, 3, 3)
		mancha.Anchored = true
		mancha.CanCollide = false
		mancha.Transparency = 0.15
		mancha.Shape = Enum.PartType.Cylinder
		local off = Vector3.new(math.random(-30, 30) / 10, 0.025, math.random(-30, 30) / 10)
		mancha.CFrame = CFrame.new(pos + off) * CFrame.Angles(0, math.random() * math.pi * 2, math.rad(90))
	end

	for i = 1, 4 do
		local perna = Instance.new("Part", m)
		perna.Size = Vector3.new(0.4, 1.4, 0.4)
		perna.Material = Enum.Material.Fabric
		perna.Color = Color3.fromRGB(230, 230, 225)
		perna.Anchored = true
		perna.CanCollide = false
		local offX = (i <= 2) and -1.2 or 1.2
		local offZ = (i % 2 == 0) and 0.8 or -0.8
		perna.CFrame = corpo.CFrame * CFrame.new(0, offX, offZ) * CFrame.Angles(math.rad(90), 0, math.rad(20))
	end

	for i = 1, 4 do
		local pata = Instance.new("Part", m)
		pata.Size = Vector3.new(0.45, 0.3, 0.45)
		pata.Material = Enum.Material.Fabric
		pata.Color = Color3.fromRGB(30, 30, 30)
		pata.Anchored = true
		pata.CanCollide = false
		local offX = (i <= 2) and -1.2 or 1.2
		local offZ = (i % 2 == 0) and 0.8 or -0.8
		pata.CFrame = corpo.CFrame * CFrame.new(-1.4, offX, offZ) * CFrame.Angles(math.rad(90), 0, math.rad(20))
	end

	local rabo = Instance.new("Part", m)
	rabo.Size = Vector3.new(2, 0.5, 0.5)
	rabo.Material = Enum.Material.Fabric
	rabo.Color = Color3.fromRGB(225, 225, 220)
	rabo.Anchored = true
	rabo.CanCollide = false
	rabo.CFrame = corpo.CFrame * CFrame.new(0, -2.5, 0.5) * CFrame.Angles(0, 0, math.rad(15))

	m.PrimaryPart = corpo
	return {model = m, pos = pos, ocupado = false}
end

_G.criarLoboMortoVecna = criarLoboMorto

_G.carroQueimadoRefVecna = nil
_G.fogueirasCarroVecna = {}
_G.gravetosNoChaoVecna = {}
local function criarCarroQueimado(pos)
	if _G.carroQueimadoRefVecna and _G.carroQueimadoRefVecna.Parent then _G.carroQueimadoRefVecna:Destroy() end
	local m = Instance.new("Model", workspace)
	m.Name = "CarroQueimado"

	local rotY = math.random() * math.pi * 2

	local chassi = Instance.new("Part", m)
	chassi.Name = "Chassi"
	chassi.Size = Vector3.new(7, 1.6, 3.5)
	chassi.Material = Enum.Material.CorrodedMetal
	chassi.Color = Color3.fromRGB(50, 45, 40)
	chassi.Anchored = true
	chassi.CanCollide = false
	chassi.CFrame = CFrame.new(pos + Vector3.new(0, 1.5, 0)) * CFrame.Angles(0, rotY, math.rad(180))

	local teto = Instance.new("Part", m)
	teto.Size = Vector3.new(5, 0.3, 3)
	teto.Material = Enum.Material.CorrodedMetal
	teto.Color = Color3.fromRGB(25, 20, 18)
	teto.Anchored = true
	teto.CanCollide = false
	teto.CFrame = chassi.CFrame * CFrame.new(0, 1.0, 0)

	local cabine = Instance.new("Part", m)
	cabine.Size = Vector3.new(4, 1.4, 3.3)
	cabine.Material = Enum.Material.Glass
	cabine.Color = Color3.fromRGB(15, 15, 20)
	cabine.Transparency = 0.4
	cabine.Anchored = true
	cabine.CanCollide = false
	cabine.CFrame = chassi.CFrame * CFrame.new(0.5, -0.3, 0)

	for i = 1, 4 do
		local vidro = Instance.new("Part", m)
		vidro.Size = Vector3.new(2.5, 1.2, 0.1)
		vidro.Material = Enum.Material.Glass
		vidro.Color = Color3.fromRGB(80, 80, 90)
		vidro.Transparency = 0.5
		vidro.Anchored = true
		vidro.CanCollide = false
		local lados = {
			chassi.CFrame * CFrame.new(2.2, -0.3, 0) * CFrame.Angles(0, math.rad(90), 0),
			chassi.CFrame * CFrame.new(-2.2, -0.3, 0) * CFrame.Angles(0, math.rad(90), 0),
			chassi.CFrame * CFrame.new(0, -0.3, 1.7) * CFrame.Angles(0, 0, 0),
			chassi.CFrame * CFrame.new(0, -0.3, -1.7) * CFrame.Angles(0, 0, 0),
		}
		vidro.CFrame = lados[i]
		local txt = Instance.new("Texture", vidro)
		txt.Texture = "rbxassetid://1268322547"
		txt.Face = Enum.NormalId.Front
		txt.Transparency = 0.3
		txt.StudsPerTileU = 3
		txt.StudsPerTileV = 3
	end

	for i = 1, 4 do
		local roda = Instance.new("Part", m)
		roda.Size = Vector3.new(1.2, 1.2, 0.6)
		roda.Material = Enum.Material.Rubber
		roda.Color = Color3.fromRGB(20, 20, 20)
		roda.Anchored = true
		roda.CanCollide = false
		roda.Shape = Enum.PartType.Cylinder
		local offX = (i <= 2) and -2.5 or 2.5
		local offZ = (i % 2 == 0) and 1.8 or -1.8
		roda.CFrame = chassi.CFrame * CFrame.new(offX, -1.5, offZ) * CFrame.Angles(0, 0, math.rad(90))
	end

	local farois = {}
	for i = 1, 2 do
		local farol = Instance.new("Part", m)
		farol.Name = "Farol" .. i
		farol.Size = Vector3.new(0.3, 0.6, 0.6)
		farol.Material = Enum.Material.Neon
		farol.Color = Color3.fromRGB(255, 255, 200)
		farol.Anchored = true
		farol.CanCollide = false
		local off = (i == 1) and -1 or 1
		farol.CFrame = chassi.CFrame * CFrame.new(3.4, -0.6, off)
		local luz = Instance.new("PointLight", farol)
		luz.Color = Color3.fromRGB(255, 255, 180)
		luz.Brightness = 4
		luz.Range = 25
		farois[i] = {part = farol, luz = luz}
	end

	task.spawn(function()
		while m.Parent do
			task.wait(math.random(2, 8) / 10)
			for _, f in ipairs(farois) do
				if f.part and f.part.Parent then
					local on = math.random() > 0.3
					f.luz.Enabled = on
					f.part.Material = on and Enum.Material.Neon or Enum.Material.CorrodedMetal
					f.part.Color = on and Color3.fromRGB(255, 255, 200) or Color3.fromRGB(80, 75, 60)
				end
			end
		end
	end)

	for i = 1, 5 do
		local fogo = Instance.new("Part", m)
		fogo.Name = "Fogo"
		fogo.Size = Vector3.new(1, 1, 1)
		fogo.Transparency = 1
		fogo.Anchored = true
		fogo.CanCollide = false
		local offX = math.random(-25, 25) / 10
		local offY = math.random(0, 15) / 10
		local offZ = math.random(-15, 15) / 10
		fogo.CFrame = chassi.CFrame * CFrame.new(offX, offY, offZ)

		local fire = Instance.new("Fire", fogo)
		fire.Color = Color3.fromRGB(255, 100, 0)
		fire.SecondaryColor = Color3.fromRGB(255, 200, 0)
		fire.Size = math.random(8, 14)
		fire.Heat = 20

		local luzFogo = Instance.new("PointLight", fogo)
		luzFogo.Color = Color3.fromRGB(255, 120, 30)
		luzFogo.Brightness = 4
		luzFogo.Range = 18

		table.insert(_G.fogueirasCarroVecna, fogo)
	end

	for i = 1, 3 do
		local emit = Instance.new("Part", m)
		emit.Size = Vector3.new(0.5, 0.5, 0.5)
		emit.Transparency = 1
		emit.Anchored = true
		emit.CanCollide = false
		emit.CFrame = chassi.CFrame * CFrame.new(math.random(-30, 30) / 10, 2, math.random(-15, 15) / 10)

		local fumaca = Instance.new("ParticleEmitter", emit)
		fumaca.Texture = "rbxasset://textures/particles/smoke_main.dds"
		fumaca.Rate = 25
		fumaca.Lifetime = NumberRange.new(3, 6)
		fumaca.Speed = NumberRange.new(2, 5)
		fumaca.SpreadAngle = Vector2.new(20, 20)
		fumaca.Color = ColorSequence.new(Color3.fromRGB(20, 20, 20))
		fumaca.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 8),
		})
		fumaca.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.3),
			NumberSequenceKeypoint.new(1, 1),
		})
		fumaca.Acceleration = Vector3.new(0, 3, 0)
		fumaca.LightEmission = 0
	end

	local somFogo = Instance.new("Sound", chassi)
	somFogo.SoundId = "rbxassetid://2814354129"
	somFogo.Volume = 1.5
	somFogo.Looped = true
	somFogo.RollOffMaxDistance = 80
	pcall(function() somFogo:Play() end)

	m.PrimaryPart = chassi
	pcall(function() m:ScaleTo(1.8) end)
	_G.carroQueimadoRefVecna = m
	return m
end

local function criarGravetos(centro)
	for _, g in pairs(_G.gravetosNoChaoVecna) do
		if g and g.Parent then g:Destroy() end
	end
	_G.gravetosNoChaoVecna = {}

	for i = 1, 15 do
		local ang = math.random() * math.pi * 2
		local dist = math.random(30, 250)
		local origemRay = centro + Vector3.new(math.cos(ang) * dist, 200, math.sin(ang) * dist)
		local ray = Ray.new(origemRay, Vector3.new(0, -2000, 0))
		local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {player.Character})
		if hit and hitPos then
			local gv = Instance.new("Part", workspace)
			gv.Name = "GravetoVecna"
			gv.Size = Vector3.new(2.5, 0.25, 0.3)
			gv.Material = Enum.Material.Wood
			gv.Color = Color3.fromRGB(60, 40, 25)
			gv.Anchored = true
			gv.CanCollide = false
			gv.CFrame = CFrame.new(hitPos + Vector3.new(0, 0.15, 0)) * CFrame.Angles(0, math.random() * math.pi * 2, math.rad(math.random(-5, 5)))

			local cd = Instance.new("ClickDetector", gv)
			cd.MaxActivationDistance = 12
			cd.MouseClick:Connect(function(plr)
				if plr == player then
					local tool = Instance.new("Tool")
					tool.Name = "Graveto"
					tool.RequiresHandle = true
					tool.CanBeDropped = true

					local handle = Instance.new("Part")
					handle.Name = "Handle"
					handle.Size = Vector3.new(2.5, 0.25, 0.3)
					handle.Material = Enum.Material.Wood
					handle.Color = Color3.fromRGB(60, 40, 25)
					handle.CanCollide = false
					handle.Massless = true
					handle.Parent = tool

					tool:SetAttribute("Acesa", false)
					tool.Parent = player.Backpack

					gv:Destroy()
					for idx, gg in pairs(_G.gravetosNoChaoVecna) do
						if gg == gv then table.remove(_G.gravetosNoChaoVecna, idx) break end
					end
				end
			end)

			table.insert(_G.gravetosNoChaoVecna, gv)
		end
	end
	print("[VECNA] " .. #_G.gravetosNoChaoVecna .. " gravetos espalhados")
end

task.spawn(function()
	while true do
		task.wait(0.3)
		if _G.vecnaMundoAtivoVecna and player.Character then
			local toolGrav = player.Character:FindFirstChild("Graveto")
			if toolGrav and toolGrav:GetAttribute("Acesa") == false then
				local handle = toolGrav:FindFirstChild("Handle")
				if handle then
					for _, fog in pairs(_G.fogueirasCarroVecna) do
						if fog and fog.Parent then
							if (handle.Position - fog.Position).Magnitude < 8 then
								toolGrav:SetAttribute("Acesa", true)
								local pontaFogo = Instance.new("Attachment", handle)
								pontaFogo.Position = Vector3.new(1.2, 0, 0)
								pontaFogo.Name = "PontaFogo"
								local fire = Instance.new("Fire", pontaFogo)
								fire.Color = Color3.fromRGB(255, 100, 0)
								fire.SecondaryColor = Color3.fromRGB(255, 220, 50)
								fire.Size = 6
								fire.Heat = 15
								local luz = Instance.new("PointLight", pontaFogo)
								luz.Color = Color3.fromRGB(255, 140, 30)
								luz.Brightness = 3
								luz.Range = 18
								local s = Instance.new("Sound", handle)
								s.SoundId = "rbxassetid://2814354129"
								s.Volume = 1
								pcall(function() s:Play() end)
								Debris:AddItem(s, 3)
								toolGrav.Name = "Tocha"
								print("[VECNA] Graveto acendeu virou Tocha!")
								break
							end
						end
					end
				end
			end
		end
	end
end)

task.spawn(function()
	while true do
		task.wait(0.2)
		if _G.vecnaMundoAtivoVecna and player.Character then
			local tocha = player.Character:FindFirstChild("Tocha")
			if tocha and tocha:GetAttribute("Acesa") then
				local handle = tocha:FindFirstChild("Handle")
				if handle then
					local posTocha = handle.Position
					if _G.demobats then
						for _, d in pairs(_G.demobats) do
							if d.model and d.model.Parent and not d.morto then
								local pp = d.model.PrimaryPart
								if pp and (pp.Position - posTocha).Magnitude < 8 then
									d.morto = true
									d.queimando = true
									local fire = Instance.new("Fire", pp)
									fire.Size = 4
									fire.Color = Color3.fromRGB(255, 100, 0)
									task.delay(2, function() if d.model and d.model.Parent then d.model:Destroy() end end)
								end
							end
						end
					end
					for _, d in pairs(demogorgons) do
						if d.model and d.model.Parent and d.hrp and not d.fugindoTocha then
							local dist = (d.hrp.Position - posTocha).Magnitude
							if dist < 25 then
								d.fugindoTocha = true
								pcall(function() d.rugido:Play() end)
								local dir = (d.hrp.Position - posTocha).Unit
								local destino = d.hrp.Position + dir * 200
								if not d.quadrupede then entrarQuad(d) end
								d.hum.WalkSpeed = d.nivel.velocidade * 2.5
								d.hum:MoveTo(Vector3.new(destino.X, d.hrp.Position.Y, destino.Z))
								task.delay(8, function()
									d.fugindoTocha = false
									if d.hum then d.hum.WalkSpeed = d.nivel.velocidade * 1.3 end
								end)
							end
						end
					end
				end
			end
		end
	end
end)

print("[DEMO] Funcao criarLoboMorto registrada")
print("[DEMO] Sistema basico carregado. Aguardando ativar mundo invertido...")

_G.criarCarroQueimadoVecna = criarCarroQueimado
_G.criarGravetosVecna = criarGravetos

task.spawn(function()
	while true do
		esperarMundoInvertido()
		task.wait(5)

		local temDemos = false
		for _, d in pairs(demogorgons) do
			if d.model and d.model.Parent then temDemos = true break end
		end
		local temLobos = false
		for _, l in pairs(lobosMortos) do
			if l and l.Parent then temLobos = true break end
		end

		print("[DEMO] Mundo invertido ativo! Verificando spawn... temDemos=" .. tostring(temDemos) .. " temLobos=" .. tostring(temLobos))

		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp then
			local centroMapa = hrp.Position

			if not temLobos then
				lobosMortos = {}
				for i = 1, 7 do
					local ang = math.random() * math.pi * 2
					local dist = math.random(80, 400)
					local origemRay = centroMapa + Vector3.new(math.cos(ang) * dist, 200, math.sin(ang) * dist)
					local ray = Ray.new(origemRay, Vector3.new(0, -2000, 0))
					local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {char})
					if hit and hitPos then
						local lobo = criarLoboMorto(hitPos + Vector3.new(0, 0.5, 0))
						table.insert(lobosMortos, lobo)
					end
				end
				print("[DEMO] " .. #lobosMortos .. " lobos mortos spawnados")

				do
					local ang = math.random() * math.pi * 2
					local dist = math.random(60, 120)
					local origemRay = centroMapa + Vector3.new(math.cos(ang) * dist, 200, math.sin(ang) * dist)
					local ray = Ray.new(origemRay, Vector3.new(0, -2000, 0))
					local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {char})
					if hit and hitPos then
						_G.fogueirasCarroVecna = {}
						_G.criarCarroQueimadoVecna(hitPos + Vector3.new(0, 0.5, 0))
						print("[VECNA] Carro queimado spawnado!")
					end
				end

				_G.criarGravetosVecna(centroMapa)
			end

			if not temDemos then
				demogorgons = {}
				_G.demogorgonsListaVecna = demogorgons
				for idx, nivel in ipairs(NIVEIS) do
					for q = 1, nivel.quantidade do
						local ang = math.random() * math.pi * 2
						local dist = math.random(150, 600)
						local origemRay = centroMapa + Vector3.new(math.cos(ang) * dist, 200, math.sin(ang) * dist)
						local ray = Ray.new(origemRay, Vector3.new(0, -2000, 0))
						local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {char})
						if hit and hitPos then
							local pos = hitPos + Vector3.new(0, 2, 0)
							local ok, d = pcall(criarDemogorgon, pos, idx)
							if ok and d then
								table.insert(demogorgons, d)
							end
						end
						task.wait(0.1)
					end
				end
				print("[DEMO] " .. #demogorgons .. " demogorgons spawnados (de 25 esperados)")
			end
			sistemaDemoAtivo = true
		end

		while _G.vecnaMundoAtivoVecna do task.wait(2) end
		for _, d in pairs(demogorgons) do
			if d.model and d.model.Parent then d.model:Destroy() end
		end
		demogorgons = {}
		_G.demogorgonsListaVecna = demogorgons
		for _, l in pairs(lobosMortos) do
			if l and l.model and l.model.Parent then l.model:Destroy() end
		end
		lobosMortos = {}
		if _G.carroQueimadoRefVecna and _G.carroQueimadoRefVecna.Parent then _G.carroQueimadoRefVecna:Destroy() end
		_G.carroQueimadoRefVecna = nil
		_G.fogueirasCarroVecna = {}
		for _, g in pairs(_G.gravetosNoChaoVecna) do
			if g and g.Parent then g:Destroy() end
		end
		_G.gravetosNoChaoVecna = {}
		if player.Backpack then
			local t = player.Backpack:FindFirstChild("Tocha") or player.Backpack:FindFirstChild("Graveto")
			if t then t:Destroy() end
		end
		if player.Character then
			local t = player.Character:FindFirstChild("Tocha") or player.Character:FindFirstChild("Graveto")
			if t then t:Destroy() end
		end
		sistemaDemoAtivo = false
		print("[DEMO] Mundo desativado - criaturas limpas, aguardando nova entrada...")
	end
end)

local function abrirFlor(d, int)
	if not d or not d.petalas then return end
	local E = d.escalaFlor or d.escala
	for _, p in ipairs(d.petalas) do
		local x = math.sin(p.ang) * 0.28 * E
		local y = math.cos(p.ang) * 0.28 * E
		local baseC0 = CFrame.new(x, y, -0.65 * E) * CFrame.Angles(0, 0, -p.ang)
		local ajuste = CFrame.new(PETALA_POS_X * E, PETALA_POS_Y * E, PETALA_POS_Z * E)
			* CFrame.Angles(PETALA_ROT_X, PETALA_ROT_Y, PETALA_ROT_Z)
		TweenService:Create(p.motor, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {C0 = baseC0 * ajuste}):Play()
	end
	if d.partesFlor then
		for _, pr in ipairs(d.partesFlor) do
			pcall(function() pr.Transparency = 0 end)
		end
	end
end

local function fecharFlor(d)
	if not d or not d.petalas then return end
	local E = d.escalaFlor or d.escala
	for _, p in ipairs(d.petalas) do
		local raio = _G.LabFechRaio or 0.2
		local alt = _G.LabFechAltura or -0.57
		local invX = _G.LabFechInvX or 1
		local invY = _G.LabFechInvY or 1
		local invZ = _G.LabFechInvZ or 1
		local x = math.sin(p.ang) * raio * E * invX
		local y = math.cos(p.ang) * raio * E * invY
		local baseC0 = CFrame.new(x, y, alt * E * invZ) * CFrame.Angles(0, 0, -p.ang)
		local rotX = math.rad(_G.LabFechRotX or -50)
		local rotY = math.rad(_G.LabFechRotY or 90)
		local rotZ = math.rad(_G.LabFechRotZ or -35)
		local ordem = _G.LabFechOrdem or 1
		local rCF
		if ordem == 1 then rCF = CFrame.Angles(rotX, rotY, rotZ)
		elseif ordem == 2 then rCF = CFrame.Angles(0, 0, rotZ) * CFrame.Angles(0, rotY, 0) * CFrame.Angles(rotX, 0, 0)
		else rCF = CFrame.Angles(0, rotY, 0) * CFrame.Angles(rotX, 0, 0) * CFrame.Angles(0, 0, rotZ) end
		local ajuste = CFrame.new((_G.LabFechPosX or 0) * E, (_G.LabFechPosY or -0.35) * E, (_G.LabFechPosZ or 0.7) * E) * rCF
		TweenService:Create(p.motor, TweenInfo.new(0.6, Enum.EasingStyle.Quad), {C0 = baseC0 * ajuste}):Play()
	end
	if d.partesFlor then
		for _, pr in ipairs(d.partesFlor) do
			pcall(function() TweenService:Create(pr, TweenInfo.new(0.3), {Transparency = 1}):Play() end)
		end
	end
end

local function pernasParado(d)
	local E = d.escala
	pcall(function()
		TweenService:Create(d.pernaUps[1], TweenInfo.new(0.3), {C0 = CFrame.new(-0.5 * E, -0.5 * E, 0)}):Play()
		TweenService:Create(d.pernaUps[2], TweenInfo.new(0.3), {C0 = CFrame.new(0.5 * E, -0.5 * E, 0)}):Play()
	end)
end

local function entrarQuad(d)
	if d.quadrupede then return end
	d.quadrupede = true
	d.hum.WalkSpeed = d.nivel.velocidade * 1.3
	if d.animAndar then pcall(function() d.animAndar:Stop() end) end
	if d.animCorrer then pcall(function() d.animCorrer:Play() end) end
end

local function sairQuad(d)
	if not d.quadrupede then return end
	d.quadrupede = false
	d.hum.WalkSpeed = d.nivel.velocidade * 0.3
	if d.animCorrer then pcall(function() d.animCorrer:Stop() end) end
	if d.animAndar then pcall(function() d.animAndar:Play() end) end
end

local function deitar(d)
	if d.deitado then return end
	d.deitado = true
	if d.animAndar then pcall(function() d.animAndar:Stop() end) end
	if d.animCorrer then pcall(function() d.animCorrer:Stop() end) end
	d.hum.WalkSpeed = 0
	fecharFlor(d)
end

local function levantar(d)
	if not d.deitado then return end
	d.deitado = false
	d.quadrupede = false
	d.hum.WalkSpeed = d.nivel.velocidade * 0.3
	if d.animCorrer then pcall(function() d.animCorrer:Stop() end) end
	if d.animAndar then pcall(function() d.animAndar:Play() end) end
end

local function tocarRugido(d)
	pcall(function() d.rugido:Play() end)
end

local predacaoAtiva = false
local SONS_MORDIDA = {"74777430103155","111446469431477","126131044882568","133617081071167","114119591135482","106940082335859","117956774320656","105445051474510"}

local function mortePorDemogorgon()
	local g = Instance.new("ScreenGui", playerGui)
	g.Name = "VEC_MorteDevorado"
	g.IgnoreGuiInset = true
	g.DisplayOrder = 99999
	g.ResetOnSpawn = false
	local f = Instance.new("Frame", g)
	f.Size = UDim2.new(1, 0, 1, 0)
	f.BackgroundColor3 = Color3.new(0, 0, 0)
	f.BackgroundTransparency = 1
	f.BorderSizePixel = 0
	local txt = Instance.new("TextLabel", f)
	txt.Size = UDim2.new(1, -40, 0, 90)
	txt.Position = UDim2.new(0, 20, 0.42, -45)
	txt.BackgroundTransparency = 1
	txt.Font = Enum.Font.Antique
	txt.TextScaled = true
	txt.TextColor3 = Color3.fromRGB(200, 15, 15)
	txt.TextStrokeColor3 = Color3.fromRGB(40, 0, 0)
	txt.TextStrokeTransparency = 0.2
	txt.TextTransparency = 1
	txt.Text = "Você foi devorado."
	TweenService:Create(f, TweenInfo.new(0.8), {BackgroundTransparency = 0}):Play()
	TweenService:Create(txt, TweenInfo.new(1.2), {TextTransparency = 0}):Play()
	task.delay(1.4, function()
		pcall(function() if _G.desativarMundoVecna then _G.desativarMundoVecna() end end)
	end)
	task.delay(3.6, function()
		pcall(function()
			TweenService:Create(f, TweenInfo.new(0.9), {BackgroundTransparency = 1}):Play()
			TweenService:Create(txt, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
		end)
		task.delay(1, function() pcall(function() g:Destroy() end) end)
	end)
end

local function iniciarPredacao(d)
    if predacaoAtiva or d.predando then return end
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp2 = char and char:FindFirstChild("HumanoidRootPart")
    local cabeca2 = char and char:FindFirstChild("Head")
    if not hum or not hrp2 or hum.Health <= 0 then return end
    if not d.model or not d.model.Parent then return end
    predacaoAtiva = true
    d.predando = true
    d.ultimoPulo = tick()

    task.spawn(function()
        local Debris = game:GetService("Debris")
        local RunService = game:GetService("RunService")

        pcall(function() if d.animCorrer then d.animCorrer:Stop() end end)
        pcall(function() if d.animAndar then d.animAndar:Stop() end end)
        pcall(function() if d.animPular then d.animPular:Play() end end)
        abrirFlor(d, 1.3)
        tocarRugido(d)
        pcall(function()
            local dir = (hrp2.Position - d.hrp.Position)
            dir = (dir.Magnitude > 0) and dir.Unit or Vector3.new(0, 0, -1)
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(1, 1, 1) * 1e6
            bv.Velocity = Vector3.new(dir.X * 35, 45, dir.Z * 35)
            bv.Parent = d.hrp
            Debris:AddItem(bv, 0.35)
        end)
        task.wait(0.4)

        if not (char and char.Parent and hrp2.Parent and hum.Health > 0 and d.model and d.model.Parent) then
            d.predando = false
            predacaoAtiva = false
            pcall(function() fecharFlor(d) end)
            return
        end
        local walkOld = hum.WalkSpeed
        local jumpOld = (hum.JumpPower ~= nil) and hum.JumpPower or 50
        local autoOld = hum.AutoRotate
        hum.WalkSpeed = 0
        pcall(function() hum.JumpPower = 0 end)
        hum.AutoRotate = false
        hum.PlatformStand = true
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, false) end)

        local segPos = Instance.new("BodyPosition")
        segPos.MaxForce = Vector3.new(1, 1, 1) * 1e6
        segPos.D = 600
        segPos.P = 9000
        segPos.Parent = d.hrp
        local segGyro = Instance.new("BodyGyro")
        segGyro.MaxTorque = Vector3.new(1, 1, 1) * 1e6
        segGyro.D = 150
        segGyro.P = 7000
        segGyro.Parent = d.hrp
        pcall(function() d.hum.AutoRotate = false end)

        local camera = workspace.CurrentCamera
        local camTypeOld = camera.CameraType
        local camModeOld = player.CameraMode
        camera.CameraType = Enum.CameraType.Scriptable

        local escondidos = {}
        for _, pp in ipairs(char:GetDescendants()) do
            if pp:IsA("BasePart") then
                escondidos[pp] = pp.LocalTransparencyModifier
                pp.LocalTransparencyModifier = 1
            end
        end

        local shake = 0
        local conexao
        conexao = RunService.RenderStepped:Connect(function()
            if not d.model or not d.model.Parent or not hrp2 or not hrp2.Parent then return end
            for pp in pairs(escondidos) do
                if pp and pp.Parent then pp.LocalTransparencyModifier = 1 end
            end
            local frente = hrp2.CFrame.LookVector
            local alvoPos = hrp2.Position + frente * (2.6 * d.escala) + Vector3.new(0, 0.6 * d.escala, 0)
            segPos.Position = alvoPos
            pcall(function() segGyro.CFrame = CFrame.lookAt(alvoPos, hrp2.Position) end)
            local origem = (cabeca2 and cabeca2.Parent and cabeca2.Position) or (hrp2.Position + Vector3.new(0, 1.5, 0))
            local alvoCam = (d.cabeca and d.cabeca.Parent and d.cabeca.Position) or alvoPos
            local cf = CFrame.lookAt(origem, alvoCam)
            if shake > 0 then
                cf = cf * CFrame.new((math.random() - 0.5) * shake, (math.random() - 0.5) * shake, 0)
                shake = math.max(0, shake - 0.05)
            end
            pcall(function() camera.CFrame = cf end)
        end)

        local gui = Instance.new("ScreenGui")
        gui.Name = "PredacaoGui"
        gui.IgnoreGuiInset = true
        gui.ResetOnSpawn = false
        gui.DisplayOrder = 9999
        gui.Parent = playerGui
        local sangue = Instance.new("Frame")
        sangue.Size = UDim2.new(1, 0, 1, 0)
        sangue.BorderSizePixel = 0
        sangue.BackgroundColor3 = Color3.fromRGB(130, 0, 0)
        sangue.BackgroundTransparency = 1
        sangue.ZIndex = 1
        sangue.Parent = gui
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 260, 0, 74)
        btn.Position = UDim2.new(0.5, -130, 0.8, 0)
        btn.BackgroundColor3 = Color3.fromRGB(170, 20, 20)
        btn.TextColor3 = Color3.new(1, 1, 1)
        btn.Font = Enum.Font.GothamBold
        btn.TextScaled = true
        btn.BorderSizePixel = 0
        btn.Text = "SE SOLTE!"
        btn.ZIndex = 5
        btn.Parent = gui
        Instance.new("UICorner", btn)
        local prog = 0
        local connBtn = btn.MouseButton1Down:Connect(function()
            prog = math.min(100, prog + 7)
        end)

        local function criarArranhao()
            local baseX = math.random(20, 75) / 100
            local baseY = math.random(20, 60) / 100
            local rot = math.random(-40, 40)
            local comp = math.random(150, 280)
            for k = 1, 3 do
                local risco = Instance.new("Frame")
                risco.AnchorPoint = Vector2.new(0.5, 0.5)
                risco.Position = UDim2.new(baseX + (k - 2) * 0.018, 0, baseY + (k - 2) * 0.022, 0)
                risco.Size = UDim2.new(0, 6, 0, comp)
                risco.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                risco.BorderSizePixel = 0
                risco.Rotation = rot
                risco.ZIndex = 3
                risco.Parent = gui
                Instance.new("UICorner", risco)
                pcall(function() TweenService:Create(risco, TweenInfo.new(2, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play() end)
                game:GetService("Debris"):AddItem(risco, 2.1)
            end
        end
        criarArranhao()

        local escapou = false
        while true do
            if not d.model or not d.model.Parent or d.hp <= 0 then break end
            if not hrp2.Parent or hum.Health <= 0 then break end
            if prog >= 100 then escapou = true break end

            abrirFlor(d, 1.3)
            criarArranhao()
            shake = 0.45
            pcall(function()
                local sm = Instance.new("Sound", d.cabeca or d.hrp)
                sm.Name = "VEC_Mordida"
                sm.SoundId = "rbxassetid://" .. SONS_MORDIDA[math.random(1, #SONS_MORDIDA)]
                sm.Volume = 3
                sm:Play()
                game:GetService("Debris"):AddItem(sm, 3)
            end)
            pcall(function() hum:TakeDamage(d.nivel.dano * 0.12) end)
            tocarRugido(d)
            pcall(function() TweenService:Create(sangue, TweenInfo.new(0.12), {BackgroundTransparency = 0.4}):Play() end)
            task.wait(0.2)
            pcall(function() fecharFlor(d) end)
            pcall(function() TweenService:Create(sangue, TweenInfo.new(0.55), {BackgroundTransparency = 0.82}):Play() end)
            btn.Text = "SE SOLTE!  " .. math.floor(prog) .. "%"
            prog = math.max(0, prog - 2)
            task.wait(0.45)
        end

        if conexao then conexao:Disconnect() end
        for pp, v in pairs(escondidos) do
            pcall(function() pp.LocalTransparencyModifier = v or 0 end)
        end
        if connBtn then connBtn:Disconnect() end
        pcall(function()
            camera.CameraType = camTypeOld or Enum.CameraType.Custom
            player.CameraMode = camModeOld or Enum.CameraMode.Classic
        end)
        if hum and hum.Parent then
            hum.PlatformStand = false
            hum.AutoRotate = autoOld
            hum.WalkSpeed = (walkOld and walkOld > 0) and walkOld or 16
            pcall(function() hum.JumpPower = (jumpOld and jumpOld > 0) and jumpOld or 50 end)
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true) end)
        end
        if segPos then segPos:Destroy() end
        if segGyro then segGyro:Destroy() end
        pcall(function() d.hum.AutoRotate = true end)
        pcall(function() fecharFlor(d) end)
        if gui then
            pcall(function() TweenService:Create(sangue, TweenInfo.new(1.8), {BackgroundTransparency = 1}):Play() end)
            btn.Visible = false
            task.delay(2, function() if gui and gui.Parent then gui:Destroy() end end)
        end
        d.predando = false
        predacaoAtiva = false
        if hum and hum.Health <= 0 then
            mortePorDemogorgon()
        end
    end)
end

local function farejarSom(d)
	if not d.cabeca then return end
	local s = Instance.new("Sound", d.cabeca)
	s.SoundId = "rbxassetid://9069546509"
	s.Volume = 0.6
	s.PlaybackSpeed = 1.8
	pcall(function() s:Play() end)
	Debris:AddItem(s, 1)
end

local function poseComer(d)
	local E = d.escala
	pcall(function()
		TweenService:Create(d.wcol, TweenInfo.new(0.4), {C0 = CFrame.new(0, 0.6 * E, 0) * CFrame.Angles(math.rad(-30), 0, 0)}):Play()
		TweenService:Create(d.wpe, TweenInfo.new(0.4), {C0 = CFrame.new(0, 1 * E, -0.3 * E) * CFrame.Angles(math.rad(60), 0, 0)}):Play()
	end)
	d.hum.WalkSpeed = 0
end

local function criarCarcaca(d)
	if not d.model or not d.model.Parent then return nil end
	local pos = d.hrp.Position
	local m = Instance.new("Model", workspace)
	m.Name = "CarcacaDemo_" .. d.nivel.nome
	local corpo = Instance.new("Part", m)
	corpo.Name = "Corpo"
	corpo.Size = Vector3.new(5 * d.escala, 2 * d.escala, 2.5 * d.escala)
	corpo.Material = Enum.Material.Slate
	corpo.Color = Color3.fromRGB(60, 25, 25)
	corpo.Position = pos + Vector3.new(0, 1 * d.escala, 0)
	corpo.CFrame = CFrame.new(corpo.Position) * CFrame.Angles(0, math.random() * math.pi * 2, math.rad(85))
	corpo.Shape = Enum.PartType.Cylinder
	corpo.Anchored = true
	corpo.CanCollide = false
	local sangue = Instance.new("Part", m)
	sangue.Size = Vector3.new(8 * d.escala, 0.1, 8 * d.escala)
	sangue.Material = Enum.Material.SmoothPlastic
	sangue.Color = Color3.fromRGB(70, 5, 5)
	sangue.Position = pos + Vector3.new(0, 0.05, 0)
	sangue.Anchored = true
	sangue.CanCollide = false
	sangue.Transparency = 0.2
	m.PrimaryPart = corpo

	pcall(function() d.model:Destroy() end)

	local carc = {model = m, pos = pos, ocupado = false, vidaCarcaca = 60, niveldono = d.idxNivel}
	table.insert(carcacas, carc)

	pcall(function() d.rugido:Play() end)
	sangueParticulas(corpo, 60)

	task.delay(30, function()
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local centroMapa = hrp.Position
		local ang = math.random() * math.pi * 2
		local dist = math.random(200, 500)
		local origemRay = centroMapa + Vector3.new(math.cos(ang) * dist, 200, math.sin(ang) * dist)
		local ray = Ray.new(origemRay, Vector3.new(0, -2000, 0))
		local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {char})
		if hit and hitPos then
			local novoPos = hitPos + Vector3.new(0, 2, 0)
			local ok, novoD = pcall(criarDemogorgon, novoPos, d.idxNivel)
			if ok and novoD then
				table.insert(demogorgons, novoD)
				print("[DEMO] Respawn: "..d.nivel.nome)
			end
		end
	end)

	task.delay(60, function()
		if m and m.Parent then
			task.spawn(function()
				for _, p in pairs(m:GetDescendants()) do
					if p:IsA("BasePart") then
						TweenService:Create(p, TweenInfo.new(2), {Transparency = 1}):Play()
					end
				end
				task.wait(2)
				if m and m.Parent then m:Destroy() end
				for ci = #carcacas, 1, -1 do
					if carcacas[ci] == carc then table.remove(carcacas, ci) break end
				end
			end)
		end
	end)
	return carc
end

local function acharComidaProxima(d, raio)
	raio = raio or 200
	local melhor, melhorDist = nil, raio + 1
	for _, lobo in ipairs(lobosMortos) do
		if lobo.model and lobo.model.Parent and not lobo.ocupado then
			local dist = (lobo.model.PrimaryPart.Position - d.hrp.Position).Magnitude
			if dist < melhorDist then
				melhor = lobo
				melhorDist = dist
			end
		end
	end
	for _, carc in ipairs(carcacas) do
		if carc.model and carc.model.Parent and not carc.ocupado and carc.niveldono ~= d.idxNivel then
			local dist = (carc.model.PrimaryPart.Position - d.hrp.Position).Magnitude
			if dist < melhorDist then
				melhor = carc
				melhorDist = dist
			end
		end
	end
	return melhor, melhorDist
end

local function aplicarDanoDemo(d, qtd)
	if d.hp <= 0 then return end
	d.hp = math.max(0, d.hp - qtd)
	sangueParticulas(d.torsoSup, 15)
	if tick() - (d.ultimoHurt or 0) > 0.6 then
		d.ultimoHurt = tick()
		tocarRugido(d)
	end
	atualizarBarraHP(d)
	if d.hp <= 0 then
		criarCarcaca(d)
	end
end

local function escalarParede(d, alvoPos)
	local origem = d.hrp.Position
	local dir = (alvoPos - origem)
	dir = Vector3.new(dir.X, 0, dir.Z)
	if dir.Magnitude < 1 then return false end
	dir = dir.Unit
	local ray = Ray.new(origem + Vector3.new(0, 2, 0), dir * 8)
	local hit, hitPos = workspace:FindPartOnRayWithIgnoreList(ray, {d.model, player.Character})
	if hit and hit.Size.Y > 10 then
		local topo = hit.Position + Vector3.new(0, hit.Size.Y / 2 + 3, 0)
		pcall(function() d.hrp.Anchored = true end)
		TweenService:Create(d.hrp, TweenInfo.new(1.2, Enum.EasingStyle.Quad), {
			CFrame = CFrame.new(topo)
		}):Play()
		task.wait(1.3)
		pcall(function() d.hrp.Anchored = false end)
		return true
	end
	return false
end

runService.Heartbeat:Connect(function(dt)
	if not sistemaDemoAtivo then return end
	local agora = tick()
	local char = player.Character
	local hrp2 = char and char:FindFirstChild("HumanoidRootPart")

	for i = #demogorgons, 1, -1 do
		local d = demogorgons[i]
		if not d.model or not d.model.Parent or d.hp <= 0 then
			table.remove(demogorgons, i)
		else
			local distPlayer = math.huge
			if hrp2 then distPlayer = (hrp2.Position - d.hrp.Position).Magnitude end
			if distPlayer > 200 then d.detectou = false d.farejando = false d.faseFarejo = nil pcall(function() if d.hrp then d.hrp.Anchored = false end end) end

			local distFarPra = distPlayer > 350
			if distFarPra ~= d._escondido then
				d._escondido = distFarPra
				pcall(function()
					for _, p in ipairs(d.model:GetDescendants()) do
						if p:IsA("BasePart") then
							p.LocalTransparencyModifier = distFarPra and 1 or 0
						end
					end
				end)
			end

			if not d.faminto and agora - d.ultimaRefeicao > 120 then
				d.faminto = true
			end

			if not d.dormindo and agora - d.ultimoSono > 1500 and not d.atacando and not d.comendo then
				if distPlayer > 80 then
					d.dormindo = true
					d.ultimoSono = agora
					if d.solitario then
						task.spawn(function()
							for tent = 1, 6 do
								local ang = math.random() * math.pi * 2
								local raio = math.random(20, 60)
								local alvo = d.hrp.Position + Vector3.new(math.cos(ang) * raio, 0, math.sin(ang) * raio)
								if escalarParede(d, alvo) then break end
								task.wait(0.3)
							end
							deitar(d)
						end)
					else
						deitar(d)
					end
				end
			end

			if d.dormindo then
				local acordou = false
				if agora - d.ultimoSono > 120 then acordou = true end
				if hrp2 then
					local hum = char:FindFirstChildOfClass("Humanoid")
					if hum and (distPlayer < 30 or hum.Jump) then
						acordou = true
					end
				end
				if acordou then
					d.dormindo = false
					levantar(d)
					tocarRugido(d)
				end
			elseif d.comendo then
				if not d.alvoComida or not d.alvoComida.model or not d.alvoComida.model.Parent then
					d.comendo = false
					d.alvoComida = nil
					sairQuad(d)
				else
					if agora - (d.ultimoMastigada or 0) > 0.5 then
						d.ultimoMastigada = agora
						abrirFlor(d, 0.8)
						task.delay(0.25, function() if d.comendo then fecharFlor(d) end end)
					end
					if agora - d.comecouComer > 8 then
						d.comendo = false
						d.ultimaRefeicao = agora
						d.faminto = false
						if d.alvoComida then
							d.alvoComida.ocupado = false
							if math.random() < 0.5 and d.alvoComida.model then
								local mc = d.alvoComida.model
								task.spawn(function()
									for _, p in pairs(mc:GetDescendants()) do
										if p:IsA("BasePart") then
											TweenService:Create(p, TweenInfo.new(1.5), {Transparency = 1}):Play()
										end
									end
									task.wait(1.5)
									if mc and mc.Parent then mc:Destroy() end
								end)
							end
						end
						d.alvoComida = nil
						sairQuad(d)
					end
				end
			else
				if d.faminto and not d.atacando and distPlayer > 40 then
					if not d.alvoComida then
						local comida = acharComidaProxima(d, 250)
						if comida then
							d.alvoComida = comida
							comida.ocupado = true
							farejarSom(d)
						end
					end
					if d.alvoComida and d.alvoComida.model and d.alvoComida.model.Parent then
						local posComida = d.alvoComida.model.PrimaryPart.Position
						local distComida = (posComida - d.hrp.Position).Magnitude
						if distComida < 5 then
							d.comendo = true
							d.comecouComer = agora
							poseComer(d)
						else
							if not d.quadrupede then entrarQuad(d) end
							d.hum:MoveTo(posComida)
							local mv = (d.hrp.Position - d.ultimaPos).Magnitude
							if mv > 0.1 then
								d.faseAndar = d.faseAndar + dt * (d.hum.WalkSpeed / 2)
								local b = math.sin(d.faseAndar) * 0.4
								pcall(function()
									local E = d.escala
									d.pernaUps[1].C0 = CFrame.new(-0.5 * E, -0.5 * E, 0) * CFrame.Angles(b, 0, 0)
									d.pernaUps[2].C0 = CFrame.new(0.5 * E, -0.5 * E, 0) * CFrame.Angles(-b, 0, 0)
								end)
							end
						end
					else
						d.alvoComida = nil
					end
				elseif hrp2 and d.detectou and distPlayer > 200 then
					d.detectou = false
					d.farejando = false
					d.faseFarejo = nil
					d.predando = false
					if d.hrp and d.hrp.Anchored then
						pcall(function() d.hrp.Anchored = false end)
					end
					pcall(function() fecharFlor(d) end)
					sairQuad(d)
				elseif hrp2 and distPlayer <= 80 and not _G.modoPacificoVecna then
					if d.alvoComida then d.alvoComida.ocupado = false d.alvoComida = nil end
					if not d.detectou then
						d.detectou = true
						d.farejando = true
						d.faseFarejo = "andando"
						d.inicioFarejo = tick()
						pcall(function() fecharFlor(d) end)
						pcall(function()
							local sf = Instance.new("Sound", d.cabeca or d.hrp)
							sf.Name = "VEC_Farejar"
							sf.SoundId = "rbxassetid://2071403714"
							sf.Volume = 5
							sf.RollOffMaxDistance = 220
							sf:Play()
							game:GetService("Debris"):AddItem(sf, 14)
						end)
						if tick() - (_G.ultimaTensaoDemo or 0) > 6 then
							_G.ultimaTensaoDemo = tick()
							pcall(function()
								local st = Instance.new("Sound", workspace)
								st.Name = "VEC_Tensao"
								st.SoundId = "rbxassetid://3432074002"
								st.Volume = 1.6
								st:Play()
								game:GetService("Debris"):AddItem(st, 14)
							end)
						end
						task.delay(5, function()
							if not (d.model and d.model.Parent and d.detectou and d.hrp) then d.farejando = false return end
							d.faseFarejo = "rugindo"
							pcall(function() if d.animAndar then d.animAndar:Stop() end if d.animCorrer then d.animCorrer:Stop() end end)
							tocarRugido(d)
							abrirFlor(d)
							task.spawn(function()
								local hrpD = d.hrp
								pcall(function()
									local fwd = hrpD.CFrame.LookVector
									fwd = Vector3.new(fwd.X, 0, fwd.Z)
									if fwd.Magnitude < 0.01 then fwd = Vector3.new(0, 0, -1) end
									hrpD.Anchored = true
									hrpD.CFrame = CFrame.lookAt(hrpD.Position, hrpD.Position + fwd.Unit + Vector3.new(0, 1.3, 0))
								end)
								task.delay(2.5, function()
									if hrpD and hrpD.Parent and hrpD.Anchored then
										pcall(function() hrpD.Anchored = false end)
									end
								end)
								task.wait(1.4)
								pcall(function()
									local hrpP = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
									if hrpP and hrpD and hrpD.Parent then
										local dirP = hrpP.Position - hrpD.Position
										dirP = Vector3.new(dirP.X, 0, dirP.Z)
										if dirP.Magnitude > 0.01 then
											hrpD.CFrame = CFrame.lookAt(hrpD.Position, hrpD.Position + dirP.Unit)
										end
									end
								end)
								task.wait(0.7)
								pcall(function() if hrpD and hrpD.Parent then hrpD.Anchored = false end end)
								d.faseFarejo = "correndo"
								d.farejando = false
							end)
						end)
					end
					if d.farejando then
						if d.faseFarejo == "andando" then
							sairQuad(d)
							d.hum:MoveTo(hrp2.Position)
						end
					elseif not d.predando and not predacaoAtiva then
						if not d.quadrupede then entrarQuad(d) end
						d.hum:MoveTo(hrp2.Position)
						local mv = (d.hrp.Position - d.ultimaPos).Magnitude
						if mv > 0.1 then
							d.faseAndar = d.faseAndar + dt * (d.hum.WalkSpeed / 2)
							local b = math.sin(d.faseAndar) * 0.5
							pcall(function()
								local E = d.escala
								d.pernaUps[1].C0 = CFrame.new(-0.5 * E, -0.5 * E, 0) * CFrame.Angles(b, 0, 0)
								d.pernaUps[2].C0 = CFrame.new(0.5 * E, -0.5 * E, 0) * CFrame.Angles(-b, 0, 0)
								if d.bracoUps and d.bracoUps[1] then
									d.bracoUps[1].C0 = CFrame.new(-1.4 * E, 0.5 * E, 0) * CFrame.Angles(math.rad(15) - b * 0.8, 0, 0.2)
								end
								if d.bracoUps and d.bracoUps[2] then
									d.bracoUps[2].C0 = CFrame.new(1.4 * E, 0.5 * E, 0) * CFrame.Angles(math.rad(15) + b * 0.8, 0, -0.2)
								end
							end)
						end
						if distPlayer < 9 and tick() - (d.ultimoPulo or 0) > 10 and not predacaoAtiva then
							iniciarPredacao(d)
						end
					end
				else
					if d.alvoComida then d.alvoComida.ocupado = false d.alvoComida = nil end
					sairQuad(d)
					if agora - d.ultimoAtaque > math.random(4, 8) then
						d.ultimoAtaque = agora
						local rp = d.hrp.Position + Vector3.new(math.random(-60, 60), 0, math.random(-60, 60))
						d.hum:MoveTo(rp)
						if math.random() < 0.6 then farejarSom(d) end
					end
					local mv = (d.hrp.Position - d.ultimaPos).Magnitude
					if mv > 0.05 then
						d.faseAndar = d.faseAndar + dt * 2
						local b = math.sin(d.faseAndar) * 0.3
						pcall(function()
							local E = d.escala
							d.pernaUps[1].C0 = CFrame.new(-0.5 * E, -0.5 * E, 0) * CFrame.Angles(b, 0, 0)
							d.pernaUps[2].C0 = CFrame.new(0.5 * E, -0.5 * E, 0) * CFrame.Angles(-b, 0, 0)
							if d.bracoUps and d.bracoUps[1] then
								d.bracoUps[1].C0 = CFrame.new(-1.4 * E, 0.5 * E, 0) * CFrame.Angles(math.rad(15) - b * 0.6, 0, 0.2)
							end
							if d.bracoUps and d.bracoUps[2] then
								d.bracoUps[2].C0 = CFrame.new(1.4 * E, 0.5 * E, 0) * CFrame.Angles(math.rad(15) + b * 0.6, 0, -0.2)
							end
						end)
					else
						pernasParado(d)
					end
				end
			end
			d.ultimaPos = d.hrp.Position
			atualizarBarraHP(d)
		end
	end
end)

task.spawn(function()
	while true do
		task.wait(0.1)
		local char = player.Character
		if char then
			for _, t in pairs(char:GetChildren()) do
				if t:IsA("Tool") and not t:GetAttribute("_dmcd") then
					t:SetAttribute("_dmcd", true)
					if t.Activated then
						t.Activated:Connect(function()
							local hrp2 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
							if not hrp2 then return end
							for _, d in pairs(demogorgons) do
								if d.model and d.model.Parent and d.hp > 0 then
									if (hrp2.Position - d.hrp.Position).Magnitude < 50 then
										local dano = player:GetAttribute("damage") or 50000
										aplicarDanoDemo(d, dano)
									end
								end
							end
						end)
					end
				end
			end
		end
	end
end)

local function telaPortal(textoEntrada)
	local g = Instance.new("ScreenGui", playerGui)
	g.Name = "TelaPortalCine"
	g.IgnoreGuiInset = true
	g.DisplayOrder = 9999
	g.ResetOnSpawn = false

	local f = Instance.new("Frame", g)
	f.Size = UDim2.new(1, 0, 1, 0)
	f.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	f.BorderSizePixel = 0
	f.BackgroundTransparency = 1
	f.ZIndex = 9999

	local t = Instance.new("TextLabel", f)
	t.Size = UDim2.new(0.9, 0, 0.3, 0)
	t.Position = UDim2.new(0.05, 0, 0.35, 0)
	t.BackgroundTransparency = 1
	t.Text = textoEntrada
	t.TextColor3 = Color3.fromRGB(220, 30, 30)
	t.Font = Enum.Font.Antique
	t.TextScaled = true
	t.TextStrokeColor3 = Color3.fromRGB(80, 0, 0)
	t.TextStrokeTransparency = 0
	t.TextTransparency = 1
	t.ZIndex = 10001

	TweenService:Create(f, TweenInfo.new(0.6), {BackgroundTransparency = 0}):Play()
	task.wait(0.5)
	TweenService:Create(t, TweenInfo.new(0.6), {TextTransparency = 0}):Play()

	task.spawn(function()
		while g.Parent do
			TweenService:Create(t, TweenInfo.new(0.6), {TextTransparency = 0.3}):Play()
			task.wait(0.6)
			TweenService:Create(t, TweenInfo.new(0.6), {TextTransparency = 0}):Play()
			task.wait(0.6)
		end
	end)

	task.delay(3.5, function()
		if not g.Parent then return end
		TweenService:Create(f, TweenInfo.new(0.7), {BackgroundTransparency = 1}):Play()
		TweenService:Create(t, TweenInfo.new(0.7), {TextTransparency = 1, TextStrokeTransparency = 1}):Play()
		task.wait(0.7)
		g:Destroy()
	end)
	return g
end

_G.telaPortalVecna = function() end

print("[DEMO] Sistema Demogorgon completo carregado!")

local portais = {}
local portaisInvertido = {}
local posicoesPortais = {}
local portaisAtivos = false
local portaisInvertidoAtivos = false
local DETECCAO_RAIO_PORTAL = 800
local QTD_PORTAIS = 8
local DIST_MIN_PORTAIS = 200
local PORTAL_ALTURA_MIN = 8
local PORTAL_ALTURA_MAX = 15
local COR_PORTAL = Color3.fromRGB(255, 80, 20)

local function ehBarreiraPortal(part)
	if not part then return true end
	local n = part.Name:lower()
	for _, nm in ipairs({"barrier", "border", "skybox", "invisible", "boundary"}) do
		if n:find(nm) then return true end
	end
	if math.max(part.Size.X, part.Size.Y, part.Size.Z) > 500 then return true end
	if part.Transparency >= 0.95 then return true end
	return false
end

local function ehNPCPortal(p)
	local c = p
	while c do
		if c:IsA("Model") and c:FindFirstChildOfClass("Humanoid") then return true end
		c = c.Parent
		if c == workspace then break end
	end
	return false
end

local function raycastPortal(o, d)
	local ig = {player.Character}
	for t = 1, 5 do
		local r = Ray.new(o, d)
		local h, p, n = workspace:FindPartOnRayWithIgnoreList(r, ig)
		if not h then return nil end
		if ehBarreiraPortal(h) or ehNPCPortal(h) then
			table.insert(ig, h)
		else
			return h, p, n
		end
	end
	return nil
end

local function ehParedePredio(h, hp, hn)
	if not h:IsA("BasePart") then return false end
	if ehNPCPortal(h) then return false end
	if not hn then return false end
	if math.abs(hn.Y) > 0.25 then return false end
	local s = h.Size
	if s.Y < math.max(s.X, s.Z) * 0.6 then return false end
	if math.max(s.X, s.Y, s.Z) < 15 then return false end
	if math.max(s.X, s.Y, s.Z) > 250 then return false end
	if h.Material == Enum.Material.Water then return false end
	if h.Material == Enum.Material.Grass or h.Material == Enum.Material.LeafyGrass then return false end
	if h.Material == Enum.Material.Sand then return false end
	local c = h.Color
	if c.G > c.R and c.G > c.B and c.G > 0.15 then return false end
	if math.max(s.X, s.Z) < 6 then return false end
	return true
end

local function muitoPertoPortal(pos)
	for _, p in ipairs(posicoesPortais) do
		if (pos - p).Magnitude < DIST_MIN_PORTAIS then return true end
	end
	return false
end

local paresPortaisVecna = {}
_G.paresPortaisVecna = paresPortaisVecna

local function _rayMundoInf(origem, direcao, ignorar)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local lista = {}
	if player.Character then table.insert(lista, player.Character) end
	if ignorar then table.insert(lista, ignorar) end
	params.FilterDescendantsInstances = lista
	return workspace:Raycast(origem, direcao, params)
end

local function _vinhaInfeccao(pos, normal, grossuraBase, parent)
	grossuraBase = grossuraBase or (math.random(70, 200) / 100)
	local segmentos = math.random(6, 14)
	local refUp = Vector3.new(0, 1, 0)
	if math.abs(normal.Y) > 0.9 then refUp = Vector3.new(1, 0, 0) end
	local dir = normal:Cross(refUp).Unit
	local ang = math.rad(math.random(0, 360))
	dir = (dir * math.cos(ang) + normal:Cross(dir) * math.sin(ang)).Unit
	local p0 = pos
	for i = 1, segmentos do
		local prog = i / segmentos
		local grossura = math.max(grossuraBase * (1 - prog * 0.5 + math.sin(prog * math.pi * 2) * 0.15), 0.18)
		local comp = math.random(15, 28) / 10
		local prox = p0 + dir * comp
		local hit = _rayMundoInf(prox + normal * 3, -normal * 8, parent)
		if hit then
			prox = hit.Position + hit.Normal * (grossura / 2 + 0.05)
			normal = hit.Normal
		else
			local hit2 = _rayMundoInf(prox + dir * 0.5, dir * 3, parent)
			if hit2 then
				prox = hit2.Position + hit2.Normal * (grossura / 2 + 0.05)
				normal = hit2.Normal
				dir = -dir
			else
				break
			end
		end
		local segDir = prox - p0
		if segDir.Magnitude < 0.1 or segDir.Magnitude > 9 then break end
		local meio = (p0 + prox) / 2
		local seg = Instance.new("Part")
		seg.Anchored = true
		seg.CanCollide = false
		seg.Material = Enum.Material.Slate
		seg.Color = Color3.fromRGB(15 + math.random(0, 12), 5 + math.random(0, 5), 5 + math.random(0, 5))
		seg.Shape = Enum.PartType.Cylinder
		seg.Size = Vector3.new(segDir.Magnitude, grossura, grossura)
		seg.CFrame = CFrame.new(meio, prox) * CFrame.Angles(0, math.rad(90), 0)
		seg.Name = "VEC_InfeccaoPortal"
		seg.Parent = parent
		if i % 3 == 0 then
			local j = Instance.new("Part")
			j.Anchored = true
			j.CanCollide = false
			j.Material = Enum.Material.Slate
			j.Color = Color3.fromRGB(20, 8, 8)
			j.Shape = Enum.PartType.Ball
			local t = grossura * 1.25
			j.Size = Vector3.new(t, t, t)
			j.Position = p0
			j.Name = "VEC_InfeccaoPortal"
			j.Parent = parent
		end
		p0 = prox
		local ac = math.rad(math.random(-35, 35))
		dir = (dir * math.cos(ac) + normal:Cross(dir) * math.sin(ac)).Unit
	end
end

local function gerarInfeccaoPortal(pos, normal, parent)
	parent = parent or workspace
	task.spawn(function()
		local refUp = Vector3.new(0, 1, 0)
		if math.abs(normal.Y) > 0.9 then refUp = Vector3.new(1, 0, 0) end
		local tan = normal:Cross(refUp).Unit
		local tan2 = normal:Cross(tan).Unit
		for k = 1, 9 do
			local off = tan * (math.random(-90, 90) / 10) + tan2 * (math.random(-90, 90) / 10)
			local hit = _rayMundoInf(pos + off + normal * 3, -normal * 8, parent)
			if hit then
				_vinhaInfeccao(hit.Position + hit.Normal * 0.1, hit.Normal, math.random(80, 200) / 100, parent)
			end
			if k % 3 == 0 then task.wait() end
		end
		for k = 1, 9 do
			local a = math.random(0, 360) * math.pi / 180
			local r = math.random(10, 85) / 10
			local hit = _rayMundoInf(pos + Vector3.new(math.cos(a) * r, 3, math.sin(a) * r), Vector3.new(0, -40, 0), parent)
			if hit then
				_vinhaInfeccao(hit.Position + hit.Normal * 0.1, hit.Normal, math.random(90, 220) / 100, parent)
			end
			if k % 3 == 0 then task.wait() end
		end
	end)
end

local function criarPortalVisual(pos, normal, tag, altura)
	local m = Instance.new("Model", workspace)
	m.Name = "VecnaPortal_" .. tag
	local PL = altura * 0.73
	local PA = altura
	local cfP = CFrame.new(pos, pos + normal)

	local bu = Instance.new("Part", m)
	bu.Anchored = true
	bu.CanCollide = false
	bu.Material = Enum.Material.SmoothPlastic
	bu.Color = Color3.fromRGB(0, 0, 0)
	bu.Size = Vector3.new(PL, PA, 0.5)
	bu.CFrame = cfP * CFrame.new(0, 0, 0.2)
	Instance.new("SpecialMesh", bu).MeshType = Enum.MeshType.Sphere

	local br = Instance.new("Part", m)
	br.Anchored = true
	br.CanCollide = false
	br.Material = Enum.Material.Neon
	br.Color = COR_PORTAL
	br.Size = Vector3.new(PL * 0.92, PA * 0.92, 0.3)
	br.Transparency = 0.2
	br.CFrame = cfP * CFrame.new(0, 0, -0.05)
	br.Name = "Brilho"
	Instance.new("SpecialMesh", br).MeshType = Enum.MeshType.Sphere

	local gm = math.max(PA * 0.12, 0.9)
	for i = 1, 48 do
		local a1 = (i - 1) / 48 * math.pi * 2
		local a2 = i / 48 * math.pi * 2
		local rx = PL / 2 + 0.2
		local ry = PA / 2 + 0.2
		local x1 = math.cos(a1) * rx
		local y1 = math.sin(a1) * ry
		local x2 = math.cos(a2) * rx
		local y2 = math.sin(a2) * ry
		local mx = (x1 + x2) / 2
		local my = (y1 + y2) / 2
		local dx = x2 - x1
		local dy = y2 - y1
		local cp = math.sqrt(dx * dx + dy * dy)
		local an = math.atan2(dy, dx)
		local s = Instance.new("Part", m)
		s.Anchored = true
		s.CanCollide = false
		s.Material = Enum.Material.Slate
		s.Color = Color3.fromRGB(15, 5, 5)
		s.Shape = Enum.PartType.Cylinder
		s.Size = Vector3.new(cp + 0.5, gm, gm)
		s.CFrame = cfP * CFrame.new(mx, my, -0.05) * CFrame.Angles(0, 0, an)
	end

	local lz = Instance.new("PointLight", br)
	lz.Color = COR_PORTAL
	lz.Brightness = 8
	lz.Range = math.max(PA * 2.5, 30)

	local fm = Instance.new("ParticleEmitter", br)
	fm.Texture = "rbxasset://textures/particles/smoke_main.dds"
	fm.Rate = 25
	fm.Lifetime = NumberRange.new(1.5, 2.8)
	fm.Speed = NumberRange.new(0.8, 2)
	fm.SpreadAngle = Vector2.new(20, 20)
	fm.Color = ColorSequence.new(Color3.fromRGB(140, 60, 20))
	fm.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, PA * 0.15),
		NumberSequenceKeypoint.new(1, PA * 0.5),
	})
	fm.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.5),
		NumberSequenceKeypoint.new(1, 1),
	})
	fm.LightEmission = 0.4
	fm.Acceleration = Vector3.new(0, 1.5, 0)

	local fa = Instance.new("ParticleEmitter", br)
	fa.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	fa.Rate = 60
	fa.Lifetime = NumberRange.new(0.5, 1.3)
	fa.Speed = NumberRange.new(2, 6)
	fa.SpreadAngle = Vector2.new(180, 180)
	fa.Color = ColorSequence.new(Color3.fromRGB(255, 150, 60))
	fa.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, PA * 0.1),
		NumberSequenceKeypoint.new(1, 0.2),
	})
	fa.LightEmission = 1

	local hb = Instance.new("Part", m)
	hb.Anchored = true
	hb.CanCollide = false
	hb.CanTouch = true
	hb.CanQuery = true
	hb.Transparency = 1
	hb.Size = Vector3.new(PL * 1.5, PA * 1.5, 8)
	hb.CFrame = cfP
	hb.Name = "Hitbox"

	local cooldown = false
	local setorNum = tonumber(tag:match("(%d+)")) or 1
	hb.Touched:Connect(function(p)
		if cooldown then return end
		if _G.portalCDVecna and tick() < _G.portalCDVecna then return end
		if not p or not p.Parent then return end
		local ch = p:FindFirstAncestorOfClass("Model")
		if not ch or ch ~= player.Character then return end
		cooldown = true
		_G.portalCDVecna = tick() + 60
		local hrp = player.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then cooldown = false return end
		local noInvertido = hrp.Position.X > (DISTANCIA_MAPA * 0.5)
		local par = paresPortaisVecna[setorNum]

		local g = Instance.new("ScreenGui", playerGui)
		g.Name = "PortalCinematica"
		g.IgnoreGuiInset = true
		g.DisplayOrder = 9999
		g.ResetOnSpawn = false

		local f = Instance.new("Frame", g)
		f.Size = UDim2.new(1,0,1,0)
		f.BackgroundColor3 = Color3.fromRGB(0,0,0)
		f.BackgroundTransparency = 1
		f.BorderSizePixel = 0

		local txt = Instance.new("TextLabel", f)
		txt.Size = UDim2.new(1,0,0.2,0)
		txt.Position = UDim2.new(0,0,0.32,0)
		txt.BackgroundTransparency = 1
		txt.Font = Enum.Font.Antique
		txt.TextScaled = true
		txt.TextColor3 = Color3.fromRGB(220,20,20)
		txt.TextStrokeColor3 = Color3.fromRGB(60,0,0)
		txt.TextStrokeTransparency = 0.3
		txt.TextTransparency = 1
		txt.Text = noInvertido and "Retornando..." or "Mundo Invertido..."

		local engrenagem = Instance.new("ImageLabel", f)
		engrenagem.Size = UDim2.new(0, 80, 0, 80)
		engrenagem.Position = UDim2.new(0.5, -40, 0.6, 0)
		engrenagem.BackgroundTransparency = 1
		engrenagem.Image = "rbxassetid://7733799290"
		engrenagem.ImageColor3 = Color3.fromRGB(220, 20, 20)
		engrenagem.ImageTransparency = 1

		local lblCarregando = Instance.new("TextLabel", f)
		lblCarregando.Size = UDim2.new(0.6, 0, 0, 30)
		lblCarregando.Position = UDim2.new(0.2, 0, 0.71, 0)
		lblCarregando.BackgroundTransparency = 1
		lblCarregando.Font = Enum.Font.Gotham
		lblCarregando.TextScaled = true
		lblCarregando.TextColor3 = Color3.fromRGB(180, 100, 100)
		lblCarregando.Text = "Carregando o Mundo Invertido..."
		lblCarregando.TextTransparency = 1
		local barBg = Instance.new("Frame", f)
		barBg.Size = UDim2.new(0.5, 0, 0, 16)
		barBg.Position = UDim2.new(0.25, 0, 0.86, 0)
		barBg.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
		barBg.BorderSizePixel = 0
		barBg.BackgroundTransparency = 1
		Instance.new("UICorner", barBg).CornerRadius = UDim.new(0, 6)
		local barFill = Instance.new("Frame", barBg)
		barFill.Size = UDim2.new(0, 0, 1, 0)
		barFill.BackgroundColor3 = Color3.fromRGB(225, 25, 25)
		barFill.BorderSizePixel = 0
		barFill.BackgroundTransparency = 1
		Instance.new("UICorner", barFill).CornerRadius = UDim.new(0, 6)
		local pct = Instance.new("TextLabel", f)
		pct.Size = UDim2.new(0.5, 0, 0, 26)
		pct.Position = UDim2.new(0.25, 0, 0.795, 0)
		pct.BackgroundTransparency = 1
		pct.Font = Enum.Font.GothamBold
		pct.TextScaled = true
		pct.TextColor3 = Color3.fromRGB(255, 45, 45)
		pct.TextStrokeColor3 = Color3.fromRGB(60, 0, 0)
		pct.TextStrokeTransparency = 0.4
		pct.Text = "0%"
		pct.TextTransparency = 1
		local function setProg(v)
			v = math.clamp(v, 0, 1)
			barFill.Size = UDim2.new(v, 0, 1, 0)
			pct.Text = math.floor(v * 100) .. "%"
		end

		TweenService:Create(f, TweenInfo.new(0.4), {BackgroundTransparency=0}):Play()
		TweenService:Create(txt, TweenInfo.new(0.6), {TextTransparency=0}):Play()
		TweenService:Create(engrenagem, TweenInfo.new(0.6), {ImageTransparency=0}):Play()
		TweenService:Create(lblCarregando, TweenInfo.new(0.6), {TextTransparency=0}):Play()
		TweenService:Create(barBg, TweenInfo.new(0.6), {BackgroundTransparency=0.35}):Play()
		TweenService:Create(barFill, TweenInfo.new(0.6), {BackgroundTransparency=0}):Play()
		TweenService:Create(pct, TweenInfo.new(0.6), {TextTransparency=0}):Play()

		local rotConn
		rotConn = runService.RenderStepped:Connect(function(dt)
			if not engrenagem.Parent then
				if rotConn then rotConn:Disconnect() end
				return
			end
			engrenagem.Rotation = (engrenagem.Rotation + dt * 180) % 360
		end)

		task.wait(0.5)

		local carregando = true
		if not noInvertido then
			task.spawn(function()
				local t0 = tick()
				while carregando and f.Parent do
					local n = _G.demogorgonsListaVecna and #_G.demogorgonsListaVecna or 0
					local realP = 0.05 + 0.85 * math.min(n / 25, 1)
					local tempoP = math.clamp((tick() - t0) / 14, 0, 0.92)
					setProg(math.max(realP, tempoP))
					task.wait(0.1)
				end
			end)
			if _G.ativarMundoVecna then _G.ativarMundoVecna() end
			local tEsp = tick()
			while (_G.demogorgonsListaVecna and #_G.demogorgonsListaVecna or 0) < 22 and (tick() - tEsp) < 18 do task.wait(0.2) end
			carregando = false
			setProg(1)
			lblCarregando.Text = "Pronto!"
			task.wait(0.4)
			if par and par.invertido then
				local hrp2 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if hrp2 then
					local frente = par.invertidoN or cfP.LookVector
					local destino = par.invertido + frente * 5 + Vector3.new(0, 3, 0)
					hrp2.CFrame = CFrame.lookAt(destino, destino + frente)
					for vi = #vinhasParts, 1, -1 do
						local vv = vinhasParts[vi]
						if vv and vv.Parent then
							local ddx, ddz = vv.Position.X - destino.X, vv.Position.Z - destino.Z
							if ddx * ddx + ddz * ddz < 144 then vv:Destroy() table.remove(vinhasParts, vi) end
						end
					end
				end
			end
			task.wait(0.4)
			_G.imunidadeVecna = tick() + 120
			task.spawn(function() if _G.criarTimerImunidade then _G.criarTimerImunidade() end end)
		else
			lblCarregando.Text = "Retornando pro mundo normal..."
			task.spawn(function()
				local t0 = tick()
				while carregando and f.Parent do
					setProg(math.clamp((tick() - t0) / 2.0, 0, 0.95))
					task.wait(0.05)
				end
			end)
			if _G.desativarMundoVecna then _G.desativarMundoVecna() end
			carregando = false
			setProg(1)
			task.wait(0.3)
			if par and par.normal then
				local hrp2 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if hrp2 then
					local frente = par.normalN or cfP.LookVector
					local destino = par.normal + frente * 5 + Vector3.new(0, 3, 0)
					hrp2.CFrame = CFrame.lookAt(destino, destino + frente)
					for vi = #vinhasParts, 1, -1 do
						local vv = vinhasParts[vi]
						if vv and vv.Parent then
							local ddx, ddz = vv.Position.X - destino.X, vv.Position.Z - destino.Z
							if ddx * ddx + ddz * ddz < 144 then vv:Destroy() table.remove(vinhasParts, vi) end
						end
					end
				end
			end
			task.wait(0.3)
			_G.imunidadeVecna = nil
		end

		pcall(function()
			local ss = Instance.new("Sound", workspace)
			ss.Name = "VEC_PortalSai"
			ss.SoundId = "rbxassetid://9120769331"
			ss.Volume = 1.2
			ss:Play()
			game:GetService("Debris"):AddItem(ss, 6)
		end)

		if rotConn then rotConn:Disconnect() end

		task.wait(0.3)
		TweenService:Create(f, TweenInfo.new(0.6), {BackgroundTransparency=1}):Play()
		TweenService:Create(txt, TweenInfo.new(0.5), {TextTransparency=1}):Play()
		TweenService:Create(engrenagem, TweenInfo.new(0.5), {ImageTransparency=1}):Play()
		TweenService:Create(lblCarregando, TweenInfo.new(0.5), {TextTransparency=1}):Play()
		TweenService:Create(barBg, TweenInfo.new(0.5), {BackgroundTransparency=1}):Play()
		TweenService:Create(barFill, TweenInfo.new(0.5), {BackgroundTransparency=1}):Play()
		TweenService:Create(pct, TweenInfo.new(0.5), {TextTransparency=1}):Play()
		task.wait(0.8)
		g:Destroy()
		task.wait(2)
		_G.portalCDVecna = tick() + 2
		cooldown = false
	end)

	return m
end

local function buscarParedeNoSetor(s, t)
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end

	local centro = hrp.Position
	local angC = (s - 1) / t * math.pi * 2
	local mA = math.pi * 2 / t / 2

	for tn = 1, 80 do
		local av = (math.random() - 0.5) * 2 * mA
		local an = angC + av
		local origem = Vector3.new(centro.X, centro.Y - 1 + math.random(0, 3), centro.Z)
		local dir = Vector3.new(math.cos(an), 0, math.sin(an)) * DETECCAO_RAIO_PORTAL
		local h, hp, hn = raycastPortal(origem, dir)

		if h and ehParedePredio(h, hp, hn) then
			local pp = hp + hn * 0.4
			if not muitoPertoPortal(pp) then
				local rc = Ray.new(pp + Vector3.new(0, 5, 0), Vector3.new(0, -200, 0))
				local hc, pc = workspace:FindPartOnRayWithIgnoreList(rc, {player.Character, h})
				if hc and pc then
					local dc = math.abs(centro.Y - pc.Y)
					if dc <= 30 then
						local lp = math.max(h.Size.X, h.Size.Z)
						local bp = h.Position.Y - h.Size.Y / 2
						if pc.Y <= bp + 5 then
							local tY = h.Position.Y + h.Size.Y / 2
							local ad = tY - pc.Y
							local am = math.min(ad * 0.8, PORTAL_ALTURA_MAX)
							am = math.min(am, lp * 0.85)
							if am >= PORTAL_ALTURA_MIN then
								local ms = math.min(am, PORTAL_ALTURA_MAX)
								local asu = PORTAL_ALTURA_MIN + math.random() * (ms - PORTAL_ALTURA_MIN)
								local pf = Vector3.new(pp.X, pc.Y + asu / 2, pp.Z)
								return pf, hn, asu
							end
						end
					end
				end
			end
		end
	end
	return nil
end

local function criarPortais()
	if portaisAtivos then return end
	portaisAtivos = true
	portais = {}
	posicoesPortais = {}
	local criados = 0
	for s = 1, QTD_PORTAIS do
		local pos, normal, altura = buscarParedeNoSetor(s, QTD_PORTAIS)
		if pos and normal and altura then
			local p = criarPortalVisual(pos, normal, "Setor"..s, altura)
			pcall(function() gerarInfeccaoPortal(pos, normal, p) end)
			table.insert(portais, p)
			table.insert(posicoesPortais, pos)
			if not paresPortaisVecna[s] then paresPortaisVecna[s] = {} end
			if _G.vecnaMundoAtivoVecna then
				paresPortaisVecna[s].invertido = pos
				paresPortaisVecna[s].invertidoN = normal
			else
				paresPortaisVecna[s].normal = pos
				paresPortaisVecna[s].normalN = normal
			end
			criados = criados + 1
		end
	end
	print("[PORTAIS] " .. criados .. "/" .. QTD_PORTAIS .. " portais criados (mundo " .. (_G.vecnaMundoAtivoVecna and "INVERTIDO" or "NORMAL") .. ")")
end

local function removerPortais()
	for _, p in ipairs(portais) do
		if p and p.Parent then p:Destroy() end
	end
	portais = {}
	posicoesPortais = {}
	portaisAtivos = false
end

_G.criarPortaisVecna = criarPortais
_G.removerPortaisVecna = removerPortais

task.spawn(function()
	task.wait(3)
	criarPortais()
end)

local portaisInvertidoJaCriados = false
task.spawn(function()
	while true do
		task.wait(2)
		if _G.vecnaMundoAtivoVecna and not portaisInvertidoJaCriados then
			task.wait(5)
			if _G.vecnaMundoAtivoVecna then
				local antigos = {}
				for _, p in pairs(portais) do antigos[p] = true end
				portais = {}
				portaisAtivos = false
				criarPortais()
				for _, p in pairs(portais) do
					if not antigos[p] then
						table.insert(portaisInvertido, p)
					end
				end
				portais = {}
				for p, _ in pairs(antigos) do table.insert(portais, p) end
				for _, p in pairs(portaisInvertido) do table.insert(portais, p) end
				portaisAtivos = true
				portaisInvertidoJaCriados = true
				portaisInvertidoAtivos = true
				print("[PORTAIS] Portais do mundo invertido criados! Total: " .. #portais)
			end
		end
		local algumDestruido = false
		for _, p in pairs(portais) do
			if not p or not p.Parent then algumDestruido = true break end
		end
		if algumDestruido and not _G.vecnaMundoAtivoVecna then
			portaisAtivos = false
			portais = {}
			portaisInvertidoJaCriados = false
			portaisInvertidoAtivos = false
			task.wait(2)
			criarPortais()
		end
	end
end)

print("[PORTAIS] Sistema de portais carregado")

end
carregarSistemaDemogorgon()

do
local playerL = game.Players.LocalPlayer
local playerGuiL = playerL:WaitForChild("PlayerGui")
local mouseL = playerL:GetMouse()
local TS = game:GetService("TweenService")
local RS = game:GetService("RunService")
local Debris2 = game:GetService("Debris")

local tcAtiva = false
local levConn = nil
local barrasDano = {}

local function mostrarBarraDano(d, dano)
	if not d.hrp or not d.hrp.Parent then return end
	if barrasDano[d] and barrasDano[d].bb and barrasDano[d].bb.Parent then
		local b = barrasDano[d]
		local pct = math.max(0, d.hp / d.nivel.hp)
		b.fill.Size = UDim2.new(pct, 0, 1, 0)
		b.lbl.Text = "-" .. math.floor(dano)
		b.hideTime = tick() + 4
		return
	end
	local bb = Instance.new("BillboardGui", d.hrp)
	bb.Size = UDim2.new(0, 120, 0, 22)
	bb.StudsOffset = Vector3.new(0, 5 * (d.escala or 1), 0)
	bb.AlwaysOnTop = true
	bb.Adornee = d.hrp
	local fundo = Instance.new("Frame", bb)
	fundo.Size = UDim2.new(1, 0, 0.6, 0)
	fundo.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
	fundo.BorderSizePixel = 0
	Instance.new("UICorner", fundo).CornerRadius = UDim.new(0.5, 0)
	local fill = Instance.new("Frame", fundo)
	local pct = math.max(0, d.hp / d.nivel.hp)
	fill.Size = UDim2.new(pct, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
	fill.BorderSizePixel = 0
	Instance.new("UICorner", fill).CornerRadius = UDim.new(0.5, 0)
	local lbl = Instance.new("TextLabel", bb)
	lbl.Size = UDim2.new(1, 0, 0.4, 0)
	lbl.Position = UDim2.new(0, 0, 0.6, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = "-" .. math.floor(dano)
	lbl.TextColor3 = Color3.fromRGB(255, 60, 60)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextScaled = true
	lbl.TextStrokeTransparency = 0
	barrasDano[d] = {bb = bb, fill = fill, lbl = lbl, hideTime = tick() + 4}
end

task.spawn(function()
	while true do
		task.wait(0.5)
		for d, info in pairs(barrasDano) do
			if tick() > info.hideTime then
				if info.bb and info.bb.Parent then info.bb:Destroy() end
				barrasDano[d] = nil
			end
		end
		if _G.demogorgonsListaVecna then
			for _, d in pairs(_G.demogorgonsListaVecna) do
				if d.model and d.model.Parent and d.hp and d.hp > 0 and not d.sangrando then
					local barra = barrasDano[d]
					if not barra or tick() > barra.hideTime - 2 then
						d.hp = math.min(d.nivel.hp, d.hp + d.nivel.hp * 0.005)
					end
				end
			end
		end
	end
end)

local function darDanoDemo(d, dano)
	if not d or not d.hrp or not d.hp or d.hp <= 0 then return end
	d.hp = math.max(0, d.hp - dano)
	mostrarBarraDano(d, dano)
	if d.hp <= 0 then
		pcall(function() if d.rugido then d.rugido:Play() end end)
		if d.model and d.model.Parent then
			for _, p in pairs(d.model:GetDescendants()) do
				if p:IsA("BasePart") then
					p.Anchored = false
					p.CanCollide = false
				end
			end
			task.delay(3, function()
				if d.model and d.model.Parent then d.model:Destroy() end
			end)
		end
	end
end

local function acharAlvo()
	local mp = mouseL.Hit and mouseL.Hit.Position
	if not mp then return nil, nil end
	if _G.demogorgonsListaVecna then
		local melhor, dmin = nil, 60
		for _, d in pairs(_G.demogorgonsListaVecna) do
			if d.model and d.model.Parent and d.hp and d.hp > 0 and d.hrp then
				local dist = (d.hrp.Position - mp).Magnitude
				if dist < dmin then dmin = dist; melhor = d end
			end
		end
		if melhor then return "demo", melhor end
	end
	if _G.demobatsListaVecna then
		for _, b in pairs(_G.demobatsListaVecna) do
			if b.model and b.model.Parent and not b.morto then
				local pp = b.model.PrimaryPart or b.model:FindFirstChildWhichIsA("BasePart")
				if pp and (pp.Position - mp).Magnitude < 30 then
					return "demobat", b
				end
			end
		end
	end
	local cam = workspace.CurrentCamera
	if cam then
		local origem = cam.CFrame.Position
		local dir = (mp - origem).Unit * 200
		local ray = Ray.new(origem, dir)
		local hit, _ = workspace:FindPartOnRayWithIgnoreList(ray, {playerL.Character})
		if hit and hit:IsA("BasePart") and hit.Size.Magnitude < 20 and hit.Anchored then
			return "objeto", hit
		end
	end
	return nil, nil
end

local function criarMenu()
	local g = playerGuiL:FindFirstChild("MenuLevitVecna")
	if g then g:Destroy() end
	g = Instance.new("ScreenGui", playerGuiL)
	g.Name = "MenuLevitVecna"
	g.IgnoreGuiInset = true
	g.ResetOnSpawn = false
	g.DisplayOrder = 8000

	local f = Instance.new("Frame", g)
	f.Size = UDim2.new(0, 220, 0, 130)
	f.Position = UDim2.new(0.5, -110, 0.7, 0)
	f.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
	f.BackgroundTransparency = 0.1
	f.BorderSizePixel = 0
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
	local stk = Instance.new("UIStroke", f)
	stk.Color = Color3.fromRGB(220, 20, 20)
	stk.Thickness = 2

	local tit = Instance.new("TextLabel", f)
	tit.Size = UDim2.new(1, 0, 0, 25)
	tit.BackgroundTransparency = 1
	tit.Text = "🌀 O que fazer?"
	tit.TextColor3 = Color3.fromRGB(220, 20, 20)
	tit.Font = Enum.Font.Antique
	tit.TextScaled = true

	local btnA = Instance.new("TextButton", f)
	btnA.Size = UDim2.new(0.45, -8, 0, 50)
	btnA.Position = UDim2.new(0, 5, 0, 35)
	btnA.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
	btnA.TextColor3 = Color3.fromRGB(255, 200, 200)
	btnA.Text = "⚔️ ATACAR"
	btnA.Font = Enum.Font.GothamBold
	btnA.TextScaled = true
	btnA.BorderSizePixel = 0
	Instance.new("UICorner", btnA).CornerRadius = UDim.new(0, 5)

	local btnJ = Instance.new("TextButton", f)
	btnJ.Size = UDim2.new(0.45, -8, 0, 50)
	btnJ.Position = UDim2.new(0.5, 3, 0, 35)
	btnJ.BackgroundColor3 = Color3.fromRGB(0, 60, 80)
	btnJ.TextColor3 = Color3.fromRGB(180, 220, 255)
	btnJ.Text = "💨 JOGAR"
	btnJ.Font = Enum.Font.GothamBold
	btnJ.TextScaled = true
	btnJ.BorderSizePixel = 0
	Instance.new("UICorner", btnJ).CornerRadius = UDim.new(0, 5)

	local btnS = Instance.new("TextButton", f)
	btnS.Size = UDim2.new(1, -10, 0, 28)
	btnS.Position = UDim2.new(0, 5, 0, 92)
	btnS.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	btnS.TextColor3 = Color3.fromRGB(255, 255, 255)
	btnS.Text = "✕ SOLTAR"
	btnS.Font = Enum.Font.GothamBold
	btnS.TextScaled = true
	btnS.BorderSizePixel = 0
	Instance.new("UICorner", btnS).CornerRadius = UDim.new(0, 5)

	btnA.MouseButton1Click:Connect(function() _G.acaoLevVecna = "atacar"; g:Destroy() end)
	btnJ.MouseButton1Click:Connect(function() _G.acaoLevVecna = "jogar"; g:Destroy() end)
	btnS.MouseButton1Click:Connect(function() _G.acaoLevVecna = "soltar"; g:Destroy() end)
	task.delay(30, function() if g and g.Parent then g:Destroy() end end)
end

local function levitar(tipo, alvo)
	if tcAtiva then return end
	tcAtiva = true

	local char = playerL.Character
	local shoulder, c0Orig = nil, nil
	if char then
		local upper = char:FindFirstChild("UpperTorso")
		if upper then shoulder = upper:FindFirstChild("RightShoulder") end
		if not shoulder then
			local torso = char:FindFirstChild("Torso")
			if torso then shoulder = torso:FindFirstChild("Right Shoulder") end
		end
		if shoulder and shoulder:IsA("Motor6D") then
			c0Orig = shoulder.C0
			pcall(function()
				shoulder.C0 = shoulder.C0 * CFrame.Angles(math.rad(-90), 0, 0)
			end)
		end
	end
	local function restaurarBraco()
		if shoulder and c0Orig then pcall(function() shoulder.C0 = c0Orig end) end
	end

	local alvoPart = nil
	if tipo == "demo" then
		alvoPart = alvo.hrp
	elseif tipo == "demobat" then
		alvoPart = alvo.model and (alvo.model.PrimaryPart or alvo.model:FindFirstChildWhichIsA("BasePart"))
	elseif tipo == "objeto" then
		alvoPart = alvo
	end
	if not alvoPart then tcAtiva = false; restaurarBraco(); return end

	local posIni = alvoPart.Position

	if tipo == "demo" then
		for _, p in pairs(alvo.model:GetDescendants()) do
			if p:IsA("BasePart") then p.Anchored = true end
		end
		alvo.levitando = true
		if alvo.rugido then
			alvo.rugido.Looped = true
			pcall(function() alvo.rugido:Play() end)
		end
	elseif tipo == "objeto" then
		alvoPart.Anchored = true
	elseif tipo == "demobat" then
		for _, p in pairs(alvo.model:GetDescendants()) do
			if p:IsA("BasePart") then p.Anchored = true end
		end
	end

	pcall(function()
		TS:Create(alvoPart, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {CFrame = CFrame.new(posIni + Vector3.new(0, 12, 0))}):Play()
	end)

	criarMenu()

	_G.acaoLevVecna = nil
	local tIni = tick()
	if levConn then levConn:Disconnect() end
	levConn = RS.Heartbeat:Connect(function()
		if not tcAtiva then
			if levConn then levConn:Disconnect() levConn = nil end
			return
		end
		if not alvoPart or not alvoPart.Parent then
			tcAtiva = false; restaurarBraco()
			if levConn then levConn:Disconnect() levConn = nil end
			return
		end

		if _G.acaoLevVecna == "atacar" then
			_G.acaoLevVecna = nil
			if tipo == "demo" then
				alvo.sangrando = true
				task.spawn(function()
					while alvo.hp > 0 and alvo.model and alvo.model.Parent do
						darDanoDemo(alvo, alvo.nivel.hp * 0.05)
						local sg = Instance.new("Part", workspace)
						sg.Size = Vector3.new(0.4, 0.4, 0.4)
						sg.Material = Enum.Material.Glass
						sg.Color = Color3.fromRGB(120, 5, 5)
						sg.Position = alvoPart.Position + Vector3.new(math.random(-10,10)/10, 0, math.random(-10,10)/10)
						sg.Anchored = false
						sg.CanCollide = false
						sg.Shape = Enum.PartType.Ball
						Debris2:AddItem(sg, 4)
						task.wait(0.4)
					end
					if alvo.model and alvo.model.Parent then
						for _, p in pairs(alvo.model:GetDescendants()) do
							if p:IsA("BasePart") then p.Anchored = false end
						end
					end
					alvo.sangrando = false
					alvo.levitando = false
					if alvo.rugido then alvo.rugido.Looped = false end
					tcAtiva = false
					restaurarBraco()
					if levConn then levConn:Disconnect() levConn = nil end
				end)
			else
				_G.acaoLevVecna = "soltar"
			end
		elseif _G.acaoLevVecna == "jogar" then
			_G.acaoLevVecna = nil
			local hrpP = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
			if hrpP and alvoPart then
				if tipo == "demo" then
					for _, p in pairs(alvo.model:GetDescendants()) do
						if p:IsA("BasePart") then p.Anchored = false end
					end
					alvo.levitando = false
					if alvo.rugido then alvo.rugido.Looped = false end
					alvoPart.Velocity = hrpP.CFrame.LookVector * 200 + Vector3.new(0, 50, 0)
					darDanoDemo(alvo, alvo.nivel.hp * 0.15)
					task.delay(2.5, function()
						if alvo.hp > 0 and alvo.model and alvo.model.Parent then
							pcall(function() if alvo.rugido then alvo.rugido:Play() end end)
							alvo.modoRaiva = true
							if alvo.hum then alvo.hum.WalkSpeed = alvo.nivel.velocidade * 1.8 end
							task.delay(10, function()
								alvo.modoRaiva = false
								if alvo.hum then alvo.hum.WalkSpeed = alvo.nivel.velocidade * 1.3 end
							end)
						end
					end)
				elseif tipo == "objeto" then
					alvoPart.Anchored = false
					alvoPart.Velocity = hrpP.CFrame.LookVector * 150 + Vector3.new(0, 30, 0)
				elseif tipo == "demobat" then
					for _, p in pairs(alvo.model:GetDescendants()) do
						if p:IsA("BasePart") then p.Anchored = false end
					end
					alvoPart.Velocity = hrpP.CFrame.LookVector * 200
					alvo.morto = true
					task.delay(1.5, function()
						if alvo.model and alvo.model.Parent then alvo.model:Destroy() end
					end)
				end
			end
			tcAtiva = false
			restaurarBraco()
			if levConn then levConn:Disconnect() levConn = nil end
		elseif _G.acaoLevVecna == "soltar" then
			_G.acaoLevVecna = nil
			if tipo == "demo" then
				for _, p in pairs(alvo.model:GetDescendants()) do
					if p:IsA("BasePart") then p.Anchored = false end
				end
				alvo.levitando = false
				if alvo.rugido then alvo.rugido.Looped = false end
			elseif tipo == "objeto" then
				alvoPart.Anchored = false
			elseif tipo == "demobat" then
				for _, p in pairs(alvo.model:GetDescendants()) do
					if p:IsA("BasePart") then p.Anchored = false end
				end
			end
			tcAtiva = false
			restaurarBraco()
			if levConn then levConn:Disconnect() levConn = nil end
		end

		if tick() - tIni > 30 then _G.acaoLevVecna = "soltar" end
	end)
end

local tcTool = Instance.new("Tool")
tcTool.Name = "Telecinese Mind"
tcTool.RequiresHandle = false
tcTool.Parent = playerL.Backpack
tcTool.Activated:Connect(function()
	if tcAtiva then return end
	local tipo, alvo = acharAlvo()
	if tipo and alvo then levitar(tipo, alvo) end
end)

_G.telecineseMindToolVecna = tcTool
print("[VECNA] Sistema Telecinese Mind carregado!")
end

local function carregarVecnaBattlegrounds()
local playerL = game.Players.LocalPlayer
local runService = game:GetService("RunService")
local starterGui = game:GetService("StarterGui")
local playerGuiL = playerL:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local MarketplaceService = game:GetService("MarketplaceService")
local LightingL = game:GetService("Lighting")
local cameraL = workspace.CurrentCamera
local mouse = playerL:GetMouse()
pcall(function()
	loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-telekineses-14126"))()
end)
local COR_NEON = Color3.fromRGB(220, 20, 20)
local COR_ESCURO = Color3.fromRGB(10, 0, 0)
local COR_TEXTO = Color3.fromRGB(255, 255, 255)
local COR_INATIVO = Color3.fromRGB(60, 60, 60)
local COR_BRANCO = Color3.fromRGB(255, 255, 255)
local GAMEPASSES = {
{id = 960402008, nome = "40X Training", preco = "R$ 5.899"},
{id = 87550792, nome = "10X Boost Mind", preco = "R$ 875"},
{id = 86260498, nome = "5X Boost Mind", preco = "R$ 249"},
{id = 72266636, nome = "2.5X Boost Mind", preco = "R$ 49"},
}
local ferramentaAtual, btnAtual
local shiftLockEnabled, autoClick, espAtivo = false, false, false
local hitboxAtivo, hitboxSize = false, 10
local hitboxColor = Color3.fromRGB(255, 50, 50)
local hitboxParts = {}
local hitboxOriginais = {}
local espLabels = {}
local vecnaAtivo = false
local vecnaConns = {}
local vecnaLinhas = {}
local vecnaBolas = {}
local vecnaFramePerfil = nil
local vecnaSound = nil
local playerEspiado = nil
local btnAtacar = nil
local menuPlayersAberto = false
local mostrarPaginaPerfil, mostrarPaginaGamepass, mostrarPaginaLista
local colorCorrection = Instance.new("ColorCorrectionEffect")
colorCorrection.TintColor = Color3.fromRGB(255, 80, 80)
colorCorrection.Saturation = -0.3
colorCorrection.Contrast = 0.2
colorCorrection.Brightness = -0.05
colorCorrection.Parent = LightingL
local atmFog = Instance.new("Atmosphere")
atmFog.Color = Color3.fromRGB(180, 0, 0)
atmFog.Density = 0
atmFog.Parent = LightingL
local function setEfeitoVecna(ativo)
colorCorrection.Enabled = ativo
TweenService:Create(atmFog, TweenInfo.new(1), {Density = ativo and 0.55 or 0}):Play()
if ativo then
if not vecnaSound then
vecnaSound = Instance.new("Sound")
vecnaSound.SoundId = "rbxassetid://1837212917"
vecnaSound.Volume = 1
vecnaSound.Looped = true
vecnaSound.Parent = workspace
end
vecnaSound:Play()
else
if vecnaSound then vecnaSound:Stop() end
end
end
colorCorrection.Enabled = false
local tpTool = Instance.new("Tool")
tpTool.Name = "TP Tool"
tpTool.RequiresHandle = false
tpTool.Parent = playerL.Backpack
tpTool.Activated:Connect(function()
local hrp = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
if hrp then playerL.Character:MoveTo(mouse.Hit.Position + Vector3.new(0,3,0)) end
end)
task.spawn(function()
	local guardada = nil
	while true do
		task.wait(1)
		if _G.vecnaMundoAtivoVecna then
			if tpTool.Parent == playerL.Backpack then
				guardada = tpTool
				tpTool.Parent = nil
			elseif playerL.Character and tpTool.Parent == playerL.Character then
				guardada = tpTool
				tpTool.Parent = nil
			end
		else
			if guardada and tpTool.Parent == nil then
				tpTool.Parent = playerL.Backpack
				guardada = nil
			end
		end
	end
end)
local function setBtn(btn, ativo)
if not btn then return end
btn.BackgroundColor3 = ativo and Color3.fromRGB(40,0,0) or COR_ESCURO
local s = btn:FindFirstChildOfClass("UIStroke")
if s then s.Color = ativo and COR_NEON or COR_INATIVO; s.Thickness = ativo and 3 or 2 end
end
local function addCorner(pai, escala)
Instance.new("UICorner", pai).CornerRadius = UDim.new(escala or 1, 0)
end
local function addStroke(pai, cor, espessura)
local s = Instance.new("UIStroke", pai)
s.Color = cor or COR_NEON; s.Thickness = espessura or 2
return s
end
local function tornarArrastavel(frame, handle)
local drag = handle or frame
local arrastando, ox, oy = false, 0, 0
drag.InputBegan:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
arrastando = true
ox = inp.Position.X - frame.AbsolutePosition.X
oy = inp.Position.Y - frame.AbsolutePosition.Y
end
end)
UIS.InputChanged:Connect(function(inp)
if arrastando and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
frame.Position = UDim2.new(0, inp.Position.X - ox, 0, inp.Position.Y - oy)
end
end)
UIS.InputEnded:Connect(function(inp)
if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
arrastando = false
end
end)
end
local function corPorHP(pct)
pct = math.clamp(pct, 0, 1)
if pct > 0.5 then
local t = (pct - 0.5) * 2
return Color3.fromRGB(255 - math.floor(255*t), 255, 0)
else
local t = pct * 2
return Color3.fromRGB(255, math.floor(255*t), 0)
end
end
local function limparESP()
for _, e in pairs(espLabels) do
if e.bg and e.bg.Parent then e.bg:Destroy() end
if e.highlight and e.highlight.Parent then e.highlight:Destroy() end
end
espLabels = {}
end
local function atualizarESP()
if not espAtivo then limparESP(); return end
local myHRP = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
for _, p in pairs(game.Players:GetPlayers()) do
if p ~= playerL and p.Character then
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if hrp and hum and hum.Health > 0 then
if espLabels[p.Name] and (not espLabels[p.Name].bg.Parent or espLabels[p.Name].char ~= p.Character) then
if espLabels[p.Name].bg and espLabels[p.Name].bg.Parent then espLabels[p.Name].bg:Destroy() end
if espLabels[p.Name].highlight and espLabels[p.Name].highlight.Parent then espLabels[p.Name].highlight:Destroy() end
espLabels[p.Name] = nil
end
if not espLabels[p.Name] then
local bg = Instance.new("BillboardGui", hrp)
bg.AlwaysOnTop = true
bg.Size = UDim2.new(0, 90, 0, 28)
bg.StudsOffset = Vector3.new(0, 3, 0)
bg.Adornee = hrp
bg.LightInfluence = 0
local fundo = Instance.new("Frame", bg)
fundo.Size = UDim2.new(1,0,1,0)
fundo.BackgroundColor3 = Color3.fromRGB(0,0,0)
fundo.BackgroundTransparency = 0.5
fundo.BorderSizePixel = 0
addCorner(fundo, 0.2)
local nomeLbl = Instance.new("TextLabel", fundo)
nomeLbl.Size = UDim2.new(1,0,0.5,0)
nomeLbl.BackgroundTransparency = 1
nomeLbl.Text = p.Name
nomeLbl.TextColor3 = COR_BRANCO
nomeLbl.Font = Enum.Font.GothamBold
nomeLbl.TextScaled = true
nomeLbl.TextStrokeTransparency = 0.4
nomeLbl.TextStrokeColor3 = Color3.new(0,0,0)
local infoLbl = Instance.new("TextLabel", fundo)
infoLbl.Size = UDim2.new(1,0,0.5,0)
infoLbl.Position = UDim2.new(0,0,0.5,0)
infoLbl.BackgroundTransparency = 1
infoLbl.Text = ""
infoLbl.TextColor3 = COR_BRANCO
infoLbl.Font = Enum.Font.Gotham
infoLbl.TextScaled = true
infoLbl.TextStrokeTransparency = 0.4
infoLbl.TextStrokeColor3 = Color3.new(0,0,0)
local hl = Instance.new("Highlight", p.Character)
hl.Adornee = p.Character
hl.FillColor = COR_NEON
hl.OutlineColor = Color3.fromRGB(255,255,255)
hl.FillTransparency = 0.65
hl.OutlineTransparency = 0
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
espLabels[p.Name] = {bg=bg, nomeLbl=nomeLbl, infoLbl=infoLbl, highlight=hl, char=p.Character}
end
local e = espLabels[p.Name]
local hp = math.floor(hum.Health)
local maxHp = math.floor(hum.MaxHealth)
local dist = myHRP and math.floor((hrp.Position - myHRP.Position).Magnitude) or 0
local pct = hp / math.max(maxHp, 1)
local cor = corPorHP(pct)
e.nomeLbl.TextColor3 = COR_BRANCO
e.infoLbl.Text = hp.."/"..maxHp.." | "..dist.."m"
e.infoLbl.TextColor3 = cor
if e.highlight then e.highlight.FillColor = cor; e.highlight.OutlineColor = cor end
elseif espLabels[p.Name] then
if espLabels[p.Name].bg and espLabels[p.Name].bg.Parent then espLabels[p.Name].bg:Destroy() end
if espLabels[p.Name].highlight and espLabels[p.Name].highlight.Parent then espLabels[p.Name].highlight:Destroy() end
espLabels[p.Name] = nil
end
end
end
for name, e in pairs(espLabels) do
if not game.Players:FindFirstChild(name) then
if e.bg and e.bg.Parent then e.bg:Destroy() end
if e.highlight and e.highlight.Parent then e.highlight:Destroy() end
espLabels[name] = nil
end
end
end
local function restaurarHitbox()
for nome, dados in pairs(hitboxOriginais) do
local p = game.Players:FindFirstChild(nome)
if p and p.Character then
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
if hrp then
pcall(function()
hrp.Size = dados.size
hrp.Transparency = dados.transp
hrp.Material = dados.mat
hrp.CanCollide = dados.canCol
end)
end
end
end
hitboxOriginais = {}
hitboxParts = {}
end
local function aplicarHitbox()
restaurarHitbox()
if not hitboxAtivo then return end
for _, p in pairs(game.Players:GetPlayers()) do
if p ~= playerL and p.Character then
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if hrp and hum and hum.Health > 0 then
hitboxOriginais[p.Name] = {size = hrp.Size, transp = hrp.Transparency, mat = hrp.Material, canCol = hrp.CanCollide}
hrp.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
hrp.Transparency = 0.6
hrp.Material = Enum.Material.Neon
hrp.Color = hitboxColor
hrp.CanCollide = false
hrp.Massless = true
table.insert(hitboxParts, hrp)
end
end
end
end
local function limparVecna()
for _, c in pairs(vecnaConns) do pcall(function() c:Disconnect() end) end
vecnaConns = {}
for _, l in pairs(vecnaLinhas) do if l and l.Parent then l:Destroy() end end
vecnaLinhas = {}
for _, b in pairs(vecnaBolas) do if b and b.Parent then b:Destroy() end end
vecnaBolas = {}
if vecnaFramePerfil and vecnaFramePerfil.Parent then vecnaFramePerfil:Destroy(); vecnaFramePerfil = nil end
setEfeitoVecna(false)
local mp = playerGuiL:FindFirstChild("MenuPlayersVecna")
if mp then mp.Enabled = false end
end
local function getInfoPlayer(p)
local info = {}
if p.Character then
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if hum then info.hp = math.floor(hum.Health); info.maxHp = math.floor(hum.MaxHealth) end
end
info.passes = {}
return info
end
local function abrirPerfilVecna(p)
if vecnaFramePerfil and vecnaFramePerfil.Parent then vecnaFramePerfil:Destroy(); vecnaFramePerfil = nil end
local frame = Instance.new("Frame", playerGuiL:FindFirstChild("VecnaGui") or playerGuiL)
frame.Size = UDim2.new(0, 280, 0, 380)
frame.Position = UDim2.new(0.5, -140, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(5, 0, 0)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 0
frame.ZIndex = 20
addCorner(frame, 0.05)
addStroke(frame, COR_NEON, 2)
tornarArrastavel(frame)
vecnaFramePerfil = frame
local titulo = Instance.new("TextLabel", frame)
titulo.Size = UDim2.new(1,-40,0,32)
titulo.Position = UDim2.new(0,8,0,6)
titulo.BackgroundTransparency = 1
titulo.Text = "👤 "..p.Name
titulo.TextColor3 = COR_NEON
titulo.Font = Enum.Font.GothamBold
titulo.TextScaled = true
titulo.ZIndex = 21
local fechar = Instance.new("TextButton", frame)
fechar.Size = UDim2.new(0,28,0,28)
fechar.Position = UDim2.new(1,-32,0,4)
fechar.Text = "✕"
fechar.TextColor3 = COR_TEXTO
fechar.BackgroundColor3 = Color3.fromRGB(60,0,0)
fechar.Font = Enum.Font.GothamBold
fechar.TextScaled = true
fechar.BorderSizePixel = 0
fechar.ZIndex = 22
addCorner(fechar, 0.3)
fechar.MouseButton1Click:Connect(function() frame:Destroy(); vecnaFramePerfil = nil end)
local thumb = Instance.new("ImageLabel", frame)
thumb.Size = UDim2.new(0, 80, 0, 80)
thumb.Position = UDim2.new(0.5,-40,0,44)
thumb.BackgroundColor3 = Color3.fromRGB(20,0,0)
thumb.BorderSizePixel = 0
thumb.ZIndex = 21
addCorner(thumb, 0.5)
addStroke(thumb, COR_NEON, 1.5)
thumb.Image = "rbxthumb://type=AvatarHeadShot&id="..p.UserId.."&w=150&h=150"
local scroll = Instance.new("ScrollingFrame", frame)
scroll.Size = UDim2.new(1,-16,0,220)
scroll.Position = UDim2.new(0,8,0,134)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.ZIndex = 21
local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0,4)
local function addLinha(txt, cor)
local lbl = Instance.new("TextLabel", scroll)
lbl.Size = UDim2.new(1,-8,0,22)
lbl.BackgroundTransparency = 1
lbl.Text = txt
lbl.TextColor3 = cor or COR_TEXTO
lbl.Font = Enum.Font.Gotham
lbl.TextSize = 13
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.ZIndex = 22
end
task.spawn(function()
local info = getInfoPlayer(p)
if not frame.Parent then return end
if info.hp then addLinha("❤️ HP: "..info.hp.."/"..info.maxHp, Color3.fromRGB(255, math.floor(200*(info.hp/math.max(info.maxHp,1))), 0)) end
local ls = p:FindFirstChild("leaderstats")
if ls then for _, v in pairs(ls:GetChildren()) do addLinha("📊 "..v.Name..": "..tostring(v.Value), Color3.fromRGB(200,200,255)) end end
scroll.CanvasSize = UDim2.new(0,0,0, layout.AbsoluteContentSize.Y + 10)
end)
local btnTp = Instance.new("TextButton", frame)
btnTp.Size = UDim2.new(0.9,0,0,34)
btnTp.Position = UDim2.new(0.05,0,1,-42)
btnTp.Text = "⚡ TELEPORTAR ATÉ "..string.upper(p.Name)
btnTp.TextScaled = true
btnTp.Font = Enum.Font.GothamBold
btnTp.BackgroundColor3 = Color3.fromRGB(30,0,0)
btnTp.TextColor3 = COR_NEON
btnTp.BorderSizePixel = 0
btnTp.ZIndex = 22
addCorner(btnTp, 0.15)
addStroke(btnTp, COR_NEON, 1.5)
btnTp.MouseButton1Click:Connect(function()
local hrp = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
local alvoHrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
if hrp and alvoHrp then hrp.CFrame = alvoHrp.CFrame + Vector3.new(0, 3, 0) end
end)
end
local function ataqueVecna()
if not playerEspiado then return end
local alvoChar = playerEspiado.Character
if not alvoChar then return end
local alvoHRP = alvoChar:FindFirstChild("HumanoidRootPart")
local hrp = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
local hum = playerL.Character and playerL.Character:FindFirstChildOfClass("Humanoid")
if not alvoHRP or not hrp or not hum then return end
local toolEquipada = nil
for _, c in pairs(playerL.Character:GetChildren()) do if c:IsA("Tool") then toolEquipada = c; break end end
if not toolEquipada then return end
local posOriginal = hrp.CFrame
hrp.CFrame = alvoHRP.CFrame * CFrame.new(0, 0, -2)
task.wait(0.2)
local alvoPart = alvoChar:FindFirstChild("Head") or alvoChar:FindFirstChild("UpperTorso") or alvoChar:FindFirstChild("Torso") or alvoHRP
for i = 1, 5 do
pcall(function() mouse.Target = alvoPart; mouse.Hit = CFrame.new(alvoPart.Position) end)
pcall(function() toolEquipada:Activate() end)
task.wait(0.08)
end
task.wait(0.3)
local hrp2 = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
if hrp2 then hrp2.CFrame = posOriginal end
end
local function criarBtnAtacar()
if btnAtacar and btnAtacar.Parent then btnAtacar.Parent:Destroy() end
local g = Instance.new("ScreenGui", playerGuiL)
g.Name = "VecnaAtacarGui"
g.IgnoreGuiInset = true
g.ResetOnSpawn = false
g.DisplayOrder = 10000
btnAtacar = Instance.new("TextButton", g)
btnAtacar.Size = UDim2.new(0, 90, 0, 90)
btnAtacar.Position = UDim2.new(0.5, -45, 0.65, 0)
btnAtacar.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
btnAtacar.BackgroundTransparency = 0.1
btnAtacar.Text = "⚔️\nATACAR"
btnAtacar.TextScaled = true
btnAtacar.TextColor3 = COR_NEON
btnAtacar.Font = Enum.Font.GothamBold
btnAtacar.BorderSizePixel = 0
addCorner(btnAtacar, 0.5)
addStroke(btnAtacar, COR_NEON, 3)
tornarArrastavel(btnAtacar)
btnAtacar.MouseButton1Click:Connect(ataqueVecna)
end
local function removerBtnAtacar()
if btnAtacar and btnAtacar.Parent then btnAtacar.Parent:Destroy(); btnAtacar = nil end
end
local function ativarVecna()
local vecnaGui = playerGuiL:FindFirstChild("VecnaGui")
if vecnaGui then vecnaGui:Destroy() end
vecnaGui = Instance.new("ScreenGui", playerGuiL)
vecnaGui.Name = "VecnaGui"
vecnaGui.IgnoreGuiInset = true
vecnaGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
setEfeitoVecna(true)
local mp = playerGuiL:FindFirstChild("MenuPlayersVecna")
if mp then mp.Enabled = true end
local function criarElementosPlayer(p)
if p == playerL or not p.Character then return end
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
if not hrp then return end
local myChar = playerL.Character
local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myHrp then return end
local att0 = Instance.new("Attachment", myHrp)
att0.Name = "VecnaAtt0_"..p.Name
local att1 = Instance.new("Attachment", hrp)
att1.Name = "VecnaAtt1_"..p.Name
local beam = Instance.new("Beam", workspace.Terrain)
beam.Attachment0 = att0
beam.Attachment1 = att1
beam.Color = ColorSequence.new(COR_NEON)
beam.Width0 = 0.08
beam.Width1 = 0.08
beam.Transparency = NumberSequence.new(0.3)
beam.FaceCamera = true
beam.LightEmission = 1
beam.Segments = 1
table.insert(vecnaLinhas, beam)
table.insert(vecnaLinhas, att0)
table.insert(vecnaLinhas, att1)
local bb = Instance.new("BillboardGui", hrp)
bb.AlwaysOnTop = true
bb.Size = UDim2.new(0, 80, 0, 100)
bb.StudsOffset = Vector3.new(0, 4.5, 0)
bb.Adornee = hrp
bb.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local circulo = Instance.new("Frame", bb)
circulo.Size = UDim2.new(0, 64, 0, 64)
circulo.Position = UDim2.new(0.5, -32, 0, 0)
circulo.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
circulo.BackgroundTransparency = 0.2
circulo.BorderSizePixel = 0
addCorner(circulo, 0.5)
addStroke(circulo, COR_NEON, 2)
local avatar = Instance.new("ImageLabel", circulo)
avatar.Size = UDim2.new(1,-6,1,-6)
avatar.Position = UDim2.new(0,3,0,3)
avatar.BackgroundTransparency = 1
avatar.Image = "rbxthumb://type=AvatarHeadShot&id="..p.UserId.."&w=150&h=150"
addCorner(avatar, 0.5)
local nomeLbl = Instance.new("TextLabel", bb)
nomeLbl.Size = UDim2.new(1,0,0,20)
nomeLbl.Position = UDim2.new(0,0,0,66)
nomeLbl.BackgroundTransparency = 1
nomeLbl.Text = p.Name
nomeLbl.TextColor3 = COR_BRANCO
nomeLbl.Font = Enum.Font.GothamBold
nomeLbl.TextScaled = true
nomeLbl.TextStrokeTransparency = 0.2
nomeLbl.TextStrokeColor3 = Color3.new(0,0,0)
local hum = p.Character:FindFirstChildOfClass("Humanoid")
local hpLbl = Instance.new("TextLabel", bb)
hpLbl.Size = UDim2.new(1,0,0,16)
hpLbl.Position = UDim2.new(0,0,0,88)
hpLbl.BackgroundTransparency = 1
hpLbl.Text = hum and ("❤️ "..math.floor(hum.Health).."/"..math.floor(hum.MaxHealth)) or ""
hpLbl.TextColor3 = Color3.fromRGB(255,180,180)
hpLbl.Font = Enum.Font.Gotham
hpLbl.TextScaled = true
hpLbl.TextStrokeTransparency = 0.3
local btn = Instance.new("TextButton", circulo)
btn.Size = UDim2.new(1,0,1,0)
btn.BackgroundTransparency = 1
btn.Text = ""
btn.ZIndex = 5
btn.MouseButton1Click:Connect(function() abrirPerfilVecna(p) end)
table.insert(vecnaBolas, bb)
local conn = runService.Heartbeat:Connect(function()
if not vecnaAtivo then return end
if p.Character then
local h = p.Character:FindFirstChildOfClass("Humanoid")
if h then hpLbl.Text = "❤️ "..math.floor(h.Health).."/"..math.floor(h.MaxHealth) end
end
end)
table.insert(vecnaConns, conn)
end
for _, p in pairs(game.Players:GetPlayers()) do criarElementosPlayer(p) end
local addConn = game.Players.PlayerAdded:Connect(function(p)
p.CharacterAdded:Connect(function() task.wait(1); criarElementosPlayer(p) end)
end)
table.insert(vecnaConns, addConn)
end
local guiPlayers = Instance.new("ScreenGui", playerGuiL)
guiPlayers.Name = "MenuPlayersVecna"
guiPlayers.IgnoreGuiInset = true
guiPlayers.ResetOnSpawn = false
guiPlayers.DisplayOrder = 50
guiPlayers.Enabled = false
local painelPlayers = Instance.new("Frame", guiPlayers)
painelPlayers.Size = UDim2.new(0, 240, 0, 380)
painelPlayers.Position = UDim2.new(0, -240, 0.15, 0)
painelPlayers.BackgroundColor3 = Color3.fromRGB(5, 0, 0)
painelPlayers.BorderSizePixel = 0
addCorner(painelPlayers, 0.04)
addStroke(painelPlayers, COR_NEON, 2)
local headerPlayers = Instance.new("Frame", painelPlayers)
headerPlayers.Size = UDim2.new(1, 0, 0, 36)
headerPlayers.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
headerPlayers.BorderSizePixel = 0
addCorner(headerPlayers, 0.2)
local tituloPlayers = Instance.new("TextLabel", headerPlayers)
tituloPlayers.Size = UDim2.new(1, -40, 1, 0)
tituloPlayers.Position = UDim2.new(0, 8, 0, 0)
tituloPlayers.BackgroundTransparency = 1
tituloPlayers.Text = "👁 PLAYERS"
tituloPlayers.TextColor3 = COR_NEON
tituloPlayers.Font = Enum.Font.GothamBold
tituloPlayers.TextScaled = true
tituloPlayers.TextXAlignment = Enum.TextXAlignment.Left
local btnVoltarHeader = Instance.new("TextButton", headerPlayers)
btnVoltarHeader.Size = UDim2.new(0, 28, 0, 28)
btnVoltarHeader.Position = UDim2.new(1, -32, 0, 4)
btnVoltarHeader.Text = "←"
btnVoltarHeader.TextColor3 = COR_TEXTO
btnVoltarHeader.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
btnVoltarHeader.Font = Enum.Font.GothamBold
btnVoltarHeader.TextScaled = true
btnVoltarHeader.BorderSizePixel = 0
btnVoltarHeader.Visible = false
addCorner(btnVoltarHeader, 0.3)
local conteudoFrame = Instance.new("Frame", painelPlayers)
conteudoFrame.Size = UDim2.new(1, -10, 1, -46)
conteudoFrame.Position = UDim2.new(0, 5, 0, 40)
conteudoFrame.BackgroundTransparency = 1
conteudoFrame.BorderSizePixel = 0
local toggleMenuPlayers = Instance.new("TextButton", guiPlayers)
toggleMenuPlayers.Size = UDim2.new(0, 38, 0, 80)
toggleMenuPlayers.Position = UDim2.new(0, 0, 0.15, 0)
toggleMenuPlayers.BackgroundColor3 = Color3.fromRGB(15, 0, 0)
toggleMenuPlayers.Text = "👁\n▶"
toggleMenuPlayers.TextColor3 = COR_NEON
toggleMenuPlayers.Font = Enum.Font.GothamBold
toggleMenuPlayers.TextScaled = true
toggleMenuPlayers.BorderSizePixel = 0
addCorner(toggleMenuPlayers, 0.2)
addStroke(toggleMenuPlayers, COR_NEON, 2)
local function limparConteudo()
for _, c in pairs(conteudoFrame:GetChildren()) do
if not c:IsA("UICorner") and not c:IsA("UIStroke") then c:Destroy() end
end
end
mostrarPaginaLista = function()
btnVoltarHeader.Visible = false
tituloPlayers.Text = "👁 PLAYERS"
limparConteudo()
local scroll = Instance.new("ScrollingFrame", conteudoFrame)
scroll.Size = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = COR_NEON
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 4)
for _, p in pairs(game.Players:GetPlayers()) do
local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
local hp = hum and math.floor(hum.Health) or 0
local maxHp = hum and math.floor(hum.MaxHealth) or 1
local btn = Instance.new("TextButton", scroll)
btn.Size = UDim2.new(1, -6, 0, 38)
local marca = (p == playerL) and " (você)" or ""
btn.Text = " "..p.Name..marca.." ❤️"..hp.."/"..maxHp
btn.TextScaled = true
btn.Font = Enum.Font.Gotham
btn.BackgroundColor3 = (p == playerL) and Color3.fromRGB(30,10,30) or Color3.fromRGB(20,0,0)
btn.TextColor3 = COR_TEXTO
btn.BorderSizePixel = 0
btn.TextXAlignment = Enum.TextXAlignment.Left
addCorner(btn, 0.2)
addStroke(btn, (p == playerL) and Color3.fromRGB(180,0,255) or COR_INATIVO, 1)
btn.MouseButton1Click:Connect(function() mostrarPaginaPerfil(p) end)
end
end
mostrarPaginaPerfil = function(p)
btnVoltarHeader.Visible = true
tituloPlayers.Text = "👤 "..p.Name
limparConteudo()
local scroll = Instance.new("ScrollingFrame", conteudoFrame)
scroll.Size = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = COR_NEON
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 5)
local centro = Instance.new("Frame", scroll)
centro.Size = UDim2.new(1, 0, 0, 64)
centro.BackgroundTransparency = 1
centro.LayoutOrder = 1
local thumb = Instance.new("ImageLabel", centro)
thumb.Size = UDim2.new(0, 60, 0, 60)
thumb.Position = UDim2.new(0.5, -30, 0, 2)
thumb.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
thumb.BorderSizePixel = 0
addCorner(thumb, 0.5)
addStroke(thumb, COR_NEON, 1.5)
thumb.Image = "rbxthumb://type=AvatarHeadShot&id="..p.UserId.."&w=150&h=150"
local acoes = {
{"⚡ Teleportar", function()
local hrp = playerL.Character and playerL.Character:FindFirstChild("HumanoidRootPart")
local alvo = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
if hrp and alvo and p ~= playerL then hrp.CFrame = alvo.CFrame + Vector3.new(0,3,0) end
end},
{"🫁 Sufocar", function()
local tool = playerL.Backpack:FindFirstChild("Suffocate") or (playerL.Character and playerL.Character:FindFirstChild("Suffocate"))
local hum = playerL.Character and playerL.Character:FindFirstChildOfClass("Humanoid")
if tool and hum then hum:EquipTool(tool) end
end},
{"👁 Dominar", function()
local tool = playerL.Backpack:FindFirstChild("Domain") or (playerL.Character and playerL.Character:FindFirstChild("Domain"))
local hum = playerL.Character and playerL.Character:FindFirstChildOfClass("Humanoid")
if tool and hum then hum:EquipTool(tool) end
end},
{"📋 Ver Gamepasses", function() mostrarPaginaGamepass(p) end},
{"📷 Espiar", function()
if p == playerL then return end
local alvo = p.Character and p.Character:FindFirstChild("Humanoid")
if alvo then
cameraL.CameraSubject = alvo
cameraL.CameraType = Enum.CameraType.Custom
playerEspiado = p
criarBtnAtacar()
end
end},
{"🔙 Voltar Câmera", function()
local meuHum = playerL.Character and playerL.Character:FindFirstChildOfClass("Humanoid")
if meuHum then
cameraL.CameraSubject = meuHum
cameraL.CameraType = Enum.CameraType.Custom
playerEspiado = nil
removerBtnAtacar()
end
end},
}
for i, ac in ipairs(acoes) do
local btn = Instance.new("TextButton", scroll)
btn.Size = UDim2.new(1, -6, 0, 36)
btn.LayoutOrder = i + 1
btn.Text = ac[1]
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
btn.TextColor3 = COR_TEXTO
btn.BorderSizePixel = 0
addCorner(btn, 0.2)
addStroke(btn, COR_INATIVO, 1)
btn.MouseButton1Click:Connect(ac[2])
end
end
mostrarPaginaGamepass = function(p)
btnVoltarHeader.Visible = true
tituloPlayers.Text = "💎 "..p.Name
limparConteudo()
local scroll = Instance.new("ScrollingFrame", conteudoFrame)
scroll.Size = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = COR_NEON
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 5)
for i, gp in ipairs(GAMEPASSES) do
local frameGP = Instance.new("Frame", scroll)
frameGP.Size = UDim2.new(1, -6, 0, 50)
frameGP.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
frameGP.BorderSizePixel = 0
frameGP.LayoutOrder = i
addCorner(frameGP, 0.15)
addStroke(frameGP, COR_INATIVO, 1)
local lblNome = Instance.new("TextLabel", frameGP)
lblNome.Size = UDim2.new(1, -10, 0.5, 0)
lblNome.Position = UDim2.new(0, 5, 0, 0)
lblNome.BackgroundTransparency = 1
lblNome.Text = gp.nome
lblNome.TextColor3 = COR_TEXTO
lblNome.Font = Enum.Font.GothamBold
lblNome.TextScaled = true
lblNome.TextXAlignment = Enum.TextXAlignment.Left
local lblStatus = Instance.new("TextLabel", frameGP)
lblStatus.Size = UDim2.new(1, -10, 0.5, 0)
lblStatus.Position = UDim2.new(0, 5, 0.5, 0)
lblStatus.BackgroundTransparency = 1
lblStatus.Text = "Verificando..."
lblStatus.TextColor3 = Color3.fromRGB(180,180,180)
lblStatus.Font = Enum.Font.Gotham
lblStatus.TextScaled = true
lblStatus.TextXAlignment = Enum.TextXAlignment.Left
task.spawn(function()
local ok, tem = pcall(function() return MarketplaceService:UserOwnsGamePassAsync(p.UserId, gp.id) end)
if ok and tem then lblStatus.Text = "✅ POSSUI - "..gp.preco; lblStatus.TextColor3 = Color3.fromRGB(0, 255, 100)
else lblStatus.Text = "❌ Não possui - "..gp.preco; lblStatus.TextColor3 = Color3.fromRGB(255, 80, 80) end
end)
end
end
btnVoltarHeader.MouseButton1Click:Connect(function() mostrarPaginaLista() end)
toggleMenuPlayers.MouseButton1Click:Connect(function()
menuPlayersAberto = not menuPlayersAberto
local alvoPainel = menuPlayersAberto and UDim2.new(0, 38, 0.15, 0) or UDim2.new(0, -240, 0.15, 0)
local alvoToggle = menuPlayersAberto and UDim2.new(0, 278, 0.15, 0) or UDim2.new(0, 0, 0.15, 0)
local info = TweenInfo.new(0.25, Enum.EasingStyle.Quad)
TweenService:Create(painelPlayers, info, {Position = alvoPainel}):Play()
TweenService:Create(toggleMenuPlayers, info, {Position = alvoToggle}):Play()
toggleMenuPlayers.Text = menuPlayersAberto and "👁\n◀" or "👁\n▶"
if menuPlayersAberto then mostrarPaginaLista() end
end)
local function onCharacterAdded()
limparESP()
restaurarHitbox()
task.wait(1)
if hitboxAtivo then aplicarHitbox() end
if vecnaAtivo then limparVecna(); task.wait(0.5); ativarVecna() end
end
local function setupPlayer(p)
p.CharacterAdded:Connect(function()
if espLabels[p.Name] then
if espLabels[p.Name].bg and espLabels[p.Name].bg.Parent then espLabels[p.Name].bg:Destroy() end
if espLabels[p.Name].highlight and espLabels[p.Name].highlight.Parent then espLabels[p.Name].highlight:Destroy() end
espLabels[p.Name] = nil
end
hitboxOriginais[p.Name] = nil
if p == playerL then onCharacterAdded() end
task.wait(1.5)
if hitboxAtivo and p ~= playerL then aplicarHitbox() end
end)
end
game.Players.PlayerAdded:Connect(setupPlayer)
for _, p in pairs(game.Players:GetPlayers()) do setupPlayer(p) end
game.Players.PlayerRemoving:Connect(function(p)
if espLabels[p.Name] then
if espLabels[p.Name].bg and espLabels[p.Name].bg.Parent then espLabels[p.Name].bg:Destroy() end
if espLabels[p.Name].highlight and espLabels[p.Name].highlight.Parent then espLabels[p.Name].highlight:Destroy() end
espLabels[p.Name] = nil
end
hitboxOriginais[p.Name] = nil
end)
runService.RenderStepped:Connect(function()
pcall(function() starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false) end)
if ferramentaAtual and playerL.Character then
local hum = playerL.Character:FindFirstChildOfClass("Humanoid")
if hum and not playerL.Character:FindFirstChild(ferramentaAtual.Name) then pcall(function() hum:EquipTool(ferramentaAtual) end) end
end
if shiftLockEnabled and playerL.Character then
local hrp = playerL.Character:FindFirstChild("HumanoidRootPart")
if hrp then hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(cameraL.CFrame.LookVector.X*10000, hrp.Position.Y, cameraL.CFrame.LookVector.Z*10000)) end
end
pcall(atualizarESP)
end)
task.spawn(function()
while true do
if autoClick then
local train = ReplicatedStorage:FindFirstChild("train", true)
if train then pcall(function() train:FireServer() end) end
end
task.wait(0.05)
end
end)
if playerGuiL:FindFirstChild("MenuBattlegrounds") then playerGuiL.MenuBattlegrounds:Destroy() end
local screenGui = Instance.new("ScreenGui", playerGuiL)
screenGui.Name = "MenuBattlegrounds"
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
local PAINEL_W = 110
local PAINEL_H = 440
local painelLateral = Instance.new("ScrollingFrame", screenGui)
painelLateral.Size = UDim2.new(0, PAINEL_W, 0, PAINEL_H)
painelLateral.Position = UDim2.new(1, 0, 0.12, 0)
painelLateral.BackgroundColor3 = Color3.fromRGB(8,0,0)
painelLateral.BackgroundTransparency = 0.15
painelLateral.BorderSizePixel = 0
painelLateral.CanvasSize = UDim2.new(0, 0, 0, 800)
painelLateral.AutomaticCanvasSize = Enum.AutomaticSize.Y
painelLateral.ScrollBarThickness = 6
painelLateral.ScrollBarImageColor3 = COR_NEON
painelLateral.ScrollingDirection = Enum.ScrollingDirection.Y
painelLateral.Active = true
addCorner(painelLateral, 0.05)
addStroke(painelLateral, COR_NEON, 1.5)
local toggleBtn = Instance.new("TextButton", screenGui)
toggleBtn.Size = UDim2.new(0, 28, 0, 50)
toggleBtn.Position = UDim2.new(1, -28, 0.12, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(15,0,0)
toggleBtn.BackgroundTransparency = 0.1
toggleBtn.Text = "◀"
toggleBtn.TextSize = 14
toggleBtn.TextColor3 = COR_NEON
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.BorderSizePixel = 0
addCorner(toggleBtn, 0.2)
addStroke(toggleBtn, COR_NEON, 1.5)
local menuAberto = false
toggleBtn.MouseButton1Click:Connect(function()
menuAberto = not menuAberto
local info = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
TweenService:Create(painelLateral, info, {Position = menuAberto and UDim2.new(1, -PAINEL_W, 0.12, 0) or UDim2.new(1, 0, 0.12, 0)}):Play()
TweenService:Create(toggleBtn, info, {Position = menuAberto and UDim2.new(1, -PAINEL_W-28, 0.12, 0) or UDim2.new(1, -28, 0.12, 0)}):Play()
toggleBtn.Text = menuAberto and "▶" or "◀"
end)
local itens = {
{"🧠", "Brain", "autoClick"},
{"🌀", "Tele", "tele"},
{"🖱️", "Shift", "shiftLock"},
{"👁️", "ESP", "esp"},
{"⬡", "Hitbox", "hitbox"},
{"⚡", "Status", "status"},
{"🕰️", "Vecna", "vecna"},
{"👹", "Criaturas", "criaturas"},
{"🕊️", "Pacífico", "pacifico"},
{"✨", "Quebra D", "quebraDim"},
{"🗿", "Inabalável", "inabalavel"},
{"☠️", "Karma", "karma"},
{"🔥", "Fúria", "furia"},
{"🌀", "Órbita", "orbitaMental"},
{"🛡", "Cúpula", "cupulaMental"},
{"💀", "Renascido", "renascido"},
}
local botoesMenu = {}
local COLS = 2
local PAD_X = 8
local PAD_Y = 8
local CELL_W = (PAINEL_W - PAD_X * (COLS+1)) / COLS
for i, item in ipairs(itens) do
local col = (i-1) % COLS
local row = math.floor((i-1) / COLS)
local x = PAD_X + col * (CELL_W + PAD_X)
local y = PAD_Y + row * 54
local frame = Instance.new("Frame", painelLateral)
frame.Size = UDim2.new(0, CELL_W, 0, 44)
frame.Position = UDim2.new(0, x, 0, y)
frame.BackgroundTransparency = 1
local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(1, 0, 0, 30)
btn.Position = UDim2.new(0, 0, 0, 0)
btn.BackgroundColor3 = COR_ESCURO
btn.BackgroundTransparency = 0.2
btn.Text = item[1]
btn.TextSize = 18
btn.TextColor3 = COR_TEXTO
btn.Font = Enum.Font.GothamBold
btn.BorderSizePixel = 0
addCorner(btn, 0.2); addStroke(btn)
local lbl = Instance.new("TextLabel", frame)
lbl.Size = UDim2.new(1, 0, 0, 14)
lbl.Position = UDim2.new(0, 0, 0, 30)
lbl.BackgroundTransparency = 1
lbl.Text = item[2]
lbl.TextSize = 10
lbl.TextColor3 = Color3.fromRGB(200, 150, 150)
lbl.Font = Enum.Font.Gotham
botoesMenu[item[3]] = btn
end
local hitboxMenu = Instance.new("Frame", screenGui)
hitboxMenu.Size = UDim2.new(0, 200, 0, 220)
hitboxMenu.Position = UDim2.new(1, -320, 0.12, 0)
hitboxMenu.BackgroundColor3 = Color3.fromRGB(10,0,0)
hitboxMenu.BackgroundTransparency = 0.15
hitboxMenu.Visible = false
hitboxMenu.BorderSizePixel = 0
addCorner(hitboxMenu, 0.05); addStroke(hitboxMenu)
local tituloHb = Instance.new("TextLabel", hitboxMenu)
tituloHb.Size = UDim2.new(1,0,0,28); tituloHb.Position = UDim2.new(0,0,0,4)
tituloHb.BackgroundTransparency = 1; tituloHb.Text = "⬡ HITBOX"
tituloHb.TextColor3 = COR_NEON; tituloHb.Font = Enum.Font.GothamBold
tituloHb.TextScaled = true
tornarArrastavel(hitboxMenu, tituloHb)
local sizeLabel = Instance.new("TextLabel", hitboxMenu)
sizeLabel.Size = UDim2.new(1,0,0,22); sizeLabel.Position = UDim2.new(0,0,0,36)
sizeLabel.BackgroundTransparency = 1; sizeLabel.Text = "Tamanho: "..hitboxSize
sizeLabel.TextColor3 = Color3.fromRGB(255,200,200)
sizeLabel.Font = Enum.Font.Gotham; sizeLabel.TextScaled = true
local function criarBtnSlider(pai, txt, pos)
local b = Instance.new("TextButton", pai)
b.Size = UDim2.new(0,55,0,28); b.Position = pos
b.Text = txt; b.TextScaled = true; b.Font = Enum.Font.GothamBold
b.BackgroundColor3 = Color3.fromRGB(30,0,0)
b.TextColor3 = COR_NEON; b.BorderSizePixel = 0
addCorner(b, 0.2); addStroke(b)
return b
end
criarBtnSlider(hitboxMenu,"－",UDim2.new(0,15,0,65)).MouseButton1Click:Connect(function()
hitboxSize=math.max(2,hitboxSize-2); sizeLabel.Text="Tamanho: "..hitboxSize; aplicarHitbox()
end)
criarBtnSlider(hitboxMenu,"＋",UDim2.new(0,130,0,65)).MouseButton1Click:Connect(function()
hitboxSize=math.min(50,hitboxSize+2); sizeLabel.Text="Tamanho: "..hitboxSize; aplicarHitbox()
end)
local corLb = Instance.new("TextLabel", hitboxMenu)
corLb.Size = UDim2.new(1,0,0,20); corLb.Position = UDim2.new(0,0,0,100)
corLb.BackgroundTransparency = 1; corLb.Text = "Cor:"
corLb.TextColor3 = Color3.fromRGB(255,200,200)
corLb.Font = Enum.Font.Gotham; corLb.TextScaled = true
for i, c in ipairs({
{"🔴 Neon", Color3.fromRGB(220,20,20)},
{"⚪ Branco", Color3.fromRGB(255,255,255)},
{"🟣 Roxo", Color3.fromRGB(180,0,255)},
{"🟠 Laranja", Color3.fromRGB(255,100,0)},
}) do
local b = Instance.new("TextButton", hitboxMenu)
b.Size = UDim2.new(0.45,0,0,22)
b.Position = UDim2.new(i%2==0 and 0.52 or 0.03, 0, 0, 125+math.floor((i-1)/2)*30)
b.Text = c[1]; b.TextScaled = true; b.Font = Enum.Font.Gotham
b.BackgroundColor3 = Color3.fromRGB(20,0,0)
b.TextColor3 = COR_TEXTO; b.BorderSizePixel = 0
addCorner(b, 0.2)
b.MouseButton1Click:Connect(function() hitboxColor=c[2]; aplicarHitbox() end)
end
local statusMenu = Instance.new("Frame", screenGui)
statusMenu.Size = UDim2.new(0, 220, 0, 360)
statusMenu.Position = UDim2.new(1, -340, 0.12, 0)
statusMenu.BackgroundColor3 = Color3.fromRGB(10,0,0)
statusMenu.BackgroundTransparency = 0.1
statusMenu.Visible = false
statusMenu.BorderSizePixel = 0
addCorner(statusMenu, 0.04)
addStroke(statusMenu, COR_NEON, 2)
local tituloStatus = Instance.new("TextLabel", statusMenu)
tituloStatus.Size = UDim2.new(1,-10,0,30); tituloStatus.Position = UDim2.new(0,8,0,4)
tituloStatus.BackgroundTransparency = 1
tituloStatus.Text = "⚡ AUTO STATUS"
tituloStatus.TextColor3 = COR_NEON
tituloStatus.Font = Enum.Font.GothamBold
tituloStatus.TextScaled = true
tituloStatus.TextXAlignment = Enum.TextXAlignment.Left
tornarArrastavel(statusMenu, tituloStatus)
local quantidadeAlvo = 1000
local STATUS_MAP = {
{label = "Dano", frame = "Damage"},
{label = "Resistência", frame = "Resistence"},
{label = "Alcance", frame = "alcance"},
{label = "Poder", frame = "Power"},
}
local function acharBotaoMais5(nomeFrame)
local statusGuiJogo = playerGuiL:FindFirstChild("status")
if not statusGuiJogo then return nil end
for _, f in pairs(statusGuiJogo:GetDescendants()) do
if f:IsA("Frame") and f.Name:lower() == nomeFrame:lower() then
local btn = f:FindFirstChild("AddPoint2", true)
if btn then return btn end
end
end
return nil
end
local function clicar(btn)
if not btn or not btn.Parent then return end
pcall(function()
if firesignal then firesignal(btn.MouseButton1Click); firesignal(btn.Activated) end
end)
pcall(function()
if getconnections then
for _, c in pairs(getconnections(btn.MouseButton1Click)) do pcall(function() c.Function() end) end
for _, c in pairs(getconnections(btn.Activated)) do pcall(function() c.Function() end) end
end
end)
end
local lblQtd = Instance.new("TextLabel", statusMenu)
lblQtd.Size = UDim2.new(1, -16, 0, 16)
lblQtd.Position = UDim2.new(0, 8, 0, 42)
lblQtd.BackgroundTransparency = 1
lblQtd.Text = "Cliques de +5:"
lblQtd.TextColor3 = Color3.fromRGB(255, 200, 200)
lblQtd.Font = Enum.Font.Gotham
lblQtd.TextSize = 12
lblQtd.TextXAlignment = Enum.TextXAlignment.Left
local inputQtd = Instance.new("TextBox", statusMenu)
inputQtd.Size = UDim2.new(1, -16, 0, 34)
inputQtd.Position = UDim2.new(0, 8, 0, 62)
inputQtd.Text = "1000"
inputQtd.PlaceholderText = "Ex: 1000"
inputQtd.TextColor3 = COR_TEXTO
inputQtd.BackgroundColor3 = Color3.fromRGB(20, 0, 0)
inputQtd.Font = Enum.Font.GothamBold
inputQtd.TextSize = 18
inputQtd.BorderSizePixel = 0
inputQtd.ClearTextOnFocus = false
addCorner(inputQtd, 0.15)
addStroke(inputQtd, COR_NEON, 1.5)
inputQtd:GetPropertyChangedSignal("Text"):Connect(function()
local n = tonumber(inputQtd.Text)
if n and n > 0 then quantidadeAlvo = math.floor(n) end
end)
for i, info in ipairs(STATUS_MAP) do
local btn = Instance.new("TextButton", statusMenu)
btn.Size = UDim2.new(1, -16, 0, 46)
btn.Position = UDim2.new(0, 8, 0, 108 + (i-1)*52)
btn.Text = "⚡ " .. info.label
btn.TextSize = 15
btn.Font = Enum.Font.GothamBold
btn.BackgroundColor3 = Color3.fromRGB(25, 0, 0)
btn.TextColor3 = COR_TEXTO
btn.BorderSizePixel = 0
addCorner(btn, 0.15)
local bs = addStroke(btn, Color3.fromRGB(80, 0, 0), 1.5)
btn.MouseButton1Click:Connect(function()
local b = acharBotaoMais5(info.frame)
if not b then btn.Text = "❌ Não achado!"; task.wait(1.5); btn.Text = "⚡ " .. info.label; return end
local qtd = quantidadeAlvo
btn.Text = "⏳ Adicionando..."
btn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
bs.Color = COR_NEON
task.spawn(function()
local feitos = 0
for j = 1, qtd do
clicar(b)
feitos = feitos + 1
if feitos % 500 == 0 then task.wait(); btn.Text = "⏳ " .. feitos .. "/" .. qtd end
end
btn.Text = "✅ +" .. qtd
task.wait(1.5)
btn.Text = "⚡ " .. info.label
btn.BackgroundColor3 = Color3.fromRGB(25, 0, 0)
bs.Color = Color3.fromRGB(80, 0, 0)
end)
end)
end

local CRIATURAS_INFO = {
	{
		nome = "Demogorgon",
		emoji = "🐾",
		hp = "2K - 2M",
		lore = "Predador faminto do Mundo Invertido. Sem olhos, mas com sentidos afiados. Sua face e uma flor carnivora que se abre revelando dentes. Caca em silencio, escala paredes.",
		niveis = "I (2K) → II (20K) → III (200K) → IV (500K) → V (1M) → VI (1.5M) → Elite (2M)",
		comoDerrotar = "Use Telecinese pra arremessa-lo. Brain Power os afasta. Cuidado: feridos entram em furia.",
		fraqueza = "Som alto. Brain Power."
	},
	{
		nome = "Demobat",
		emoji = "🦇",
		hp = "8K",
		lore = "Aberracoes voadoras. Saem das vinhas em enxames quando algo perturba o Mundo Invertido. Mandibulas tetra-articuladas. Cheiram sangue a quilometros.",
		niveis = "Unico nivel (8K HP, dano 15K)",
		comoDerrotar = "Use Suffocate pra controla-los. Fogo (Shaders) os afasta. Nao fique parado.",
		fraqueza = "Altitude alta. Suffocate."
	},
	{
		nome = "Devorador",
		emoji = "👁️",
		hp = "50,000,000",
		lore = "A entidade primordial. Colossal, seis pernas, quatro olhos sempre fixos em voce. Flutua. Devora consciencias, nao corpos. Conhece todos os seus medos antes mesmo de voce.",
		niveis = "BOSS FINAL - 50M HP - Aparece uma unica vez por mundo",
		comoDerrotar = "Use ENFRENTAR no modo combate. Resista mentalmente. A barra precisa chegar em 0.",
		fraqueza = "Sua fe. Nao desista no combate mental."
	}
}
local criaturasMenu = Instance.new("Frame", screenGui)
criaturasMenu.Size = UDim2.new(0, 280, 0, 380)
criaturasMenu.Position = UDim2.new(1, -400, 0.12, 0)
criaturasMenu.BackgroundColor3 = Color3.fromRGB(8,0,0)
criaturasMenu.BackgroundTransparency = 0.05
criaturasMenu.Visible = false
criaturasMenu.BorderSizePixel = 0
addCorner(criaturasMenu, 0.04); addStroke(criaturasMenu, COR_NEON, 2)
local tituloCrM = Instance.new("TextLabel", criaturasMenu)
tituloCrM.Size = UDim2.new(1,-10,0,30); tituloCrM.Position = UDim2.new(0,8,0,4)
tituloCrM.BackgroundTransparency = 1; tituloCrM.Text = "👹 BESTIÁRIO"
tituloCrM.TextColor3 = COR_NEON; tituloCrM.Font = Enum.Font.GothamBold
tituloCrM.TextScaled = true; tituloCrM.TextXAlignment = Enum.TextXAlignment.Left
tornarArrastavel(criaturasMenu, tituloCrM)
local tabFrameCrM = Instance.new("Frame", criaturasMenu)
tabFrameCrM.Size = UDim2.new(1,-10,0,28); tabFrameCrM.Position = UDim2.new(0,5,0,38)
tabFrameCrM.BackgroundTransparency = 1
local conteudoCrM = Instance.new("ScrollingFrame", criaturasMenu)
conteudoCrM.Size = UDim2.new(1,-10,1,-80); conteudoCrM.Position = UDim2.new(0,5,0,72)
conteudoCrM.BackgroundTransparency = 1; conteudoCrM.BorderSizePixel = 0
conteudoCrM.ScrollBarThickness = 3; conteudoCrM.ScrollBarImageColor3 = COR_NEON
conteudoCrM.CanvasSize = UDim2.new(0,0,0,0); conteudoCrM.AutomaticCanvasSize = Enum.AutomaticSize.Y
local lyCrM = Instance.new("UIListLayout", conteudoCrM)
lyCrM.Padding = UDim.new(0,4)
local function showCriaturaInfo(c)
for _, ch in pairs(conteudoCrM:GetChildren()) do
if not ch:IsA("UIListLayout") then ch:Destroy() end
end
local function addLbl(txt, cor, big)
local l = Instance.new("TextLabel", conteudoCrM)
l.Size = UDim2.new(1,-8,0, big and 24 or 18)
l.BackgroundTransparency = 1
l.Text = txt
l.TextColor3 = cor or Color3.fromRGB(220,200,200)
l.Font = big and Enum.Font.GothamBold or Enum.Font.Gotham
l.TextSize = big and 14 or 11
l.TextWrapped = true
l.TextXAlignment = Enum.TextXAlignment.Left
l.TextYAlignment = Enum.TextYAlignment.Top
l.AutomaticSize = Enum.AutomaticSize.Y
end
addLbl(c.emoji .. " " .. c.nome, COR_NEON, true)
addLbl("❤️ HP: " .. c.hp, Color3.fromRGB(255,100,100))
addLbl("📖 LORE:", Color3.fromRGB(180,130,130))
addLbl(c.lore, Color3.fromRGB(220,200,200))
addLbl("📊 NÍVEIS:", Color3.fromRGB(180,130,130))
addLbl(c.niveis, Color3.fromRGB(200,180,180))
addLbl("⚔️ COMO DERROTAR:", Color3.fromRGB(180,130,130))
addLbl(c.comoDerrotar, Color3.fromRGB(220,200,200))
addLbl("💀 FRAQUEZA:", Color3.fromRGB(180,130,130))
addLbl(c.fraqueza, Color3.fromRGB(255,200,100))
if c.nome == "Devorador" then
local btnEnf = Instance.new("TextButton", conteudoCrM)
btnEnf.Size = UDim2.new(1,-8,0,38)
btnEnf.BackgroundColor3 = Color3.fromRGB(60,0,0)
btnEnf.Text = "⚔️ ENFRENTAR O DEVORADOR"
btnEnf.TextColor3 = COR_NEON
btnEnf.Font = Enum.Font.GothamBold
btnEnf.TextSize = 14
btnEnf.BorderSizePixel = 0
addCorner(btnEnf, 0.2); addStroke(btnEnf, COR_NEON, 2)
btnEnf.MouseButton1Click:Connect(function()
if _G.iniciarCombateDevoradorVecna then
_G.iniciarCombateDevoradorVecna()
criaturasMenu.Visible = false
else
btnEnf.Text = "❌ Devorador não está aqui"
task.wait(2)
btnEnf.Text = "⚔️ ENFRENTAR O DEVORADOR"
end
end)
end
end
for i, c in ipairs(CRIATURAS_INFO) do
local btnTab = Instance.new("TextButton", tabFrameCrM)
btnTab.Size = UDim2.new(1/#CRIATURAS_INFO,-4,1,0)
btnTab.Position = UDim2.new((i-1)/#CRIATURAS_INFO,2,0,0)
btnTab.Text = c.emoji
btnTab.TextSize = 18
btnTab.BackgroundColor3 = Color3.fromRGB(20,0,0)
btnTab.TextColor3 = COR_TEXTO
btnTab.Font = Enum.Font.GothamBold
btnTab.BorderSizePixel = 0
addCorner(btnTab, 0.2); addStroke(btnTab, COR_INATIVO, 1)
btnTab.MouseButton1Click:Connect(function() showCriaturaInfo(c) end)
end
showCriaturaInfo(CRIATURAS_INFO[1])

botoesMenu.autoClick.MouseButton1Click:Connect(function() autoClick = not autoClick; setBtn(botoesMenu.autoClick, autoClick) end)
botoesMenu.shiftLock.MouseButton1Click:Connect(function() shiftLockEnabled = not shiftLockEnabled; setBtn(botoesMenu.shiftLock, shiftLockEnabled) end)
botoesMenu.esp.MouseButton1Click:Connect(function() espAtivo = not espAtivo; setBtn(botoesMenu.esp, espAtivo); if not espAtivo then limparESP() end end)
botoesMenu.hitbox.MouseButton1Click:Connect(function()
hitboxAtivo = not hitboxAtivo
hitboxMenu.Visible = hitboxAtivo
statusMenu.Visible = false
criaturasMenu.Visible = false
setBtn(botoesMenu.hitbox, hitboxAtivo)
aplicarHitbox()
end)
botoesMenu.tele.MouseButton1Click:Connect(function()
local ativo = false
for _, v in pairs(playerL.Backpack:GetChildren()) do
if string.find(string.lower(v.Name), "tele") then
local hum = playerL.Character and playerL.Character:FindFirstChildOfClass("Humanoid")
if ferramentaAtual == v then
ferramentaAtual = nil
if hum then hum:UnequipTools() end
else
ferramentaAtual = v
if hum then hum:EquipTool(v) end
ativo = true
end
end
end
setBtn(botoesMenu.tele, ativo)
end)
botoesMenu.status.MouseButton1Click:Connect(function()
statusMenu.Visible = not statusMenu.Visible
hitboxMenu.Visible = false
criaturasMenu.Visible = false
setBtn(botoesMenu.status, statusMenu.Visible)
end)
botoesMenu.vecna.MouseButton1Click:Connect(function()
vecnaAtivo = not vecnaAtivo
setBtn(botoesMenu.vecna, vecnaAtivo)
if vecnaAtivo then ativarVecna() else limparVecna() end
end)
botoesMenu.criaturas.MouseButton1Click:Connect(function()
criaturasMenu.Visible = not criaturasMenu.Visible
hitboxMenu.Visible = false
statusMenu.Visible = false
setBtn(botoesMenu.criaturas, criaturasMenu.Visible)
end)
botoesMenu.pacifico.MouseButton1Click:Connect(function()
_G.modoPacificoVecna = not _G.modoPacificoVecna
setBtn(botoesMenu.pacifico, _G.modoPacificoVecna)
end)

local quebraDimAtiva = false
local healthAnterior = nil
local healthConn = nil
local ultimoTeleporte = 0

local debugGui = Instance.new("ScreenGui")
debugGui.Name = "QuebraDimDebug"
debugGui.ResetOnSpawn = false
debugGui.IgnoreGuiInset = true
debugGui.Parent = playerL:WaitForChild("PlayerGui")

local debugFrame = Instance.new("Frame", debugGui)
debugFrame.Size = UDim2.new(0, 280, 0, 200)
debugFrame.Position = UDim2.new(0, 5, 0, 80)
debugFrame.BackgroundColor3 = Color3.fromRGB(10, 5, 20)
debugFrame.BackgroundTransparency = 0.3
debugFrame.BorderSizePixel = 0
debugFrame.Visible = false
Instance.new("UICorner", debugFrame).CornerRadius = UDim.new(0, 6)
local debugStroke = Instance.new("UIStroke", debugFrame)
debugStroke.Color = Color3.fromRGB(180, 80, 255)
debugStroke.Thickness = 1.5

local debugTitulo = Instance.new("TextLabel", debugFrame)
debugTitulo.Size = UDim2.new(1, 0, 0, 20); debugTitulo.Position = UDim2.new(0, 0, 0, 2)
debugTitulo.BackgroundTransparency = 1; debugTitulo.Text = "✨ QUEBRA DIM"
debugTitulo.TextColor3 = Color3.fromRGB(200, 150, 255); debugTitulo.Font = Enum.Font.GothamBold
debugTitulo.TextSize = 12

local debugScroll = Instance.new("ScrollingFrame", debugFrame)
debugScroll.Size = UDim2.new(1, -6, 1, -25); debugScroll.Position = UDim2.new(0, 3, 0, 22)
debugScroll.BackgroundTransparency = 1; debugScroll.BorderSizePixel = 0
debugScroll.ScrollBarThickness = 3; debugScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
debugScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
local debugLayout = Instance.new("UIListLayout", debugScroll)
debugLayout.Padding = UDim.new(0, 1)

local debugLogs = {}
local function debugLog(txt)
	table.insert(debugLogs, 1, "[" .. os.date("%H:%M:%S") .. "] " .. txt)
	if #debugLogs > 30 then table.remove(debugLogs) end
	for _, c in ipairs(debugScroll:GetChildren()) do
		if c:IsA("TextLabel") then c:Destroy() end
	end
	for i, t in ipairs(debugLogs) do
		local l = Instance.new("TextLabel", debugScroll)
		l.Size = UDim2.new(1, -4, 0, 0); l.AutomaticSize = Enum.AutomaticSize.Y
		l.BackgroundTransparency = 1; l.Text = t
		l.TextColor3 = Color3.fromRGB(220, 220, 240); l.Font = Enum.Font.SourceSans
		l.TextSize = 11; l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextWrapped = true; l.LayoutOrder = i
	end
end

local function acharAtacante()
	local char = playerL.Character
	if not char then return nil end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return nil end
	local minhaPos = hrp.Position
	local minhaDir = hrp.CFrame.LookVector
	minhaDir = Vector3.new(minhaDir.X, 0, minhaDir.Z)
	if minhaDir.Magnitude < 0.01 then return nil end
	minhaDir = minhaDir.Unit

	local melhor = nil
	local melhorDot = 0.75
	local melhorDist = math.huge

	for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
		if p ~= playerL and p.Character then
			local hrpOut = p.Character:FindFirstChild("HumanoidRootPart")
			local humOut = p.Character:FindFirstChildOfClass("Humanoid")
			if hrpOut and humOut and humOut.Health > 0 then
				local pra = hrpOut.Position - minhaPos
				local dist = pra.Magnitude
				local dirPra = Vector3.new(pra.X, 0, pra.Z)
				if dirPra.Magnitude > 0.01 then
					dirPra = dirPra.Unit
					local dot = minhaDir:Dot(dirPra)
					if dot > melhorDot then
						if dot > 0.95 and melhorDot < 0.95 then
							melhor = hrpOut
							melhorDot = dot
							melhorDist = dist
						elseif dist < melhorDist then
							melhor = hrpOut
							melhorDot = dot
							melhorDist = dist
						end
					end
				end
			end
		end
	end

	if melhor then
		debugLog("✓ Achou: " .. (melhor.Parent and melhor.Parent.Name or "?") .. " dot=" .. string.format("%.2f", melhorDot) .. " dist=" .. string.format("%.0f", melhorDist))
	else
		debugLog("✗ Nenhum alinhado (dot>0.75) na direcao")
		local char = playerL.Character
		if char and char:FindFirstChild("HumanoidRootPart") then
			local hrp = char.HumanoidRootPart
			local d = hrp.CFrame.LookVector
			d = Vector3.new(d.X, 0, d.Z)
			if d.Magnitude > 0.01 then
				d = d.Unit
				for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
					if p ~= playerL and p.Character then
						local h = p.Character:FindFirstChild("HumanoidRootPart")
						if h then
							local pra = h.Position - hrp.Position
							local dp = Vector3.new(pra.X, 0, pra.Z)
							if dp.Magnitude > 0.01 then
								local dot = d:Dot(dp.Unit)
								debugLog("  " .. p.Name .. " dot=" .. string.format("%.2f", dot))
							end
						end
					end
				end
			end
		end
	end
	return melhor
end

local function teleportarAtrasDe(hrpAlvo)
	local char = playerL.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	pcall(function()
		for _, c in ipairs(hrp:GetChildren()) do
			if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
				or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
				or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity")
				or c:IsA("RopeConstraint") then
				c:Destroy()
			end
		end
		hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	end)

	if not hrpAlvo or not hrpAlvo.Parent then return end
	local lookDir = hrpAlvo.CFrame.LookVector
	lookDir = Vector3.new(lookDir.X, 0, lookDir.Z)
	if lookDir.Magnitude < 0.01 then lookDir = Vector3.new(0, 0, -1) else lookDir = lookDir.Unit end
	local posAtras = hrpAlvo.Position - lookDir * 5

	local rayOrigem = posAtras + Vector3.new(0, 50, 0)
	local rp = RaycastParams.new()
	rp.FilterDescendantsInstances = {char}
	rp.FilterType = Enum.RaycastFilterType.Exclude
	local res = workspace:Raycast(rayOrigem, Vector3.new(0, -200, 0), rp)
	local yFinal = hrpAlvo.Position.Y
	if res then yFinal = res.Position.Y + 3 end
	local posFinal = Vector3.new(posAtras.X, yFinal, posAtras.Z)

	pcall(function()
		hrp.CFrame = CFrame.lookAt(posFinal, hrpAlvo.Position)
		hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	end)

	task.spawn(function()
		local posReferencia = posFinal
		local t0 = tick()
		while tick() - t0 < 1.5 do
			task.wait(0.05)
			if hrp and hrp.Parent then
				for _, c in ipairs(hrp:GetChildren()) do
					if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
						or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
						or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity")
						or c:IsA("RopeConstraint") then
						pcall(function() c:Destroy() end)
					end
				end
				if hrpAlvo and hrpAlvo.Parent then
					local distAtual = (hrp.Position - posReferencia).Magnitude
					if distAtual > 8 then
						local lookD = hrpAlvo.CFrame.LookVector
						lookD = Vector3.new(lookD.X, 0, lookD.Z)
						if lookD.Magnitude > 0.01 then
							lookD = lookD.Unit
							local pAtras = hrpAlvo.Position - lookD * 5
							local rOrig = pAtras + Vector3.new(0, 50, 0)
							local rP = RaycastParams.new()
							rP.FilterDescendantsInstances = {char}
							rP.FilterType = Enum.RaycastFilterType.Exclude
							local rR = workspace:Raycast(rOrig, Vector3.new(0, -200, 0), rP)
							local yF = hrpAlvo.Position.Y
							if rR then yF = rR.Position.Y + 3 end
							local novaPos = Vector3.new(pAtras.X, yF, pAtras.Z)
							pcall(function()
								hrp.CFrame = CFrame.lookAt(novaPos, hrpAlvo.Position)
								hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
								hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
							end)
							posReferencia = novaPos
						end
					end
				end
			end
		end
	end)

	debugLog("🌀 TP atras de " .. (hrpAlvo.Parent and hrpAlvo.Parent.Name or "?"))
end

local ultimoDanoRecebido = 0
local ultimaForcaExterna = 0

local function dispararTP(motivo)
	if not quebraDimAtiva then return end
	local agora = tick()
	if agora - ultimoTeleporte < 0.3 then return end
	ultimoTeleporte = agora
	debugLog("⚡ " .. motivo)

	local char = playerL.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local velocidadeAtual = hrp and hrp.AssemblyLinearVelocity.Magnitude or 0
	local foiJogado = velocidadeAtual > 60

	if foiJogado then
		local delayInicial = inabalavelAtivo and 3.2 or 0
		debugLog(inabalavelAtivo and "🎯 Throw + Inabalavel: TP em 3.2s" or "🎯 Throw - TP loop 8s")
		task.spawn(function()
			local atacanteSalvo = acharAtacante()
			task.wait(delayInicial)
			local atacante = (atacanteSalvo and atacanteSalvo.Parent) and atacanteSalvo or acharAtacante()
			if not atacante then return end

			if inabalavelAtivo then
				teleportarAtrasDe(atacante)
				return
			end

			local t0 = tick()
			while tick() - t0 < 8 do
				if not atacante or not atacante.Parent then
					atacante = acharAtacante()
					if not atacante then break end
				end
				local ch = playerL.Character
				local meuHrp = ch and ch:FindFirstChild("HumanoidRootPart")
				if not meuHrp then break end
				for _, c in ipairs(meuHrp:GetChildren()) do
					if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
						or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
						or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity")
						or c:IsA("RopeConstraint") then
						pcall(function() c:Destroy() end)
					end
				end
				local lookD = atacante.CFrame.LookVector
				lookD = Vector3.new(lookD.X, 0, lookD.Z)
				if lookD.Magnitude > 0.01 then
					lookD = lookD.Unit
					local posA = atacante.Position - lookD * 5
					local rO = posA + Vector3.new(0, 50, 0)
					local rp = RaycastParams.new()
					rp.FilterDescendantsInstances = {ch}
					rp.FilterType = Enum.RaycastFilterType.Exclude
					local res = workspace:Raycast(rO, Vector3.new(0, -200, 0), rp)
					local yF = atacante.Position.Y
					if res then yF = res.Position.Y + 3 end
					local posF = Vector3.new(posA.X, yF, posA.Z)
					pcall(function()
						meuHrp.CFrame = CFrame.lookAt(posF, atacante.Position)
						meuHrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						meuHrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end)
				end
				task.wait()
			end
			debugLog("✓ Throw loop terminou")
		end)
	else
		task.spawn(function()
			task.wait(0.05)
			local atacante = acharAtacante()
			if atacante then
				teleportarAtrasDe(atacante)
			end
		end)
	end
end

local function conectarQuebraDim()
	if healthConn then healthConn:Disconnect() healthConn = nil end
	local char = playerL.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	healthAnterior = hum.Health
	print("[QUEBRA DIM] Conectado. Health inicial:", healthAnterior)
	healthConn = hum.HealthChanged:Connect(function(novo)
		if not quebraDimAtiva then
			healthAnterior = novo
			return
		end
		if healthAnterior and novo < healthAnterior - 0.1 then
			ultimoDanoRecebido = tick()
			debugLog("🔥 DANO -" .. string.format("%.0f", healthAnterior - novo))
			dispararTP("DANO")
		end
		healthAnterior = novo
	end)
end

playerL.CharacterAdded:Connect(function(ch)
	task.wait(0.5)
	conectarQuebraDim()
end)
if playerL.Character then conectarQuebraDim() end

botoesMenu.quebraDim.MouseButton1Click:Connect(function()
	quebraDimAtiva = not quebraDimAtiva
	setBtn(botoesMenu.quebraDim, quebraDimAtiva)
	if quebraDimAtiva then
		conectarQuebraDim()
	end
end)

local inabalavelAtivo = false
local inabalavelConn = nil
local posTravada = nil
local travarAte = 0

local function ativarInabalavel()
	if inabalavelConn then
		if type(inabalavelConn) == "table" then
			for _, c in ipairs(inabalavelConn) do c:Disconnect() end
		else inabalavelConn:Disconnect() end
		inabalavelConn = nil
	end
	local RS = game:GetService("RunService")
	local ultPos = nil
	local ultVel = nil

	local function doFrame()
		if not inabalavelAtivo then return end
		local ch = playerL.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end

		local temInput = hum.MoveDirection.Magnitude > 0.1
		local velAtual = hrp.AssemblyLinearVelocity
		local velMag = velAtual.Magnitude
		local agora = tick()

		local foiAtacado = false
		if not temInput and velMag > 50 then
			foiAtacado = true
		end
		if ultVel and not temInput then
			local delta = (velAtual - ultVel).Magnitude
			if delta > 35 then foiAtacado = true end
		end
		for _, c in ipairs(hrp:GetChildren()) do
			if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
				or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
				or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity") then
				foiAtacado = true
				pcall(function() c:Destroy() end)
			end
		end

		if foiAtacado then
			if not posTravada then
				if ultPos then
					posTravada = ultPos
				else
					posTravada = hrp.Position
				end
			end
			travarAte = agora + 3
		end

		if posTravada and agora < travarAte then
			pcall(function()
				hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				hrp.CFrame = CFrame.new(posTravada, posTravada + hrp.CFrame.LookVector)
				if hrp:GetNetworkOwner() ~= playerL then
					hrp:SetNetworkOwner(playerL)
				end
			end)
		elseif posTravada and agora >= travarAte then
			posTravada = nil
		end

		if not posTravada then
			ultPos = hrp.Position
			ultVel = velAtual
		end
	end

	local c1 = RS.Heartbeat:Connect(doFrame)
	local c2 = RS.Stepped:Connect(doFrame)
	inabalavelConn = {c1, c2}
end

local function desativarInabalavel()
	if inabalavelConn then
		if type(inabalavelConn) == "table" then
			for _, c in ipairs(inabalavelConn) do c:Disconnect() end
		else inabalavelConn:Disconnect() end
		inabalavelConn = nil
	end
	posTravada = nil
	travarAte = 0
	local ch = playerL.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if hrp then pcall(function() hrp.Anchored = false end) end
end

botoesMenu.inabalavel.MouseButton1Click:Connect(function()
	inabalavelAtivo = not inabalavelAtivo
	setBtn(botoesMenu.inabalavel, inabalavelAtivo)
	if inabalavelAtivo then
		ativarInabalavel()
	else
		desativarInabalavel()
	end
end)

local karmaAtivo = false
local furiaAtiva = false

botoesMenu.karma.MouseButton1Click:Connect(function()
	karmaAtivo = not karmaAtivo
	setBtn(botoesMenu.karma, karmaAtivo)
	if karmaAtivo then debugLog("☠️ Karma ON") end
end)

botoesMenu.furia.MouseButton1Click:Connect(function()
	furiaAtiva = not furiaAtiva
	setBtn(botoesMenu.furia, furiaAtiva)
	if furiaAtiva then debugLog("🔥 Furia ON") end
end)

local orbitaMentalAtiva = false
local _orbitaConexao = nil
local _orbitaParts = {}
local _orbitaAngulo = 0

local function _desativarOrbita()
	orbitaMentalAtiva = false
	if _orbitaConexao then _orbitaConexao:Disconnect(); _orbitaConexao = nil end
	for _, e in ipairs(_orbitaParts) do
		if e.part and e.part.Parent then
			pcall(function() e.part.Velocity=Vector3.new(0,0,0); e.part.CanCollide=true end)
		end
		if e.hl then pcall(function() e.hl:Destroy() end) end
	end
	_orbitaParts = {}
end

local function _ativarOrbita()
	if not getgenv().Network then
		getgenv().Network = {}
		player.ReplicationFocus = workspace
		game:GetService("RunService").Heartbeat:Connect(function()
			pcall(function() sethiddenproperty(player, "SimulationRadius", math.huge) end)
		end)
	end
	_orbitaParts = {}
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local centro = hrp.Position
	for _, item in ipairs(workspace:GetDescendants()) do
		if item:IsA("BasePart") and not item.Anchored then
			if char and item:IsDescendantOf(char) then continue end
			local m = item:FindFirstAncestorOfClass("Model")
			if m and m:FindFirstChildOfClass("Humanoid") then continue end
			if (item.Position-centro).Magnitude <= 200 then
				pcall(function()
					item.CustomPhysicalProperties = PhysicalProperties.new(0,0,0,0,0)
					item.CanCollide = false
				end)
				local h = Instance.new("Highlight")
				h.FillColor = Color3.fromRGB(80,160,255)
				h.OutlineColor = Color3.fromRGB(150,200,255)
				h.FillTransparency = 0.4
				h.Adornee = item; h.Parent = item
				table.insert(_orbitaParts, {part=item, angulo=0, hl=h})
			end
		end
	end
	if #_orbitaParts == 0 then
		orbitaMentalAtiva = false
		setBtn(botoesMenu.orbitaMental, false)
		debugLog("🌀 Nenhum objeto encontrado!")
		return
	end
	local total = #_orbitaParts
	for i, e in ipairs(_orbitaParts) do e.angulo = (i-1)/total*(math.pi*2) end
	_orbitaAngulo = 0
	debugLog("🌀 Órbita: " .. total .. " objetos!")
	_orbitaConexao = game:GetService("RunService").Heartbeat:Connect(function(dt)
		if not orbitaMentalAtiva then return end
		local ch = player.Character
		local root = ch and ch:FindFirstChild("HumanoidRootPart")
		if not root then return end
		_orbitaAngulo = _orbitaAngulo + 0.4 * dt
		local c = root.Position + Vector3.new(0, 20, 0)
		for _, e in ipairs(_orbitaParts) do
			if not e.part or not e.part.Parent then continue end
			local ang = e.angulo + _orbitaAngulo
			local dest = Vector3.new(c.X+math.cos(ang)*12, c.Y, c.Z+math.sin(ang)*12)
			local dir = dest - e.part.Position
			pcall(function()
				e.part.Velocity = dir.Unit * math.min(800, dir.Magnitude*8)
				e.part.CanCollide = false
			end)
		end
	end)
end

botoesMenu.orbitaMental.MouseButton1Click:Connect(function()
	orbitaMentalAtiva = not orbitaMentalAtiva
	setBtn(botoesMenu.orbitaMental, orbitaMentalAtiva)
	if orbitaMentalAtiva then
		_ativarOrbita()
	else
		_desativarOrbita()
	end
end)

local cupulaMentalAtiva = false
local _cupulaConexao = nil
local _cupulaParts = {}
local _cupulaAngulo = 0

local function _desativarCupula()
	cupulaMentalAtiva = false
	if _cupulaConexao then _cupulaConexao:Disconnect(); _cupulaConexao = nil end
	for _, e in ipairs(_cupulaParts) do
		if e.part and e.part.Parent then
			pcall(function() e.part.Velocity=Vector3.new(0,0,0); e.part.CanCollide=true end)
		end
		if e.hl then pcall(function() e.hl:Destroy() end) end
	end
	_cupulaParts = {}
	local char = player.Character
	if char then
		for _, l in ipairs(char:GetDescendants()) do
			if l:IsA("BasePart") then pcall(function() l.CanCollide=true end) end
		end
	end
end

local function _ativarCupula()
	_cupulaParts = {}
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	local centro = hrp.Position
	for _, item in ipairs(workspace:GetDescendants()) do
		if item:IsA("BasePart") and not item.Anchored then
			if char and item:IsDescendantOf(char) then continue end
			local m = item:FindFirstAncestorOfClass("Model")
			if m and game:GetService("Players"):GetPlayerFromCharacter(m) then continue end
			if (item.Position-centro).Magnitude <= 500 then
				pcall(function()
					item.CustomPhysicalProperties = PhysicalProperties.new(0,0,0,0,0)
					item.CanCollide = false
				end)
				local h = Instance.new("Highlight")
				h.FillColor = Color3.fromRGB(0,200,255)
				h.FillTransparency = 0.4
				h.Adornee = item; h.Parent = item
				table.insert(_cupulaParts, {part=item, hl=h})
			end
		end
	end
	if #_cupulaParts == 0 then
		cupulaMentalAtiva = false
		setBtn(botoesMenu.cupulaMental, false)
		debugLog("🛡 Nenhum objeto encontrado!")
		return
	end
	_cupulaAngulo = 0
	local n = #_cupulaParts
	debugLog("🛡 Cúpula: " .. n .. " parts!")
	_cupulaConexao = game:GetService("RunService").Heartbeat:Connect(function(dt)
		if not cupulaMentalAtiva then return end
		local ch = player.Character
		local root = ch and ch:FindFirstChild("HumanoidRootPart")
		if not root then return end
		_cupulaAngulo = _cupulaAngulo + 6 * dt
		local c = root.Position
		local camadas = {
			{raio=2, alturas={-2,0,2}},
			{raio=3, alturas={-3,-1,1,3}},
			{raio=3.8, alturas={-2,0,2}},
		}
		local slots = 0
		for _, cam in ipairs(camadas) do slots = slots + #cam.alturas end
		local idx = 1
		for _, cam in ipairs(camadas) do
			local qph = math.ceil(n/slots)
			for _, alt in ipairs(cam.alturas) do
				for j=1,qph do
					local e = _cupulaParts[idx]
					if not e then break end
					if e.part and e.part.Parent then
						local ang = ((j-1)/qph)*math.pi*2 + _cupulaAngulo
						local dest = c + Vector3.new(cam.raio*math.cos(ang), alt, cam.raio*math.sin(ang))
						local dir = dest - e.part.Position
						pcall(function()
							e.part.Velocity = dir.Unit*math.min(3000,math.max(800,dir.Magnitude*25))
							e.part.CanCollide = true
						end)
						if not e.part:FindFirstChild("_NCS") then
							for _, l in ipairs(ch:GetDescendants()) do
								if l:IsA("BasePart") then
									local nc = Instance.new("NoCollisionConstraint")
									nc.Name="_NCS"; nc.Part0=e.part; nc.Part1=l; nc.Parent=e.part
								end
							end
						end
					end
					idx = idx + 1
				end
			end
		end
		for _, l in ipairs(ch:GetDescendants()) do
			if l:IsA("BasePart") then pcall(function() l.CanCollide=false end) end
		end
	end)
	local hum0 = char:FindFirstChildOfClass("Humanoid")
	if hum0 then
		local hpAnt = hum0.Health
		hum0.HealthChanged:Connect(function(novo)
			if not cupulaMentalAtiva then return end
			if novo < hpAnt then
				local root = char and char:FindFirstChild("HumanoidRootPart")
				local alvo, dist = nil, math.huge
				for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
					if p == player then continue end
					local ph = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
					if ph and root then
						local d = (ph.Position-root.Position).Magnitude
						if d < dist then dist=d; alvo=p end
					end
				end
				if alvo and alvo.Character then
					local ah = alvo.Character:FindFirstChild("HumanoidRootPart")
					if ah then
						for _, e in ipairs(_cupulaParts) do
							if e.part and e.part.Parent then
								local ref = e.part
								local tc; local tent=0
								tc = game:GetService("RunService").Heartbeat:Connect(function()
									tent=tent+1
									local aah = alvo.Character and alvo.Character:FindFirstChild("HumanoidRootPart")
									if not ref or not ref.Parent or not aah or tent>400 then tc:Disconnect(); return end
									local d2 = (aah.Position-ref.Position)
									if d2.Magnitude < 3 then tc:Disconnect(); return end
									local r2 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
									local ds = r2 and (ref.Position-r2.Position).Magnitude or 999
									pcall(function() ref.Velocity=d2.Unit*2500; ref.CanCollide=(ds>5) end)
								end)
							end
						end
					end
				end
			end
			hpAnt = novo
		end)
	end
end

botoesMenu.cupulaMental.MouseButton1Click:Connect(function()
	cupulaMentalAtiva = not cupulaMentalAtiva
	setBtn(botoesMenu.cupulaMental, cupulaMentalAtiva)
	if cupulaMentalAtiva then
		_ativarCupula()
	else
		_desativarCupula()
	end
end)

local _renascidoAtivo = false
local _renascidoConn = nil
local _morteConn = nil

local function _desativarRenascido()
	_renascidoAtivo = false
	if _renascidoConn then _renascidoConn:Disconnect(); _renascidoConn=nil end
	if _morteConn then _morteConn:Disconnect(); _morteConn=nil end
end

local _posAntesMorte = nil

local function _aplicarRenascido(char)
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end
	hum.BreakJointsOnDeath = false
	pcall(function() hum.RequiresNeck = false end)
	local ws = hum.WalkSpeed
	local jp = hum.JumpPower or 50

	_renascidoConn = game:GetService("RunService").Heartbeat:Connect(function()
		if not _renascidoAtivo then return end
		pcall(function()
			if hum.Health > 0 then
				_posAntesMorte = hrp.CFrame
			end
			if hum.WalkSpeed < ws then hum.WalkSpeed = ws end
			if hum.JumpPower and hum.JumpPower < jp then hum.JumpPower = jp end
			if hum.Health <= 0 then
				hum.WalkSpeed = ws
				hum.PlatformStand = false
				hrp.Anchored = false
			end
		end)
	end)

	_morteConn = hum.Died:Connect(function()
		if not _renascidoAtivo then return end
		pcall(function()
			hum.WalkSpeed = ws
			hum.PlatformStand = false
			hrp.Anchored = false
		end)
	end)

	-- Quando o servidor forçar respawn, volta pro lugar da morte
	player.CharacterAdded:Connect(function(newChar)
		if not _renascidoAtivo then return end
		task.wait(0.1)
		local newHrp = newChar:FindFirstChild("HumanoidRootPart")
		local newHum = newChar:FindFirstChildOfClass("Humanoid")
		if newHrp and _posAntesMorte then
			pcall(function()
				newHrp.CFrame = _posAntesMorte
				newHum.Health = 0
				newHum.WalkSpeed = ws
				newHum.PlatformStand = false
				newHum.BreakJointsOnDeath = false
				pcall(function() newHum.RequiresNeck = false end)
			end)
			_aplicarRenascido(newChar)
		end
	end)
end

local function _ativarRenascido()
	local TweenService = game:GetService("TweenService")
	local pGui = player:WaitForChild("PlayerGui")
	local g = Instance.new("ScreenGui"); g.Name="RenascidoEfeito"; g.IgnoreGuiInset=true; g.ResetOnSpawn=false; g.Parent=pGui
	local f = Instance.new("Frame",g); f.Size=UDim2.new(1,0,1,0); f.BackgroundColor3=Color3.new(0,0,0); f.BackgroundTransparency=1; f.BorderSizePixel=0; f.ZIndex=10
	local t1 = Instance.new("TextLabel",f); t1.Size=UDim2.new(1,0,0,60); t1.Position=UDim2.new(0,0,0.4,0); t1.BackgroundTransparency=1
	t1.Text="IMORTALIDADE ATIVADA"; t1.TextColor3=Color3.fromRGB(180,0,0); t1.Font=Enum.Font.GothamBold; t1.TextSize=32; t1.TextTransparency=1; t1.ZIndex=11
	local t2 = Instance.new("TextLabel",f); t2.Size=UDim2.new(1,0,0,30); t2.Position=UDim2.new(0,0,0.55,0); t2.BackgroundTransparency=1
	t2.Text="Você não pode matar o que já não vive"; t2.TextColor3=Color3.fromRGB(200,50,50); t2.Font=Enum.Font.Gotham; t2.TextSize=16; t2.TextTransparency=1; t2.ZIndex=11
	task.spawn(function()
		TweenService:Create(f,TweenInfo.new(0.8),{BackgroundTransparency=0}):Play(); task.wait(0.8)
		TweenService:Create(t1,TweenInfo.new(0.5),{TextTransparency=0}):Play()
		TweenService:Create(t2,TweenInfo.new(0.8),{TextTransparency=0}):Play(); task.wait(2)
		TweenService:Create(f,TweenInfo.new(1),{BackgroundTransparency=1}):Play()
		TweenService:Create(t1,TweenInfo.new(0.8),{TextTransparency=1}):Play()
		TweenService:Create(t2,TweenInfo.new(0.8),{TextTransparency=1}):Play(); task.wait(1.2)
		g:Destroy()
	end)
	_renascidoAtivo = true
	local char = player.Character
	if char then _aplicarRenascido(char) end
	player.CharacterAdded:Connect(function(c)
		if not _renascidoAtivo then return end
		task.wait(0.5); _aplicarRenascido(c)
	end)
	debugLog("💀 Renascido ativado!")
end

botoesMenu.renascido.MouseButton1Click:Connect(function()
	local on = not _renascidoAtivo
	setBtn(botoesMenu.renascido, on)
	if on then
		_ativarRenascido()
	else
		_desativarRenascido()
		debugLog("💀 Renascido OFF")
	end
end)

debugFrame.Visible = false

local SKILLS_REFLETIR = {
	"hold_skill", "throw_skill", "pull_skill",
	"Master_Mind_skill", "Suffocate_skill"
}

task.spawn(function()
	local rep = game:GetService("ReplicatedStorage")
	local events = rep:WaitForChild("events", 15)
	if not events then return end

	local remotes = {}
	for _, nomeSkill in ipairs(SKILLS_REFLETIR) do
		local r = events:FindFirstChild(nomeSkill)
		if r and r:IsA("RemoteEvent") then
			remotes[nomeSkill] = r
		end
	end

	local SKILL_PARA_TOOL = {
		hold_skill = "Hold",
		throw_skill = "Throw",
		pull_skill = "Pull",
		Master_Mind_skill = "Domain",
		Suffocate_skill = "Suffocate",
	}

	local function equiparTool(nomeTool)
		local backpack = playerL:FindFirstChild("Backpack")
		local char = playerL.Character
		if not backpack or not char then return nil end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return nil end
		local toolAtual = char:FindFirstChild(nomeTool)
		if toolAtual and toolAtual:IsA("Tool") then return toolAtual end
		local tool = backpack:FindFirstChild(nomeTool)
		if tool and tool:IsA("Tool") then
			pcall(function() hum:EquipTool(tool) end)
			return tool
		end
		return nil
	end

	local function detectarSkillUsada()
		local char = playerL.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp then return nil end
		local vel = hrp.AssemblyLinearVelocity
		local velMag = vel.Magnitude
		local velY = vel.Y
		local hum = char:FindFirstChildOfClass("Humanoid")
		local temInput = hum and hum.MoveDirection.Magnitude > 0.1
		local agora = tick()
		local tomouDano = (agora - ultimoDanoRecebido) < 0.5
		local temForca = (agora - ultimaForcaExterna) < 0.5

		if velMag > 80 and not temInput then
			return "throw_skill"
		end
		if temForca and velMag > 30 and velMag < 80 and math.abs(velY) < 20 then
			return "pull_skill"
		end
		if temForca and tomouDano and velMag < 30 then
			return "Suffocate_skill"
		end
		if temForca and not tomouDano and velMag < 30 then
			return "hold_skill"
		end
		if tomouDano and not temForca then
			return "Master_Mind_skill"
		end
		if tomouDano then
			return "Master_Mind_skill"
		end
		return nil
	end

	local SKILLS_PERMITIDAS = {"throw_skill", "Suffocate_skill", "Master_Mind_skill"}

	local ultimoUsoSkill = {
		throw_skill = 0,
		Suffocate_skill = 0,
		Master_Mind_skill = 0,
	}
	local COOLDOWNS = {
		throw_skill = 6,
		Suffocate_skill = 3,
		Master_Mind_skill = 45,
	}

	local sequenciaAtiva = false
	local atacanteSequencia = nil
	local noVoid = false
	local posAntesVoid = nil
	local atacantePerseguido = nil
	local iniciarSequencia

	local VOID_POS = Vector3.new(100000000, 100000000, 100000000)

	local function usarSkillNoAtacante(skill, charAtac, playerAtac)
		local atacHrp = charAtac and charAtac:FindFirstChild("HumanoidRootPart")
		if not atacHrp then return false end

		local r = remotes[skill]
		if not r then return false end

		local nomeTool = SKILL_PARA_TOOL[skill]
		local tool = nomeTool and equiparTool(nomeTool)
		if not tool then return false end

		local meuChar = playerL.Character
		local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
		if meuHrp then
			pcall(function()
				local atacPos = atacHrp.Position
				meuHrp.CFrame = CFrame.lookAt(atacPos + Vector3.new(0, 0, -3), atacPos)
				meuHrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			end)
		end

		task.wait(0.1)

		if meuHrp and atacHrp and atacHrp.Parent then
			pcall(function()
				local atacPos = atacHrp.Position
				meuHrp.CFrame = CFrame.lookAt(atacPos + Vector3.new(0, 0, -3), atacPos)
			end)
		end

		pcall(function() tool:Activate() end)
		pcall(function() r:FireServer(playerAtac.Name, playerL) end)
		debugLog("⚔️ " .. skill .. " → " .. playerAtac.Name)

		ultimoUsoSkill[skill] = tick()
		return true
	end

	local function irParaVoid()
		if noVoid then return end
		local char = playerL.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		posAntesVoid = hrp.CFrame
		noVoid = true
		debugLog("🌌 VOID (HP baixo)")
		if not autoClick then
			autoClick = true
			setBtn(botoesMenu.autoClick, autoClick)
			debugLog("🧠 Brain ON")
		end
		pcall(function()
			hrp.CFrame = CFrame.new(VOID_POS)
			hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			hrp.Anchored = true
		end)
		task.spawn(function()
			while noVoid do
				local ch = playerL.Character
				local h = ch and ch:FindFirstChild("HumanoidRootPart")
				local hum = ch and ch:FindFirstChildOfClass("Humanoid")
				if h then
					if not h.Anchored then
						pcall(function()
							h.CFrame = CFrame.new(VOID_POS)
							h.Anchored = true
						end)
					end
				end
				if hum and hum.MaxHealth > 0 and (hum.Health / hum.MaxHealth) >= 0.95 then
					debugLog("💚 HP cheio - voltando")
					noVoid = false
					if h and posAntesVoid then
						pcall(function()
							h.Anchored = false
							h.CFrame = posAntesVoid
						end)
					end
					if atacantePerseguido and furiaAtiva and not sequenciaAtiva then
						task.spawn(function()
							task.wait(0.3)
							iniciarSequencia(atacantePerseguido)
						end)
					end
					break
				end
				task.wait(0.2)
			end
		end)
	end

	task.spawn(function()
		while true do
			task.wait(0.2)
			if (karmaAtivo or furiaAtiva) and not noVoid then
				local ch = playerL.Character
				local hum = ch and ch:FindFirstChildOfClass("Humanoid")
				if hum and hum.MaxHealth > 0 then
					local pct = hum.Health / hum.MaxHealth
					if pct > 0 and pct < 0.3 then
						irParaVoid()
					end
				end
			end
		end
	end)

	function iniciarSequencia(playerAtac)
		if sequenciaAtiva or noVoid then return end
		sequenciaAtiva = true
		atacanteSequencia = playerAtac
		atacantePerseguido = playerAtac

		debugLog("🔥 Furia vs " .. playerAtac.Name)
		local posOriginal = nil
		local meuChar = playerL.Character
		local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
		if meuHrp then posOriginal = meuHrp.CFrame end

		task.spawn(function()
			local t0 = tick()
			while furiaAtiva and tick() - t0 < 60 do
				if noVoid then break end

				local charAtac = playerAtac.Character
				local humAtac = charAtac and charAtac:FindFirstChildOfClass("Humanoid")
				if not charAtac or not humAtac or humAtac.Health <= 0 then
					debugLog("☠️ " .. playerAtac.Name .. " caiu")
					atacantePerseguido = nil
					break
				end

				local agora = tick()
				local disponiveis = {}
				for _, sk in ipairs(SKILLS_PERMITIDAS) do
					if agora - ultimoUsoSkill[sk] >= COOLDOWNS[sk] then
						table.insert(disponiveis, sk)
					end
				end

				if #disponiveis > 0 then
					local skill = disponiveis[math.random(1, #disponiveis)]
					usarSkillNoAtacante(skill, charAtac, playerAtac)
					task.wait(0.8)
				else
					task.wait(0.5)
				end
			end

			if not noVoid and meuHrp and posOriginal then
				pcall(function() meuHrp.CFrame = posOriginal end)
			end

			sequenciaAtiva = false
			atacanteSequencia = nil
			debugLog("✓ Furia terminou")
		end)
	end

	local function karmaRevidar(playerAtac, charAtac)
		local agora = tick()
		local disponiveis = {}
		for _, sk in ipairs(SKILLS_PERMITIDAS) do
			if agora - ultimoUsoSkill[sk] >= COOLDOWNS[sk] then
				table.insert(disponiveis, sk)
			end
		end
		if #disponiveis == 0 then
			debugLog("⏳ Karma: tudo CD")
			return
		end
		local skill = disponiveis[math.random(1, #disponiveis)]
		debugLog("☠️ Karma: " .. skill)
		usarSkillNoAtacante(skill, charAtac, playerAtac)
	end

	local ultRevide = 0
	task.spawn(function()
		while true do
			task.wait(0.05)
			if noVoid then
			elseif karmaAtivo or furiaAtiva then
				local agora = tick()
				local danoRecente = (agora - ultimoDanoRecebido) < 0.5
				local forcaRecente = (agora - ultimaForcaExterna) < 0.5
				if (danoRecente or forcaRecente) and (agora - ultRevide > 0.3) then
					local atacante = acharAtacante()
					if atacante and atacante.Parent then
						local playerAtac = game:GetService("Players"):GetPlayerFromCharacter(atacante.Parent)
						if playerAtac then
							ultRevide = agora
							if furiaAtiva and not sequenciaAtiva then
								iniciarSequencia(playerAtac)
							elseif karmaAtivo then
								karmaRevidar(playerAtac, atacante.Parent)
							end
						end
					end
				end
			end
		end
	end)
end)

task.spawn(function()
	local hpAnt = nil
	while true do
		task.wait(0.05)
		local ch = playerL.Character
		if ch then
			local hum = ch:FindFirstChildOfClass("Humanoid")
			local hrp = ch:FindFirstChild("HumanoidRootPart")
			if hum then
				if hpAnt and hum.Health < hpAnt - 0.1 then
					ultimoDanoRecebido = tick()
				end
				hpAnt = hum.Health
			end
			if hrp then
				for _, c in ipairs(hrp:GetChildren()) do
					if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
						or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
						or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity") then
						ultimaForcaExterna = tick()
						break
					end
				end
				if hum then
					local vel = hrp.AssemblyLinearVelocity.Magnitude
					local temInput = hum.MoveDirection.Magnitude > 0.1
					if not temInput and vel > 40 then
						ultimaForcaExterna = tick()
					end
				end
			end
		else
			hpAnt = nil
		end
	end
end)

task.spawn(function()
	local function conectarHP(ch)
		local hum = ch:WaitForChild("Humanoid", 5)
		if not hum then return end
		local hpAnt = hum.Health
		hum.HealthChanged:Connect(function(novo)
			if hpAnt and novo < hpAnt - 0.1 then
				ultimoDanoRecebido = tick()
			end
			hpAnt = novo
		end)
	end
	playerL.CharacterAdded:Connect(function(ch) task.wait(0.3) conectarHP(ch) end)
	if playerL.Character then conectarHP(playerL.Character) end
end)

task.spawn(function()
	local function conectarHRP(ch)
		local hrp = ch:WaitForChild("HumanoidRootPart", 5)
		if not hrp then return end
		hrp.ChildAdded:Connect(function(c)
			if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
				or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
				or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity") then
				ultimaForcaExterna = tick()
			end
		end)
	end
	playerL.CharacterAdded:Connect(function(ch) task.wait(0.3) conectarHRP(ch) end)
	if playerL.Character then conectarHRP(playerL.Character) end
end)

local function monitorarForcasExternas()
	local char = playerL.Character
	if not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	hrp.ChildAdded:Connect(function(c)
		if not quebraDimAtiva then return end
		if c:IsA("BodyVelocity") or c:IsA("BodyPosition") or c:IsA("BodyGyro")
			or c:IsA("BodyAngularVelocity") or c:IsA("AlignPosition") or c:IsA("AlignOrientation")
			or c:IsA("VectorForce") or c:IsA("LinearVelocity") or c:IsA("AngularVelocity")
			or c:IsA("RopeConstraint") or c:IsA("Attachment") then
			ultimaForcaExterna = tick()
			dispararTP("FORCA:" .. c.ClassName)
		end
	end)
end

playerL.CharacterAdded:Connect(function() task.wait(0.5) monitorarForcasExternas() end)
if playerL.Character then monitorarForcasExternas() end

task.spawn(function()
	local ultPos = nil
	local ultVel = nil
	while true do
		task.wait(0.1)
		local ch = playerL.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if quebraDimAtiva and hrp and hum then
			local temInput = hum.MoveDirection.Magnitude > 0.1
			local velAtual = hrp.AssemblyLinearVelocity
			local posAtual = hrp.Position

			if ultVel and not temInput then
				local deltaVel = (velAtual - ultVel).Magnitude
				if deltaVel > 25 then
					dispararTP("VEL_BRUSCA(" .. string.format("%.0f", deltaVel) .. ")")
				end
			end
			if not temInput and velAtual.Magnitude > 30 then
				dispararTP("PUXADO(v=" .. string.format("%.0f", velAtual.Magnitude) .. ")")
			end
			ultVel = velAtual
			ultPos = posAtual
		else
			ultPos = nil
			ultVel = nil
		end
	end
end)

local frameHab = Instance.new("Frame", screenGui)
frameHab.Size = UDim2.new(1, -10, 0, 60)
frameHab.Position = UDim2.new(0, 5, 1, -70)
frameHab.BackgroundTransparency = 1
local habilidades = {"Pull","Hold","Throw","Suffocate","Domain","Telecinese","DASH"}
local function acao(nome, btn)
local hum = playerL.Character and playerL.Character:FindFirstChildOfClass("Humanoid")
if not hum then return end
if nome == "🕰️" then
vecnaAtivo = not vecnaAtivo
setBtn(botoesMenu.vecna, vecnaAtivo)
setBtn(btn, vecnaAtivo)
if vecnaAtivo then ativarVecna() else limparVecna() end
elseif nome == "Telecinese" then
local tcTool = _G.telecineseMindToolVecna
if not tcTool then return end
if ferramentaAtual == tcTool then
ferramentaAtual=nil; btnAtual=nil; hum:UnequipTools(); setBtn(btn,false)
else
if btnAtual then setBtn(btnAtual,false) end
ferramentaAtual=tcTool; btnAtual=btn; hum:EquipTool(tcTool); setBtn(btn,true)
end
elseif nome == "DASH" then
local hrp = playerL.Character:FindFirstChild("HumanoidRootPart")
if hrp then hrp.Velocity = hrp.CFrame.LookVector*150 end
else
local tool = playerL.Backpack:FindFirstChild(nome)
if ferramentaAtual == tool then
ferramentaAtual=nil; btnAtual=nil; hum:UnequipTools(); setBtn(btn,false)
elseif tool then
if btnAtual then setBtn(btnAtual,false) end
ferramentaAtual=tool; btnAtual=btn; hum:EquipTool(tool); setBtn(btn,true)
else
local remote = ReplicatedStorage:FindFirstChild(nome,true)
if remote then pcall(function() remote:FireServer() end) end
end
end
end
for i, hab in ipairs(habilidades) do
local btn = Instance.new("TextButton", frameHab)
btn.Size = UDim2.new(1/#habilidades, -6, 1, 0)
btn.Position = UDim2.new((i-1)/#habilidades, 3, 0, 0)
btn.Text = hab
btn.TextSize = 11
btn.BackgroundColor3 = COR_ESCURO
btn.BackgroundTransparency = 0.2
btn.TextColor3 = COR_TEXTO
btn.Font = Enum.Font.GothamBold
btn.BorderSizePixel = 0
addCorner(btn, 0.15); addStroke(btn)
btn.MouseButton1Click:Connect(function() acao(hab, btn) end)
end
print("[VECNA] Battlegrounds + Criaturas carregado!")
end
local okBG, errBG = pcall(carregarVecnaBattlegrounds)
if not okBG then
warn("[VECNA ERRO] " .. tostring(errBG))
end

task.spawn(function()
	local somPortal = Instance.new("Sound", workspace)
	somPortal.Name = "VEC_PortalAmb"
	somPortal.SoundId = "rbxassetid://18984779445"
	somPortal.Looped = true
	somPortal.Volume = 0
	pcall(function() somPortal:Play() end)
	while true do
		task.wait(0.2)
		local ch = player.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local pares = _G.paresPortaisVecna
		if hrp and pares then
			local melhor = math.huge
			for _, par in pairs(pares) do
				for _, key in ipairs({"invertido", "normal"}) do
					local pos = par[key]
					if pos then
						local dx = pos.X - hrp.Position.X
						local dy = pos.Y - hrp.Position.Y
						local dz = pos.Z - hrp.Position.Z
						local dist = math.sqrt(dx * dx + dy * dy + dz * dz)
						if dist < melhor then melhor = dist end
					end
				end
			end
			somPortal.Volume = math.clamp(1 - (melhor / 70), 0, 1) * 1.1
		else
			somPortal.Volume = 0
		end
	end
end)
