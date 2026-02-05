local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Condition leaf node that evaluates boolean conditions
-- Returns SUCCESS or FAILURE based on the condition result
local Condition = setmetatable({}, { __index = Node })
Condition.__index = Condition

export type ConditionFunction = (context: any) -> boolean
export type Condition = Node.Node & {
	conditionFunction: ConditionFunction?,
}

-- Creates a new condition node with a condition function
function Condition.new(name, conditionFunction)
	local self = Node.new(name or "Condition")
	setmetatable(self, Condition)
	self.conditionFunction = conditionFunction
	return self
end

-- Evaluates the condition and returns appropriate status
function Condition:execute(context)
	if self.conditionFunction then
		return self.conditionFunction(context) and Status.SUCCESS or Status.FAILURE
	end
	return Status.FAILURE
end

return Condition
