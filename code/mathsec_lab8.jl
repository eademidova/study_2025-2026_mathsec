function zero_extend(u::Vector{Int}, b::Int)
    return vcat(zeros(Int, b - length(u)), u)
end

function add(u_int::Int, v_int::Int, n::Int, b::Int)
    u = [parse(Int, string(c)) for c in string(u_int)]
    v = [parse(Int, string(c)) for c in string(v_int)]
    
    if length(u) < b
        u = zero_extend(u, n)
    end
    if length(v) < b
        v = zero_extend(v, n)
    end
    
    k = 0
    w = String[]
    for j in n:-1:1
        sum_val = u[j] + v[j] + k
        w = [string(sum_val % b); w]
        k = div(sum_val, b)
        if j == 1 && k != 0
            w = [string(k); w]
        end
    end
    return parse(Int, join(w))
end

function sub(u_int::Int, v_int::Int, n::Int, b::Int)
    u = [parse(Int, string(c)) for c in string(u_int)]
    v = [parse(Int, string(c)) for c in string(v_int)]
    if length(u) < n
        u = zero_extend(u, n)
    end
    if length(v) < n
        v = zero_extend(v, n)
    end
    k = 0
    w = String[]
    for j in n:-1:1
        diff_val = u[j] - v[j] + k
        if diff_val < 0
            digit = diff_val + b
            k = -1
        else
            digit = diff_val
            k = 0
        end
        w = [string(digit); w]
    end
    start_index = 1
    while start_index <= length(w) && w[start_index] == "0"
        start_index += 1
    end
    if start_index > length(w)
        return 0
    else
        return parse(Int, join(w[start_index:end]))
    end
end

function mul(u_int::Int, v_int::Int, b::Int)
    u = [parse(Int, string(c)) for c in string(u_int)]
    v = [parse(Int, string(c)) for c in string(v_int)]
    
    if length(u) < length(v)
        u, v = v, u
    end
    
    m = length(v)
    n = length(u)
    w = zeros(Int, m + n)
    
    for j in m:-1:1
        if v[j] == 0
            continue
        else
            i = n
            k = 0
            while i >= 1
                t = u[i] * v[j] + w[i + j] + k
                w[i + j] = t % b
                k = div(t, b)
                i -= 1
            end
            w[j] = k
        end
    end
    
    # Преобразуем массив в число, пропуская ведущие нули
    start_index = 1
    while start_index <= length(w) && w[start_index] == 0
        start_index += 1
    end
    
    if start_index > length(w)
        return 0
    else
        return parse(Int, join(string.(w[start_index:end])))
    end
end

function mul_fast(u_int::Int, v_int::Int, b::Int)
    u = [parse(Int, string(c)) for c in string(u_int)]
    v = [parse(Int, string(c)) for c in string(v_int)]
    
    if length(u) < length(v)
        u, v = v, u
    end
    
    m = length(v)
    n = length(u)
    w = zeros(Int, m + n)
    
    for s in 0:(m + n - 1)
        t = 0
        for i in max(0, s - m + 1):min(s, n - 1)
            j = s - i
            if j < m
                t += u[n - i] * v[m - j]
            end
        end
        
        w[m + n - s] += t % b
        if s < m + n - 1
            w[m + n - 1 - s] += div(t, b)
        end
    end
    
    return w
end

function division(u::Int, v::Int, b::Int)
    if v == 0
        throw(DomainError("Деление на ноль!"))
    end
    if u < v
        return 0, u
    end
    u_digits = [parse(Int, string(c)) for c in string(u)]
    v_digits = [parse(Int, string(c)) for c in string(v)]
    n = length(v_digits)
    t = length(u_digits)
    q = zeros(Int, t - n + 1)
    current_dividend = 0
    for i in 1:t
        current_dividend = current_dividend * b + u_digits[i]
        digit = 0
        while current_dividend >= v
            current_dividend -= v
            digit += 1
        end
        if i >= n
            q[i - n + 1] = digit
        end
        if i < t
            current_dividend = current_dividend * b
        end
    end
    quotient = parse(Int, join(string.(q)))
    remainder = current_dividend
    return quotient, remainder
end
# Тестирование функций
if abspath(PROGRAM_FILE) == @__FILE__
    res_add = add(9, 11, 2, 10)
    println("add(9, 11, 2, 10) = ", res_add)
    
    res_sub = sub(11, 9, 2, 10)
    println("sub(11, 9, 2, 10) = ", res_sub)
    
    res_mul = mul(33, 9, 10)
    println("mul(33, 9, 10) = ", res_mul)
    
    res_mul_fast = mul_fast(33, 9, 10)
    println("mul_fast(33, 9, 10) = ", res_mul_fast)
    
    res_div = division(33, 3, 10)
    println("div(33, 3, 10) = ", res_div)
end