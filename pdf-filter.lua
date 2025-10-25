-- https://github.com/jgm/pandoc/discussions/9697#discussioncomment-9233380

local hex_to_char = function(x)
  return string.char(tonumber(x, 16))
end

local unescape = function(url)
  return url:gsub("%%(%x%x)", hex_to_char)
end

function Image (img)
  -- ignore local images
  if not img.src:match('^https://') then
    return nil
  end

  -- Download images
  local mt, contents = pandoc.mediabag.fetch(img.src)
  img.src = pandoc.path.filename(unescape(img.src))
  pandoc.mediabag.insert(img.src, mt, contents)

  -- Set the image's width to 100%
--   if not img.attributes.width then
--     img.attributes.width = "100%"
--   end

  print("img.attributes", img.attributes)

  return img
end

function Table (tbl)
  -- print("pre")
  -- print(tbl.attributes)
  -- print(tbl.attr)
  -- print(tbl.classes)
  table.insert(tbl.classes, "typst:no-figure")
  -- print("post")
  -- print(tbl.attributes)
  -- print(tbl.attr)
  -- print(tbl.classes)
  return tbl
end
