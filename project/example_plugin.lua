-- SPDX-License-Identifier: AGPL-3.0-or-later
local BasePartyGame = require("api/v1/base_party_game")

DerivedPartyGame = BasePartyGame:new()

function DerivedPartyGame:step()
  print("Step")
end

return DerivedPartyGame
