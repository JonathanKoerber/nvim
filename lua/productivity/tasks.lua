local M = {}

-- Task contexts
M.contexts = {
  work = 'work',
  study = 'study',
  oss = 'oss',
  mentoring = 'mentoring',
  personal = 'none'
}

-- Switch context
function M.switch_context(context)
  if not M.contexts[context] then
    print('❌ Invalid context: ' .. context)
    return
  end
  
  local cmd = 'task context ' .. M.contexts[context]
  local handle = io.popen(cmd .. ' 2>&1')
  local result = handle:read("*a")
  handle:close()
  
  local context_emojis = {
    work = '🏢',
    study = '📚', 
    oss = '💻',
    mentoring = '👨‍🏫',
    personal = '🏠'
  }
  
  print(context_emojis[context] .. ' Context: ' .. context:upper())
end

-- Quick task creation
function M.quick_add(domain, description)
  if not description or description == '' then
    description = vim.fn.input('Task description: ')
  end
  
  if description and description ~= '' then
    local tag = '+' .. (domain or 'personal')
    local cmd = string.format('task add "%s" %s', description, tag)
    
    local handle = io.popen(cmd .. ' 2>&1')
    local result = handle:read("*a")
    handle:close()
    
    print('✅ Added: ' .. description .. ' (' .. tag .. ')')
  end
end

-- Start task with time tracking
function M.start_task_with_time(task_id, description)
  if not task_id then
    task_id = vim.fn.input('Task ID: ')
  end
  
  if task_id and task_id ~= '' then
    -- Start task
    os.execute('task ' .. task_id .. ' start')
    
    -- Get task info for time tracking
    local handle = io.popen('task ' .. task_id .. ' info | grep Description')
    local task_desc = handle:read("*a")
    handle:close()
    
    if task_desc then
      task_desc = task_desc:gsub('Description%s+', ''):gsub('%s+$', '')
      description = description or task_desc
    end
    
    -- Start time tracking
    if description and description ~= '' then
      os.execute('timew start task:' .. task_id .. ' "' .. description .. '"')
      print('🚀 Started task ' .. task_id .. ': ' .. description)
    end
  end
end

-- Complete task and stop time tracking
function M.complete_task(task_id)
  if not task_id then
    task_id = vim.fn.input('Task ID to complete: ')
  end
  
  if task_id and task_id ~= '' then
    -- Stop time tracking
    os.execute('timew stop 2>/dev/null')
    
    -- Complete task
    os.execute('task ' .. task_id .. ' done')
    
    print('✅ Completed task ' .. task_id)
    
    -- Show time summary
    local handle = io.popen('timew summary | tail -3')
    local summary = handle:read("*a")
    handle:close()
    
    if summary then
      print('⏰ Time summary:')
      print(summary)
    end
  end
end

-- Show productivity dashboard
function M.dashboard()
  print('📊 PRODUCTIVITY DASHBOARD')
  print('========================')
  
  -- Current context
  local handle = io.popen('task context show 2>/dev/null')
  local context = handle:read("*a")
  handle:close()
  print('Current Context: ' .. (context and context:gsub("%s+", "") or "none"))
  
  -- Active tasks
  handle = io.popen('task active count 2>/dev/null')
  local active_count = handle:read("*a")
  handle:close()
  print('Active Tasks: ' .. (active_count and active_count:gsub("%s+", "") or "0"))
  
  -- Today's completed
  handle = io.popen('task completed end:today count 2>/dev/null')
  local completed_count = handle:read("*a")
  handle:close()
  print('Completed Today: ' .. (completed_count and completed_count:gsub("%s+", "") or "0"))
  
  -- Time tracking status
  handle = io.popen('timew 2>/dev/null')
  local timew_status = handle:read("*a")
  handle:close()
  
  if timew_status and timew_status:match("Tracking") then
    print('Time Tracking: ✅ Active')
    print(timew_status)
  else
    print('Time Tracking: ⏹️ Stopped')
  end
end

return M
