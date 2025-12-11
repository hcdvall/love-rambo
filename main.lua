
function love.load()
    player = {
        x = 400,
        y = 550,
        speed = 300,
        bullets = {}
    }

    enemies = {}
    enemyTimer = 0
end

function love.update(dt)
    -- Movement
    if love.keyboard.isDown("left") or love.keyboard.isDown("a") then
        player.x = player.x - player.speed * dt
    elseif love.keyboard.isDown("right") or love.keyboard.isDown("d") then
        player.x = player.x + player.speed * dt
    end

    -- Update bullets
    for i=#player.bullets,1,-1 do
        local b = player.bullets[i]
        b.y = b.y - 500 * dt
        if b.y < 0 then
            table.remove(player.bullets, i)
        end
    end

    -- Spawn enemies
    enemyTimer = enemyTimer + dt
    if enemyTimer > 1 then
        table.insert(enemies, {x = math.random(50, 750), y = -10})
        enemyTimer = 0
    end

    -- Move enemies
    for i=#enemies,1,-1 do
        local e = enemies[i]
        e.y = e.y + 100 * dt

        -- Remove offscreen enemies
        if e.y > 600 then
            table.remove(enemies, i)
        end
    end

    -- Collision
    for i=#player.bullets,1,-1 do
        local b = player.bullets[i]
        for j=#enemies,1,-1 do
            local e = enemies[j]
            if math.abs(b.x - e.x) < 20 and math.abs(b.y - e.y) < 20 then
                table.remove(enemies, j)
                table.remove(player.bullets, i)
                break
            end
        end
    end
end

function love.keypressed(key)
    if key == "space" then
        table.insert(player.bullets, {x = player.x, y = player.y})
    end
end

function love.draw()
    -- Player
    love.graphics.rectangle("fill", player.x - 15, player.y - 15, 30, 30)

    -- Bullets
    for _, b in ipairs(player.bullets) do
        love.graphics.rectangle("fill", b.x - 5, b.y - 10, 10, 20)
    end

    -- Enemies
    for _, e in ipairs(enemies) do
        love.graphics.rectangle("fill", e.x - 15, e.y - 15, 30, 30)
    end
end
