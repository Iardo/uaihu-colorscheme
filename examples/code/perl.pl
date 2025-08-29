#!/usr/bin/perl
# comment
use strict;
use warnings;
use List::Util qw(sum max);

use constant MAX_COUNT => 10;

package Animal;

sub new {
    my ($class, %args) = @_;
    my $self = { name => $args{name}, age => $args{age} // 0 };
    return bless $self, $class;
}

sub speak {
    my $self = shift;
    return "$self->{name} says hello\n";
}

package main;

=pod

Documentation block.

=cut

sub square { my ($value) = @_; return $value * $value; }

my $animal = Animal->new(name => 'Rex', age => 3);
my @numbers = (1, 2, 3, 4);
my %map = (key => 'value', 'other' => 2.5);
my $ref = \@numbers;
my $pattern = qr/^[a-z]+$/i;
my $text = "Value: ${\ MAX_COUNT} @{$ref}[0] \$escaped";
my $raw = 'single $quoted';
my $heredoc = <<"END";
Hello, $map{key}
END

my @evens = grep { $_ % 2 == 0 } @numbers;
my @squares = map { square($_) } @evens;
(my $copy = $text) =~ s/Value/Number/g;

foreach my $item (@numbers) {
    next if $item < 2;
    if ($item > 2 && $text =~ /Value/) {
        print $animal->speak();
    } elsif ($item == 3 || !defined $raw) {
        last;
    } else {
        warn "unknown";
    }
}

while (my ($key, $value) = each %map) { print "$key=$value\n"; }
unless (@numbers) { die "empty" }
eval { die "bad\n" }; print $@ if $@;
printf("%d %s %.2f\n", sum(@numbers), $raw, 3.14);
