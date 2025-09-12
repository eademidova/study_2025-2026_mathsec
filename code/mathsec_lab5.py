import random

def test_ferma(n):
    if n < 5:
        raise ValueError("n must be >= 5")
    a = random.randrange(2, n-2)
    r = a**(n-1)%n
    if r == 1:
        print(f"Число {n}, вероятно, простое")
    else:
        print(f"Число {n} составное")

def jacobi_symbol(n, a):
    if n < 3:
        raise ValueError("n must be >= 3")
    if not(a>=0 and a<n):
        raise ValueError(f"a={a} must be >=0 and <{n}")
    
    g=1
    while True:
        if a==0:
            return 0
        if a==1:
            return g
        
        k = 0
        a1 = a
        s = 1
        while a1 % 2 == 0:
            a1 //= 2
            k += 1

        if k%2==0:
            s=1
        else:  
            if abs(n)%8 == 1:
                s = 1
            if abs(n)%8 == 3:
                s = -1
        if a1==1:
            return g*s
        if n%4==3 and a1%4==3:
            s = -s
        a = n%a1
        n=a1
        g=g*s
    
def solovei_shtrassen(n):

    if n < 5:
        raise ValueError("n must be >= 5")
    
    a = random.randrange(2, n - 2)

    jacobi = jacobi_symbol(n, a)
    if jacobi == 0:
        print(f"Число {n}, вероятно, простое")
        return
    exponent = (n - 1) // 2
    r = pow(a, exponent, n)

    if r == (jacobi % n):
        print(f"Число {n}, вероятно, простое")
        return

    print(f"Число {n} составное")

def miller_rabin(n):
    if n < 5:
        raise ValueError("n must be >= 5")
    r = n-1
    s = 0
    while (r)%2==0:
        r//=2
        s+=1

    a = random.randrange(2, n - 2)
    y = pow(a, r, n)
    if y!=1 and y!=n-1:
        j = 1
        while j<s and y!=n-1:
            y = pow(y, 2, n)
            if y==1:
                print(f"Число {n} составное")
                return
            j+=1
        if y!=n-1:
            print(f"Число {n} составное")
            return
    print(f"Число {n}, вероятно, простое")


test_ferma(17)
solovei_shtrassen(17)
miller_rabin(17)


test_ferma(21)
solovei_shtrassen(21)
miller_rabin(21)