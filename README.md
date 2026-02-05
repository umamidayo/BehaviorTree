# BehaviorTree
A hierarchical data structure that's used to develop various decision-making agents in Roblox.

This is an independent package that you can quickly drop into any Roblox project and start developing your own NPC patterns.

## Uses
Craft complex, layered decision trees for non-player characters (NPCs), allowing them to make decisions such as patrolling, chasing, searching, or interacting with players based on context and conditions.
- **Enemy Behavior**: Manage enemy states like idle, aggressive, fleeing, or searching using composable node trees.
- **Companion & Pet Logic**: Design pets or companions with selectable behaviors: following the player, seeking food, responding to commands: implementing checks and actions as needed.
- **Interactive Objects**: Enable smart interactions for objects in the game world (doors, switches, levers, etc.), which can react based on player actions or environmental conditions.
- **Simulation Agents**: Add intelligence to crowd agents, villagers, or creatures in simulation-style games.

### ...and much, much more.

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

-- Building the sequence
local healSequence = BehaviorTree.Sequence.new()
healSequence:addChild(checkHealth)
healSequence:addChild(healAction)

-- Adding the sequence to the root
root:addChild(healSequence)

-- Creating the behavior tree with the root
local tree = BehaviorTree.Tree.new(root)
tree:setContext({ health = 20 })

-- Running the tree once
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

If any child returns `FAILURE`, the sequence stops and returns `FAILURE`. All children must succeed for the sequence to succeed.

### Adding Nodes to Root

The root node is typically a Selector or Sequence. Add children the same way:

```lua
local root = BehaviorTree.Selector.new("Root")

root:addChild(healSequence)
root:addChild(attackAction)
root:addChild(patrolAction)
```

A Selector will try each child in order until one succeeds. This is useful for prioritizing behaviors, like healing before attacking.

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

The context is shared across all nodes during execution. You can store any data your behaviors need, like NPC stats, targets, or waypoints.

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

The `deltaTime` parameter is optional and gets stored in the context. Use it for time-based behaviors like cooldowns or movement calculations.