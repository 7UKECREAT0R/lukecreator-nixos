-- configuration related specifically to luke's home desktop

-- monitors
hl.monitor({
  output = "desc:Microstep MAG321UX OLED",
  mode = "3840x2160@239.99",
  scale = 1.0,
  position = "auto",
  reserved_area = 10,
  cm = "hdr",
  bitdepth = 10,
  sdr_max_luminance = 250
})

hl.monitor({
  output = "desc:PanaScope Pixio PX277P",
  mode = "2560x1440@144",
  scale = 1.0,
  transform = 3, -- rotate ccw three times
  position = "auto-center-left",
  reserved_area = 2,
  cm = "srgb"
})

