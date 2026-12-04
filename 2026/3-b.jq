def log(s): . as $_ | [s] | debug | $_;

# logic rules:
# 1. check for square
# 2. check for rotation - by:
# -- we can check the .x number of rows down,
# -- for example: x0 - can't rotate
# -- x1 can only rotate by 1 row, x2 by 2 rows at most, etc
# --
# -- once a tree is found, then we use the same rotation to
# -- check the down and down+right

def find_rotation:
  . as $input |
  if $input.grid[$input.y][$input.x] == "#" then
    # log("1 @ y\($input.y)x\($input.x)") |
    reduce range(0; $input.x + 1) as $y_offset (
      0;
      # check if there's a tree on the x..length,y+offset
      . + (reduce range($input.x + 1; $input.width) as $x (
        0;
          # log("2 ? y\($input.y)x\($input.x) > y\($input.y + $y_offset)x\($x)") |
        if $input.grid[$input.y + $y_offset][$x] == "#" then
          # vector is: $y_offset + ($x - $input.x)
          # log("2 @ y\($input.y + $y_offset)x\($x)") |
          ($input.y + $y_offset) as $y |
          ($y_offset * -1) as $x_offset |
          ($x - $input.x) as $y_offset |

          if $input.grid[$input.y + $y_offset][$input.x + $x_offset] == "#" then
            # log("3 @ y\($input.y + $y_offset)x\($input.x + $x_offset)") |
            if $input.grid[$y + $y_offset][$x + $x_offset] == "#" then
              # log("4") |
              # log(">>> y\($input.y)x\($input.x) > y\($y + $y_offset)x\($x + $x_offset)") |
              . + 1
            end
          end
          # now using the vector, rotate until down and down + right are found
        end
      ))
    )
  else
    0
  end
;

def get_range($x; $length): range(1; ($length - $x));

def check_row:
  . as $input |
  reduce range(0; .width - 1) as $x (
    0;. + ($input + { x: $x } | find_rotation)
  )
;

[inputs | split("")] |
{
  grid: .,
  width: .[0] | length,
  height: length,
  x: 0,
  y: 0
} | . as $input |
reduce range(0; .height) as $y (
  0;
  . + ($input + { y: $y } | check_row)
)
