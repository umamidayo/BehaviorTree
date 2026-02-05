-- Base Node class for all behavior tree nodes
-- Provides common functionality for child management and execution interface
local Node = {}
Node.__index = Node

export type Node = {
	name: string,
	children: { Node },
	parent: Node?,
	addChild: (self: Node, child: Node) -> Node,
	execute: (self: Node, context: any) -> string,
	reset: (self: Node) -> (),
}

-- Creates a new node with optional name
function Node.new(name)
	local self = setmetatable({}, Node)
	self.name = name or "Node"
	self.children = {}
	self.parent = nil
	return self
end

-- Adds a child node and sets parent relationship
function Node:addChild(child)
	table.insert(self.children, child)
	child.parent = self
	return self
end

-- Abstract method that must be implemented by subclasses
function Node:execute(_)
	error("execute method must be implemented by subclass")
end

-- Recursively resets this node and all children
function Node:reset()
	for _, child in ipairs(self.children) do
		child:reset()
	end
end

return Node
