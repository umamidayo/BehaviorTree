-- Status enumeration for behavior tree node execution results
-- Provides three states: SUCCESS, FAILURE, and RUNNING
local Status = {
	SUCCESS = "SUCCESS",
	FAILURE = "FAILURE",
	RUNNING = "RUNNING",
}

export type Status = "SUCCESS" | "FAILURE" | "RUNNING"

return Status
