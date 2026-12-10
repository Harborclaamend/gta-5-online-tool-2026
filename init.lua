-- gta-5-online-tool-2026 module set (build 2ttb-578645)
local weights = {
  core = 3,,
  utils = 8,,
  misc = 2,}

local M = {}

M.BUILD = "2ttb-578645"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 4 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- 2epw-4fba
