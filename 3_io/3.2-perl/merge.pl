use strict;
use warnings;
use utf8;
use open ':std', ':encoding(UTF-8)';
use Text::CSV;

my ($first_path, $second_path) = @ARGV;
open my $first, '<', $first_path or die "$first_path: $!";
open my $second, '<', $second_path or die "$second_path: $!";
open my $merged, '>', 'merged.csv' or die "merged.csv: $!";
open my $report, '>', 'unmatched.txt' or die "unmatched.txt: $!";

my $csv = Text::CSV->new({ binary => 1, auto_diag => 2 });
my $first_header = $csv->getline($first);
my $second_header = $csv->getline($second);
shift @$second_header;
$csv->say($merged, [@$first_header, @$second_header]);

my %by_id;
while (my $row = $csv->getline($second)) {
    my $id = shift @$row;
    $by_id{$id} = $row;
}

my $matches = 0;
print $report "$first_path\n";
while (my $row = $csv->getline($first)) {
    my $id = $row->[0];
    if (exists $by_id{$id}) {
        my $extra = $by_id{$id};
        $csv->say($merged, [@$row, @$extra]);
        delete $by_id{$id};
        $matches++;
    } else {
        $csv->say($report, $row);
    }
}

print $report "\n$second_path\n";
for my $id (sort keys %by_id) {
    my $extra = $by_id{$id};
    $csv->say($report, [$id, @$extra]);
}

close $first;
close $second;
close $merged;
close $report;
print "Объединено строк: $matches\n";
