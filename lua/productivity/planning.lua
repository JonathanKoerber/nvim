local M = {}

-- Vimwiki configuration
vim.g.vimwiki_list = {
  {
    path = '~/planning/',
    syntax = 'markdown',
    ext = '.md',
    index = 'index',
    diary_rel_path = 'diary/',
    diary_index = 'diary',
    diary_header = 'Diary',
    diary_sort = 'desc'
  }
}

-- Taskwiki configuration
vim.g.taskwiki_markup_syntax = 'markdown'
vim.g.taskwiki_disable_concealcursor = 1

-- Planning directories
M.directories = {
  root = vim.fn.expand('~/planning'),
  work = vim.fn.expand('~/planning/work'),
  study = vim.fn.expand('~/planning/study'),
  oss = vim.fn.expand('~/planning/opensource'),
  mentoring = vim.fn.expand('~/planning/mentoring'),
  personal = vim.fn.expand('~/planning/personal'),
  diary = vim.fn.expand('~/planning/diary'),
  timeblocks = vim.fn.expand('~/planning/timeblocks')
}

-- Create daily file with template
function M.create_daily_file(date)
  date = date or os.date('%Y-%m-%d')
  local daily_file = M.directories.diary .. '/' .. date .. '.md'
  
  if vim.fn.filereadable(daily_file) == 0 then
    local template = {
      '# Daily Plan - ' .. date,
      '',
      '## 🎯 Today\'s Focus',
      '*What are the 1-3 most important things to accomplish today?*',
      '',
      '## ⏰ Time Blocks',
      '',
      '### Morning Block (9:00-12:00)',
      '**Context**: `task context work`',
      '**Timer**: `timew start +work +morning "morning deep work"`',
      '- [ ] Task 1 {+work}',
      '- [ ] Task 2 {+work}',
      '',
      '### Afternoon Block (13:00-17:00)',
      '**Context**: `task context study`',
      '**Timer**: `timew start +study +afternoon "study session"`',
      '- [ ] Task 1 {+study}',
      '- [ ] Task 2 {+study}',
      '',
      '### Evening Block (19:00-21:00)',
      '**Context**: `task context oss`',
      '**Timer**: `timew start +oss +evening "oss contribution"`',
      '- [ ] Task 1 {+oss}',
      '- [ ] Task 2 {+mentoring}',
      '',
      '## 📝 Notes & Reflections',
      '*Space for thoughts, insights, and observations*',
      '',
      '## 🔄 Tomorrow\'s Prep',
      '- [ ] Review today\'s progress',
      '- [ ] Plan tomorrow\'s priorities',
      '- [ ] Update time tracking: `timew summary today`'
    }
    
    vim.fn.writefile(template, daily_file)
    print('📅 Created daily plan: ' .. daily_file)
  end
  
  vim.cmd('edit ' .. daily_file)
end

-- Create time block file
function M.create_timeblock_file(date)
  date = date or os.date('%Y-%m-%d')
  local timeblock_file = M.directories.timeblocks .. '/' .. date .. '.md'
  
  if vim.fn.filereadable(timeblock_file) == 0 then
    local template = {
      '# Time Blocks - ' .. date,
      '',
      '## 🌅 Morning (6:00-12:00)',
      '- 6:00-8:00: Study/Reading',
      '- 8:00-9:00: Exercise/Personal',
      '- 9:00-12:00: Work Deep Focus',
      '',
      '## 🌞 Afternoon (12:00-17:00)',
      '- 12:00-13:00: Lunch/Break',
      '- 13:00-17:00: Work Collaboration',
      '',
      '## 🌆 Evening (17:00-21:00)',
      '- 17:00-19:00: Open Source',
      '- 19:00-21:00: Mentoring/Personal Projects',
      '',
      '## 📊 Time Tracking Commands',
      '```bash',
      'timew start +work "deep focus session"',
      'timew start +study "reading chapter 5"',
      'timew start +oss "reviewing PRs"',
      'timew start +mentoring "student session"',
      'timew stop',
      'timew summary today',
      '```'
    }
    
    vim.fn.writefile(template, timeblock_file)
    print('⏰ Created time blocks: ' .. timeblock_file)
  end
  
  vim.cmd('edit ' .. timeblock_file)
end

return M
