def log(s): . as $_ | [s] | debug | $_;

def SPLITTER: "^";

def parse:
  map(split("")) |
  {
    grid: .,
    flat: flatten,
    w: .[0] | length,
    h: length,
    beams: [.[0] | index("S")],
    splits: 0
  }
;

def genTree:
  foreach range(.h) as $i (
    .;
    . as $_ |
    .grid[$i] |
    . as $line |
    [paths(. == "^")] |
    flatten as $splitters |

    if $splitters | length > 0 then
      ($splitters |
        map(
          select(
            . as $s |
            $_.beams |
            contains([$s])
          )
        )) as $splits |

      # if a beam is dropping:
      # - if it hits a splitter, then it stops
      #   but splits into two left and right
      # - if it doesn't, then it remains

      $_ + {
        beams: (
          $splits |
          map([. - 1]) |
          flatten |
          unique | . + $_.beams - $splits
        )
      }
    else
      $_
    end |
    .beams as $beams |
    . + {
      line: [range($line | length) |
        if . as $i | $beams | contains([$i]) then "|" else $line[.] end
      ]

    };
    .line | join("")
  )
;

[inputs] |
parse |
genTree