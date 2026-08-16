# To find factorial of a number

def factorial(n):
    fact = 1
    for i in range(1, n + 1):
        fact = fact * i
    return fact

#input a non-negative integer
f=int(input("Enter a non-negative integer"))

#print the result
print("Factorial is ",factorial(f))