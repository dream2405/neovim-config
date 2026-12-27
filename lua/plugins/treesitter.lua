local ok, ts = pcall(require, "nvim-treesitter")
if not ok then
  return
end

local parsers = {
  "bash",
  "c",
  "cpp",
  "diff",
  "json",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "python",
  "query",
  "regex",
  "toml",
  "vim",
  "vimdoc",
  "yaml",
}

-- 없는 parser만 비동기로 설치 (tree-sitter CLI 필요)
ts.install(parsers)

-- parser가 있는 filetype이면 하이라이팅/폴딩/들여쓰기 활성화
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function(event)
    local lang = vim.treesitter.language.get_lang(event.match)
    if not lang or not pcall(vim.treesitter.start, event.buf, lang) then
      return
    end

    vim.wo[0][0].foldmethod = "expr"
    vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.wo[0][0].foldlevel = 99
    vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- 플러그인 업데이트 시 parser도 업데이트
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("UserTreesitterUpdate", { clear = true }),
  callback = function(event)
    local data = event.data
    if data.spec.name == "nvim-treesitter" and data.kind == "update" then
      if not data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      require("nvim-treesitter").update()
    end
  end,
})
