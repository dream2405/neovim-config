local ok, tokyonight = pcall(require, "tokyonight")
if not ok then
  return
end

tokyonight.setup({
  style = "night",
  -- options.lua의 투명 배경 설정 유지
  transparent = true,
})

vim.cmd.colorscheme("tokyonight")
