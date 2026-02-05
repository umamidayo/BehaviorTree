local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Selector composite node that tries children until one succeeds
-- Succeeds if any child succeeds, fails only if all children fail
local Selector = setmetatable({}, { __index = Node })
Selector.__index = Selector

export type Selector = Node.Node & {
	currentIndex: number,
}

-- Creates a new selector node with optional name
function Selector.new(name)
	local self = Node.new(name or "Selector")
	setmetatable(self, Selector)
	self.currentIndex = 1
	return self
end

-- Executes children until one succeeds or all fail
function Selector:execute(context)
	while self.currentIndex <= #self.children do
		local status = self.children[self.currentIndex]:execute(context)

		if status == Status.SUCCESS then
			self.currentIndex = 1
			return Status.SUCCESS
		elseif status == Status.RUNNING then
			return Status.RUNNING
		end

		self.currentIndex += 1
	end

	self.currentIndex = 1
	return Status.FAILURE
end

-- Resets the selector and current execution index
function Selector:reset()
	Node.reset(self)
	self.currentIndex = 1
end

return Selector
