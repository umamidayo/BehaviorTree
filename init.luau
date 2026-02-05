-- Behavior Tree library for creating AI behaviors
-- Provides composite nodes, decorators, leaf nodes, and execution management
local BehaviorTree = {}

-- Import all modules

local Status = require(script.Status)
local Node = require(script.Node)
local Sequence = require(script.Sequence)
local Selector = require(script.Selector)
local Parallel = require(script.Parallel)
local Inverter = require(script.Inverter)
local Repeater = require(script.Repeater)
local Action = require(script.Action)
local Condition = require(script.Condition)
local Tree = require(script.Tree)

-- Core components

BehaviorTree.Status = Status
BehaviorTree.Node = Node

-- Composite nodes

BehaviorTree.Sequence = Sequence
BehaviorTree.Selector = Selector
BehaviorTree.Parallel = Parallel

-- Decorator nodes

BehaviorTree.Inverter = Inverter
BehaviorTree.Repeater = Repeater

-- Leaf nodes

BehaviorTree.Action = Action
BehaviorTree.Condition = Condition

-- Tree management

BehaviorTree.Tree = Tree

-- Re-export types for intellisense

export type Status = Status.Status
export type Node = Node.Node

export type ActionFunction = Action.ActionFunction
export type Action = Action.Action
export type ConditionFunction = Condition.ConditionFunction
export type Condition = Condition.Condition

export type Sequence = Sequence.Sequence
export type Selector = Selector.Selector
export type ParallelPolicy = Parallel.ParallelPolicy
export type Parallel = Parallel.Parallel

export type Inverter = Inverter.Inverter
export type Repeater = Repeater.Repeater

export type Tree = Tree.Tree

return BehaviorTree
