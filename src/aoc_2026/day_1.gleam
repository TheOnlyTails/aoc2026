import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/pair
import gleam/string

pub fn pt_1(input: String) {
  input
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> list.fold(dict.new(), fn(acc, x) {
    dict.upsert(acc, x, fn(has_x) {
      case has_x {
        option.Some(x) -> x + 1
        option.None -> 1
      }
    })
  })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.map(pair.first)
  |> list.take(3)
  |> int.product
}

pub fn pt_2(input: String) {
  input
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> list.fold(dict.new(), fn(acc, x) {
    dict.upsert(acc, x, fn(has_x) {
      case has_x {
        option.Some(x) -> x + 1
        option.None -> 1
      }
    })
  })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.map(pair.first)
  |> list.take(3)
  |> int.product
}
