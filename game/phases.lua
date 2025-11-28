phases = {}

function phases.generate(worldID)
    return {
        { id = 1, name = "Preparação", xp = 30 + worldID * 2 },
        { id = 2, name = "Desafio", xp = 50 + worldID * 3 },
        { id = 3, name = "Provação", xp = 70 + worldID * 4 },
        { id = 4, name = "Conquista Final", xp = 120 + worldID * 5 }
    }
end

-- Funções para manipular progresso das quests
function phases.startQuest(phase)
    if phase and phase.quest then
        phase.quest.status = "em_andamento"
    end
end

function phases.completeQuest(phase)
    if phase and phase.quest then
        phase.quest.status = "completa"
    end
end

function phases.getQuestStatus(phase)
    if phase and phase.quest then
        return phase.quest.status
    end
    return nil
end
