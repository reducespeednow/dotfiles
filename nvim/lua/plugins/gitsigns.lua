return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		on_attach = function(buf)
			local gs = require("gitsigns")
			local function map(lhs, rhs, desc)
				vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
			end

			map("]h", function()
				gs.nav_hunk("next")
			end, "Next git change")
			map("[h", function()
				gs.nav_hunk("prev")
			end, "Previous git change")
			map("<leader>hp", gs.preview_hunk, "Preview change")
			map("<leader>hs", gs.stage_hunk, "Stage change")
			map("<leader>hr", gs.reset_hunk, "Undo change")
			map("<leader>hb", gs.blame_line, "Who changed this line")
		end,
	},
}
