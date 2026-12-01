import gleam/bool
import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/order
import gleam/pair
import gleam/result
import gleam/string

pub fn parse_input(input: String) -> List(Int) {
  use value <- list.filter_map(
    input
    |> string.split(on: "\n"),
  )

  use <- bool.guard(when: value == "", return: Error(""))

  value |> int.parse |> result.unwrap(0) |> Ok
}

fn take_last_three_order_by(
  input: List(Int),
  by compare: fn(#(Int, Int), #(Int, Int)) -> order.Order,
) {
  input
  |> list.fold(dict.new(), fn(acc, value) -> dict.Dict(Int, Int) {
    use x <- dict.upsert(acc, value)
    case x {
      Some(i) -> i + 1
      None -> 1
    }
  })
  |> dict.to_list
  |> list.sort(by: compare)
  |> list.take(3)
  |> list.map(pair.first)
  |> list.fold(from: 1, with: int.multiply)
}

pub fn most_common(input: List(Int)) -> Int {
  use first, second <- take_last_three_order_by(input)
  int.compare(second.1, first.1)
}

pub fn least_common(input: List(Int)) -> Int {
  use first, second <- take_last_three_order_by(input)
  int.compare(first.1, second.1)
}
