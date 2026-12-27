# FlowBlox

A lightweight, type-safe Luau utility library designed to streamline common game development workflows in **Roblox Studio**. 

## Features
* **Strict Luau Typing:** Built with `--!strict` mode for full autocomplete and zero type errors.
* **Lightweight & Fast:** Minimal memory footprint with zero external dependencies.
* **Easy Integration:** Drop directly into `ReplicatedStorage` or sync via Rojo/Wally.

## Installation
### Method 1: Manual (Roblox Studio)
1. Download the latest `init.luau` file from this repository.
2. Drag and drop the module into `ReplicatedStorage` in Roblox Studio.

## Quick Example
```lua
--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FlowBlox = require(ReplicatedStorage:WaitForChild("FlowBlox"))

FlowBlox.Init({
	DebugMode = true
})

print("FlowBlox loaded successfully!")
```

## License
Distributed under the MIT License.
