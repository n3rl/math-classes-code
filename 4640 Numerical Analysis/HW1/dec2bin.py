# This file is best viewed in Notepad

# DECIMAL    | BINARY
#----------------------------------
# 0          | 0.
# 0.5        | 0.1
# 0.625      | 0.101
# 0.3125     | 0.0101
# 0.1        | 0.00011001100110011001
# 0.73472    | 0.10111100000101101001
# 0.00652    | 0.00000001101010110100
# 0.78223    | 0.11001000010000000011
# 0.87409    | 0.11011111110001000101
# 0.15783    | 0.00101000011001111000




M = 16

def dec2bin(d):
    try:
        d = float(d)
    except:
        return
    if d >= 1 or d < 0:
        return

    b = ""
    num = 0
    while d != 0 and num < M:
        d *= 2.0
        if d >= 1:
            b += "1"
            d -= 1.0
        else:
            b += "0"

        num += 1
    return "0." + b

if __name__ == "__main__":
    from random import random

    list = [0, 0.5, 0.625, 0.3125, 0.1]

    print("note: this code should work in both python 2 and 3.")
    print("however, I wrote and tested it in python 3 so that is preferred.")
    print("---")
    print("converts 10 decimal numbers to binary, 5 preprogrammed, 5 randomly generated")
    print("calculates to " + str(M) + " digits of accuracy")
    for i in list:
        print(str(i).ljust(10), dec2bin(i))
    for i in range(5):
        a = int(random()*100000.0)/100000.0
        print(str(a).ljust(10), dec2bin(a))

    input("Press enter to quit")