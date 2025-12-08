import simplifile
import gleam/string
import gleam/result
import gleam/list
import gleam/int


pub fn solve_first_challenge() {
 let filepath = "../inputs/input1.txt"
    let rotations = result.unwrap(simplifile.read(from: filepath), "default") |> string.split(on: "\n")

    let end_result = list.fold(rotations, #(0, 50), fn(current, x) {
        let new_result = case x {
            "R" <> value -> {
                let new_rotation = {result.unwrap(int.parse(value),0) + current.1} % 100
                case new_rotation {
                    0 -> #(current.0 + 1, new_rotation)
                    _ -> #(current.0, new_rotation)
                }
            }
            "L" <> value -> {
                let temp =  {current.1 - result.unwrap(int.parse(value), 0)} % 100
                let new_rotation = case temp {
                    i if i < 0 -> 100 + i
                    i if i > 0 -> temp
                    _ -> 0
                }
                case new_rotation {
                    0 -> #(current.0 + 1, new_rotation)
                    _ -> #(current.0, new_rotation)
                
                }
            }
            _ -> #(current.0 , current.1)
        }
        new_result
    })
    
    echo end_result

}

pub fn solve_second_challenge() {
    let filepath = "../inputs/input1.txt"
    let rotations = result.unwrap(simplifile.read(from: filepath), "default") |> string.split(on: "\n")

    let end_result = list.fold(rotations, #(0, 50), fn(current, x) {
        let new_result = case x {
            "R" <> value -> {
                let zero_times = result.unwrap(int.parse(value) ,0) |> int.divide(100) |> result.unwrap(1)
                let new_value = result.unwrap(int.parse(value), 0) - {100 * zero_times}
                let new_rotation = {new_value + current.1} % 100
                let zero_times = case new_rotation {
                    i if i < current.1 && current.1 != 0 -> zero_times + 1
                    _ -> zero_times
                }
                #(current.0 + zero_times, new_rotation)
            }
            "L" <> value -> {
                let zero_times = result.unwrap(int.parse(value) ,0) |> int.divide(100) |> result.unwrap(1)
                let new_value = result.unwrap(int.parse(value), 0) - {100 * zero_times}
                 let temp =  {current.1 - new_value} % 100
                 let new_rotation = case temp {
                    i if i < 0 -> 100 + i
                    i if i > 0 -> temp
                    _ -> 0
                }
                let zero_times = case new_rotation {
                    i if i > current.1 && current.1 != 0 -> zero_times + 1
                    i if i == 0 -> zero_times + 1
                    _ -> zero_times
                }
                #(current.0 + zero_times, new_rotation)
            }
            _ -> #(current.0 , current.1)
        }
        new_result
    })
    
    echo end_result

}

pub fn main() {
    solve_first_challenge()
    solve_second_challenge()
}
