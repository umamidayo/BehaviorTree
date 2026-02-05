local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Repeater decorator node that repeats its child a specified number of times
-- Can repeat indefinitely or for a maximum number of iterations
local Repeater = setmetatable({}, { __index = Node })
Repeater.__index = Repeater

export type Repeater = Node.Node & {
	maxRepeats: number,
	currentRepeats: number,
}

-- Creates a new repeater node with maximum repeat count
function Repeater.new(name, maxRepeats)
	local self = Node.new(name or "Repeater")
	setmetatable(self, Repeater)
	self.maxRepeats = maxRepeats or -1
	self.currentRepeats = 0
	return self
end

-- Executes child repeatedly until max repeats reached
function Repeater:execute(context)
	if #self.children ~= 1 then
		error("Repeater must have exactly one child")
	end

	if self.maxRepeats > 0 and self.currentRepeats >= self.maxRepeats then
		self.currentRepeats = 0
		return Status.SUCCESS
	end

	local status = self.children[1]:execute(context)

	if status == Status.SUCCESS or status == Status.FAILURE then
		self.currentRepeats += 1
		if self.maxRepeats > 0 and self.currentRepeats >= self.maxRepeats then
			self.currentRepeats = 0
			return Status.SUCCESS
		end
		return Status.RUNNING
	else
		return Status.RUNNING
	end
end

-- Resets the repeater and current repeat count
function Repeater:reset()
	Node.reset(self)
	self.currentRepeats = 0
end

return Repeater
