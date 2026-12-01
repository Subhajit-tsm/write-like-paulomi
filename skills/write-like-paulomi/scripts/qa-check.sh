#!/usr/bin/env bash
# SEO and structure gate for a finished draft.
# Usage: bash qa-check.sh draft.md "focus keyword" ["secondary keyword"] [type]
#   type: blog (default) | linkedin | press | feature | page
# Prints PASS / WARN / FAIL lines and a summary; exits 1 if any FAIL.
# Requires: bash and perl (Git for Windows, macOS and Linux all ship perl).
set -u
draft="$1"; kw="${2:-}"; kw2="${3:-}"; type="${4:-blog}"
here="$(cd "$(dirname "$0")" && pwd)"
corpus="$here/../references/corpus"
[ -f "$draft" ] || { echo "No such file: $draft"; exit 2; }

DRAFT="$draft" KW="$kw" KW2="$kw2" TYPE="$type" CORPUS="$corpus" perl -CSD -Mutf8 -e '
use strict; use warnings;
my ($draft,$kw,$kw2,$type,$corpus)=@ENV{qw(DRAFT KW KW2 TYPE CORPUS)};
open my $fh,"<:encoding(UTF-8)",$draft or die; local $/; my $t=<$fh>; close $fh; $t=~s/\r//g;
my (@res,$fail,$warn); $fail=0; $warn=0;
sub rep { my($l,$m)=@_; push @res,[$l,$m]; $fail++ if $l eq "FAIL"; $warn++ if $l eq "WARN"; }

