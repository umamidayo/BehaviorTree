local Status = require(script.Parent.Status)

-- Main behavior tree class that manages execution
-- Provides tick-based execution with context management
local Tree = {}
Tree.__index = Tree

export type Tree = {
	root: any,
	context: { [string]: any },
	tick: (self: Tree, deltaTime: number?) -> string,
	reset: (self: Tree) -> (),
	setContext: (self: Tree, context: { [string]: any }?) -> (),
	destroy: (self: Tree) -> (),
}

-- Creates a new behavior tree with a root node
function Tree.new(rootNode)
	local self = setmetatable({}, Tree)
	self.root = rootNode
	self.context = {}
	return self
end

-- Executes one tick of the behavior tree
function Tree:tick(deltaTime)
	if not self.root then
		return Status.FAILURE
	end

	self.context.deltaTime = deltaTime
	return self.root:execute(self.context)
end

-- Resets the entire behavior tree
function Tree:reset()
	if self.root then
		self.root:reset()
	end
end

-- Sets the execution context for the tree
function Tree:setContext(context)
	self.context = context or {}
end

function Tree:destroy()
	self.root = nil
	table.clear(self.context)
	setmetatable(self, nil)
end

return Tree
