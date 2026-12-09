--[[
AshVigil for OpenMW.
Copyright (C) 2026 Ash Vigil contributors (see AUTHORS.md)

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public License
along with this program.  If not, see <https://www.gnu.org/licenses/>.
]]
local pself = require("openmw.self")
local settings = require("scripts.AshVigil.settings.settings")

local function addTopics(data)
    for _, topic in ipairs(data.args or {}) do
        settings.debugPrint("adding Topic: " .. tostring(topic))
        pself.type.addTopic(pself, topic)
    end
end

--- debug
print("HEYYYYY!!!!!!!!!!!!!!!!!!")

return {
    engineHandlers = {
        onInit = addTopics,
    },
}
