
local tits = {}
tits.__index = tits

function tits.new()
	return setmetatable({ _l = {} }, tits)
end

function tits:Connect(f)
	table.insert(self._l, f)
	local dead = false
	return {
disconnect = function()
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

function tits:Fire(...)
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

-- setmetatable(meta,table) test
-- !! There has been a issue and this is like 1 quarter of my game codes and i'm unsure why it broke also im fucking bored this is also a modulescript so yeah
-- Also i'm just writing and pasting my shittyscripts here just to fill my github repo's https://soundcloud.com/restless-otaku/18-english-version? Ohhhhhhhhhhhhhhhhhhhhhhhhhhh i love anime girls ooooooooh
