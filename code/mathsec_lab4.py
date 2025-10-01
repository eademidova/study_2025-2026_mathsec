# Вычисление наибольшего общего делителя

def nod(a: int, b: int):
    if not(b <= a and b >0):
        raise ValueError("Числа a,b не удовлетворяют: 0<b<=a")
    if not(a.is_integer() and b.is_integer()):
        raise ValueError("Числа a,b должны быть целыми") 
    r0 = a
    r1 = b
    while True:
        rem = r0%r1
        if rem == 0:
            return r1
        r0 = r1
        r1 = rem


def bin_nod(a:int, b:int):
    if not(b <= a and b >0):
        raise ValueError("Числа a,b не удовлетворяют: 0<b<=a")
    if not(a.is_integer() and b.is_integer()):
        raise ValueError("Числа a,b должны быть целыми") 
    g = 1
    while a%2==0 and b%2==0:
        a, b = a//2, b//2
        g = 2*g
    u = a
    v = b
    while u!=0:
        while u%2==0:
            u=u//2
        while v%2==0:
            v//=2

        if u>=v:
            u = u - v
        else:
            v = v - u

    d = g*v
    return d

def extended_nod(a, b):
    if not(b <= a and b >0):
        raise ValueError("Числа a,b не удовлетворяют: 0<b<=a")
    if not(a.is_integer() and b.is_integer()):
        raise ValueError("Числа a,b должны быть целыми") 
    
    r0, r1 = a, b
    x0, x1 = 1, 0
    y0, y1 = 0, 1
    i = 1
    d = 1
    while True:
        rem = r0%r1
        q = r0//r1
        if rem == 0:
            d = r1
            x = x1
            y = y1
            break
        else:
            x0, x1 = x1, x0 - q*x1
            y0, y1 = y1, y0 - q*y1
        i+=1
    return d

def extended_bin_nod(a, b):
    if not(b <= a and b >0):
        raise ValueError("Числа a,b не удовлетворяют: 0<b<=a")
    if not(a.is_integer() and b.is_integer()):
        raise ValueError("Числа a,b должны быть целыми") 
    
    g = 1
    while a%2==0 and b%2==0:
        a, b = a//2, b//2
        g = 2*g
    u, v = a, b
    A, B, C, D = 1, 0, 0, 1
    while u!=0:
        while u % 2 == 0:
            u//=2
            if A%2==0 and B%2==0:
                A//=2
                B//=2
            else:
                A = (A+b)/2
                B = (B-a)/2
        while v % 2 == 0:
            v//=2
            if C%2==0 and D%2==0:
                C//=2
                D//=2
            else:
                C = (C+b)/2
                D = (D-a)/2
        if u>=v:
            u = u - v
            A = A - C
            B = B - D
        else:
            v = v - u
            C = C - A
            D = D - B 

    d = g*v
    return d



if __name__ == "__main__":

    print(nod(30,15))

    print(bin_nod(30, 15))

    print(extended_nod(30, 15))

    print(extended_bin_nod(30, 15))

