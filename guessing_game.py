import random

ans = random.randint(1, 100)
num = int(input("What is your guess? "))
attempts = 1

while ans != num:
    if num > ans:
        print("Too high")
    else:
        print("Too low")
    num = int(input("Enter your guess: "))
    attempts += 1

print("Correct!")
print("Number of attempts =", attempts)
