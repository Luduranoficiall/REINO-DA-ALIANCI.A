credits = {
    scrollY = 800
}

function credits.update(dt)
    credits.scrollY = credits.scrollY - 40*dt
    if credits.scrollY < -1400 then
        scenes.goto("menu")
    end
end

function credits.draw()
    love.graphics.printf("CRÉDITOS", 0, 80, 1280, "center")
    local text = [[
PROJETO VINEL AAA
REINO DA ALIANCI.A

Fundador: LUDURAN OFFICIAL
Desenvolvimento: IA VINEL AAA
Design: IA VINEL AAA
Música: IA VINEL AAA
Narrativa: IA VINEL AAA
Arte: IA VINEL AAA

Obrigado por acreditar no impossível.
A jornada está apenas começando.
    ]]
    love.graphics.printf(text, 0, credits.scrollY, 1280, "center")
end
