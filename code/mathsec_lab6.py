def nod(a: int, b: int):
    if b < a:
        a, b = b, a
    r0 = a
    r1 = b
    if a == 0:
        return 1
    while True:
        rem = r0%r1
        if rem == 0:
            return r1
        r0 = r1
        r1 = rem

def pollard(n, c, func_str):
    a = c
    b = c
    func = eval(func_str)

    while True:

        a = func(a) % n
        b = (func(func(b) % n) % n)

        d = nod(a-b, n)
        print(a, b)

        if d > 1 and d < n:
            p = d
            return p
        if d == n:
            print("Делитель не найден")
            return




if __name__ == "__main__":
    func_str = "lambda x: x**2 + 5"
    res = pollard(n=1359331, c=1, func_str=func_str)
    print(res)