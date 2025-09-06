#import "@preview/cetz:0.4.1"
#import "@preview/suiji:0.4.0"
#import "@preview/zero:0.3.3": num, set-num, set-group

#set-num(product: math.dot, decimal-separator: ",")
#set-group(treshold: 4, separator: sym.space.thin)

#let problems = (
([$ 1/4 $], [$ num[0.25] $]),
([$3/8$], [$num[0.375]$]),
([$7/20$], [$35" %"$]),
([$5/8$], [$num[62.5]" %"$]),
([$num[0.07]$], [$7" %"$]),
([$9/20$], [$num[0.45]$]),
([$11/25$], [$44" %"$]),
([$1/5$], [$num[0.2]$]),
([$12" % vekst"$], [$num[1.12]$]),
([$30" % reduksjon"$], [$num[0.7]$]),
([$num[1.5]$], [$50" % økning"$]),
([$num[0.84]$], [$16" % nedgang"$]),
([$2^3 dot 2^4$], [$2^7$]),
([$5^6 / 5^2$], [$5^4$]),
([$(3^2)^3$], [$3^6$]),
([$2^(-3)$], [$1/8$]),
([$(a dot b)^2$], [$a^2 dot b^2$]),
([$num[4.5e-3]$], [$9/2000$]),
)

// #let problems = (
//   ([$2 + 3 dot 4$], [$14$]),
//   ([($2 + 3) dot 4$], [$20$]),
//   ([$-5 + 7$], [$2$]),
//   ([$-3 dot 4$], [$-12$]),
//   ([$3^2$], [$9$]),
//   ([$sqrt(16)$], [$4$]),
//   ([$10 - 15$], [$-5$]),
//   ([$sqrt(9) + 2$], [$5$]),
//   ([$18 div 3$], [$6$]),
//   ([$7 dot (-2)$], [$-14$]),
//   ([$0 - (-7)$], [$7$]),
//   ([$(-4)^2$], [$16$]),
//   ([$4^2 - 5$], [$11$]),
//   ([$2 dot (6 - 9)$], [$-6$]),
//   ([$sqrt(25) - 4$], [$1$]),
//   ([$8 + (-3) dot 3$], [$-1$]),
//   ([$8 - (-3) dot 3$], [$33$]),
//   ([$(-3) dot 3$], [$-9$]),
// )

#set page(
  paper: "a4",
  margin: 1cm,
)

#set text(
  lang: "no",
  size: 13pt,
)

#let size = 6
#let pad = 6pt

#let seed = datetime.today().day() * datetime.today().month()
#let rng = suiji.gen-rng-f(seed)

#let pieces = (
  (
    "id": 1,
    "x": 0,
    "y": 0,
    "west": [],
    "east": problems.at(0).at(0),
    "south": [],
  ),
  (
    "id": 2,
    "x": 1,
    "y": 0,
    "west": problems.at(1).at(0),
    "east": problems.at(0).at(1),
    "south": problems.at(2).at(0),
  ),
  (
    "id": 3,
    "x": 2,
    "y": 0,
    "west": problems.at(1).at(1),
    "east": problems.at(3).at(0),
    "south": [],
  ),
  (
    "id": 4,
    "x": 3,
    "y": 0,
    "west": problems.at(4).at(0),
    "east": problems.at(3).at(1),
    "south": problems.at(5).at(0),
  ),
  (
    "id": 5,
    "x": 4,
    "y": 0,
    "west": problems.at(4).at(1),
    "east": problems.at(6).at(1),
    "south": [],
  ),
  (
    "id": 6,
    "x": 5,
    "y": 0,
    "west": problems.at(7).at(0),
    "east": problems.at(6).at(1),
    "south": problems.at(8).at(0),
  ),
  (
    "id": 7,
    "x": 6,
    "y": 0,
    "west": problems.at(7).at(1),
    "east": [],
    "south": [],
  ),
  (
    "id": 8,
    "x": 0,
    "y": 1,
    "west": [],
    "east": problems.at(9).at(1),
    "south": problems.at(2).at(1),
  ),
  (
    "id": 9,
    "x": 1,
    "y": 1,
    "west": problems.at(10).at(0),
    "east": problems.at(9).at(0),
    "south": problems.at(11).at(1),
  ),
  (
    "id": 10,
    "x": 2,
    "y": 1,
    "west": problems.at(10).at(1),
    "east": problems.at(12).at(1),
    "south": problems.at(5).at(1),
  ),
  (
    "id": 11,
    "x": 3,
    "y": 1,
    "west": problems.at(13).at(0),
    "east": problems.at(12).at(0),
    "south": problems.at(14).at(1),
  ),
  (
    "id": 12,
    "x": 4,
    "y": 1,
    "west": problems.at(13).at(1),
    "east": [],
    "south": problems.at(8).at(1),
  ),
  (
    "id": 13,
    "x": 0,
    "y": 2,
    "west": [],
    "east": problems.at(15).at(0),
    "south": problems.at(11).at(0),
  ),
  (
    "id": 14,
    "x": 1,
    "y": 2,
    "west": problems.at(16).at(1),
    "east": problems.at(15).at(1),
    "south": problems.at(17).at(0),
  ),
  (
    "id": 15,
    "x": 2,
    "y": 2,
    "west": problems.at(16).at(0),
    "east": [],
    "south": problems.at(14).at(0),
  ),
  (
    "id": 16,
    "x": 0,
    "y": 3,
    "west": [],
    "east": [],
    "south": problems.at(17).at(1),
  ),
)

