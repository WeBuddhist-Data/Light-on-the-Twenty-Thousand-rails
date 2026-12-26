use strict; use warnings; use utf8; binmode STDOUT,':utf8';
open my $h,'<:utf8','0-INBOX/temp/TOC-nyikhri/source-snapshot.md'; my @L=<$h>; s/\s+\z// for @L; my $t=0; $t+=length for @L; print "lines ",scalar(@L),", chars $t\n";
for my $re (qr/ལེའུ་སྟེ|ལེའུའོ|སྐབས་ཏེ|སྐབས་སོ/, qr/བམ་པོ་[^།]{0,20}/) { print "== $re\n"; for my $n (1..@L) { my $x=$L[$n-1]; while ($x=~/$re/g) { my $e=pos($x); my $s=$e>130?$e-130:0; print "L$n: ",substr($x,$s,170),"\n" } } }
my %c; for (@L) { for my $p ('བཤད་པར་བྱ','རྣམ་པ་གསུམ','རྣམ་པ་གཉིས','སྟེ། རེ་ཞིག','དང་པོ་','གཉིས་པ་','བསྟན་པར་བྱ','ས་བཅད','དོན་བདུན་ཅུ') { my $k=()=/\Q$p\E/g; $c{$p}+=$k } } print join(', ',map {"$_=$c{$_}"} sort keys %c),"\n";
