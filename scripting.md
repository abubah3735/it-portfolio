# Scripting projects

These are portfolio adaptations of my submitted lab reports. An AI assistant helped transcribe and refactor the code. The JavaScript logic passed a simulated ten-entry test. The Perl version has not been run successfully yet. The examples use fictional data only.

## [Perl banking simulation](bank.pl)

Run `perl bank.pl` in a terminal. Deposit 100, withdraw 25 and check the balance and transaction log. A withdrawal of 80 should then be denied. The balance and log live only in memory. This classroom simulation uses floating-point arithmetic.

The original menu and transaction history are retained. The adaptation combines repeated prompts, validates positive amounts and handles end-of-input.

## [JavaScript grade tracker](grades.html)

Open the HTML file in a browser and select Enter grades. Enter ten fictional names and scores. The program stores each pair in a Student object, lists the scores and reports the first highest score. The adaptation adds a start button, cancellation handling and plain-text output.

## [Python guessing game](guessing_game.py)

Run `python guessing_game.py` and enter whole numbers. The game selects a number from 1 to 100, gives high or low hints and reports the number of attempts. This copy was transcribed from my Lab 4 Python submission with notebook comments removed. Tests with a fixed target verified a first-try win and a three-guess sequence with both hints.
