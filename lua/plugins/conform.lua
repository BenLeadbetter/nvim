return {
	"stevearc/conform.nvim",
	keys = {
		{
			"<leader>cF",
			function()
				require("conform").format({ timeout_ms = 3000 })
			end,
			mode = { "n", "v" },
			desc = "Format",
		},
	},
	opts = {
		log_level = vim.log.levels.DEBUG,
		formatters_by_ft = {
			cmake = { "cmake_format" },
			cpp = { "clang-format" },
			nix = { "nix_fmt" },
			rust = { "rustfmt" },
			qml = { "qmlformat" },
		},
		formatters = {
			nix_fmt = {
				meta = {
					url = "https://nix.dev/manual/nix/latest/command-ref/new-cli/nix3-fmt",
					description = "Runs the formatter declared by the enclosing flake's `formatter` output.",
				},
				command = "nix",
				-- NOTE: `nix fmt` rewrites files in place rather than reading stdin, so conform
				-- hands it a temp copy that it creates beside the real file (inside the flake).
				args = { "fmt", "--", "$FILENAME" },
				stdin = false,
				-- NOTE: `nix fmt` only works inside a flake that declares a formatter, so run
				-- from the nearest flake root and skip the formatter outside of one.
				cwd = function(self, ctx)
					return require("conform.util").root_file({ "flake.nix" })(self, ctx)
				end,
				require_cwd = true,
			},
			qmlformat = {
				meta = {
					url = "https://doc.qt.io/qt-6//qtqml-tooling-qmlformat.html",
					description = "qmlformat is a tool that automatically formats QML files in accordance with the QML Coding Conventions.",
				},
				command = "qmlformat",
				args = { "$FILENAME" },
			},
		},
	},
}
