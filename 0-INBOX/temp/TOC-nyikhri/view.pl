use strict; use warnings; use utf8; binmode STDOUT,':utf8';
my @R; for my $k ('A'..'D') { open my $h,'<:utf8',"out-$k.tsv" or die; while(<$h>){ s/[\r\n]+\z//; next unless /\S/; my @f=split /\t/,$_,-1; push @R,[$k,@f] } }
my (%n,%max)=(); $n{"$_->[0]$_->[1]"}++ for @R; print join(' ',map {"$_=$n{$_}"} sort keys %n),"\n";
my $max=$ARGV[0]; for (@R) { next if $_->[1]>$max; print "  " x ($_->[1]-1), "$_->[0]$_->[1] $_->[2] ($_->[3])\n" }
