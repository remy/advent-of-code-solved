# by distance just works out by hand what's the furthest
def by_distance: ["r", "v", "b", "g", "y", "o"];
def template: ["r", "o", "y", "g", "b", "v", "r", "o", "y", "g", "b", "v" ];
def distance($from; $to): template[template | index($from) + 1:] | index($to) + 1;

inputs |
split("") |
. as $input |
by_distance |
[foreach .[] as $_ (
  $input;
  $input | map(select(. == $_))
)] |
flatten |
# from part (a)
reduce .[] as $_ (
  { to: "r", distance: 0 };
  { from: .to, to: $_, distance: (.distance + distance(.to; $_)) }
) | .distance