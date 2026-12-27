--!strict
-- FlowBlox: Lightweight utility & state helper for Roblox Studio

export type Config = {
	DebugMode: boolean?,
	AutoCleanup: boolean?,
}

local FlowBlox = {}
FlowBlox.__index = FlowBlox

local ActiveConfig: Config = {
	DebugMode = false,
	AutoCleanup = true,
}

function FlowBlox.Init(config: Config?)
	if config then
		for key, value in pairs(config) do
			(ActiveConfig :: any)[key] = value
		end
	end

	if ActiveConfig.DebugMode then
		print("[FlowBlox] Initialized successfully.")
	end
end

function FlowBlox.SafeCall<T...>(callback: (T...) -> (), ...: T...): boolean
	local success, err = pcall(callback, ...)
	if not success and ActiveConfig.DebugMode then
		warn("[FlowBlox] Error caught:", err)
	end
	return success
end

function FlowBlox.Debounce(cooldown: number, callback: (...any) -> ())
	local lastTrigger = 0
	return function(...: any)
		local now = os.clock()
		if now - lastTrigger >= cooldown then
			lastTrigger = now
			callback(...)
		end
	end
end

return FlowBlox
