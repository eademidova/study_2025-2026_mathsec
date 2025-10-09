import math

def zero_extend(u, b):
    return (b-len(u))*[0] + u

def add(u_int, v_int, n, b):
    u = [int(i) for i in list(str(u_int))]
    v = [int(i) for i in list(str(v_int))]
    if len(u) < b:
        u = zero_extend(u, n)
    if len(v) < b:
        v = zero_extend(v, n)
    k = 0
    w = []
    for j in range(n-1, -1, -1):  
        w = [str((u[j] + v[j] + k) % b)] + w
        k = math.floor((u[j] + v[j] + k)/b)
        if j == 0 and k!=0:
            w = [str(k)] + w
    return int("".join(w))

def sub(u_int, v_int, n, b):
    u = [int(i) for i in list(str(u_int))]
    v = [int(i) for i in list(str(v_int))]
    if len(u) < b:
        u = zero_extend(u, n)
    if len(v) < b:
        v = zero_extend(v, n)
    k = 0
    w = []
    for j in range(n-1, -1, -1):  
        w = [str((u[j] - v[j] + k) % b)] + w
        k = math.floor((u[j] - v[j] + k)/b)
        if j == 0 and k!=0:
            w = [str(k)] + w
    return int("".join(w))

def mul(u_int, v_int, b):
    u = [int(i) for i in list(str(u_int))]
    v = [int(i) for i in list(str(v_int))]
    if len(u) < len(v):
        u, v = v, u
    m = len(v)
    n = len(u)
    w = [0]*(m+n)
    for j in range(m-1, -1, -1):  
        if v[j] == 0:
            w = 0 + w
        else:
            i = n-1
            k = 0
            while i >= 0:
                t = (u[i]*v[j] + w[i+j] + k)
                w[i+j+1] = str(t % b)
                k = math.floor(t/b)
                i-=1
            w[j] = str(k)

    return int("".join(w))

def mul_fast(u_int, v_int, b):
    u = [int(i) for i in list(str(u_int))]
    v = [int(i) for i in list(str(v_int))]
    if len(u) < len(v):
        u, v = v, u
    m = len(v)
    n = len(u)
    w = [0]*(m+n)
    for s in range(m+n):
        t = 0
        for i in range(s):
            t = t + u[n-i]*v[m-s+1]
            w[m+n-s] = t%b
            t = math.floor(t/b)
    return w

import math

def mul_fast(u_int, v_int, b):
    u = [int(i) for i in str(u_int)]
    v = [int(i) for i in str(v_int)]
    if len(u) < len(v):
        u, v = v, u
    m = len(v)  
    n = len(u) 
    w = [0] * (m + n)
    for s in range(m + n):
        t = 0 
        for i in range(max(0, s - m + 1), min(s + 1, n)):
            j = s - i
            if j < m:
                t += u[n - 1 - i] * v[m - 1 - j]
        
        w[m + n - 1 - s] += t % b
        if s < m + n - 1:
            w[m + n - 2 - s] += t // b
    
    return w


def div(u, v, b):
    if v == 0:
        raise ValueError("Деление на ноль!")
    if u < v:
        return 0, u
    u_digits = [int(d) for d in str(u)]
    v_digits = [int(d) for d in str(v)]
    n = len(v_digits)
    t = len(u_digits)
    q = [0] * (t - n + 1)
    current_dividend = 0
    for i in range(t):
        current_dividend = current_dividend * b + u_digits[i]
        digit = 0
        while current_dividend >= v:
            current_dividend -= v
            digit += 1
        q[i - (t - n)] = digit
        if i >= n - 1:
            current_dividend = current_dividend * b
    quotient = int(''.join(map(str, q)))
    remainder = current_dividend    
    
    return quotient, remainder
    
if __name__ == "__main__":
    res_add = add(9,11,2,10)
    print(res_add)
    res_sub = sub(11, 9,2,10)
    print(res_sub)
    res_mul = mul(33, 9,10)
    print(res_mul)
    res_mul_fast = mul_fast(33, 9,10)
    print(res_mul_fast)
    res_div = div(33,3,10)
    print(res_div)