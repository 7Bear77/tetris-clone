local Game = require("game")

function love.load()
	Game:load()
end
function love.draw()
	love.graphics.setBackgroundColor(0.5, 0.5, 0.5)
	Game:draw()
end
function love.update(dt)
	Game:update(dt)
end

function love.keypressed(key, scancode, isrepeat)
	if key == "escape" then
		love.event.quit()
	end
end
