local NONE = "none"
local ASYNC = "async"

local StateMachine = {
	NONE = NONE,
	ASYNC = ASYNC,
}

StateMachine.__index = StateMachine

local function invokeCallback(callback, arguments)
	if not callback then
		return
	end
	return callback(unpack(arguments))
end

local function createEvent(eventName)
	local allowed, destination, source, arguments
	local handler

	handler = function(self, ...)
		if self.asyncState == NONE then
			allowed, destination = self:can(eventName)
			source = self.current
			arguments = { self, eventName, source, destination, ... }

			if not allowed then
				self.currentTransitioningEvent = nil
				return false
			end

			self.currentTransitioningEvent = eventName
			local beforeResult = invokeCallback(self["onbefore" .. eventName], arguments)
			local leaveResult = invokeCallback(self["onleave" .. source], arguments)
			if not self["onleave" .. source] and self.dexit then
				leaveResult = self.dexit()
			end

			if beforeResult == false or leaveResult == false then
				self.currentTransitioningEvent = nil
				return false
			end

			self.asyncState = eventName .. "WaitingOnLeave"
			if leaveResult ~= ASYNC then
				return handler(self, ...)
			end
		elseif self.asyncState == eventName .. "WaitingOnLeave" then
			self.current = destination
			local enterCallback = self["onenter" .. destination] or self["on" .. destination]
			local enterResult = invokeCallback(enterCallback, arguments)
			self.asyncState = eventName .. "WaitingOnEnter"
			if enterResult ~= ASYNC then
				return handler(self, ...)
			end
		elseif self.asyncState == eventName .. "WaitingOnEnter" then
			invokeCallback(self["onafter" .. eventName] or self["on" .. eventName], arguments)
			invokeCallback(self.onstatechange, arguments)
			self.asyncState = NONE
			self.currentTransitioningEvent = nil
		elseif string.find(self.asyncState, "WaitingOnLeave") or string.find(self.asyncState, "WaitingOnEnter") then
			self.asyncState = NONE
			return handler(self, ...)
		else
			self.currentTransitioningEvent = nil
			return false
		end

		return true
	end

	return handler
end

local function addEventMap(map, event)
	if type(event.from) == "string" then
		map[event.from] = event.to
	else
		for _, source in ipairs(event.from) do
			map[source] = event.to
		end
	end
end

function StateMachine.create(options)
	local machine = {}
	setmetatable(machine, StateMachine)
	machine.options = options
	machine.current = options.initial or NONE
	machine.asyncState = NONE
	machine.events = {}
	machine.dexit = options.dexit

	for _, event in ipairs(options.events or {}) do
		machine[event.name] = machine[event.name] or createEvent(event.name)
		machine.events[event.name] = machine.events[event.name] or { map = {} }
		addEventMap(machine.events[event.name].map, event)
	end

	for name, callback in pairs(options.callbacks or {}) do
		machine[name] = callback
	end

	return machine
end

function StateMachine:is(state)
	return self.current == state
end

function StateMachine:can(eventName)
	local destination = self.events[eventName] and self.events[eventName].map[self.current]
		or self.events[eventName].map["*"]
	return destination ~= nil, destination
end

function StateMachine:cannot(eventName)
	return not self:can(eventName)
end

function StateMachine:transition(eventName)
	if self.currentTransitioningEvent == eventName then
		return self[self.currentTransitioningEvent](self)
	end
end

function StateMachine:cancelTransition(eventName)
	if self.currentTransitioningEvent == eventName then
		self.asyncState = NONE
		self.currentTransitioningEvent = nil
	end
end

return StateMachine
