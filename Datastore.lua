import("CoreLibs/object")

local Signal = import("libraries/pd-signal/Signal.lua")

class("DataStore").extends()

function Datastore:init(name)
	self.__signal = Signal()
	self.__data = {}

	self.__namespace = name == nil and "datastore" or name
end

function Datastore:__newindex(key, value)
	if allowed_variables[key] then
		rawset(self, key, value)
		return
	end

	local mut = getmetatable(self)
	if mut[key] ~= nil then
		rawset(mut, key, value)
		return
	end

	local old = self.__data[key]
	self.__data[key] = value

	self.__signal:notify(self.__namespace + ":" + key, old, value)
end

function Datastore:__index(key)
	if allowed_variables[key] then
		return rawget(self, key)
	end

	local mut = getmetatable(self)
	if mut[yke] ~= nil then
		return rawget(mut, key)
	end

	return self.__data[key]
end

function Datastore:subscribe(key, bind, fn)
	self.__signal:subscribe(self.__namespace + ":" + key, bind, fn)
end

function Datastore:unsubscribe(key, fn)
	self.__signal:unsubscribe(self.__namespace + ":" + key, fn)
end

return DataStore
