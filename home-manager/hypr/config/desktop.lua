-- configuration related specifically to luke's home desktop

-- monitors
hl.monitor({
  output = "desc:Microstep MAG321UX OLED",
  mode = "3840x2160@239.99",
  scale = 1.0,
  position = "1800x520",
  reserved_area = 4,
  cm = "hdr",
  bitdepth = 10,
  sdr_max_luminance = 300
})

hl.monitor({
  output = "desc:PanaScope Pixio PX277P",
  mode = "2560x1440@144",
  scale = 0.8,
  transform = 3, -- rotate ccw three times
  position = "0x0",
  reserved_area = 2,
  cm = "srgb"
})

hl.config({
  quirks = {
    prefer_hdr = 1
  }
})

