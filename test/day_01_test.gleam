import day_01
import simplifile

pub fn most_common_test() {
  assert "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"
    |> day_01.parse_input
    |> day_01.most_common
    == 186_276
}

pub fn most_common_for_real_test() {
  let assert Ok(file) = simplifile.read("input/day_01")

  assert file
    |> day_01.parse_input
    |> day_01.most_common
    == 64_195_560
}

pub fn least_common_test() {
  assert "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"
    |> day_01.parse_input
    |> day_01.least_common
    == 193_050
}

pub fn least_common_for_real_test() {
  let assert Ok(file) = simplifile.read("input/day_01")

  assert file
    |> day_01.parse_input
    |> day_01.least_common
    == 64_195_560
}
