local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Sequence composite node that executes children in order
-- Succeeds only if all children succeed, fails if any child fails
local Sequence = setmetatable({}, { __index = Node })
Sequence.__index = Sequence

export type Sequence = Node.Node & {
	currentIndex: number,
}

-- Creates a new sequence node with optional name
function Sequence.new(name)
	local self = Node.new(name or "Sequence")
	setmetatable(self, Sequence)
	self.currentIndex = 1
	return self
end

-- Executes children sequentially until one fails or all succeed
function Sequence:execute(context)
	while self.currentIndex <= #self.children do
		local status = self.children[self.currentIndex]:execute(context)

		if status == Status.FAILURE then
			self.currentIndex = 1
			return Status.FAILURE
		elseif status == Status.RUNNING then
			return Status.RUNNING
		end

		self.currentIndex += 1
	end

	self.currentIndex = 1
	return Status.SUCCESS
end

-- Resets the sequence and current execution index
function Sequence:reset()
	Node.reset(self)
	self.currentIndex = 1
end

return Sequence
