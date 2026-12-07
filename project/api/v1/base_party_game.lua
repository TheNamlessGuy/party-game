BasePartyGame = {}

function BasePartyGame:new()
  o = {}
  setmetatable(o, self)
  self.__index = self
  return o
end

function BasePartyGame:step()
  error("Not implemented")
end

return BasePartyGame
