local ok_icons, mini_icons = pcall(require, "mini.icons")
if ok_icons then
  mini_icons.setup()
end

local ok_pairs, mini_pairs = pcall(require, "mini.pairs")
if ok_pairs then
  mini_pairs.setup()
end
