use strict; use warnings; use utf8; binmode STDOUT,':utf8';
my $d='0-INBOX/temp/TOC-nyikhri'; my $name='ཉི་ཁྲི་སྣང་བ་བོད་02';
sub enc { my $p=shift; utf8::encode($p); $p }
open my $h,'<:utf8',"$d/source-snapshot.md" or die; my @L=<$h>; s/\s+\z// for @L;
my %chap=(1=>[1170,'རྣམ་པ་ཐམས་ཅད་མཁྱེན་པ་ཉིད་ཀྱི་དབང་དུ་བྱས་པ་རབ་འབྱོར་གྱི་ལེའུ་སྟེ་དང་པོ'],4=>[2525,'རྣམ་པ་ཐམས་ཅད་མངོན་པར་རྫོགས་པར་རྟོགས་པའི་སྐབས་དེ་བཞིན་ཉིད་ཀྱི་ལེའུ་སྟེ་བཞི་པ']);
for (values %chap) { die "chapter title not in line $_->[0]\n" if index($L[$_->[0]-1],$_->[1])<0 }
sub shad { my $t=shift; $t=~s/[\x{f0b}\s]+$//; return "$t\x{f0b}\x{f0d}" if $t=~/\x{f44}$/; return $t if $t=~/[\x{f40}\x{f42}\x{f64}][\x{f71}-\x{f84}]*$/; "$t\x{f0d}" }
my (@R,%fix);
for my $k ('A'..'D') { open $h,'<:utf8',"$d/out-$k.tsv" or die; while(<$h>){ s/[\r\n]+\z//; next unless /\S/; my($lv,$t,$beg,$st,$ev,$conf,$note)=split /\t/,$_,-1; my($b)=$beg=~/(\d+)/;
  if ($lv==1) { if ($k eq 'A' && index($t,'རབ་འབྱོར')>=0) { $t=$chap{1}[1]; $fix{1}++ } elsif ($k eq 'C') { $t=$chap{4}[1]; $fix{4}++ } }
  push @R,{lv=>$lv,t=>$t,l=>$b,conf=>$conf,note=>$note//'',k=>$k} } }
die "chapter fix failed\n" unless ($fix{1}//0)==1 && ($fix{4}//0)==1;
my @c; my $md=""; my $max=0; my $prev=0; my @dup;
for my $i (0..$#R) { my $r=$R[$i]; my $lv=$r->{lv}; die "level jump at $r->{k} L$r->{l}\n" if $lv>$prev+1; $prev=$lv; $max=$lv if $lv>$max;
  splice @c,$lv if @c>$lv; $c[$lv-1]++; push @dup,"$r->{k} L$r->{l} $r->{t}" if $i && $R[$i-1]{t} eq $r->{t} && $R[$i-1]{lv}==$lv;
  $md.=("   " x ($lv-1))."* ".join('.',@c[0..$lv-1])." ".shad($r->{t})."\n" }
my $src="1-SOURCES/Text/$name.md"; my $dir="0-INBOX/$name";
die "source changed\n" unless do { open my $a,'<:raw',enc($src) or die; open my $b,'<:raw',"$d/source-snapshot.md" or die; local $/; <$a> eq <$b> };
mkdir enc($dir) unless -d enc($dir); my $f="$dir/$name TOC Tree.md"; die "exists\n" if -e enc($f) && !$ENV{OVER};
open my $o,'>:raw',enc($f) or die "$!"; my $out="---\nsource_file: \"$src\"\nstage: toc-tree\ndate: 2026-12-26\nstatus: draft\n---\n\n## དཀར་ཆག\n\n$md"; utf8::encode($out); print $o $out;
my %n; $n{$_->{lv}}++ for @R; my %cf; $cf{$_->{conf}}++ for @R;
print "entries ",scalar(@R),", max level $max, by level: ",join(' ',map{"$_=$n{$_}"}sort keys %n),"\nconfidence: ",join(' ',map{"$_=$cf{$_}"}sort keys %cf),"\nmembers: ",scalar(grep {$_->{note}=~/member/} @R),"\nsame title twice in a row: ",scalar(@dup),"\n"; print "  $_\n" for @dup;
open $o,'>:utf8',"$d/tree-lines.tsv"; print $o join("\t",$_->{lv},$_->{t},"L$_->{l}",$_->{conf},$_->{k},$_->{note}),"\n" for @R;
