-- NOTE: Lua skips the newline directly after `[[`, so the logo starts on its
-- first line of art.
local logo = [[
.____                          __________               
|    |   _____  ___________.__.\______   \ ____   ____  
|    |   \__  \ \___   <   |  | |    |  _// __ \ /    \ 
|    |___ / __ \_/    / \___  | |    |   \  ___/|   |  \
|_______ (____  /_____ \/ ____| |______  /\___  >___|  /
        \/    \/      \/\/             \/     \/     \/ ]]

local function logo_width()
	local width = 0
	for line in logo:gmatch("[^\n]+") do
		width = math.max(width, vim.fn.strdisplaywidth(line))
	end
	return width
end

-- NOTE: LazyVim's start screen is the snacks.nvim dashboard. snacks is a hard
-- dependency of LazyVim, so rather than replacing it we strip it down to only
-- the header section, which snacks centres in the window (and re-centres on
-- resize).
return {
	"folke/snacks.nvim",
	opts = {
		dashboard = {
			width = logo_width(),
			preset = {
				header = logo,
			},
			sections = {
				{ section = "header" },
			},
		},
	},
}
