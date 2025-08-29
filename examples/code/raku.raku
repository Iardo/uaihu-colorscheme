# comment
#`( block
comment )
=begin pod
Documentation block.
=end pod
use v6.d;
use JSON::Fast;

constant MAX_COUNT = 10;

enum Color <Red Green Blue>;

role Speaker {
    method speak(--> Str) { ... }
}

class Animal does Speaker {
    has Str $.name is required;
    has Int $.age = 0;
    has @.tags;

    submethod BUILD(:$!name, :$!age = 0) { }

    method speak(--> Str) {
        "{$!name} says hello $.age"
    }
}

grammar Greeting {
    token TOP { <word> ' ' <word> }
    token word { \w+ }
}

sub square(Int $value --> Int) { $value ** 2 }

multi sub process(Int $n) { $n * 2 }
multi sub process(Str $s) { $s.uc }

my $animal = Animal.new(name => 'Rex', age => 3);
my @numbers = 1, 2, 3, 4;
my %map = key => 'value', other => 2.5;
my $text = "Value: @numbers[0] {MAX_COUNT} \$escaped";
my $raw = 'single $quoted';
my $pattern = rx/ ^ <[a..z]>+ $ /;
my $fraction = 1/3;
my $evens = @numbers.grep(* %% 2).map(&square);

for @numbers -> $item {
    next if $item < 2;
    if $item > 2 && $text ~~ /Value/ {
        say $animal.speak;
    } elsif $item == 3 || !$raw.defined {
        last;
    } else {
        warn "unknown";
    }
}

given $animal.age {
    when 3 { say "three" }
    default { say "other" }
}

try { die "bad" }
CATCH { default { say .message } }
say <a b c>.join(', '), 0xFF, 3.14e-2;
