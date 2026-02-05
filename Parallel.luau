local Node = require(script.Parent.Node)
local Status = require(script.Parent.Status)

-- Parallel composite node that executes all children simultaneously
-- Success and failure policies determine when the node succeeds or fails
local Parallel = setmetatable({}, { __index = Node })
Parallel.__index = Parallel

export type ParallelPolicy = "ALL" | "ANY" | "MAJORITY"
export type Parallel = Node.Node & {
	successPolicy: ParallelPolicy,
	failurePolicy: ParallelPolicy,
}

-- Creates a new parallel node with configurable policies
function Parallel.new(name, successPolicy, failurePolicy)
	local self = Node.new(name or "Parallel")
	setmetatable(self, Parallel)
	self.successPolicy = successPolicy or "ALL"
	self.failurePolicy = failurePolicy or "ANY"
	return self
end

-- Executes all children and evaluates based on policies
function Parallel:execute(context)
	local successCount = 0
	local failureCount = 0
	local runningCount = 0

	for _, child in ipairs(self.children) do
		local status = child:execute(context)

		if status == Status.SUCCESS then
			successCount += 1
		elseif status == Status.FAILURE then
			failureCount += 1
		else
			runningCount += 1
		end
	end

	local policyMap = {
		ALL = function(count)
			return count == #self.children
		end,
		ANY = function(count)
			return count > 0
		end,
		MAJORITY = function(count)
			return count > math.floor(#self.children / 2)
		end,
	}

	if policyMap[self.failurePolicy](failureCount) then
		return Status.FAILURE
	elseif policyMap[self.successPolicy](successCount) then
		return Status.SUCCESS
	else
		return Status.RUNNING
	end
end

return Parallel
