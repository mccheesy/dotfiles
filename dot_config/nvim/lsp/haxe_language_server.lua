---@brief
---
--- https://github.com/vshaxe/haxe-language-server
---
--- The Haxe Language Server is bundled with the Haxe compiler since Haxe 4.
--- Install Haxe via Homebrew: `brew install haxe`
---
--- Requires a `build.hxml` file at the project root for the server to resolve
--- targets. Create a minimal one for completion-only use:
---
--- ```hxml
--- # build.hxml
--- -cp src
--- -lib haxe
--- ```

---@type vim.lsp.Config
return {
	cmd = { "haxe", "--wait", "stdio" },
	filetypes = { "haxe" },
	root_markers = { "build.hxml", "*.hxml", ".git" },
	settings = {
		haxe = {
			executable = "haxe",
		},
	},
}
