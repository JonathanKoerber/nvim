local M = {}

-- Start time tracking
function M.start(tags, description)
  if not description or description == '' then
    description = vim.fn.input('Time tracking description: ')
  end
  
  if description and description ~= '' then
    local tag_str = tags and ('+' .. table.concat(tags, ' +')) or ''
    local cmd = string.format('timew start %s "%s"', tag_str, description)
    
    os.execute(cmd)
    print('⏰ Started tracking: ' .. description)
  end
end

-- Stop time tracking
function M.stop()
  os.execute('timew stop 2>/dev/null')
  print('⏹️ Stopped time tracking')
  
  -- Show brief summary
  local handle = io.popen('timew summary | tail -1')
  local summary = handle:read("*a")
  handle:close()
  
  if summary and summary ~= '' then
    print('Last session: ' .. summary)
  end
end

-- Today's summary
function M.today()
  print('📊 TODAY\'S TIME SUMMARY')
  print('======================')
  
  local handle = io.popen('timew summary today')
  local summary = handle:read("*a")
  handle:close()
  
  if summary then
    print(summary)
  else
    print('No time tracked today')
  end
end

-- Week summary
function M.week()
  print('📊 WEEKLY TIME SUMMARY')
  print('=====================')
  
  local handle = io.popen('timew summary :week')
  local summary = handle:read("*a")
  handle:close()
  
  if summary then
    print(summary)
  else
    print('No time tracked this week')
  end
end

-- Quick domain-specific time tracking
function M.start_work(description)
  M.start({'work'}, description or 'Work session')
end

function M.start_study(description)
  M.start({'study'}, description or 'Study session')
end

function M.start_oss(description)
  M.start({'oss', 'opensource'}, description or 'OSS contribution')
end

function M.start_mentoring(description)
  M.start({'mentoring'}, description or 'Mentoring session')
end

return M
