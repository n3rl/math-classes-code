def dec_int(i):
    sum = 0
    for digit in i:
        sum *= 2
        sum += int(digit)
    return sum

def dec_frac(f):
    if f == '0':
        return 0
    sum = 0.0
    for digit in reversed(f):
        sum += int(digit)
        sum /= 2
    return sum

def dec(n):
    try:
        float(n)
    except:
        return

    n = str(n)
    neg = False
    sum = float("inf")
    if n[0] == "-":
        neg = True
        n = n[1:]
    if "." in n:
        i, f = n.split('.')
    else:
        i, f = n, '0'

    sum = dec_int(i) + dec_frac(f)

    if neg:
        return -1*sum
    return sum

if __name__ == "__main__":
    from random import randint

    list = [1, 0, 1000, 0.1, 0.001]

    print("note: this code should work in both python 2 and 3.")
    print("however, I wrote and tested it in python 3 so that is preferred.")
    print("---")
    print("converts 10 binary numbers to decimal (5 preprogrammed, 5 randomly generated)")

    for i in list:
        print(str(i).ljust(20), dec(i))
    for i in range(5):
        a = bin(randint(0, 5000))[2:]
        if len(a) > 1:
            a = a[:int(len(a)/2)] + "." + a[int(len(a)/2):]
        print(str(a).ljust(20), dec(a))

    input("press enter to quit")