#!./perl

use strict;
use warnings;

use Test::More tests => 11;

use List::Util qw(
  first max maxstr min minstr shuffle sample
  uniq uniqint uniqnum uniqstr
);

my @input;

sub replaced_ok
{
  my ($name) = @_;
  my $ok = 0;
  $_ eq "REPLACED" and $ok++ for @input;

  ok($ok, "$name aliases input values");
}

# first
{
  $_ = "REPLACED" for first { defined } @input = (1, 2, 3);
  replaced_ok 'first';
}

# max, maxstr
{
  $_ = "REPLACED" for max @input = (1, 2, 3);
  replaced_ok 'max';

  $_ = "REPLACED" for maxstr @input = ('a' .. 'c');
  replaced_ok 'maxstr';
}

# min, minstr
{
  $_ = "REPLACED" for min @input = (1, 2, 3);
  replaced_ok 'min';

  $_ = "REPLACED" for minstr @input = ('a' .. 'c');
  replaced_ok 'minstr';
}

# shuffle
{
  $_ = "REPLACED" for shuffle @input = (1, 2, 3);
  replaced_ok 'shuffle';
}

# sample
{
  $_ = "REPLACED" for sample 2, @input = (1, 2, 3);
  replaced_ok 'sample';
}

# uniq et.al.
{
  $_ = "REPLACED" for uniq @input = (1, 2, 2, 3);
  replaced_ok 'uniq';

  $_ = "REPLACED" for uniqint @input = (1, 2, 2, 3);
  replaced_ok 'uniqint';

  $_ = "REPLACED" for uniqnum @input = (1, 2, 2, 3);
  replaced_ok 'uniqnum';

  $_ = "REPLACED" for uniqstr @input = ('a', 'b', 'b', 'c');
  replaced_ok 'uniqstr';
}
