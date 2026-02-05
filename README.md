# BehaviorTree
A hierarchical data structure that's used to develop various decision-making agents in Roblox.

This is an independent package that you can quickly drop into any Roblox project and start developing your own NPC patterns.

## Open Source
Although this package is publicly available, I won't be able to actively maintain it. However, contributions are much appreciated to help out everyone who's using this package. 

## Getting Started

The release page contains a zipped file, containing the files inside a folder. Download, unzip, and extract the package into your project.

Simply require the module:
```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BehaviorTree = require(ReplicatedStorage.Packages.BehaviorTree)
```

To create a behavior tree, start with the root node.

In this example, the root node is a Selector. A Selector node initiates the behavior tree's decision-making process by evaluating its child nodes in order until one succeeds.
```lua
local root = BehaviorTree.Selector.new("RootNode")
```

A basic decision-making process requires 2 types of nodes:

1. Action nodes
2. Condition nodes

An action node makes the agent do something, like heal itself:
```lua
local healAction = BehaviorTree.Action.new("Heal", function(context)
	context.health = 100
	return BehaviorTree.Status.SUCCESS
end)
```
Action nodes, like the example above, expect you to return a Status value so the behavior tree knows what should happen next after the action succeeds or fails.

A condition node just checks if something is true or false, such as checking its own health:
```lua
local checkHealth = BehaviorTree.Condition.new("Check Health", function(context)
	return context.health < 30
end)
```

By putting the two nodes together, you'd get something like this:
```lua
local root = BehaviorTree.Selector.new("RootNode")

local checkHealth = BehaviorTree.Condition.new("Check Health", function(context)
	return context.health < 30
end)

local healAction = BehaviorTree.Action.new("Heal", function(context)
	context.health = 100
	return BehaviorTree.Status.SUCCESS
end)

local healSequence = BehaviorTree.Sequence.new()
healSequence:addChild(checkHealth)
healSequence:addChild(healAction)

root:addChild(healSequence)

local tree = BehaviorTree.Tree.new(root)
tree:setContext({ health = 20 })

tree:tick()
```

## How To

### Adding Nodes to a Sequence

A Sequence executes its children in order. Add nodes using `addChild()`:

```lua
local sequence = BehaviorTree.Sequence.new("MySequence")

sequence:addChild(checkHealth)
sequence:addChild(healAction)
sequence:addChild(attackAction)
```

### Adding Nodes to Root

The root node is typically a Selector or Sequence. Add children the same way:

```lua
local root = BehaviorTree.Selector.new("Root")

root:addChild(healSequence)
root:addChild(attackAction)
root:addChild(patrolAction)
```

### Creating a New Tree

Create a tree by passing the root node to `Tree.new()`:

```lua
local tree = BehaviorTree.Tree.new(root)
```

Optionally, set context data that your nodes can access:

```lua
tree:setContext({
	health = 100,
	target = workspace.Enemy,
	position = Vector3.new(0, 0, 0)
})
```

### Running the Tree

Execute the tree by calling `tick()`. This is typically done every frame:

```lua
local RunService = game:GetService("RunService")

RunService.Heartbeat:Connect(function(deltaTime)
	tree:tick(deltaTime)
end)
```

Or run it once manually:

```lua
tree:tick()
```