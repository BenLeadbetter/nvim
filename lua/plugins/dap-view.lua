-- nvim-dap-view in place of LazyVim's nvim-dap-ui: every view (watches, scopes, threads,
-- breakpoints, REPL, ...) shares one window, switched from its winbar, instead of
-- nvim-dap-ui's grid of panels. Press `g?` in the window for its keymaps.

return {
	{ "rcarriga/nvim-dap-ui", enabled = false },
	-- NOTE: A dependency of nvim-dap, as nvim-dap-ui was, so that it is set up before the first
	-- session starts and `auto_toggle` sees it.
	{ "mfussenegger/nvim-dap", dependencies = { "igorlfs/nvim-dap-view" } },
	{
		"igorlfs/nvim-dap-view",
		version = "1.*",
		-- stylua: ignore
		keys = {
			{ "<leader>du", function() require("dap-view").toggle() end, desc = "Dap View" },
			{ "<leader>de", "<cmd>DapViewWatch<cr>", desc = "Watch Expression", mode = { "n", "x" } },
			{ "<leader>dr", function() require("dap-view").jump_to_view("repl") end, desc = "REPL" },
		},
		opts = {
			winbar = {
				sections = { "watches", "scopes", "breakpoints", "threads", "exceptions", "repl" },
				default_section = "scopes",
			},
			-- NOTE: The default Nerd Font glyphs render wider than one cell in kitty, so use
			-- plain ASCII in the views.
			icons = {
				collapsed = "+ ",
				expanded = "- ",
				enabled = "[x]",
				disabled = "[ ]",
				pending = "...",
				filter = "filter:",
				negate = " not",
				pause = "(stopped)",
			},
			-- NOTE: Takes over from nvim-dap-ui's open/close listeners. `keep_terminal` leaves
			-- the program's output on screen after the session ends.
			auto_toggle = "keep_terminal",
		},
	},
}
