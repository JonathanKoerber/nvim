-- ~/.config/nvim/lua/productivity/keymaps.lua

local planning = require('productivity.planning')
local tasks = require('productivity.tasks')
local timetracking = require('productivity.timetracking')

-- Helper function for keymap
local function map(mode, lhs, rhs, opts)
  local options = { noremap = true, silent = true }
  if opts then
    options = vim.tbl_extend('force', options, opts)
  end
  vim.keymap.set(mode, lhs, rhs, options)
end

-- ==========================================
-- PLANNING KEYMAPS (Space + p)
-- ==========================================

-- Domain planning files
map('n', '<leader>pw', '<cmd>edit ~/planning/work/index.md<cr>', { desc = 'Work Planning' })
map('n', '<leader>ps', '<cmd>edit ~/planning/study/index.md<cr>', { desc = 'Study Planning' })
map('n', '<leader>po', '<cmd>edit ~/planning/opensource/index.md<cr>', { desc = 'OSS Planning' })
map('n', '<leader>pm', '<cmd>edit ~/planning/mentoring/index.md<cr>', { desc = 'Mentoring Planning' })
map('n', '<leader>pp', '<cmd>edit ~/planning/personal/index.md<cr>', { desc = 'Personal Planning' })
map('n', '<leader>pi', '<cmd>edit ~/planning/index.md<cr>', { desc = 'Planning Index' })

-- Daily planning
map('n', '<leader>dd', function() planning.create_daily_file() end, { desc = 'Today\'s Plan' })
map('n', '<leader>dt', function() planning.create_timeblock_file() end, { desc = 'Today\'s Time Blocks' })
map('n', '<leader>dy', function() planning.create_daily_file(os.date('%Y-%m-%d', os.time() - 86400)) end, { desc = 'Yesterday\'s Plan' })
map('n', '<leader>dn', function() planning.create_daily_file(os.date('%Y-%m-%d', os.time() + 86400)) end, { desc = 'Tomorrow\'s Plan' })

-- ==========================================
-- TASK MANAGEMENT KEYMAPS (Space + t)
-- ==========================================

-- Basic task operations
map('n', '<leader>ta', '<cmd>!task add<cr>', { desc = 'Add Task' })
map('n', '<leader>tl', '<cmd>!task list<cr>', { desc = 'List Tasks' })
map('n', '<leader>tn', '<cmd>!task next<cr>', { desc = 'Next Tasks' })
map('n', '<leader>tr', '<cmd>!task reports<cr>', { desc = 'Task Reports' })
map('n', '<leader>tA', '<cmd>!task active<cr>', { desc = 'Active Tasks' })

-- Context switching
map('n', '<leader>tcw', function() tasks.switch_context('work') end, { desc = 'Work Context' })
map('n', '<leader>tcs', function() tasks.switch_context('study') end, { desc = 'Study Context' })
map('n', '<leader>tco', function() tasks.switch_context('oss') end, { desc = 'OSS Context' })
map('n', '<leader>tcm', function() tasks.switch_context('mentoring') end, { desc = 'Mentoring Context' })
map('n', '<leader>tcp', function() tasks.switch_context('personal') end, { desc = 'Personal Context' })

-- Quick task creation by domain
map('n', '<leader>taw', function() tasks.quick_add('work') end, { desc = 'Add Work Task' })
map('n', '<leader>tas', function() tasks.quick_add('study') end, { desc = 'Add Study Task' })
map('n', '<leader>tao', function() tasks.quick_add('oss') end, { desc = 'Add OSS Task' })
map('n', '<leader>tam', function() tasks.quick_add('mentoring') end, { desc = 'Add Mentoring Task' })

-- Advanced task operations
map('n', '<leader>tst', function() tasks.start_task_with_time() end, { desc = 'Start Task with Timer' })
map('n', '<leader>tdt', function() tasks.complete_task() end, { desc = 'Complete Task' })
map('n', '<leader>td', function() tasks.dashboard() end, { desc = 'Productivity Dashboard' })

-- ==========================================
-- TIME TRACKING KEYMAPS (Space + s)
-- ==========================================

-- Basic time tracking
map('n', '<leader>ss', function() timetracking.start() end, { desc = 'Start Timer' })
map('n', '<leader>sp', function() timetracking.stop() end, { desc = 'Stop Timer' })
map('n', '<leader>st', function() timetracking.today() end, { desc = 'Today Summary' })
map('n', '<leader>sw', function() timetracking.week() end, { desc = 'Week Summary' })

-- Domain-specific time tracking
map('n', '<leader>ssw', function() timetracking.start_work() end, { desc = 'Start Work Timer' })
map('n', '<leader>sss', function() timetracking.start_study() end, { desc = 'Start Study Timer' })
map('n', '<leader>sso', function() timetracking.start_oss() end, { desc = 'Start OSS Timer' })
map('n', '<leader>ssm', function() timetracking.start_mentoring() end, { desc = 'Start Mentoring Timer' })

-- ==========================================
-- FILE NAVIGATION (Space + f)
-- ==========================================

-- Planning-specific file navigation
if pcall(require, 'telescope') then
  map('n', '<leader>fp', '<cmd>Telescope find_files cwd=~/planning<cr>', { desc = 'Find Planning Files' })
  map('n', '<leader>fg', '<cmd>Telescope live_grep cwd=~/planning<cr>', { desc = 'Grep Planning Files' })
end

-- ==========================================
-- WHICH-KEY INTEGRATION
-- ==========================================

if pcall(require, 'which-key') then
  local wk = require('which-key')
  
  wk.register({
    p = {
      name = "📋 Planning",
      w = "Work Domain",
      s = "Study Domain",
      o = "OSS Domain", 
      m = "Mentoring Domain",
      p = "Personal Domain",
      i = "Index Page"
    },
    d = {
      name = "📅 Daily",
      d = "Today's Plan",
      t = "Time Blocks",
      y = "Yesterday",
      n = "Tomorrow"
    },
    t = {
      name = "✅ Tasks",
      a = "Add Task",
      l = "List Tasks",
      n = "Next Tasks",
      r = "Reports", 
      A = "Active Tasks",
      c = {
        name = "Context",
        w = "Work",
        s = "Study", 
        o = "OSS",
        m = "Mentoring",
        p = "Personal"
      },
      a = {
        name = "Add by Domain", 
        w = "Work Task",
        s = "Study Task",
        o = "OSS Task", 
        m = "Mentoring Task"
      },
      s = "Start Task+Timer",
      d = "Complete Task",
      d = "Dashboard"
    },
    s = {
      name = "⏰ Time Tracking",
      s = "Start Timer",
      p = "Stop Timer", 
      t = "Today Summary",
      w = "Week Summary",
      s = {
        name = "Start by Domain",
        w = "Work Timer",
        s = "Study Timer",
        o = "OSS Timer", 
        m = "Mentoring Timer"
      }
    },
    f = {
      name = "📁 Files",
      p = "Planning Files",
      g = "Grep Planning"
    }
  }, { prefix = "<leader>" })
end
