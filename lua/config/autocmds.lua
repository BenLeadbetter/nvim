-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- After the last listed buffer is deleted, Neovim leaves an empty,
-- unnamed buffer behind. Swap it for the dashboard instead.
vim.api.nvim_create_autocmd("BufDelete", {
	group = vim.api.nvim_create_augroup("dashboard_on_empty", { clear = true }),
	callback = function()
		-- NOTE: Deferred so the deletion has finished before we check what's left.
		vim.schedule(function()
			local buf = vim.api.nvim_get_current_buf()
			local is_empty = vim.api.nvim_buf_get_name(buf) == ""
				and vim.bo[buf].buftype == ""
				and not vim.bo[buf].modified
				and vim.api.nvim_buf_line_count(buf) == 1
				and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
			if not is_empty then
				return
			end
			for _, b in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
				if b.bufnr ~= buf and b.name ~= "" then
					return
				end
			end
			-- NOTE: Take over the empty buffer and its window, as snacks does at
			-- startup. With no `buf`/`win`, snacks opens the dashboard in a new
			-- full-screen float, which covers the tabline and statusline, and the next
			-- file opened (e.g. via the picker) lands inside that float.
			Snacks.dashboard.open({ buf = buf, win = vim.api.nvim_get_current_win() })
		end)
	end,
})
