local function move(method, capture)
  return function()
    require("nvim-treesitter-textobjects.move")[method](capture, "textobjects")
  end
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "go", "ocaml", "rust" })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    keys = {
      {
        "aa",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@parameter.outer", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Outer parameter",
      },
      {
        "ia",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@parameter.inner", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Inner parameter",
      },
      {
        "af",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Outer function",
      },
      {
        "if",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Inner function",
      },
      {
        "ac",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Outer class",
      },
      {
        "ic",
        function()
          require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
        end,
        mode = { "x", "o" },
        desc = "Inner class",
      },
      {
        ",a",
        function()
          require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner", "textobjects")
        end,
        desc = "Swap parameter forward",
      },
      {
        ",A",
        function()
          require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.inner", "textobjects")
        end,
        desc = "Swap parameter backward",
      },
      { "]m", move("goto_next_start", "@function.outer"), mode = { "n", "x", "o" }, desc = "Next function" },
      { "]]", move("goto_next_start", "@class.outer"), mode = { "n", "x", "o" }, desc = "Next class" },
      { "]M", move("goto_next_end", "@function.outer"), mode = { "n", "x", "o" }, desc = "Next function end" },
      { "][", move("goto_next_end", "@class.outer"), mode = { "n", "x", "o" }, desc = "Next class end" },
      { "[m", move("goto_previous_start", "@function.outer"), mode = { "n", "x", "o" }, desc = "Previous function" },
      { "[[", move("goto_previous_start", "@class.outer"), mode = { "n", "x", "o" }, desc = "Previous class" },
      { "[M", move("goto_previous_end", "@function.outer"), mode = { "n", "x", "o" }, desc = "Previous function end" },
      { "[]", move("goto_previous_end", "@class.outer"), mode = { "n", "x", "o" }, desc = "Previous class end" },
    },
    opts = function(_, opts)
      opts.select = vim.tbl_deep_extend("force", opts.select or {}, {
        enable = true,
        lookahead = true,
        keymaps = {
          ["aa"] = "@parameter.outer",
          ["ia"] = "@parameter.inner",
          ["af"] = "@function.outer",
          ["if"] = "@function.inner",
          ["ac"] = "@class.outer",
          ["ic"] = "@class.inner",
        },
      })

      opts.move = opts.move or {}
      opts.move.enable = true
      opts.move.set_jumps = true
      opts.move.keys = vim.tbl_deep_extend("force", opts.move.keys or {}, {
        goto_next_start = { ["]m"] = "@function.outer", ["]]"] = "@class.outer" },
        goto_next_end = { ["]M"] = "@function.outer", ["]["] = "@class.outer" },
        goto_previous_start = { ["[m"] = "@function.outer", ["[["] = "@class.outer" },
        goto_previous_end = { ["[M"] = "@function.outer", ["[]"] = "@class.outer" },
      })

      return opts

    end,
  },
}
