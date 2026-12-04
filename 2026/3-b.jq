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
  if $input.x > 0 then
    reduce range(0; $input.x) as $y_offset (
      0;
      # check if there's a tree on the x..length,y+offset
      . + (reduce range($input.x; $input.width - $input.x) as $x (
        0;
        if $input.grid[$input.y + $y_offset][$x] == "#"
          # vector is: $y_offset + ($x - $input.x)

          # now using the vector, rotate until down and down + right are found
        end
      ))
    )
  end
end

def find_square($size):
  . as $input |
  false |
  if $input.grid[$input.y][$input.x] == "#" then
    # look right
    if $input.grid[$input.y][$input.x + $size] == "#" then
      # look down
      if $input.grid[$input.y + $size][$input.x] == "#" then
        # look left
        if $input.grid[$input.y + $size][$input.x + $size] == "#" then
          true
        end
      end
    end
  end
;

def get_range($x; $length): range(1; ($length - $x));

def check_row($y):
  . + { y: $y } | . as $input |
  reduce range(0; .width - 1) as $x (
    0;
    . + ($input | reduce get_range($x; $input.width) as $size (
      0;
      if ($input + { x: $x } | find_square($size) == true) then
        # log("y\($y) x\($x) \($size + 1)") |
        . + 1
      end
    ))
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
  . + ($input | check_row($y))
)
