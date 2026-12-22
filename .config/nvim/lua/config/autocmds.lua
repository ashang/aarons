-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

--    local tags = {}
--    for word in slug:gmatch("[^-]+") do
--      table.insert(tags, word)
--    end
--    -- 格式化为 YAML 数组，例如: [hello, world]
--    local tag_str = "[" .. table.concat(tags, ", ") .. "]"
--
--    -- 4. 组装 frontmatter 内容
--    local lines = {
--      "---",
--      "title: " .. filename,
--      "date: " .. date,
--      "tags: " .. tag_str,
--      "---",
--      "",
--      "",
--    }

vim.api.nvim_create_autocmd("BufNewFile", {
  group = vim.api.nvim_create_augroup("markdown_frontmatter", { clear = true }),
  pattern = "*.md",
  callback = function(args)
    -- local filename = vim.fn.expand("%:t:r")
    local filename = vim.fn.fnamemodify(args.file, ":t:r")

    local date = os.date("%Y-%m-%d %H:%M:%S")

    -- frontmatter
    local lines = {
      "---",
      "title: " .. filename,
      "date: " .. date,
      "draft: true",
      "tags:",
    }

    -- 4. slugify
    local slug = filename:lower():gsub("[^%w]+", "-"):gsub("^-+", ""):gsub("-+$", "")
    local has_tags = false

    for word in slug:gmatch("[^-]+") do
      table.insert(lines, "  - " .. word)
      has_tags = true
    end

    -- empty tag line if no slugs got
    if not has_tags then
      table.insert(lines, "  - ")
    end

    -- 5. close frontmatter
    table.insert(lines, "---")
    table.insert(lines, "")
    table.insert(lines, "")

    -- buf set, and set cursor to first line of content
    --vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
    vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, lines)
    --vim.api.nvim_win_set_cursor(0, { #lines, 0 })
    -- postpone cursor set, in case Lazy cursor restoring last_loc
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        vim.api.nvim_win_set_cursor(0, { #lines, 0 })
      end
    end)
  end,
})
