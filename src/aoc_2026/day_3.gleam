import gleam/int
import gleam/list
import gleam/option
import gleam/set
import gleam/string

fn get(l: List(a), i: Int) -> option.Option(a) {
  case i {
    0 -> list.first(l) |> option.from_result
    i if i > 0 ->
      list.rest(l) |> option.from_result |> option.then(fn(l) { get(l, i - 1) })
    _ -> option.None
  }
}

pub fn pt_1(input: String) {
  let forest =
    input
    |> string.split("\n")
    |> list.map(fn(l) { string.to_graphemes(l) |> list.map(fn(c) { c == "#" }) })

  list.index_fold(forest, 0, fn(total, row, row_i) {
    total
    + list.index_fold(row, 0, fn(row_total, cell, cell_i) {
      row_total
      + {
        // for each tree in the same row after the current,
        // check for corresponding trees at the same distance down
        list.index_map(list.split(row, cell_i).1, fn(corner, dist) {
          case cell && corner && dist > 0 {
            True -> {
              let bottom_edge = get(forest, row_i + dist)
              let bottom_left =
                option.then(bottom_edge, fn(r) { get(r, cell_i) })
              let bottom_right =
                option.then(bottom_edge, fn(r) { get(r, cell_i + dist) })
              case bottom_left, bottom_right {
                option.Some(True), option.Some(True) -> option.Some(True)
                _, _ -> option.None
              }
            }
            False -> option.None
          }
        })
        |> option.values
        |> list.length
      }
    })
  })
}

type Point {
  Point(x: Int, y: Int)
}

pub fn pt_2(input: String) {
  let #(forest, _, _) =
    input
    |> string.to_graphemes
    |> list.fold(#(set.new(), 0, 0), fn(acc, c) {
      let #(trees, x, y) = acc
      case c {
        "#" -> #(set.insert(trees, Point(x:, y:)), x + 1, y)
        "." -> #(trees, x + 1, y)
        "\n" -> #(trees, 0, y + 1)
        _ -> #(trees, x, y)
      }
    })

  set.size({
    use corners, a <- set.fold(forest, set.new())
    use corners, b <- set.fold(forest, corners)

    let dx = int.absolute_value(b.x - a.x)
    let dy = int.absolute_value(b.y - a.y)

    let b = Point(x: a.x - dx, y: a.y + dy)
    let c = Point(x: b.x + dy, y: b.y + dx)
    let d = Point(x: c.x + dx, y: a.y + dx)

    case
      a != b
      && set.contains(forest, b)
      && set.contains(forest, c)
      && set.contains(forest, d)
    {
      True -> set.insert(corners, set.from_list([a, b, c, d]))
      False -> corners
    }
  })
}
