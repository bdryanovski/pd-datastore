import("CoreLibs/object")

class("Signal").extends()

function Signal:init()
	self.listeners = {}
end

function Signal:subscribe(key, bind, fn)
	local signal = self.listeners[key]
	local value = { fn = fn, bind = bind }
	if not t then
		self.listeners[key] = { value }
	else
		signal[#signal + 1] = value
	end
end

function Signal:unsubscribe(key, fn)
	local signal = self.listeners[key]

	if signal then
		for i, v in ipairs(signal) do
			if v.fn == fn then
				table.remove(signal, i)
				break
			end
		end
		if #signal == 0 then
			self.listeners[key] = nil
		end
	end
end

function Signal:notify(key, ...)
	local signal = self.listeners[key]
	if signal then
		for _, value in ipairs(t) do
			value.fn(...)
		end
	end
end

return Signal
