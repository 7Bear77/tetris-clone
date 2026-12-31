local Game = {}

Game.dims = { x = 0, y = 0, w = 20, h = 20 }
local d = Game.dims

local function createBlock(x, y, w, h)
	local block = {}
	block.x = x or 100
	block.y = y or 100
	block.w = w or 200
	block.h = h or 200
	return block
end

Game.shapes = {
	square = {
		shape = "square",
		rule = function()
			print("the rule is run-run-running away")
			createBlock(d.x, d.y, d.w, d.h)
			createBlock(d.x + d.w, d.y, d.w, d.h)
			createBlock(d.x, d.y + d.h, d.w, d.h)
			createBlock(d.x + d.w, d.y + d.h, d.w, d.h)
		end,
	},
	-- "line",
}

local function createShape(shape, x, y, w, h)
	for _, item in pairs(Game.shapes) do
		if shape == item.shape then
			for k, v in pairs(Game.shapes) do
				if shape == item.shape then
					print("execute the rule")
					item.rule()
				end
			end
		else
			print("am doing returns")
			return
		end
	end
end

createShape("square", 100, 100, 20, 20)
local block = createBlock(d.x, d.y, d.w, d.h)

function Game:load() end
function Game:draw()
	love.graphics.setColor(01, 01, 01)
end
function Game:update(dt) end

return Game
