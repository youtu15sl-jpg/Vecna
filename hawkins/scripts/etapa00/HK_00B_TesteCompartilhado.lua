-- =====================================================================
-- HK_00B_TesteCompartilhado  |  Projeto Hawkins  |  ETAPA 0
-- Tipo: Script  |  Local: o MESMO lugar do HK_00A_DiagnosticoAPIs
-- Funcao: verifica se dois Scripts diferentes conseguem trocar dados
--         por _G e por objetos (BoolValue). Nao constroi nada.
-- Sintaxe: somente Lua 5.1.
-- =====================================================================

local PREFIXO = "[HK][Diag-B] "
local espera = wait
pcall(function()
	if type(task) == "table" and type(task.wait) == "function" then espera = task.wait end
end)

-- Espera ate 60 segundos pelo sinal do HK_00A_DiagnosticoAPIs
local okG, okValor = false, false
local inicio = os.clock()
while os.clock() - inicio < 60 do
	if not okG then
		local ok, dado = pcall(function() return _G.HK_DIAG end)
		if ok and type(dado) == "table" then okG = true end
	end
	if not okValor then
		local ok, flag = pcall(function()
			return workspace:FindFirstChild("Hawkins")
				and workspace.Hawkins:FindFirstChild("_Estado")
				and workspace.Hawkins._Estado:FindFirstChild("E00A_Diagnostico")
		end)
		if ok and flag and flag.Value == true then okValor = true end
	end
	if okG and okValor then break end
	espera(0.5)
end

if okG then
	print(PREFIXO .. "OK    | _G compartilhado entre Scripts")
else
	print(PREFIXO .. "FALHA | _G NAO e compartilhado (ou o HK_00A_DiagnosticoAPIs nao rodou)")
end
if okValor then
	print(PREFIXO .. "OK    | Sinal por BoolValue (Workspace.Hawkins._Estado.E00A_Diagnostico)")
else
	print(PREFIXO .. "FALHA | BoolValue E00A_Diagnostico nao apareceu em 60 s")
end
print(PREFIXO .. "CONCLUIDO")
