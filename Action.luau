local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Action leaf node that executes custom functions
-- Performs specific behaviors or actions in the behavior tree
local Action = setmetatable({}, { __index = Node })
Action.__index = Action

export type ActionFunction = (context: any) -> string?
export type Action = Node.Node & {
	actionFunction: ActionFunction?,
}

-- Creates a new action node with an optional function
function Action.new(name, actionFunction)
	local self = Node.new(name or "Action")
	setmetatable(self, Action)
	self.actionFunction = actionFunction
	return self
end

-- Executes the action function and returns its status
function Action:execute(context)
	if self.actionFunction then
		return self.actionFunction(context) or Status.SUCCESS
	end
	return Status.SUCCESS
end

return Action
