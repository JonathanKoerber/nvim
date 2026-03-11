local M = {}

-- Load productivity modules
require('productivity.planning')
require('productivity.tasks')  
require('productivity.timetracking')
require('productivity.keymaps')

-- Productivity system status
function M.status()
  local status = {}
  
  -- Get task context
  local handle = io.popen("task context show 2>/dev/null")
  local context = handle:read("*a")
  handle:close()
  status.context = context and context:gsub("%s+", "") or "none"
  
  -- Get active tasks count
  handle = io.popen("task active count 2>/dev/null")
  local active_count = handle:read("*a")
  handle:close()
  status.active_tasks = tonumber(active_count) or 0
  
  -- Get time tracking status
  handle = io.popen("timew 2>/dev/null")
  local timew_output = handle:read("*a")
  handle:close()
  status.tracking = timew_output and timew_output:match("Tracking") ~= nil or false
  
  return status
end

-- Quick productivity setup
function M.setup()
  print("🚀 Productivity System Loaded")
  print("📋 Use <Space> + p for planning")
  print("✅ Use <Space> + t for tasks")
  print("⏰ Use <Space> + s for time tracking")
end

return M
