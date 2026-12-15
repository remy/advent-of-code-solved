# Useful jq to test query and match
#
# input as $input | input as $test |
# $input | gsub("\\?+$"; ""; "g") | gsub("\\?"; "."; "g") | . as $input |
# ($test * 10)[0:$input | length] | test($input)
#
# Input is (with raw + null):
#
# ?rv??yb
# brv??y

def log(s): . as $_ | [s] | debug | $_;

def ordered_unique: reduce split("")[] as $_ (""; if . | contains($_) then . else . + $_ end);

def count:

  def count($input):
    ($input | gsub("\\?"; "."; "g")) as $input |
    if (. * 10)[0:$input | length] | test($input) then
      count
    else
      error("'\(.)'' does not match '\($input)'")
    end
  ;

  # strip the trailing ? now - we don't need them
  gsub("\\?+$"; ""; "g") |
  . as $input |
  ($input | length) as $length |
  split("") |
  # count the unique letters
  (map(select(. != "?")) | join("") | ordered_unique) as $unique |
  ($unique | length) as $unique_length |
  if $unique_length == 0 or $unique_length == 1 then
    1
  else
    (map(select(. == "?")) | length) as $q_length |
    if $q_length == 0 then
      # find the repeating part
      2 | # remind me why we used "2" here…
      until(
        ($input[0:.] * (
          ($length) / (.-1)
        ))[0:$length] == $input; . + 1)
    elif $q_length == 1 then
      # simple case, if there's `?` in the edge
      # then it's length -1, otherwise it's length
      if .[0] == "?" then
        $unique_length
      else
        $unique_length + 1
      end
    else
      ($input | [match("\\?+"; "g")]) as $q_matches |
      # more complex path
      # notes:
      # - all the trailing ? we can ignore

      #  ("ovyvo" * 3)[0:$input | length] | test($input)

      # if all the ? are at the start, count them
      # then just grab that number from the end
      # insert as the pattern
      if (.[0] == "?")
        and ([$unique | match("[?]+"; "g").string]) then

        $unique |
        (match("[^?]+").offset) as $count |
        # take the count from the end, insert it at the front, and re-count
        ((.[-$count:] | gsub("\\?+"; "o")) + .[$count:-$count]) as $result |
        $result |
        try count($input)
        catch ($result | log(.) | (. + .)[0:length + 1] | debug | count($input))

      elif ($q_matches | length == 1)
        and ($length == (2 + $q_matches[0].length)) then

        log(">>>") |

        # if it's A???+B
        2 | until($length % . != 1; . += 1)

      else
        # if the first chars are NOT ?, then these
        # make the start of the pattern
        # $input | match("[^?]+").string
        $input
      end
    end
  end
;

inputs | count