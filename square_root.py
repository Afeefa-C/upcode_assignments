'''Square root of a number using Newton's method which work for perfect 
squares,non-perfect squares and decimal numbers'''

def square_root(n):

    guess = n / 2
    for i in range(10):
        guess = (guess + n / guess) / 2
    return guess

#Input the number
sq_root=float(input("Enter the number:"))

#print the result
print("Square root is ",square_root(sq_root)) 