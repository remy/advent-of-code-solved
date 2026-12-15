def log(s): . as $_ | [s] | debug | $_;

[inputs |
split("") |
. as $pattern |
try
reduce range(1; length + 1) as $i (
  [];
  label $outer |
  $pattern[0:$i] as $candidate |
  $pattern |
  reduce to_entries[] as { $key, $value} (
    $candidate;
    if ($value != "?") then
      ($key % ($candidate | length)) as $j |
      if (.[$j] == "?") then
        .[$j] = $value
      elif (.[$j] != $value) then
        break $outer
      end
    end
  ) | error(tojson)
) catch fromjson | length] | add