-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.clipboard = "unnamedplus"
vim.opt.cmdheight = 2
vim.opt.completeopt = { "menuone", "noselect" }
vim.opt.conceallevel = 0
vim.opt.expandtab = true
vim.opt.fileencoding = "utf-8"
vim.opt.history = 200
vim.opt.ignorecase = true
vim.opt.number = true
vim.opt.numberwidth = 4
vim.opt.pumheight = 10
vim.opt.relativenumber = false
vim.opt.scrolloff = 8
vim.opt.shiftwidth = 4
vim.opt.showmode = false
vim.opt.showtabline = 2
vim.opt.sidescrolloff = 8
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.spelllang = "en_gb"
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.signcolumn = "yes"
vim.opt.swapfile = false
vim.opt.tabstop = 4
vim.opt.termguicolors = true
vim.opt.timeoutlen = 1000
vim.opt.undofile = true
vim.opt.updatetime = 300
vim.opt.wrap = false
vim.opt.writebackup = false

vim.g.autoformat = false

-- NOTE: codelldb's bundled LLDB ships no `debugserver` on macOS, so it asks `xcrun` for
-- Apple's. Inside a Nix devshell `xcrun` is nixpkgs' xcbuild stub and `DEVELOPER_DIR`
-- points at the Nix apple-sdk, neither of which has one, and every launch fails with
-- "could not find 'debugserver'". Pin it to the system copy so the lookup never happens.
if vim.fn.has("mac") == 1 and not vim.env.LLDB_DEBUGSERVER_PATH then
	for _, path in ipairs({
		"/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver",
		"/Library/Developer/CommandLineTools/Library/PrivateFrameworks/LLDB.framework/Versions/A/Resources/debugserver",
	}) do
		if vim.uv.fs_stat(path) then
			vim.env.LLDB_DEBUGSERVER_PATH = path
			break
		end
	end
end

-- rustacean config
vim.g.rustaceanvim = {
	server = {
		default_settings = {
			["rust-analyzer"] = {
				inlayHints = {
					enable = false,
				},
			},
		},
	},
}

-- NOTE: Kaitai Struct specs (.ksy) are plain YAML, so treating them as `yaml` gets the yaml
-- treesitter parser for highlighting and yamlls for diagnostics/completion/hover. yamlls
-- validates them against the official KSY schema, which SchemaStore.nvim (yaml extra)
-- already maps to `*.ksy`.
vim.filetype.add({ extension = { ksy = "yaml" } })
