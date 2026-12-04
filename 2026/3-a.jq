def log(s): . as $_ | [s] | debug | $_;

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
