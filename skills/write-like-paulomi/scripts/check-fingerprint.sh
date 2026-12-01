#!/usr/bin/env bash
# Compare a draft's sentence fingerprint with Paulomi's measured fingerprint.
# Usage: bash check-fingerprint.sh draft.md [client]
#   client (optional): aeona, bharat-caravans, sitaram-spinners, utw, verosmart
#   scores against that client's own ranges (references/client-fingerprints.md)
# Prose = lines of 8+ words that are not headings, bullets, tables or meta lines.
set -u
f="$1"; client="${2:-}"
# default ranges (all clients)
M="16 23"; S="3 10"; Q="0.5 6"; D="14 26"; I="4 12"; C="2 8"; Y="18 38"; W="2 12"; K="2 14"; R="0.6 2.5"; B="1 3"
case "$client" in
  aeona) M="17.5 22.5"; S="2 7"; Q="0 5"; D="16 28"; I="3 11"; C="0.5 5"; Y="26 44"; W="1 7"; K="4 12"; R="1.2 4";;
  bharat-caravans) M="15.5 20.5"; S="4 11"; Q="2 9"; D="12 24"; I="3 11"; C="4 12"; Y="19 36"; W="4 13"; K="1 7"; R="0 1.5";;
  sitaram-spinners) B="0.2 2.5"; M="16 21"; S="3.5 10"; Q="0 6"; D="13 24"; I="3.5 11"; C="0.5 6"; Y="13 28"; W="4 12"; K="0 6"; R="0 2";;
  utw) M="18 23"; S="1 6"; Q="0 4"; D="16 29"; I="3 10"; C="0.5 5"; Y="12 26"; W="2 9"; K="1 8"; R="0 2.5";;
  verosmart) M="13.5 18.5"; S="5 12"; Q="0 6"; D="13 25"; I="2 8"; C="3.5 11"; Y="20 37"; W="3 11"; K="4 12"; R="0 2";;
  "") ;;
  *) echo "Unknown client \"$client\"; using the all-client ranges.";;
esac
tmp="$(mktemp -d "${TMPDIR:-/tmp}/mimic.XXXXXX")"; trap 'rm -rf "$tmp"' EXIT
tr -d '\r' < "$f" | grep -vE '^\s*([-*•|#>]|[0-9]+\.|Meta |SEO Title|Q[0-9]|Sources|---)' | awk 'NF>=8' > "$tmp/mimic_prose.txt"
tr '\n' ' ' < "$tmp/mimic_prose.txt" | sed -E 's/([.?!])["”’)]? +/\1\n/g' | awk 'NF>0' > "$tmp/mimic_sent.txt"
P="$tmp/mimic_prose.txt"; T="$tmp/mimic_sent.txt"
paras=$(wc -l < "$P"); sents=$(wc -l < "$T"); words=$(wc -w < "$T")
[ "$sents" -gt 0 ] || { echo "No prose sentences found."; exit 1; }
per1k() { awk -v n="$1" -v w="$words" 'BEGIN{printf "%.1f", 1000*n/w}'; }
cnt() { grep -oiE "$1" "$T" | wc -l; }
pct() { awk -v n="$1" -v s="$sents" 'BEGIN{printf "%.1f", 100*n/s}'; }
judge() { awk -v v="$1" -v lo="$2" -v hi="$3" 'BEGIN{ if (v<lo) print "LOW"; else if (v>hi) print "HIGH"; else print "ok" }'; }
row() { printf "%-38s %8s   target %-12s %s\n" "$1" "$2" "$3-$4" "$(judge "$2" "$3" "$4")"; }

