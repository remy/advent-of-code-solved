def log(s): . as $_ | [s] | debug | $_;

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

def process($input; $cmd):
  $input | process($cmd)
;

def process_cmds($input):
  reduce $input[] as $cmd (
    0;
    process($cmd)
  )
;


def main:
  input |
  .[1:-1] |
  gsub("\\s"; ""; "g") |
  split("][") |
  . as $input |
  {
    seen: [], #map(process(0; .)) | unique,
    todo: map(select(length == 1)),
    input: .
  }
  | until(
    .todo | length == 0; # condition
    # next
    . as $_ |
    .todo[0] as $todo |

    # until the result is the same again
    # add something from the input, and
    # process
    . + { last: null, current: -1, cmd: [$todo] } |
    until(
      .last == .current; # condition
      # next
      .last = .current |
      .cmd += $input[0:1] |
      .current = process_cmds(.cmd) |
      .seen += [.current]
    ) |

    # end state
    . + {
      todo: .todo[1:],
      seen: .seen | unique
    }
  )
  #   [.] as $first |



  #   [$first] + ($input | combinations(2))

  # )

# # for each number, generate combinations for
# # untold number of variations with the remainder
# # then process each until

#   map(reduce .[] as $cmd (
#     0;
#     process($cmd)
#   )) | unique | add;
;
main