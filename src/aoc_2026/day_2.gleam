import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/result
import gleam/string

const sequence = "roygbv"

fn index_of(l: List(a), item: a) -> Result(Int, Nil) {
  l
  |> list.index_map(fn(x, i) { #(x, i) })
  |> list.find_map(fn(it) {
    case it.0 == item {
      True -> Ok(it.1)
      False -> Error(Nil)
    }
  })
}

pub fn pt_1(input: String) {
  input
  |> string.to_graphemes
  |> list.prepend("r")
  |> list.window_by_2
  |> list.try_fold(0, fn(total, pair) {
    let #(current, next) = pair
    let sequence = sequence |> string.to_graphemes
    use curr_index <- result.try(sequence |> index_of(current))
    use next_index <- result.try(sequence |> index_of(next))

    Ok(
      total
      + case next_index <= curr_index {
        True -> 6 - curr_index + next_index
        False -> next_index - curr_index
      },
    )
  })
  |> result.unwrap(0)
}

pub fn pt_2(input: String) {
  string.length(input) * 6 - 5
}
