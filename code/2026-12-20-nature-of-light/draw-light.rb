#!/usr/bin/env ruby

require_relative '../util/svg.rb'

$save_folder = "_includes/assets/2026-12-20-nature-of-light"

bg_color = "#777777"
light_color = "#ffffff"

red_color = "#ff0000"
red_wavelet_color = "#ffaaaa"
green_color = "#00ff00"
purple_color = "#8b00ff"

wall_color_border = "#000000"
wall_color = "#333333"

lens_color_border = "#6fa6b3"
lens_color = "#b8d4e8"

metal_body_color   = "#d0d4d9"
metal_border_color = "#6e737b"
electron_color     = "#1d63dc"


$crt_id = 1

def make_id(arg)
  return "svg20261207-" + $crt_id.to_s + "-" + arg
end

def save_to_file_helper(file, image)
  filename = $crt_id
  save_to_file($save_folder, $crt_id.to_s + "-" + file + ".svg", image.render)
  $crt_id += 1
end

image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 800 260",
  }) do

  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #{bg_color};
    }
    .#{make_id("light")} {
      stroke: #{light_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("red")} {
      stroke: #{red_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("green")} {
      stroke: #{green_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("purple")} {
      stroke: #{purple_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("mirror_surface")} {
      stroke: #{lens_color_border};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wall_surface")} {
      stroke: #{wall_color_border};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wall_body")} {
      stroke: none;
      fill: #{wall_color};
    }
    .#{make_id("lens")} {
      stroke: #{lens_color_border};
      stroke-width: 3;
      fill: #{lens_color};
    }
    .#{make_id("arrow")} {
      stroke: #{light_color};
      stroke-width: 1;
      fill: #{light_color};
    }
  CSS

  defs() do
    marker(
      id: make_id("arrow"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow")
      )
    end
    linearGradient(
      id: make_id("spectrum"),
      x1: "0%",  y1: "0%", x2: "0%", y2: "100%",
    ) do
      stop(offset: "0%", stop_color: "#ff0000")
      stop(offset: "31%", stop_color: "#ff7f00")
      stop(offset: "39%", stop_color: "#ffff00")
      stop(offset: "50%", stop_color: "#00ff00")
      stop(offset: "67%", stop_color: "#00ffff")
      stop(offset: "78%", stop_color: "#0000ff")
      stop(offset: "100%", stop_color: "#8b00ff")
    end
  end

  path(
    class: make_id("wall_body"),
    d: "M 100 30 l 80 80 l 10 -10 l -80 -80 z",
  )
  path(
    class: make_id("mirror_surface"),
    d: "M 100 30 l 80 80",
  )

  path(
    class: make_id("wall_body"),
    d: "M 100 150 l 80 80 l -10 10 l -80 -80 z",
  )
  path(
    class: make_id("mirror_surface"),
    d: "M 100 150 l 80 80",
  )

  path(
    class: make_id("lens"),
    d: "M 270 140 q 30 50 0 100 q -30 -50 0 -100 z",
  )

  path(
    class: make_id("light"),
    d: "M 10 40 h 20",
    marker_end: "url(##{make_id("arrow")})"
  )
  path(
    class: make_id("light"),
    d: "M 10 70 h 20",
    marker_end: "url(##{make_id("arrow")})"
  )
  path(
    class: make_id("light"),
    d: "M 10 100 h 20",
    marker_end: "url(##{make_id("arrow")})"
  )

  path(
    class: make_id("light"),
    d: "M 30 40 h 80 v 120 h 150 l 22 3 l 150 60",
  )
  path(
    class: make_id("light"),
    d: "M 30 70 h 110 v 120 h 292",
  )
  path(
    class: make_id("light"),
    d: "M 30 100 h 140 v 120 h 90 l 22 -3 l 150 -60",
  )

  path(
    class: make_id("wall_body"),
    d: "M 500 10 v 50 h 15 v -50 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 500 10 v 50 h 15 v -50",
  )
  path(
    class: make_id("wall_body"),
    d: "M 500 80 v 50 h 15 v -50 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 500 130 v -50 h 15 v 50",
  )

  path(
    class: make_id("lens"),
    d: "M 600 50 l 50 80 h -100 z",
  )

  path(
    class: make_id("light"),
    d: "M 450 40 h 20",
    marker_end: "url(##{make_id("arrow")})"
  )
  path(
    class: make_id("light"),
    d: "M 450 70 h 20",
    marker_end: "url(##{make_id("arrow")})"
  )
  path(
    class: make_id("light"),
    d: "M 450 100 h 20",
    marker_end: "url(##{make_id("arrow")})"
  )

  path(
    class: make_id("light"),
    d: "M 470 40 h 28",
  )
  path(
    class: make_id("light"),
    d: "M 470 70 h 119",
  )
  path(
    class: make_id("light"),
    d: "M 470 100 h 28",
  )

  path(
    class: make_id("purple"),
    d: "M 589 70 l 27 5 l 135 70",
  )
  path(
    class: make_id("green"),
    d: "M 589 70 l 27 4 l 135 50",
  )
  path(
    class: make_id("red"),
    d: "M 589 70 l 27 3 l 135 30",
  )
  rect(
    x: "760", y: "102", height: "45", width: "20",
    fill: "url(##{make_id("spectrum")})"
  )

end

#puts(image.render)

save_to_file_helper("lens-mirror", image)


image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 800 280",
  }) do

  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #ffffff;
    }
    .#{make_id("red")} {
      stroke: #{red_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wavelet")} {
      stroke: #{red_wavelet_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("mark")} {
      stroke: #000000;
      stroke-width: 1;
      fill: none;
    }
    .#{make_id("glass_surface")} {
      stroke: #{lens_color_border};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("glass_body")} {
      stroke: none;
      fill: #{lens_color};
    }
    .#{make_id("arrow")} {
      stroke: #{red_color};
      stroke-width: 1;
      fill: #{red_color};
    }
    .#{make_id("t")} {
      font-family: serif;
      font-size: 16px;
    }
    .#{make_id("ti")} {
      font-family: serif;
      font-size: 16px;
      font-style: italic;
    }
    .#{make_id("tsub")} {
      font-family: serif;
      font-size: 12px;
    }
  CSS

  defs() do
    marker(
      id: make_id("arrow"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow")
      )
    end
  end

    path(
    class: make_id("glass_body"),
    d: "M 10 140 h 400 v 130 h -400 z",
  )
  path(
    class: make_id("glass_surface"),
    d: "M 10 140 h 400",
  )

  angle_air = 50 * Math::PI / 180
  angle_glass = 30 * Math::PI / 180
  x2_arrow = (20 * Math.tan(angle_air) + 110).round(2)
  y2_arrow = 30
  x2_surface = (110 * Math.tan(angle_air) + x2_arrow).round(2)
  air_distance = (100 * Math.cos(angle_air)).round(2)
  air_distance_x = (air_distance * Math.cos(angle_air)).round(2)
  air_distance_y = (air_distance_x * Math.tan(angle_air)).round(2)
  glass_distance = (100 * Math.cos(angle_glass)).round(2)
  glass_distance_x = (glass_distance * Math.cos(angle_glass)).round(2)
  glass_distance_y = (glass_distance_x * Math.tan(angle_glass)).round(2)
  x1_arrow = (x2_arrow - air_distance_x).round(2)
  y1_arrow = (y2_arrow + air_distance_y).round(2)
  x1_surface = x2_surface - 100
  angle_glass = 30 * Math::PI / 180
  x1_bottom = (130 * Math.tan(angle_glass) + x1_surface).round(2)
  x2_bottom = (130 * Math.tan(angle_glass) + x2_surface).round(2)
  air_right_x = (x1_surface + air_distance_x).round(2)
  air_right_y = (140 - air_distance_y).round(2)
  glass_right_x = (x2_surface - glass_distance_x).round(2)
  glass_right_y = (140 + glass_distance_y).round(2)

  path(
    class: make_id("red"),
    d: "M 10 10 L #{x1_arrow} #{y1_arrow}",
    marker_end: "url(##{make_id("arrow")})"
  )
  path(
    class: make_id("red"),
    d: "M #{x1_arrow} #{y1_arrow} L #{x1_surface} 140 L #{x1_bottom} 270",
  )
  path(
    class: make_id("red"),
    d: "M 110 10 L #{x2_arrow} 30",
    marker_end: "url(##{make_id("arrow")})"
  )
  path(
    class: make_id("red"),
    d: "M #{x2_arrow} 30 L #{x2_surface} 140 L #{x2_bottom} 270",
  )

  path(
    class: make_id("mark"),
    d: "M #{x2_surface} 40 v 200",
  )

  wave_span = 45 * Math::PI / 180

  wave_radius = (100 * Math.sin(angle_air)).round(2)
  wave_angle = Math::PI / 2 - angle_air
  w_start_x = (air_right_x + wave_radius * Math.cos(wave_angle - wave_span)).round(2)
  w_start_y = (air_right_y + wave_radius * Math.sin(wave_angle - wave_span)).round(2)
  w_end_x = (air_right_x + wave_radius * Math.cos(wave_angle + wave_span)).round(2)
  w_end_y = (air_right_y + wave_radius * Math.sin(wave_angle + wave_span)).round(2)
  path(
    class: make_id("wavelet"),
    d: "M #{w_start_x} #{w_start_y} A #{wave_radius} #{wave_radius} 0 0 1 #{w_end_x} #{w_end_y}",
  )

  wave_radius = (100 * Math.sin(angle_glass)).round(2)
  wave_angle = Math::PI / 2 - angle_glass
  w_start_x = (x1_surface + wave_radius * Math.cos(wave_angle - wave_span)).round(2)
  w_start_y = (140 + wave_radius * Math.sin(wave_angle - wave_span)).round(2)
  w_end_x = (x1_surface + wave_radius * Math.cos(wave_angle + wave_span)).round(2)
  w_end_y = (140 + wave_radius * Math.sin(wave_angle + wave_span)).round(2)
  path(
    class: make_id("wavelet"),
    d: "M #{w_start_x} #{w_start_y} A #{wave_radius} #{wave_radius} 0 0 1 #{w_end_x} #{w_end_y}",
  )

  sq = 8

  air_ray_dx = (sq * Math.sin(angle_air)).round(2)
  air_ray_dy = (sq * Math.cos(angle_air)).round(2)
  air_wf_dx  = -(sq * Math.cos(angle_air)).round(2)
  air_wf_dy  = (sq * Math.sin(angle_air)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{(air_right_x + air_ray_dx).round(2)} #{(air_right_y + air_ray_dy).round(2)} " \
       "l #{air_wf_dx} #{air_wf_dy} " \
       "l #{-air_ray_dx} #{-air_ray_dy}",
  )

  glass_ray_dx = -(sq * Math.sin(angle_glass)).round(2)
  glass_ray_dy = -(sq * Math.cos(angle_glass)).round(2)
  glass_wf_dx  = (sq * Math.cos(angle_glass)).round(2)
  glass_wf_dy  = -(sq * Math.sin(angle_glass)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{(glass_right_x + glass_ray_dx).round(2)} #{(glass_right_y + glass_ray_dy).round(2)} " \
       "l #{glass_wf_dx} #{glass_wf_dy} " \
       "l #{-glass_ray_dx} #{-glass_ray_dy}",
  )

  path(
    class: make_id("mark"),
    d: "M #{x1_surface} 140 L #{air_right_x} #{air_right_y}",
  )
  path(
    class: make_id("mark"),
    d: "M #{x2_surface} 140 L #{glass_right_x} #{glass_right_y}",
  )

  arc_end_x = (x2_surface - 10 * Math.sin(angle_air)).round(2)
  arc_end_y = (140 - 10 * Math.cos(angle_air)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{x2_surface} 130 A 10 10 0 0 0 #{arc_end_x} #{arc_end_y}",
  )
  text(
    class: make_id("ti"),
    x: 245, y: 110,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("1")
  end.add_text("θ")

  arc_end_x = (x2_surface + 10 * Math.sin(angle_glass)).round(2)
  arc_end_y = (140 + 10 * Math.cos(angle_glass)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{x2_surface} 150 A 10 10 0 0 0 #{arc_end_x} #{arc_end_y}",
  )
  arc_end_x = (x2_surface + 15 * Math.sin(angle_glass)).round(2)
  arc_end_y = (140 + 15 * Math.cos(angle_glass)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{x2_surface} 155 A 15 15 0 0 0 #{arc_end_x} #{arc_end_y}",
  )
  text(
    class: make_id("ti"),
    x: 267, y: 182,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("2")
  end.add_text("θ")

  arc_end_x = (x1_surface + 10 * Math.cos(angle_air)).round(2)
  arc_end_y = (140 - 10 * Math.sin(angle_air)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{x1_surface + 10} 140 A 10 10 0 0 0 #{arc_end_x} #{arc_end_y}",
  )

  text(
    class: make_id("ti"),
    x: 189, y: 128,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("1")
  end.add_text("θ")

  arc_end_x = (x2_surface - 10 * Math.cos(angle_glass)).round(2)
  arc_end_y = (140 + 10 * Math.sin(angle_glass)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{x2_surface - 10} 140 A 10 10 0 0 0 #{arc_end_x} #{arc_end_y}",
  )
  arc_end_x = (x2_surface - 15 * Math.cos(angle_glass)).round(2)
  arc_end_y = (140 + 15 * Math.sin(angle_glass)).round(2)
  path(
    class: make_id("mark"),
    d: "M #{x2_surface -15} 140 A 15 15 0 0 0 #{arc_end_x} #{arc_end_y}",
  )
  text(
    class: make_id("ti"),
    x: 210, y: 155,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("2")
  end.add_text("θ")

  text(
    class: make_id("ti"),
    x: 145, y: 150,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("1")
  end.add_text("B")

  text(
    class: make_id("ti"),
    x: 180, y: 200,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("2")
  end.add_text("B")

  text(
    class: make_id("ti"),
    x: 210, y: 90,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("1")
  end.add_text("A")

  text(
    class: make_id("ti"),
    x: 275, y: 150,
  ) do
    tspan(
      class: make_id("tsub"),
      dy: 8,
    ).add_text("2")
  end.add_text("A")
end

#puts(image.render)

save_to_file_helper("refraction", image)


image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 820 280",
}) do

  box_margin = 10
  box_w  = 260

  box1_x = box_margin
  box2_x = 2 * box_margin + box_w
  box3_x = 3 * box_margin + 2 *box_w
  box_y  = box_margin
  cy_mid = box_y + box_w / 2
  r_max = 183.23

  overlap_shift = 28

  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #ffffff;
    }
  CSS

  defs() do
    # airy gradient
    airy_stops = [
      [0.0,    "ff"], # max 0
      [0.115,  "b5"],
      [0.2325, "00"], # min 1
      [0.2725, "33"],
      [0.3125, "3e"],
      [0.37,   "2d"],
      [0.4275, "00"], # min 2
      [0.47,   "1f"],
      [0.5125, "25"],
      [0.565,  "1c"],
      [0.6175, "00"], # min 3
      [0.6625, "16"],
      [0.7075, "1b"],
      [0.7575, "15"],
      [0.81,   "00"], # min 4
      [0.855,  "11"],
      [0.9,    "15"],
      [0.95,   "10"],
      [1.0,    "00"], # min 5
    ]

    boost = 1.7
    boosted_airy_stops = []

    for offset, red_hex in airy_stops
      boosted_val = [(red_hex.to_i(16) * boost).round, 255].min
      boosted_airy_stops << [offset, format("%02x", boosted_val)]
    end

    pattern = ["ff", "c8", "00", "c8"]
    steps = pattern.size * 30

    fringe_stops = (0..steps).map do |i|
      offset = (i.to_f / steps).round(4)
      hex = pattern[i % pattern.size]
      [offset, hex]
    end

    # box 1 airy gradient
    radialGradient(
      id: make_id("airy_grad_1"),
      cx: box1_x + box_w / 2, cy: cy_mid,
      r: r_max,
      gradientUnits: "userSpaceOnUse",
    ) do
      for offset, red_hex in airy_stops
        stop(offset: offset, "stop-color": "##{red_hex}0000")
      end
    end

    # box 2 left-shifted airy gradient
    radialGradient(
      id: make_id("airy_grad_2a"),
      cx: box2_x + box_w / 2 - overlap_shift, cy: cy_mid,
      r: r_max,
      gradientUnits: "userSpaceOnUse",
    ) do
      for offset, red_hex in airy_stops
        stop(offset: offset, "stop-color": "##{red_hex}0000")
      end
    end

    # box 2 right-shifted airy gradient
    radialGradient(
      id: make_id("airy_grad_2b"),
      cx: box2_x + box_w / 2 + overlap_shift, cy: cy_mid,
      r: r_max,
      gradientUnits: "userSpaceOnUse",
    ) do
      for offset, red_hex in airy_stops
        stop(offset: offset, "stop-color": "##{red_hex}0000")
      end
    end

    # box 3 airy gradient
    radialGradient(
      id: make_id("airy_grad_3"),
      cx: box3_x + box_w / 2, cy: cy_mid,
      r: r_max,
      gradientUnits: "userSpaceOnUse",
    ) do
      for offset, red_hex in boosted_airy_stops
        stop(offset: offset, "stop-color": "##{red_hex}0000")
      end
    end

    # box 3 fringes gradient
    linearGradient(
      id: make_id("fringe_grad"),
      x1: box3_x, y1: "0",
      x2: box3_x + box_w, y2: "0",
      gradientUnits: "userSpaceOnUse",
    ) do
      for offset, gray_hex in fringe_stops
        stop(offset: offset, "stop-color": "##{gray_hex}#{gray_hex}#{gray_hex}")
      end
    end
  end

  # single circular aperture
  path(
    d: "M #{box1_x} #{box_y} h #{box_w} v #{box_w} h -#{box_w} z",
    fill: "url(##{make_id("airy_grad_1")})",
  )

  # incoherent overlap
  g(style: "isolation: isolate;") do
    path(
      d: "M #{box2_x} #{box_y} h #{box_w} v #{box_w} h -#{box_w} z",
      fill: "url(##{make_id("airy_grad_2a")})",
    )
    path(
      style: "mix-blend-mode: lighten;",
      d: "M #{box2_x} #{box_y} h #{box_w} v #{box_w} h -#{box_w} z",
      fill: "url(##{make_id("airy_grad_2b")})",
    )
  end

  # two-aperture interference
  g(style: "isolation: isolate;") do
    path(
      d: "M #{box3_x} #{box_y} h #{box_w} v #{box_w} h -#{box_w} z",
      fill: "url(##{make_id("airy_grad_3")})",
    )
    path(
      style: "mix-blend-mode: multiply;",
      d: "M #{box3_x} #{box_y} h #{box_w} v #{box_w} h -#{box_w} z",
      fill: "url(##{make_id("fringe_grad")})",
    )
  end

end

#puts(image.render)

save_to_file_helper("diffraction_patterns", image)


image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 800 280",
  }) do

  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #ffffff;
    }
    .#{make_id("red")} {
      stroke: #{red_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wavelet")} {
      stroke: #{red_wavelet_color};
      stroke-width: 1.5;
      fill: none;
    }
    .#{make_id("wall_surface")} {
      stroke: #{wall_color_border};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wall_body")} {
      stroke: none;
      fill: #{wall_color};
    }
    .#{make_id("arrow")} {
      stroke: #{red_color};
      stroke-width: 1;
      fill: #{red_color};
    }
  CSS

  defs() do
    marker(
      id: make_id("arrow"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow")
      )
    end

    diffraction_stops = [
      [0.0,    "ff"], # max 0
      [0.268,  "ff"],
      [0.544,  "00"], # min 1
      [0.637,  "94"],
      [0.731,  "b2"], # secondary max (~70%)
      [0.865,  "80"],
      [1.0,    "00"], # min 2
    ]

    linearGradient(
      id: make_id("diffraction_grad"),
      x1: 0, y1: 0.5, x2: 0, y2: 0,
      spreadMethod: "reflect"
    ) do
      diffraction_stops.each do |offset, hex|
        stop(offset: "#{offset * 100}%", stop_color: "##{hex}0000")
      end
    end

    pattern = ["ff", "c8", "00", "c8"]
    steps = pattern.size * 12 

    fringe_stops = (0..steps).map do |i|
      offset = (i.to_f / steps).round(4)
      hex = pattern[i % pattern.size]
      [offset, hex]
    end

    linearGradient(
      id: make_id("fringe_grad"),
      x1: 0, y1: 0, x2: 0, y2: 1
    ) do
      fringe_stops.each do |offset, hex|
        stop(offset: "#{offset * 100}%", stop_color: "##{hex}#{hex}#{hex}")
      end
    end
  end

  path(
    class: make_id("wall_body"),
    d: "M 160 10 v 120 h 10 v -120 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 160 10 v 120 h 10 v -120",
  )
  path(
    class: make_id("wall_body"),
    d: "M 160 270 v -120 h 10 v 120 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 160 270 v -120 h 10 v 120",
  )

  path(
    class: make_id("wall_body"),
    d: "M 310 10 v 100 h 10 v -100 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 310 10 v 100 h 10 v -100",
  )
  path(
    class: make_id("wall_body"),
    d: "M 310 130 v 20 h 10 v -20 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 310 130 v 20 h 10 v -20 z",
  )
  path(
    class: make_id("wall_body"),
    d: "M 310 270 v -100 h 10 v 100 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 310 270 v -100 h 10 v 100",
  )

  path(
    class: make_id("wall_body"),
    d: "M 710 10 v 260 h 10 v -260 z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M 710 10 v 260",
  )

  [110, 140, 170].each do |y|
    path(
      class: make_id("red"),
      d: "M 10 #{y} h 20",
      marker_end: "url(##{make_id("arrow")})",
    )
    path(
      class: make_id("red"),
      d: "M 30 #{y} h 130",
    )
  end

  slit1_x = 170
  slit1_y = 140
  wave_span = 40 * Math::PI / 180
  wavelength = 15

  # Base angles of the two rays from (170, 140) to (300, 120) and (300, 160)
  ray_angles = [
    Math.atan2(-20, 130),
    Math.atan2(20, 130)
  ]

  # Concentric radii between the first slit (x=170) and second barrier (x=310)
  wavelength.step(138, wavelength) do |radius|
    ray_angles.each do |base_angle|
      start_angle = base_angle - wave_span
      end_angle   = base_angle + wave_span

      w_start_x = (slit1_x + radius * Math.cos(start_angle)).round(2)
      w_start_y = (slit1_y + radius * Math.sin(start_angle)).round(2)
      w_end_x   = (slit1_x + radius * Math.cos(end_angle)).round(2)
      w_end_y   = (slit1_y + radius * Math.sin(end_angle)).round(2)

      path(
        class: make_id("wavelet"),
        d: "M #{w_start_x} #{w_start_y} A #{radius} #{radius} 0 0 1 #{w_end_x} #{w_end_y}",
      )
    end
  end

  path(
    class: make_id("red"),
    d: "M 170 140 l 130 -20",
    marker_end: "url(##{make_id("arrow")})",
  )
  path(
    class: make_id("red"),
    d: "M 170 140 l 130 20",
    marker_end: "url(##{make_id("arrow")})",
  )

  slit2_x = 320
  slit2_ys = [120, 160]

  # Concentric radii from the double slits (x=320) to the screen (x=710)
  wavelength.step(385, wavelength) do |radius|
    slit2_ys.each do |slit_y|
      start_angle = -wave_span
      end_angle   = wave_span

      w_start_x = (slit2_x + radius * Math.cos(start_angle)).round(2)
      w_start_y = (slit_y + radius * Math.sin(start_angle)).round(2)
      w_end_x   = (slit2_x + radius * Math.cos(end_angle)).round(2)
      w_end_y   = (slit_y + radius * Math.sin(end_angle)).round(2)

      path(
        class: make_id("wavelet"),
        d: "M #{w_start_x} #{w_start_y} A #{radius} #{radius} 0 0 1 #{w_end_x} #{w_end_y}",
      )
    end
  end

  g(style: "isolation: isolate;") do
    path(
      d: "M 740 10 h 50 v 260 h -50 z",
      fill: "url(##{make_id("diffraction_grad")})"
    )
    path(
      d: "M 740 10 h 50 v 260 h -50 z",
      fill: "url(##{make_id("fringe_grad")})",
      style: "mix-blend-mode: multiply;"
    )
  end

end

#puts(image.render)

save_to_file_helper("double_slit", image)


image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 800 280",
}) do

  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #ffffff;
    }
    .#{make_id("red")} {
      stroke: #{red_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("arrow_red")} {
      stroke: #{red_color};
      stroke-width: 1;
      fill: #{red_color};
    }
    .#{make_id("black")} {
      stroke: #000000;
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("arrow_black")} {
      stroke: #000000;
      stroke-width: 1;
      fill: #000000;
    }
    .#{make_id("wall_surface")} {
      stroke: #{wall_color_border};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wall_body")} {
      stroke: none;
      fill: #{wall_color};
    }
    .#{make_id("mark")} {
      stroke: #000000;
      stroke-width: 1;
      fill: none;
    }
    .#{make_id("dot")} {
      stroke: none;
      fill: #000000;
    }
    .#{make_id("t")} {
      font-family: serif;
      font-size: 16px;
      font-style: italic;
    }
    .#{make_id("tsub")} {
      font-family: serif;
      font-size: 12px;
    }
  CSS

  defs() do
    marker(
      id: make_id("arrow_red"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow_red")
      )
    end

    marker(
      id: make_id("arrow_black"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 5, markerHeight: 5,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow_black")
      )
    end
  end

  # Magnified slit geometry
  wall_x = 60
  wall_w = 15
  slit_top = 80
  slit_bottom = 200
  slit_a = slit_bottom - slit_top # 120px
  slit_mid_y = (slit_top + slit_bottom) / 2.0 # 140px

  # Top barrier
  path(
    class: make_id("wall_body"),
    d: "M #{wall_x} 10 v #{slit_top - 10} h #{wall_w} v -#{slit_top - 10} z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M #{wall_x} 10 v #{slit_top - 10} h #{wall_w} v -#{slit_top - 10}",
  )

  # Bottom barrier
  path(
    class: make_id("wall_body"),
    d: "M #{wall_x} 270 v -#{270 - slit_bottom} h #{wall_w} v #{270 - slit_bottom} z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M #{wall_x} 270 v -#{270 - slit_bottom} h #{wall_w} v #{270 - slit_bottom}",
  )

  # N = 5 strips & outgoing rays at theta = 30 degrees upwards
  n_strips = 5
  strip_h = slit_a.to_f / n_strips
  theta_deg = 30.0
  theta_rad = theta_deg * Math::PI / 180.0
  ray_len = 115.0 # Equal distance traveled beyond the perpendicular marker line

  # Strip boundary dividers across the aperture
  (0..n_strips).each do |i|
    div_y = (slit_top + i * strip_h).round(2)
    path(
      class: make_id("mark"),
      d: "M #{wall_x} #{div_y} h #{wall_w}",
    )
  end

  # Label a/N near the top strip
  text(
    class: make_id("t"),
    x: 32, y: (slit_top + 0.5 * strip_h + 5).round(2),
  ).add_text("a/N")

  # Phasor parameters
  phasor_len = 28.0
  delta_phi_rad = 18.0 * Math::PI / 180.0
  draw_len = phasor_len - 3.0

  # N red arrows emerging from the center of each strip, ending parallel to the perpendicular marker line
  # + Individual black phasors placed close to each red arrow's end
  start_x = wall_x + wall_w
  tip_gap = 22.0

  n_strips.times do |i|
    ray_y = (slit_top + (i + 0.5) * strip_h).round(2)

    total_len = i * strip_h * Math.sin(theta_rad) + ray_len
    dx = (total_len * Math.cos(theta_rad)).round(2)
    dy = (-total_len * Math.sin(theta_rad)).round(2)

    # Red outgoing ray
    path(
      class: make_id("red"),
      d: "M #{start_x} #{ray_y} l #{dx} #{dy}",
      marker_end: "url(##{make_id("arrow_red")})",
    )

    # Individual black phasor positioned close to the end of each red arrow
    angle = i * delta_phi_rad
    pdx = (draw_len * Math.cos(angle)).round(2)
    pdy = (-draw_len * Math.sin(angle)).round(2)

    center_x = start_x + dx + tip_gap * Math.cos(theta_rad)
    center_y = ray_y + dy - tip_gap * Math.sin(theta_rad)

    sx = (center_x - 0.5 * phasor_len * Math.cos(angle)).round(2)
    sy = (center_y + 0.5 * phasor_len * Math.sin(angle)).round(2)

    path(
      class: make_id("black"),
      d: "M #{sx} #{sy} l #{pdx} #{pdy}",
      marker_end: "url(##{make_id("arrow_black")})",
    )
  end

  # Thin marker line strictly perpendicular (90 deg) to the rays
  top_ray_y = slit_top + 0.5 * strip_h
  bottom_ray_y = slit_top + (n_strips - 0.5) * strip_h
  span_y = bottom_ray_y - top_ray_y

  perp_dist = span_y * Math.cos(theta_rad)
  perp_dx = (perp_dist * Math.sin(theta_rad)).round(2)
  perp_dy = (perp_dist * Math.cos(theta_rad)).round(2)

  path(
    class: make_id("mark"),
    d: "M #{start_x} #{top_ray_y.round(2)} l #{perp_dx} #{perp_dy}",
  )

  # Small right-angle corner mark on the right side of the perpendicular line at the second ray (i = 1)
  ray2_perp_dist = strip_h * Math.cos(theta_rad)
  foot2_x = start_x + ray2_perp_dist * Math.sin(theta_rad)
  foot2_y = top_ray_y + ray2_perp_dist * Math.cos(theta_rad)

  sq = 6.0
  sq1_x = (foot2_x - sq * Math.sin(theta_rad)).round(2)
  sq1_y = (foot2_y - sq * Math.cos(theta_rad)).round(2)
  sq2_x = (sq1_x + sq * Math.cos(theta_rad)).round(2)
  sq2_y = (sq1_y - sq * Math.sin(theta_rad)).round(2)
  sq3_x = (foot2_x + sq * Math.cos(theta_rad)).round(2)
  sq3_y = (foot2_y - sq * Math.sin(theta_rad)).round(2)

  path(
    class: make_id("mark"),
    d: "M #{sq1_x} #{sq1_y} L #{sq2_x} #{sq2_y} L #{sq3_x} #{sq3_y}",
  )

  # Horizontal reference line & compact angle arc tucked close to the vertex on the bottom ray
  arc_r = 26.0
  arc_end_x = (start_x + arc_r * Math.cos(theta_rad)).round(2)
  arc_end_y = (bottom_ray_y - arc_r * Math.sin(theta_rad)).round(2)

  path(
    class: make_id("mark"),
    d: "M #{start_x} #{bottom_ray_y.round(2)} h 65",
  )
  path(
    class: make_id("mark"),
    d: "M #{start_x + arc_r} #{bottom_ray_y.round(2)} A #{arc_r} #{arc_r} 0 0 0 #{arc_end_x} #{arc_end_y}",
  )

  text(
    class: make_id("t"),
    x: (start_x + arc_r + 5).round(2), y: (bottom_ray_y - 3).round(2),
  ).add_text("θ")

  # Center of curvature aligned near the top margin (y = 14), centered horizontally between sections
  radius_r = (phasor_len / 2.0) / Math.sin(delta_phi_rad / 2.0)
  cx = 380.0
  cy = 14.0

  # N = 5 short black phasor arrows placed tip-to-tail along the arc
  phasor_start_x = cx
  phasor_start_y = cy + radius_r
  phasor_x = phasor_start_x
  phasor_y = phasor_start_y

  n_strips.times do |i|
    angle = i * delta_phi_rad
    pdx = (draw_len * Math.cos(angle)).round(2)
    pdy = (-draw_len * Math.sin(angle)).round(2)

    path(
      class: make_id("black"),
      d: "M #{phasor_x.round(2)} #{phasor_y.round(2)} l #{pdx} #{pdy}",
      marker_end: "url(##{make_id("arrow_black")})",
    )

    phasor_x += phasor_len * Math.cos(angle)
    phasor_y -= phasor_len * Math.sin(angle)
  end

  # Center dot + solid thin radius lines to start and end of the phasor chain
  circle(
    class: make_id("dot"),
    cx: cx.round(2), cy: cy.round(2), r: 2.5,
  )
  path(
    class: make_id("mark"),
    d: "M #{cx.round(2)} #{cy.round(2)} L #{phasor_start_x.round(2)} #{phasor_start_y.round(2)}",
  )
  path(
    class: make_id("mark"),
    d: "M #{cx.round(2)} #{cy.round(2)} L #{phasor_x.round(2)} #{phasor_y.round(2)}",
  )

  # Label R along the vertical radius
  text(
    class: make_id("t"),
    x: (cx - 16).round(2),
    y: (cy + radius_r * 0.55).round(2),
  ).add_text("R")

  # Total phase angle arc (phi) at the circle center
  total_phi = n_strips * delta_phi_rad
  phi_r = 24.0
  phi_end_x = (cx + phi_r * Math.sin(total_phi)).round(2)
  phi_end_y = (cy + phi_r * Math.cos(total_phi)).round(2)

  path(
    class: make_id("mark"),
    d: "M #{cx.round(2)} #{(cy + phi_r).round(2)} A #{phi_r} #{phi_r} 0 0 0 #{phi_end_x} #{phi_end_y}",
  )

  text(
    class: make_id("t"),
    x: (cx + phi_r * Math.sin(total_phi / 2.0) + 5).round(2),
    y: (cy + phi_r * Math.cos(total_phi / 2.0) + 12).round(2),
  ).add_text("ϕ")

  # Black resultant chord arrow E(θ) from start of first phasor to tip of last phasor
  chord_dx = phasor_x - phasor_start_x
  chord_dy = phasor_y - phasor_start_y
  chord_len = Math.hypot(chord_dx, chord_dy)
  chord_ux = chord_dx / chord_len
  chord_uy = chord_dy / chord_len

  chord_draw_len = chord_len - 4.0
  path(
    class: make_id("black"),
    d: "M #{phasor_start_x.round(2)} #{phasor_start_y.round(2)} l #{(chord_draw_len * chord_ux).round(2)} #{(chord_draw_len * chord_uy).round(2)}",
    marker_end: "url(##{make_id("arrow_black")})",
  )

  # Label E(θ) near the midpoint above the chord
  chord_mid_x = phasor_start_x + 0.45 * chord_dx
  chord_mid_y = phasor_start_y + 0.45 * chord_dy
  text(
    class: make_id("t"),
    x: (chord_mid_x - 24).round(2),
    y: (chord_mid_y - 8).round(2),
  ).add_text("E(θ)")

  # Straight-line phasor sum (E_0) underneath, aligned on y with the middle of the slit
  straight_x = phasor_start_x
  n_strips.times do
    path(
      class: make_id("black"),
      d: "M #{straight_x.round(2)} #{slit_mid_y.round(2)} l #{draw_len.round(2)} 0",
      marker_end: "url(##{make_id("arrow_black")})",
    )
    straight_x += phasor_len
  end

  text(
    class: make_id("t"),
    x: (phasor_start_x + (n_strips * phasor_len) / 2.0 - 8.0).round(2),
    y: (slit_mid_y + 20).round(2),
  ) do
    tspan(class: make_id("tsub"), dy: 5).add_text("0")
  end.add_text("E")

  # Closed 5-segment phasor polygon (first minimum, phi = 2*pi, E(theta) = 0) underneath E_0
  min_delta_phi = (2.0 * Math::PI) / n_strips # 72 deg per segment
  min_x = phasor_start_x
  min_y = 252.0

  n_strips.times do |i|
    angle = i * min_delta_phi
    pdx = (draw_len * Math.cos(angle)).round(2)
    pdy = (-draw_len * Math.sin(angle)).round(2)

    path(
      class: make_id("black"),
      d: "M #{min_x.round(2)} #{min_y.round(2)} l #{pdx} #{pdy}",
      marker_end: "url(##{make_id("arrow_black")})",
    )

    min_x += phasor_len * Math.cos(angle)
    min_y -= phasor_len * Math.sin(angle)
  end

  # Label E(θ) = 0 beside the closed loop
  text(
    class: make_id("t"),
    x: (phasor_start_x + 60).round(2),
    y: 230.0,
  ).add_text("E(θ) = 0")


  # Right-side intensity curve (central peak + 2 minima each side)
  screen_x = 670.0
  curve_top = 15.0
  curve_bottom = 265.0
  half_span_y = (curve_bottom - curve_top) / 2.0
  beta_max = 2.3 * Math::PI
  i0_width = 105.0

  path(class: make_id("mark"), d: "M #{screen_x} #{curve_top} V #{curve_bottom}")

  samples = 50
  pts = (0..samples).map do |k|
    t = -1.0 + 2.0 * (k.to_f / samples)
    py = slit_mid_y + t * half_span_y
    beta = t * beta_max
    sinc_sq = beta.abs < 1e-6 ? 1.0 : (Math.sin(beta) / beta)**2
    px = screen_x + i0_width * sinc_sq
    "#{k == 0 ? 'M' : 'L'} #{px.round(2)} #{py.round(2)}"
  end

  path(class: make_id("red"), d: pts.join(" "))

  text(
    class: make_id("t"),
    x: (screen_x + 12).round(2), y: (curve_top + 14).round(2),
  ).add_text("I(θ)")

end

#puts(image.render)

save_to_file_helper("single_slit_model", image)


image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 800 280",
}) do

  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #ffffff;
    }
    .#{make_id("red")} {
      stroke: #{red_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("arrow_red")} {
      stroke: #{red_color};
      stroke-width: 1;
      fill: #{red_color};
    }
    .#{make_id("black")} {
      stroke: #000000;
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("arrow_black")} {
      stroke: #000000;
      stroke-width: 1;
      fill: #000000;
    }
    .#{make_id("wall_surface")} {
      stroke: #{wall_color_border};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("wall_body")} {
      stroke: none;
      fill: #{wall_color};
    }
    .#{make_id("mark")} {
      stroke: #000000;
      stroke-width: 1;
      fill: none;
    }
    .#{make_id("mark_dash")} {
      stroke: #000000;
      stroke-width: 1;
      stroke-dasharray: 3 3;
      fill: none;
    }
    .#{make_id("t")} {
      font-family: serif;
      font-size: 16px;
      font-style: italic;
    }
    .#{make_id("tsub")} {
      font-family: serif;
      font-size: 12px;
    }
  CSS

  defs() do
    marker(
      id: make_id("arrow_red"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow_red")
      )
    end

    marker(
      id: make_id("arrow_black"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 5, markerHeight: 5,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow_black")
      )
    end
  end

  # Double-slit barrier geometry
  wall_x = 60
  wall_w = 15
  slit_a = 24.0
  slit_d = 96.0
  mid_y = 140.0

  slit1_cy = mid_y - slit_d / 2.0 # 92
  slit2_cy = mid_y + slit_d / 2.0 # 188

  slit1_top = slit1_cy - slit_a / 2.0    # 80
  slit1_bottom = slit1_cy + slit_a / 2.0 # 104
  slit2_top = slit2_cy - slit_a / 2.0    # 176
  slit2_bottom = slit2_cy + slit_a / 2.0 # 200

  # Top barrier
  path(
    class: make_id("wall_body"),
    d: "M #{wall_x} 10 v #{slit1_top - 10} h #{wall_w} v -#{slit1_top - 10} z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M #{wall_x} 10 v #{slit1_top - 10} h #{wall_w} v -#{slit1_top - 10}",
  )

  # Middle septum between the two slits
  path(
    class: make_id("wall_body"),
    d: "M #{wall_x} #{slit1_bottom} v #{slit2_top - slit1_bottom} h #{wall_w} v -#{slit2_top - slit1_bottom} z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M #{wall_x} #{slit1_bottom} v #{slit2_top - slit1_bottom} h #{wall_w} v -#{slit2_top - slit1_bottom} z",
  )

  # Bottom barrier
  path(
    class: make_id("wall_body"),
    d: "M #{wall_x} 270 v -#{270 - slit2_bottom} h #{wall_w} v #{270 - slit2_bottom} z",
  )
  path(
    class: make_id("wall_surface"),
    d: "M #{wall_x} 270 v -#{270 - slit2_bottom} h #{wall_w} v #{270 - slit2_bottom}",
  )

  # Dimension markers for slit width 'a' (top slit) and center-to-center distance 'd'
  path(class: make_id("mark"), d: "M 46 #{slit1_top} h 8 M 50 #{slit1_top} V #{slit1_bottom} M 46 #{slit1_bottom} h 8")
  text(class: make_id("t"), x: 34, y: (slit1_cy + 5).round(2)).add_text("a")

  path(class: make_id("mark_dash"), d: "M 28 #{slit1_cy} h #{wall_x - 28}")
  path(class: make_id("mark_dash"), d: "M 28 #{slit2_cy} h #{wall_x - 28}")
  path(class: make_id("mark"), d: "M 32 #{slit1_cy} V #{slit2_cy}")
  text(class: make_id("t"), x: 18, y: (mid_y + 5).round(2)).add_text("d")

  # Outgoing rays from each slit center at theta = 30 deg upwards
  theta_deg = 30.0
  theta_rad = theta_deg * Math::PI / 180.0
  ray_len = 115.0
  start_x = wall_x + wall_w
  tip_gap = 24.0

  e_len = 64.0
  delta_deg = 52.0
  delta_rad = delta_deg * Math::PI / 180.0
  e_draw_len = e_len - 4.0

  [slit1_cy, slit2_cy].each_with_index do |ray_y, i|
    total_len = i * slit_d * Math.sin(theta_rad) + ray_len
    dx = (total_len * Math.cos(theta_rad)).round(2)
    dy = (-total_len * Math.sin(theta_rad)).round(2)

    path(
      class: make_id("red"),
      d: "M #{start_x} #{ray_y.round(2)} l #{dx} #{dy}",
      marker_end: "url(##{make_id("arrow_red")})",
    )

    # Individual phasors E1 (0 deg) and E2 (delta deg) near ray ends
    angle = i * delta_rad
    pdx = (e_draw_len * Math.cos(angle)).round(2)
    pdy = (-e_draw_len * Math.sin(angle)).round(2)

    center_x = start_x + dx + tip_gap * Math.cos(theta_rad)
    center_y = ray_y + dy - tip_gap * Math.sin(theta_rad)

    sx = (center_x - 0.5 * e_len * Math.cos(angle)).round(2)
    sy = (center_y + 0.5 * e_len * Math.sin(angle)).round(2)

    path(
      class: make_id("black"),
      d: "M #{sx} #{sy} l #{pdx} #{pdy}",
      marker_end: "url(##{make_id("arrow_black")})",
    )
  end

  # Perpendicular wavefront marker line between top and bottom slit center rays
  perp_dist = slit_d * Math.cos(theta_rad)
  perp_dx = (perp_dist * Math.sin(theta_rad)).round(2)
  perp_dy = (perp_dist * Math.cos(theta_rad)).round(2)

  foot_x = start_x + perp_dx
  foot_y = slit1_cy + perp_dy

  path(
    class: make_id("mark"),
    d: "M #{start_x} #{slit1_cy.round(2)} l #{perp_dx} #{perp_dy}",
  )

  # Right-angle square on the right side of the perpendicular marker line
  sq = 6.0
  sq1_x = (foot_x - sq * Math.sin(theta_rad)).round(2)
  sq1_y = (foot_y - sq * Math.cos(theta_rad)).round(2)
  sq2_x = (sq1_x + sq * Math.cos(theta_rad)).round(2)
  sq2_y = (sq1_y - sq * Math.sin(theta_rad)).round(2)
  sq3_x = (foot_x + sq * Math.cos(theta_rad)).round(2)
  sq3_y = (foot_y - sq * Math.sin(theta_rad)).round(2)

  path(
    class: make_id("mark"),
    d: "M #{sq1_x} #{sq1_y} L #{sq2_x} #{sq2_y} L #{sq3_x} #{sq3_y}",
  )

  # Horizontal reference line & angle arc for theta on bottom slit ray
  arc_r = 26.0
  arc_end_x = (start_x + arc_r * Math.cos(theta_rad)).round(2)
  arc_end_y = (slit2_cy - arc_r * Math.sin(theta_rad)).round(2)

  path(class: make_id("mark"), d: "M #{start_x} #{slit2_cy.round(2)} h 65")
  path(
    class: make_id("mark"),
    d: "M #{start_x + arc_r} #{slit2_cy.round(2)} A #{arc_r} #{arc_r} 0 0 0 #{arc_end_x} #{arc_end_y}",
  )
  text(
    class: make_id("t"),
    x: (start_x + arc_r + 5).round(2), y: (slit2_cy - 3).round(2),
  ).add_text("θ")

  # Middle section: Isosceles phasor triangle (E1 + E2 = E_total)
  tri_x0 = 365.0
  tri_y0 = 85.0

  tri_x1 = tri_x0 + e_len
  tri_y1 = tri_y0

  tri_x2 = tri_x1 + e_len * Math.cos(delta_rad)
  tri_y2 = tri_y1 - e_len * Math.sin(delta_rad)

  # E1 (horizontal base leg)
  path(
    class: make_id("black"),
    d: "M #{tri_x0.round(2)} #{tri_y0.round(2)} l #{e_draw_len.round(2)} 0",
    marker_end: "url(##{make_id("arrow_black")})",
  )
  text(
    class: make_id("t"),
    x: (tri_x0 + e_len * 0.45).round(2), y: (tri_y0 + 18).round(2),
  ) do
    tspan(class: make_id("tsub"), dy: 5).add_text("1")
  end.add_text("E")

  # E2 (tilted by exterior angle delta)
  path(
    class: make_id("black"),
    d: "M #{tri_x1.round(2)} #{tri_y1.round(2)} l #{(e_draw_len * Math.cos(delta_rad)).round(2)} #{(-e_draw_len * Math.sin(delta_rad)).round(2)}",
    marker_end: "url(##{make_id("arrow_black")})",
  )
  text(
    class: make_id("t"),
    x: (tri_x1 + 0.5 * e_len * Math.cos(delta_rad) + 10).round(2),
    y: (tri_y1 - 0.5 * e_len * Math.sin(delta_rad) + 6).round(2),
  ) do
    tspan(class: make_id("tsub"), dy: 5).add_text("2")
  end.add_text("E")

  # Dashed horizontal extension of E1 & exterior angle arc delta
  path(class: make_id("mark_dash"), d: "M #{tri_x1.round(2)} #{tri_y1.round(2)} h 42")
  ext_r = 22.0
  path(
    class: make_id("mark"),
    d: "M #{(tri_x1 + ext_r).round(2)} #{tri_y1.round(2)} A #{ext_r} #{ext_r} 0 0 0 #{(tri_x1 + ext_r * Math.cos(delta_rad)).round(2)} #{(tri_y1 - ext_r * Math.sin(delta_rad)).round(2)}",
  )
  text(
    class: make_id("t"),
    x: (tri_x1 + ext_r + 5).round(2), y: (tri_y1 - 4).round(2),
  ).add_text("δ")

  # Interior angle arc delta/2 at vertex (tri_x0, tri_y0)
  half_delta = delta_rad / 2.0
  int_r = 28.0
  path(
    class: make_id("mark"),
    d: "M #{(tri_x0 + int_r).round(2)} #{tri_y0.round(2)} A #{int_r} #{int_r} 0 0 0 #{(tri_x0 + int_r * Math.cos(half_delta)).round(2)} #{(tri_y0 - int_r * Math.sin(half_delta)).round(2)}",
  )
  text(
    class: make_id("t"),
    x: (tri_x0 + int_r + 4).round(2), y: (tri_y0 - 4).round(2),
  ).add_text("δ/2")

  # Resultant base arrow E_total(θ)
  tot_dx = tri_x2 - tri_x0
  tot_dy = tri_y2 - tri_y0
  tot_len = Math.hypot(tot_dx, tot_dy)
  tot_draw = tot_len - 4.0
  path(
    class: make_id("black"),
    d: "M #{tri_x0.round(2)} #{tri_y0.round(2)} l #{(tot_draw * tot_dx / tot_len).round(2)} #{(tot_draw * tot_dy / tot_len).round(2)}",
    marker_end: "url(##{make_id("arrow_black")})",
  )
  text(
    class: make_id("t"),
    x: (tri_x0 + 0.35 * tot_dx - 24).round(2),
    y: (tri_y0 + 0.35 * tot_dy - 10).round(2),
  ).add_text("E(θ)")

  # Straight-line phasor sum at theta = 0 (E_0 = 2 * E_slit)
  straight_y = mid_y
  [0, 1].each do |i|
    sx = tri_x0 + i * e_len
    path(
      class: make_id("black"),
      d: "M #{sx.round(2)} #{straight_y} l #{e_draw_len.round(2)} 0",
      marker_end: "url(##{make_id("arrow_black")})",
    )
  end
  text(
    class: make_id("t"),
    x: (tri_x0 + e_len - 8).round(2), y: (straight_y + 20).round(2),
  ) do
    tspan(class: make_id("tsub"), dy: 5).add_text("0")
  end.add_text("E")

  # Opposing phasor pair (first minimum, delta = pi, E_total(θ) = 0) underneath E_0
  min_y1 = 195.0
  min_y2 = 205.0

  # E1 pointing right
  path(
    class: make_id("black"),
    d: "M #{(tri_x0 + e_len * 0.5).round(2)} #{min_y1} l #{e_draw_len.round(2)} 0",
    marker_end: "url(##{make_id("arrow_black")})",
  )

  # E2 pointing left (shifted 180 deg) slightly below so both arrows remain visible
  path(
    class: make_id("black"),
    d: "M #{(tri_x0 + e_len * 1.5).round(2)} #{min_y2} l #{(-e_draw_len).round(2)} 0",
    marker_end: "url(##{make_id("arrow_black")})",
  )

  # Label E(θ) = 0 centered underneath
  text(
    class: make_id("t"),
    x: (tri_x0 + e_len - 34.0).round(2), y: (min_y2 + 22.0).round(2),
  ).add_text("E(θ) = 0")

  # Right section: Modulated double-slit intensity curve + dashed single-slit diffraction envelope
  screen_x = 670.0
  curve_top = 15.0
  curve_bottom = 265.0
  half_span_y = (curve_bottom - curve_top) / 2.0
  beta_max = 1.6 * Math::PI
  d_over_a = 4.0 # Ratio d/a controls number of inner interference fringes inside central envelope
  i0_width = 105.0

  path(class: make_id("mark"), d: "M #{screen_x} #{curve_top} V #{curve_bottom}")

  samples = 150
  env_pts = []
  int_pts = []

  (0..samples).each do |k|
    t = -1.0 + 2.0 * (k.to_f / samples)
    py = mid_y + t * half_span_y
    beta = t * beta_max
    half_delta_val = d_over_a * beta

    env = beta.abs < 1e-6 ? 1.0 : (Math.sin(beta) / beta)**2
    intensity = env * (Math.cos(half_delta_val))**2

    cmd = k == 0 ? "M" : "L"
    env_pts << "#{cmd} #{(screen_x + i0_width * env).round(2)} #{py.round(2)}"
    int_pts << "#{cmd} #{(screen_x + i0_width * intensity).round(2)} #{py.round(2)}"
  end

  # Dashed diffraction envelope
  path(class: make_id("mark_dash"), d: env_pts.join(" "))

  # Solid red double-slit intensity curve
  path(class: make_id("red"), d: int_pts.join(" "))

  text(
    class: make_id("t"),
    x: (screen_x + 12).round(2), y: (curve_top + 14).round(2),
  ).add_text("I(θ)")

end

#puts(image.render)

save_to_file_helper("double_slit_model", image)


image = svg({
  id: make_id("box"),
  width: "100%",
  viewBox: "0 0 800 280",
}) do
  style().add_text(<<-CSS)
    ##{make_id("box")} {
      background-color: #ffffff;
    }
    .#{make_id("red")} {
      stroke: #{red_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("electron_line")} {
      stroke: #{electron_color};
      stroke-width: 3;
      stroke-dasharray: 4,4;
      fill: none;
    }
    .#{make_id("metal_surface")} {
      stroke: #{metal_border_color};
      stroke-width: 3;
      fill: none;
    }
    .#{make_id("metal_body")} {
      stroke: none;
      fill: #{metal_body_color};
    }
    .#{make_id("electron")} {
      stroke: #{electron_color};
      stroke-width: 3;
      fill: #ffffff;
    }
    .#{make_id("electron_minus")} {
      stroke: #{electron_color};
      stroke-width: 3;
      stroke-linecap: round;
    }
    .#{make_id("arrow")} {
      stroke: #{red_color};
      stroke-width: 1;
      fill: #{red_color};
    }
    .#{make_id("electron_arrow")} {
      stroke: #{electron_color};
      stroke-width: 1;
      fill: #{electron_color};
    }
    .#{make_id("t")} {
      font-family: sans-serif;
      font-size: 16px;
    }
  CSS

  defs() do
    marker(
      id: make_id("arrow"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("arrow")
      )
    end

    marker(
      id: make_id("electron_arrow"),
      viewBox: "0, 0, 10, 10",
      refX: 5, refY: 5,
      markerWidth: 6, markerHeight: 6,
      orient: "auto-start-reverse",
    ) do
      path(
        d: "M 0 0 L 10 5 L 0 10 L 2.5 5 Z",
        class: make_id("electron_arrow")
      )
    end
  end

  path(
    class: make_id("metal_body"),
    d: "M 10 140 h 160 v 70 h 180 v -70 h 120 v 130 h -460 z",
  )
  path(
    class: make_id("metal_surface"),
    d: "M 10 140 h 160 v 70 h 180 v -70 h 120",
  )

  rays = [
    { x1: 50,  y1: 10, x2: 200, y2: 150 },
    { x1: 100, y1: 10, x2: 250, y2: 150 },
    { x1: 150, y1: 10, x2: 300, y2: 150 }
  ]

  rays.each do |r|
    mid_x = ((r[:x1] + r[:x2]) / 2.0).round(2)
    mid_y = ((r[:y1] + r[:y2]) / 2.0).round(2)

    path(
      class: make_id("red"),
      d: "M #{r[:x1]} #{r[:y1]} L #{mid_x} #{mid_y}",
      marker_end: "url(##{make_id("arrow")})"
    )
    path(
      class: make_id("red"),
      d: "M #{mid_x} #{mid_y} L #{r[:x2]} #{r[:y2]}",
    )
  end

  path(
    class: make_id("electron_line"),
    d: "M 300 170 L 355 73",
    marker_end: "url(##{make_id("electron_arrow")})"
  )

  electron_centres = [
    [200, 195],
    [240, 190],
    [320, 195],
    [365, 53],
  ]

  r_electron = 10
  minus_half = 4

  for cx, cy in electron_centres
    circle(
      class: make_id("electron"),
      cx: cx,
      cy: cy,
      r: r_electron
    )
    line(
      class: make_id("electron_minus"),
      x1: cx - minus_half,
      y1: cy,
      x2: cx + minus_half,
      y2: cy
    )
  end

  mid_ray = rays[1]
  zz_x = (mid_ray[:x2] + 0.05 * (mid_ray[:x2] - mid_ray[:x1])).round(2)
  zz_y = (mid_ray[:y2] + 0.05 * (mid_ray[:y2] - mid_ray[:y1])).round(2)

  zz_points = [
    [  1.61,   5.61 ],
    [  9.80,  -3.17 ],
    [ -6.58,  14.38 ],
    [ 17.30, -11.21 ],
    [ -9.99,  18.03 ],
    [ 13.89,  -7.55 ],
    [ -2.49,   9.99 ],
    [  5.70,   1.22 ]
  ]

  zz_path = "M #{zz_x} #{zz_y} "
  zz_path += zz_points.map { |dx, dy| "l #{dx} #{dy}" }.join(" ")

  path(
    class: make_id("red"),
    d: zz_path
  )

  text(class: make_id("t"), x: 20,  y: 250).add_text("Metal")
  text(class: make_id("t"), x: 20,  y: 95, fill: red_color).add_text("Incident light")
  text(class: make_id("t"), x: 310, y: 30, fill: electron_color).add_text("Photoelectron")
end


puts(image.render)

save_to_file_helper("photoelectric", image)