mean=$(awk '{s+=NF;c++} END{printf "%.1f", s/c}' "$T")
sd=$(awk '{s+=NF;ss+=NF*NF;c++} END{m=s/c; printf "%.1f", sqrt(ss/c-m*m)}' "$T")
short=$(awk 'NF<=6{a++} END{printf "%.1f", 100*a/NR}' "$T")
mid=$(awk 'NF>=13&&NF<=30{a++} END{printf "%.1f", 100*a/NR}' "$T")
long=$(awk 'NF>30{a++} END{printf "%.1f", 100*a/NR}' "$T")
spp=$(awk -v s="$sents" -v p="$paras" 'BEGIN{printf "%.1f", s/p}')
q=$(pct "$(grep -c '?$' "$T")")
demo=$(pct "$(grep -ciE "^(this|it|that|these|here|there)('s|'re)? " "$T")")
ifyou=$(pct "$(grep -ciE "^(if|whether|when|before|once|unless) " "$T")")
conj=$(pct "$(grep -ciE "^(but|so|and|yet|still|now|or) " "$T")")

[ -n "$client" ] && echo "Client ranges: $client"
echo "Prose analysed: $paras paragraphs, $sents sentences, $words words"
echo
row "Mean sentence length (words)" "$mean" $M
row "Sentence length spread (sd)" "$sd" 7 11
row "Short sentences <=6 words (%)" "$short" $S
row "Sentences of 13-30 words (%)" "$mid" 55 72
row "Sentences over 30 words (%)" "$long" 5 15
row "Sentences per paragraph" "$spp" 2 3.3
row "Words per paragraph" "$(awk -v w="$words" -v p="$paras" 'BEGIN{printf "%.1f", w/p}')" 38 65
row "Same-length sentence runs (% of triples)" "$(awk '{n[NR]=NF} END{r=0; if(NR<3){print 0; exit} for(i=3;i<=NR;i++){a=n[i-2];b=n[i-1];c=n[i]; mx=a; if(b>mx)mx=b; if(c>mx)mx=c; mn=a; if(b<mn)mn=b; if(c<mn)mn=c; if(mx-mn<=4) r++} printf "%.1f", 100*r/(NR-2)}' "$T")" 0 14
row "Questions (% of sentences)" "$q" $Q
row "This/It/That/These/Here openers (%)" "$demo" $D
row "If/Whether/When/Before openers (%)" "$ifyou" $I
row "But/So/And openers (%)" "$conj" $C
row "Commas per 1000 words" "$(per1k "$(grep -o ',' "$T" | wc -l)")" 50 70
row "Semicolons per 1000 words" "$(per1k "$(grep -o ';' "$T" | wc -l)")" 0 2
row "Colons per 1000 words" "$(per1k "$(perl -pe 's/(?<=[A-Za-z0-9]):(?=[0-9])//g' "$T" | grep -o ':' | wc -l)")" 2 8
row "Em dashes per 1000 words" "$(per1k "$(grep -o '—' "$T" | wc -l)")" 0 0.5
row "Exclamation marks per 1000 words" "$(per1k "$(grep -o '!' "$T" | wc -l)")" 0 0
row "you/your per 1000 words" "$(per1k "$(cnt '\byou(r|rs)?\b')")" $Y
row "we/our/us per 1000 words" "$(per1k "$(cnt '\b(we|our|us)\b')")" $W
row "I/my per 1000 words" "$(per1k "$(cnt '\b(i|my)\b')")" 0 1
row "Contractions per 1000 words" "$(per1k "$(cnt "n't\b|\b(it|that|you|we|there|here|what|let)'(s|re|ve|ll|d)\b")")" $K
row "'rather than' per 1000 words" "$(per1k "$(cnt 'rather than')")" $R
row "'not just' per 1000 words" "$(per1k "$(cnt 'not just')")" 0.4 1.8
row "'because' per 1000 words" "$(per1k "$(cnt '\bbecause\b')")" $B
row "'which' clauses per 1000 words" "$(per1k "$(cnt ', which\b')")" 0.5 4
echo
echo "Top first words in the draft:"
awk '{print tolower($1)}' "$T" | tr -d '",“”' | sort | uniq -c | sort -rn | head -12 | awk '{printf "%s(%d) ", $2, $1} END{print ""}'
echo "Her top first words (84 blogs): the a it this if that at what here for you when so but"
