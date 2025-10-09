# Функция расширенного алгоритма Евклида
function ext_euclid(a::Int, b::Int)
    if b == 0
        return a, 1, 0
    else
        d, xx, yy = ext_euclid(b, a % b)
        x = yy
        y = xx - div(a, b) * yy
        return d, x, y
    end
end

# Функция нахождения обратного элемента
function inverse(a::Int, n::Int)
    d, x, y = ext_euclid(a, n)
    if d != 1
        error("Обратного элемента не существует")
    end
    return mod(x, n)
end

# Функция xab для алгоритма Полларда
function xab(x::Int, a::Int, b::Int, xxx::Tuple)
    (G, H, P, Q) = xxx
    sub = x % 3
    
    if sub == 0
        x = mod(x * G, P)
        a = mod(a + 1, Q)
    elseif sub == 1
        x = mod(x * H, P)
        b = mod(b + 1, Q)
    elseif sub == 2
        x = mod(x * x, P)
        a = mod(a * 2, Q)
        b = mod(b * 2, Q)
    end
    
    return x, a, b
end

# Реализация алгоритма Полларда
function pollard(G::Int, H::Int, P::Int)
    Q = div(P - 1, 2)
    
    x = mod(G * H, P)
    a = 1
    b = 1
    
    X = x
    A = a
    B = b
    
    for i in 1:P
        x, a, b = xab(x, a, b, (G, H, P, Q))
        X, A, B = xab(X, A, B, (G, H, P, Q))
        X, A, B = xab(X, A, B, (G, H, P, Q))
        
        if x == X
            break
        end
    end
    
    nom = mod(A - a, Q)
    denom = mod(b - B, Q)
    
    if denom == 0
        error("Деление на ноль")
    end
    
    res = mod(inverse(denom, Q) * nom, Q)
    
    if verify(G, H, P, res)
        return res
    else
        return mod(res + Q, 53)
    end
end

# Функция проверки результата
function verify(g::Int, h::Int, p::Int, x::Int)
    return mod(g^x, p) == h
end

# Тестирование
args = (10, 64, 107)
res = pollard(args...)
println("$(args) : $(res)")
