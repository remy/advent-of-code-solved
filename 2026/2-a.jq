def template: "roygbvroygbv" | split("");

def distance($from; $to): template[template | index($from) + 1:] | index($to) + 1;

inputs | split("") | reduce .[] as $_ (
  { to: "r", distance: 0 };
  { from: .to, to: $_, distance: (.distance + distance(.to; $_)) } 
) | .distance
