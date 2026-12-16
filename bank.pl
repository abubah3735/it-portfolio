use strict;
use warnings;

my $balance = 0;
my @transaction;
while (1) {
    print "\n===== BANK ACCOUNT MENU =====\n";
    print "1. Enter a deposit\n2. Withdrawal\n3. Check balance\n4. Show all the transactions\n5. Exit program\nEnter your choice: ";
    my $choice = <STDIN>;
    last unless defined $choice;
    chomp $choice;
    if ($choice eq '1' || $choice eq '2') {
        print "Enter transaction date: ";
        my $date = <STDIN>;
        last unless defined $date;
        chomp $date;
        print "Enter comment: ";
        my $comment = <STDIN>;
        last unless defined $comment;
        chomp $comment;
        my $kind = $choice eq '1' ? 'deposit' : 'withdrawal';
        print "Enter $kind amount: ";
        my $amount = <STDIN>;
        last unless defined $amount;
        chomp $amount;
        unless ($amount =~ /^\d+(?:\.\d{1,2})?$/ && $amount > 0) {
            print "Invalid amount.\n";
            next;
        }
        if ($choice eq '1') {
            $balance += $amount;
            push @transaction, "DEP:$date:$comment:$amount";
            print "Deposit successful!\n";
        } elsif ($amount <= $balance) {
            $balance -= $amount;
            push @transaction, "WD:$date:$comment:$amount";
            print "Withdrawal successful!\n";
        } else {
            print "Insufficient balance! Withdrawal denied.\n";
        }
    } elsif ($choice eq '3') {
        printf "Account balance is: \$%.2f\n", $balance;
    } elsif ($choice eq '4') {
        print "\nAll transactions:\n";
        foreach my $item (@transaction) { print "$item\n"; }
    } elsif ($choice eq '5') {
        print "Exiting program. Goodbye!\n";
        last;
    } else {
        print "Invalid choice. Please try again.\n";
    }
}
