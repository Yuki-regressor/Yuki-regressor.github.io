-- Original prop sprites for the site, drawn as shaded character rows and exported as one sheet.
local pal = {
  o = {42, 26, 36}, w = {160, 96, 63}, W = {201, 138, 88}, S = {110, 66, 44},
  y = {242, 209, 107}, Y = {232, 160, 60}, h = {255, 250, 225}, c = {246, 231, 200}, d = {214, 196, 150},
}
local function blank(w, h) local t = {} for y = 1, h do t[y] = string.rep('.', w) end return t end
local function put(t, x, y, ch)
  if y < 1 or y > #t or x < 1 or x > #t[1] then return end
  t[y] = t[y]:sub(1, x - 1) .. ch .. t[y]:sub(x + 1)
end
local function rect(t, x, y, w, h, fill, outline)
  for j = 0, h - 1 do for i = 0, w - 1 do
    local edge = (i == 0 or j == 0 or i == w - 1 or j == h - 1)
    put(t, x + i, y + j, (edge and outline) and outline or fill)
  end end
end
local function blit(dst, src, ox, oy)
  for y = 1, #src do for x = 1, #src[1] do
    local ch = src[y]:sub(x, x)
    if ch ~= '.' then put(dst, ox + x, oy + y, ch) end
  end end
end

local star = {
  "......y......", "......y......", ".....yyy.....", ".....yhy.....", "..yyyyhyyyy..",
  "yyyyhhhhhyyyy", "..yyyyhyyyy..", ".....yhy.....", ".....yyy.....", "......y......", "......y......",
}

local function moon()
  local t = blank(16, 16)
  for y = 0, 15 do for x = 0, 15 do
    local d1 = math.sqrt((x - 7.5) ^ 2 + (y - 7.5) ^ 2)
    local d2 = math.sqrt((x - 11) ^ 2 + (y - 5.5) ^ 2)
    if d1 <= 7.5 and d2 > 6.3 then put(t, x + 1, y + 1, (d1 > 6.4 or d2 < 7.4) and 'd' or 'c') end
  end end
  return t
end

local function lamp()
  local t = blank(14, 36)
  rect(t, 3, 1, 8, 2, 'W', 'o')   -- cap
  rect(t, 2, 3, 10, 8, 'y', 'o')  -- glass
  rect(t, 5, 5, 4, 4, 'h')        -- bright core
  rect(t, 3, 11, 8, 2, 'W', 'o')  -- lower cap
  rect(t, 5, 13, 4, 19, 'w', 'o') -- post
  for y = 14, 31 do put(t, 7, y, 'W') end
  rect(t, 3, 32, 8, 4, 'S', 'o')  -- base
  rect(t, 4, 33, 6, 1, 'W')
  return t
end

local function bench()
  local t = blank(30, 16)
  rect(t, 1, 1, 28, 5, 'w', 'o'); rect(t, 2, 2, 26, 1, 'W')   -- backrest
  rect(t, 1, 7, 28, 4, 'w', 'o'); rect(t, 2, 8, 26, 1, 'W')   -- seat
  rect(t, 3, 11, 4, 5, 'S', 'o'); rect(t, 23, 11, 4, 5, 'S', 'o') -- legs
  return t
end

local sheet = blank(88, 36)
blit(sheet, star, 0, 0)
blit(sheet, moon(), 16, 0)
blit(sheet, lamp(), 36, 0)
blit(sheet, bench(), 56, 0)

local spr = Sprite(88, 36, ColorMode.RGB)
local img = Image(spr.spec)
for y = 1, #sheet do for x = 1, #sheet[1] do
  local c = pal[sheet[y]:sub(x, x)]
  if c then img:putPixel(x - 1, y - 1, app.pixelColor.rgba(c[1], c[2], c[3], 255)) end
end end
spr.cels[1].image:drawImage(img)
spr:saveCopyAs(app.params["out"])
