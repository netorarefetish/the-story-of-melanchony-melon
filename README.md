# the-story-of-melanchony-melon

custom event signal for roblox it wouldnt work and shit's over 10000 pc seconds old & meaningless but dumpwise kewl

## Features
* I dont fucking know

## Quick Start

local tits = {}
s.__index = tits

function tits.new()
	return settable({ _l = {} }, s)
end

function tits:Connect(f)
	table.insert(self._l, f)
	local dead = false
	return {
		Disconnect = function()
			if dead then return end
			dead = true
for i, v in ipairs(self._l) do
				if v == f then
					table.remove(self._l, i)
					break
				end
			end
		end
	}
end

function s:Fire(...)
-- FUCK
	for i = #self._l, 1, -1 do
		local fn = self._l[i]
		if fn then
			task.spawn(fn, ...)
		end
	end
end

function tits:Destroy()
	self._l = nil
	setmetatable(self, nil)
end

return tits
## Roadmap
- [x] This is the core `Connect`, `Fire`, and `Disconnect` part like a bug lifesyckcle
- [ ] `:Once()` listening
- [ ] `:Wait()` Infinite yield support >????????????? It's not infinite yield i lied but like it's a yield lol
