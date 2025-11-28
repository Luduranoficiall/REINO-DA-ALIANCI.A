require("world23")
require("world22")

require("world21")
worlds = {}


local names = {
    "Vale dos Iniciados", "Planície dos Mestres", "Montanhas da Liderança",
    "Castelo Supremo", "Mundo dos Fundadores", "O Núcleo da Aliança",
    "Templo dos Sábios", "Ilha dos Guardiões", "Deserto dos Visionários",
    "Torre dos Profetas", "Selva dos Conectados", "Fortaleza dos Comandantes",
    "Reino Safira", "Reino Ônix", "Labirinto dos Gênios",
    "Campo das Estratégias", "Dimensão Dourada", "Horizonte Infinito",
    "Vale da Eternidade", "Trono Final"
}

function worlds.load()
    for i = 1, 20 do
        worlds[i] = {
            id = i,
            name = names[i],
            required = (i == 1 and 1 or i * 2),
            phases = phases.generate(i)
        }
    end
    table.insert(worlds, world21)
    table.insert(worlds, world22)
    table.insert(worlds, world23)
end

-- Função para buscar fase de um mundo
function worlds.getPhase(worldIndex, phaseIndex)
    if worlds[worldIndex] and worlds[worldIndex].phases[phaseIndex] then
        return worlds[worldIndex].phases[phaseIndex]
    end
    return nil
end
