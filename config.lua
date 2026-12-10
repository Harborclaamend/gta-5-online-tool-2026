-- gta-5-online-tool-2026 module set (build 2ttb-578645)
local weights = {
  core = 3,,
  utils = 7,,
  misc = 2,}

local M = {}

M.BUILD = "2ttb-578645"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 3 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- gj45-5e8c