#let triangle(w: "West", e: "East", s: "South", pad: pad, sz: size, rot: 0deg, pos: (0, 0)) = {
  import cetz.draw: line, content, group, rotate, translate
  group({
    translate(pos)
    rotate(z: rot)
    line((-sz / 2, -sz / (2*calc.sqrt(3))), (0, sz / calc.sqrt(3)), name: "w")
    line((0, sz / calc.sqrt(3)), (sz / 2, -sz / (2*calc.sqrt(3))), name: "e")
    line((-sz / 2, -sz / (2*calc.sqrt(3))), (sz / 2, -sz / (2*calc.sqrt(3))), name: "s")
    if (rot == 0deg) {
      content((name: "w", anchor: 50%), angle: "w.end", anchor: "north", padding: pad, w)
      content((name: "e", anchor: 50%), angle: "e.end", anchor: "north", padding: pad, e)
      content((name: "s", anchor: 50%), angle: "s.start", anchor: "north", padding: pad, s)
    } else if (rot == 180deg) {
      content((name: "w", anchor: 50%), angle: "w.start", anchor: "north", padding: pad, w)
      content((name: "e", anchor: 50%), angle: "e.start", anchor: "north", padding: pad, e)
      content((name: "s", anchor: 50%), angle: "s.end", anchor: "north", padding: pad, s)
    }
  })

}

#page[
  #let size = size - 2
  #set text(
    size: 10pt,
  )

  == Tarsia solution

  #align(center)[
    #cetz.canvas({
      let i = 0
      for y in range(4) {
        for x in range(7 - 2*y) {
          let piece = pieces.at(i)
          if (calc.odd(x)) {
            triangle(sz: size, w: piece.west, e: piece.east, s: piece.south, pos: (x / 2 * size + y / 2 * size, y * size * calc.sin(60deg) + size / (2*calc.sqrt(3))), rot: 180deg)
          } else {
            triangle(sz: size, w: piece.west, e: piece.east, s: piece.south, pos: (x / 2 * size + y / 2 * size, y * size * calc.sin(60deg)), rot: 0deg)
          }
          i = i + 1
        }
      }
    })
  ]
  #columns(2)[
    #show math.equation: set text(font: ("Libertinus Math", "New Computer Modern Math"))

    #show math.equation.where(block: true): it => [#math.equation(it.body, block: false)]


    == Problems
    #for problem in problems {
      enum.item[#math.equation(problem.at(0), block: false) $=$ #math.equation(problem.at(1), block: false)]
    }
  ]
]
#pagebreak()

#page[
#align(center)[#par[*✂️ Klipp langs kantene slik at du får 16 trekanter ✂️*]]
#v(1cm)
#show math.equation.where(block: false): it => [#math.equation(it.body, block: true)]


#let shuffled = suiji.shuffle-f(rng, pieces)

#cetz.canvas({
  let i = 0
  for y in range(4) {
    for x in range(4) {
      let piece = shuffled.at(1).at(i)
      let offset = 0
      if (calc.odd(y)) {
        offset = size / 2
      } else {
        offset = 0
      }
      if (calc.odd(x)) {
        triangle(w: piece.west, e: piece.east, s: piece.south, pos: (x / 2 * size + offset, y * size * calc.sin(60deg) + size / (2*calc.sqrt(3))), rot: 180deg)
      } else {
        triangle(w: piece.west, e: piece.east, s: piece.south, pos: (x / 2 * size + offset, y * size * calc.sin(60deg)), rot: 0deg)
      }
      if (i < 15) {
        i = i + 1
      }
    }
  }
})
]
