local player = {
    x = 100,
    y = 200,
    w = 32,
    h = 32,
    speed = 200,
    velY = 0,
    onGround = false
}

local gravity = 800
local floorY = 400

function love.update(dt)
    -- Movimento
    if love.keyboard.isDown("left") then
        player.x = player.x - player.speed * dt
    end

    if love.keyboard.isDown("right") then
        player.x = player.x + player.speed * dt
    end

    -- Gravidade
    player.velY = player.velY + gravity * dt
    player.y = player.y + player.velY * dt

    -- Chão
    if player.y + player.h >= floorY then
        player.y = floorY - player.h
        player.velY = 0
        player.onGround = true
    else
        player.onGround = false
    end
end

function love.keypressed(key)
    if key == "space" and player.onGround then
        player.velY = -400
    end
end

function love.draw()
    -- Fundo
    love.graphics.print("Robotic Quest", 10, 10)

    -- Chão
    love.graphics.rectangle("fill", 0, floorY, 800, 50)

    -- Jogador
    love.graphics.rectangle("fill", player.x, player.y, player.w, player.h)
end
