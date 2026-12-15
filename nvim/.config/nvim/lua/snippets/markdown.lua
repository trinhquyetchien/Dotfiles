local ls = require("luasnip")

local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node

ls.add_snippets("markdown", {
	s("todo", {
		t("- ["),
		i(1),
		t("] "),
	}),

	s("today", {
		t({
			"# Taget",
		}),
		t({
			"",
			"1. ",
		}),
		i(1, "taget 1"),
		t({
			"",
			"# Todo",
		}),
		t({
			"",
			"- [ ] ",
		}),
		i(2, "todo 1"),
	}),

	s("tracker", {
		t("## "),
		f(function()
			return os.date("%Y-%m-%d")
		end),
		t({ ": " }),
		i(1, "Title"),
		t({ "", "" }),
	}),

	-- new snippet here
})