# Split metas, body (H1 to the first FAQ/Sources/--- marker) and the rest.
my ($mt) = $t=~/^\**(?:Meta|SEO) Title\**\s*[:\-]\s*(.+)$/mi;
($mt) = $t=~/^#+\s*\d*\.?\s*(?:Meta|SEO) Title\s*\n+\s*(\S.+)$/mi unless defined $mt;
my ($md) = $t=~/^\**Meta Description\**\s*[:\-]\s*(.+)$/mi;
($md) = $t=~/^#+\s*\d*\.?\s*Meta Description\s*\n+\s*(\S.+)$/mi unless defined $md;
my @h1 = ($t=~/^# (?!#)(.+)$/mg);
my $start = index($t, "\n# "); $start = 0 if $t=~/^# /; $start = $start<0 ? 0 : $start;
my $rest = substr($t,$start);
my $end = length $rest;
for my $re (qr/^#+\s*(FAQs?|Frequently Asked)/mi, qr/^-{3,}\s*$/m, qr/^Sources\b/mi, qr/^Editor notes/mi) {
  if ($rest =~ $re) { $end = $-[0] if $-[0] < $end && $-[0] > 0; }
}
my $body = substr($rest,0,$end);
my $plain = $body; $plain=~s/\*\*//g; $plain=~s/\[([^\]]+)\]\([^)]+\)/$1/g;

# Keyword regex: words may be separated by up to two short connecting words (in, the, for, of, a, an, to, near, at).
sub kwre { my $k=shift; return undef unless $k; my @w=grep {length} split /\s+/, lc $k;
  my $gap=q{(?:\s+(?:in|the|for|of|a|an|to|near|at|and))*\s+};
  my $p=join($gap, map {quotemeta} @w); $p.="s?" ; return qr/\b$p\b/i; }
my $kre=kwre($kw); my $k2re=kwre($kw2);
sub cnt { my($re,$s)=@_; return 0 unless $re; my $c=()=$s=~/$re/g; return $c; }

# 1. Headings
rep(@h1==1?"PASS":"FAIL", scalar(@h1)." H1 heading(s); use exactly one.");
my @h2=($body=~/^## (?!#)(.+)$/mg); my @h3=($body=~/^### (?!#)(.+)$/mg); my @h4=($body=~/^#### (.+)$/mg);
rep(@h2>=3?"PASS":"WARN", scalar(@h2)." H2 / ".scalar(@h3)." H3 / ".scalar(@h4)." H4");
rep(($type ne "blog" || @h4)?"PASS":"WARN", "H4 used at least once in a blog (briefs ask for H1-H4)") if $type eq "blog";

# 2. Word count (H1 to end of closing, headings included)
my $words = () = $plain=~/\S+/g;
my %band=(blog=>[900,1000,1050], linkedin=>[700,1100,1200], press=>[720,820,900], feature=>[1400,1500,1650], page=>[0,99999,99999]);
my $bd=$band{$type}||$band{blog};
my $wl = ($words>=$bd->[0] && $words<=$bd->[1])?"PASS":(($words<=$bd->[2] && $words>=$bd->[0]*0.85)?"WARN":"FAIL");
rep($wl, "Body word count $words (target $bd->[0]-$bd->[1] for $type; \"within 1000\" is a hard cap)");

# 3. Bullets
my $bul=()=$body=~/^\s*(?:[-*•]|\d+\.)\s+/mg;
rep($bul>=3?"PASS":"WARN", "$bul bullet or numbered points (briefs ask for bullet pointers)") if $type=~/blog|page/;
my $lab=()=$body=~/^\s*[-*•]\s+(?:\*\*)?[A-Z][^:\n*]{1,45}:(?:\*\*)?\s/mg;
rep(($bul==0||$lab>0)?"PASS":"WARN", "$lab bullets use a \"Label:\" lead-in");

# 3b. Coverage and answer-engine format (blogs): FAQ block, question headings, a comparison table
if ($type eq "blog") {
  my ($faq) = $t =~ /^#+\s*(?:FAQs?|Frequently Asked[^\n]*)\s*\n(.*?)(?=^-{3,}\s*$|^Sources\b|^Editor notes|\z)/msi;
  my $nq = defined $faq ? scalar(() = $faq =~ /^\s*(?:\d+[.)]|#{3,4}|\*\*)\s*.*\?/mg) : 0;
  rep($nq>=5?"PASS":"WARN", "FAQ block has $nq question(s) (aim 5-8 for an informational blog; skip only if the brief says no FAQs)");
  my $qh = scalar(grep { /\?\s*$/ } (@h2,@h3,@h4));
  rep($qh>=2?"PASS":"WARN", "$qh question-form heading(s) (aim 2-3, each answered in its first sentence or two)");
  my $tbl = () = $body =~ /^\s*\|.*\|\s*\n\s*\|\s*:?-{2,}/mg;
  rep($tbl>=1?"PASS":"WARN", "$tbl comparison table(s) (add one wherever the topic has options, types, sizes or X vs Y)");
}

# 4. Metas
if (defined $mt) { my $n=length $mt; rep($n>=50&&$n<=60?"PASS":($n>=40&&$n<=65?"WARN":"FAIL"), "Meta title $n chars (aim 50-60)"); rep(cnt($kre,$mt)?"PASS":"WARN","Focus keyword in meta title") if $kre; }
else { rep($type eq "press"?"WARN":"FAIL","Meta Title line missing"); }
if (defined $md) { my $n=length $md; rep($n>=140&&$n<=160?"PASS":($n>=120&&$n<=165?"WARN":"FAIL"), "Meta description $n chars (aim 140-160)"); rep(cnt($kre,$md)?"PASS":"FAIL","Focus keyword in meta description (brief rule)") if $kre; rep($md!~/!/?"PASS":"WARN","No exclamation mark in meta description"); }
else { rep($type eq "press"?"WARN":"FAIL","Meta Description line missing"); }

# 5. Keyword placement and density
if ($kre) {
  my @bw = ($plain=~/\S+/g); my $first100 = join(" ", @bw[0..($#bw<99?$#bw:99)]);
  my $hb = join("\n", @h2, @h3);
  my $c = cnt($kre,$plain); my $per = $words? 1000*$c/$words : 0;
  rep(($per>=4&&$per<=8)?"PASS":(($per>=2&&$per<=12)?"WARN":"FAIL"), sprintf("Focus keyword used %d times in body (%.1f per 1,000 words; aim 4-8)",$c,$per));
  rep(cnt($kre,$first100)?"PASS":($type=~/blog|page/?"FAIL":"WARN"), "Focus keyword in the first 100 words");
  rep(cnt($kre,$hb)?"PASS":"WARN", "Focus keyword in at least one H2/H3");
  rep(@h1 && cnt($kre,$h1[0])?"PASS":"WARN", "Focus keyword in H1 (her H1 keeps the brief topic; if the topic lacks it, the meta title and first H2 must carry it)");
  my @paras = grep {/\S/} split /\n\s*\n/, $body; my $close = join("\n", @paras[($#paras>2?$#paras-2:0)..$#paras]);
  rep((cnt($kre,$close)||cnt($k2re,$close))?"PASS":"WARN", "Focus or secondary keyword in the closing section");
  my ($kfirst) = split(" ", $kw); my $bold = 0; for my $bb ($body=~/\*\*([^*]+)\*\*/g) { $bold++ if index(lc $bb, lc $kfirst) >= 0; }
  rep($bold?"PASS":"WARN", "Focus keyword bolded at a key mention");
} else { rep("WARN","No focus keyword given; pass it as the second argument"); }
rep(cnt($k2re,$plain)>=1?"PASS":"WARN", "Secondary keyword used ".cnt($k2re,$plain)." time(s)") if $k2re;
my $links=()=$body=~/\[[^\]]+\]\((?:https?:|\/)[^)]+\)/g;
rep($links>=1?"PASS":"WARN", "$links link(s) in body (link the first natural focus-keyword mention to the client page)") if $type=~/blog|page|linkedin/;

# 6. Mechanics
my $emoji=()=$body=~/[\x{1F300}-\x{1FAFF}\x{2600}-\x{27BF}]/g; rep($emoji?"FAIL":"PASS","Emoji: $emoji");
my $ex=()=$body=~/!/g; rep($ex==0?"PASS":"WARN","Exclamation marks: $ex (none in her long-form)");
my $em=()=$body=~/\x{2014}/g; rep($em<=1?"PASS":"WARN","Em dashes: $em (max 1)");
my @us = ($plain=~/\b(color|colors|favorite|organize[ds]?|organization|realize[ds]?|optimize[ds]?|customize[ds]?|personalized|center|centers|fiber|fibers|program(?!me)|traveler|travelers|analyze[ds]?|anesthesia|behavior|labor|gray|defense|license)\b/gi);
rep(@us?"WARN":"PASS","American spellings: ".(@us? join(", ",@us) : "none")." (follow the host or brand if it is American)");
my @long = grep { my $w=()=$_=~/\S+/g; $w>120 && $_!~/^\s*[|#]/ } split /\n\s*\n/, $plain;
rep(@long?"WARN":"PASS", scalar(@long)." paragraph(s) over 120 words");
my $sents = $plain; $sents=~s/^#.*$//mg; my @s = grep {/\w/} split /(?<=[.?!])\s+/, $sents;
my @runs; for my $i (2..$#s) { my @f=map { lc((/(\w+)/)[0]//"") } @s[$i-2..$i]; push @runs,$f[0] if $f[0] && $f[0] eq $f[1] && $f[1] eq $f[2]; }
rep(@runs?"WARN":"PASS","Three sentences in a row starting with the same word: ".(@runs? join(", ",@runs):"none"));
my $conf=()=$body=~/\[CONFIRM/g; rep($conf?"WARN":"PASS","[CONFIRM] flags in the body: $conf (list each in the hand-over note)");

# 7. Copy check: any 8-word run shared with her published corpus
my %seen; my $files=0;
if (opendir my $dh, $corpus) {
  for my $f (grep {/\.md$/} readdir $dh) {
    open my $c,"<:encoding(UTF-8)","$corpus/$f" or next; local $/; my $x=<$c>; close $c; $files++;
    $x=~s/^---.*?^---\s*$//ms; my @w = map {lc} ($x=~/[A-Za-z0-9\x{2019}\x27]+/g);
    for my $i (0..$#w-7) { $seen{join(" ",@w[$i..$i+7])}=$f; }
  }
}
my $nohead = $plain; $nohead=~s/^#.*$//mg;
my @dw = map {lc} ($nohead=~/[A-Za-z0-9\x{2019}\x27]+/g); my %hit;
for my $i (0..$#dw-7) { my $g=join(" ",@dw[$i..$i+7]); $hit{$g}=$seen{$g} if exists $seen{$g}; }
if (!$files) { rep("WARN","Copy check skipped: corpus folder not found"); }
else { my @h = sort keys %hit; rep(@h?"FAIL":"PASS", "8-word runs copied from her published pieces: ".scalar(@h).(@h? "\n        ".join("\n        ", map {"\"$_\" ($hit{$_})"} @h[0..($#h<7?$#h:7)])."\n        (a match that is only a keyword phrase, product name or standard is fine; anything else must be rewritten)" : "")); }

my %o=(FAIL=>0,WARN=>1,PASS=>2);
for my $r (sort { $o{$a->[0]} <=> $o{$b->[0]} } @res) { printf "%-5s %s\n", $r->[0], $r->[1]; }
print "\nSUMMARY: $fail FAIL, $warn WARN\n";
exit($fail?1:0);
'
