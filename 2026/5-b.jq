def process($cmd):
  . as $input |
  if $cmd == "bksp" then
    tostring | .[0:-1]
  elif $cmd[:1] == "*" then
    . * ($cmd[1:] | tonumber)
  elif $cmd[:1] == "/" then
    . / ($cmd[1:] | tonumber) | floor
  elif $cmd[1:3] == "->" then
    ($cmd | split("->")) as [$a, $b] | tostring | gsub($a; $b; "g")
  elif $cmd == "oct" then
    [while(. != 0; . / 8 | floor)] | map(. % 8) | reverse | join("")
  else # just plain append
    tostring + $cmd
  end |
  if . == "" then "0" end |
  tostring |
  if length > 4 then $input end |
  tonumber
;

def main:
  input |
  .[1:-1] |
  gsub("\\s"; ""; "g") |
  split("][") |
  . as $input |
  0 | while (
    $input[.];
    .+1
  )

# # for each number, generate combinations for
# # untold number of variations with the remainder
# # then process each until

#   map(reduce .[] as $cmd (
#     0;
#     process($cmd)
#   )) | unique | add;
;
main