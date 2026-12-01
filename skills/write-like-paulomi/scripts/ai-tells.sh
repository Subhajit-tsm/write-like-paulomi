#!/usr/bin/env bash
# Flag AI-writing tells and Paulomi's over-used words in a draft.
# Usage: bash ai-tells.sh draft.md
# Each row prints the count, the allowed maximum and "ok" or "FIX".
# Requires: bash, perl (ships with Git for Windows, macOS and Linux).
set -u
f="$1"
words=$(tr -d '\r' < "$f" | wc -w)

# cnt PATTERN -> number of case-insensitive matches (Unicode aware)
cnt() { PAT="$1" perl -CSD -0777 -ne '$n++ while /$ENV{PAT}/gi; print $n+0' "$f"; }
# top PATTERN -> the most frequent matches, for FIX rows
top() { PAT="$1" perl -CSD -0777 -ne '$c{lc $&}++ while /$ENV{PAT}/gi; for (sort {$c{$b}<=>$c{$a}} keys %c) { printf "      %s x%d\n", $_, $c{$_}; last if ++$i>=6 }' "$f"; }
row() {
  local n s; n=$(cnt "$2")
  if [ "$n" -le "$3" ]; then s=ok; else s=FIX; fi
  printf "%-34s %4s   max %-3s %s\n" "$1" "$n" "$3" "$s"
  if [ "$s" = FIX ] && [ -n "${4:-}" ]; then top "$2"; fi
}

echo "Words: $words"
echo
echo "-- AI tells (target 0) --"
row "AI vocabulary" '\b(delve[sd]?|landscape|realm|tapestry|intricate|interplay|seamless(ly)?|robust|leverag(e|es|ing)|elevate[sd]?|unlock(s|ing)?|empower(s|ing)?|foster(s|ing)?|garner|showcas(e|es|ing)|underscor(e|es|ing)|holistic|synergy|paramount|myriad|plethora|embark|ever-evolving|fast-paced|cornerstone|game[- ]changer|cutting[- ]edge|state[- ]of[- ]the[- ]art|world[- ]class|best[- ]in[- ]class|unparalleled|testament|pivotal|nestled|vibrant|boasts?)\b' 0 list
row "Essay connectors" '\b(moreover|furthermore|additionally|in conclusion|it is important to note|it.s important to note|it is worth noting|in today.s (world|digital|fast)|let.s (dive|explore|delve)|dive into)\b' 0 list
row "Inflated significance" '\b(stands as|serves as|plays an? (pivotal|crucial|vital|key) role|marks a shift|evolving landscape)\b' 0 list
row "Stock reaction lines" '(sound familiar\?|guess what\?|the result\?|the catch\?|the answer\?|the funny part\?|the best part\?|here.s the thing|here is the thing|here.s the kicker)' 0 list
row "Chatbot residue" '(i hope this helps|let me know if|great question|certainly!|as an ai\b|as of my last)' 0 list
row "Generic endings" '(future looks bright|exciting times|next level|at the heart of your|your journey (starts|begins))' 0 list
row "Empty -ing tails" ', (ensuring|highlighting|reflecting|contributing to|showcasing|underscoring|fostering|making it ideal) ' 1 list
row "Exclamation marks" '!' 0
row "Emoji" '[\x{1F300}-\x{1FAFF}\x{2600}-\x{27BF}]' 0
row "Curly quotes" '[\x{201C}\x{201D}\x{2018}\x{2019}]' 0
row "Em dashes" '\x{2014}' 1
echo
echo "-- Her over-used words (cap per piece) --"
row "actually" '\bactually\b' 1
row "exactly" '\bexactly\b' 2
row "genuinely" '\bgenuinely\b' 1
row "simply" '\bsimply\b' 1
row "really" '\breally\b' 1
row "quietly" '\bquietly\b' 1
row "\"the right\"" '\bthe right\b' 3
row "\"not just\" contrasts" '\bnot just\b' 2
row "Teaching formulas" '(the trick is|here is where (buyers|most people) slip|a worked example makes|the part most (people|buyers) miss|here.s the part most|now, here is the clever)' 1 list
row "\"Have you ever wondered\"" 'have you ever wondered' 1
echo
echo "-- Slogan drift and formula transitions (writing-principles.md) --"
row "Formula transitions" '(here is what you need to know|here.s what you need to know|here is where things get interesting|here.s where things get interesting|the trick is|a worked example makes it clear|this is where most (businesses|people|buyers|companies) go wrong|let us dive in|let.s dive in|let.s get into it|let us get into it|without further ado)' 1 list
row "\"not X, but Y\" / \"not X; it is Y\"" '\bnot [^.,;?!\n]{2,40}(, but\b|; (it|this|that)( is|.s)\b)' 2 list
row "\"It is not X. It is Y.\" pairs" '\b(is not|isn.t|it.s not) [^.?!\n]{2,60}\. (It|This|That)( is|.s)\b' 1 list
row "Semicolons" ';' 2
# Paragraph-level checks: body paragraphs only (skip headings, bullets, metas, tables)
PAT='' perl -CSD -0777 -ne '
  my ($pairs,$solo)=(0,0); my @ex;
  for my $p (split /\n\s*\n|\n/) {
    $p =~ s/^\s+|\s+$//g; next if $p eq "" || $p =~ /^(#|[-*\x{2022}|>]|\d+[.)]\s|Meta |Sources|Editor notes|Body word|---)/;
    my @s = grep { /\w/ } split /(?<=[.?!])\s+(?=["(]?[A-Z0-9])/, $p;
    my @n = map { scalar(() = /\S+/g) } @s;
    for my $i (1..$#n) { if ($n[$i] <= 6 && $n[$i-1] <= 6) { $pairs++; push @ex, "$s[$i-1] $s[$i]" } }
    if (@s == 1 && $p =~ /[.?!]["\x27)]?$/ && $n[0] <= 15) { $solo++; push @ex, $p }
  }
  printf "%-34s %4s   max %-3s %s\n", "Back-to-back short lines", $pairs, 1, $pairs > 1 ? "FIX" : "ok";
  printf "%-34s %4s   max %-3s %s\n", "Short one-line paragraphs", $solo, 2, $solo > 2 ? "FIX" : "ok";
  if ($pairs > 1 || $solo > 2) { printf "      %s\n", substr($_,0,90) for @ex[0..($#ex<5?$#ex:5)] }
' "$f"
