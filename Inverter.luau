local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Inverter decorator node that flips the result of its child
-- SUCCESS becomes FAILURE and FAILURE becomes SUCCESS
local Inverter = setmetatable({}, { __index = Node })
Inverter.__index = Inverter

export type Inverter = Node.Node

-- Creates a new inverter node with optional name
function Inverter.new(name)
	local self = Node.new(name or "Inverter")
	setmetatable(self, Inverter)
	return self
end

-- Executes child and inverts the success/failure result
function Inverter:execute(context)
	if #self.children ~= 1 then
		error("Inverter must have exactly one child")
	end

	local status = self.children[1]:execute(context)

	if status == Status.SUCCESS then
		return Status.FAILURE
	elseif status == Status.FAILURE then
		return Status.SUCCESS
	else
		return Status.RUNNING
	end
end

return Inverter
