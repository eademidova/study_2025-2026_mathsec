using Random

function test_ferma(n)
    if n < 5
        throw(ArgumentError("n must be >= 5"))
    end
    a = rand(2:(n-2))
    r = powermod(a, n-1, n)
    if r == 1
        println("Число $n, вероятно, простое")
    else
        println("Число $n составное")
    end
end

function jacobi_symbol(n, a)
    if n < 3
        throw(ArgumentError("n must be >= 3"))
    end
    if !(a >= 0 && a < n)
        throw(ArgumentError("a=$a must be >=0 and <$n"))
    end
    
    g = 1
    a_current = a
    n_current = n
    
    while true
        if a_current == 0
            return 0
        end
        if a_current == 1
            return g
        end
        
        k = 0
        a1 = a_current
        s = 1
        
        # Выносим степени двойки
        while a1 % 2 == 0
            a1 ÷= 2
            k += 1
        end

        if k % 2 == 0
            s = 1
        else
            if abs(n_current) % 8 == 1
                s = 1
            elseif abs(n_current) % 8 == 3
                s = -1
            end
        end
        
        if a1 == 1
            return g * s
        end
        
        if n_current % 4 == 3 && a1 % 4 == 3
            s = -s
        end
        
        # Обновляем значения для следующей итерации
        a_current = n_current % a1
        n_current = a1
        g = g * s
    end
end

function solovei_shtrassen(n)
    if n < 5
        throw(ArgumentError("n must be >= 5"))
    end
    
    a = rand(2:(n-2))
    jacobi = jacobi_symbol(n, a)
    
    if jacobi == 0
        println("Число $n, вероятно, простое")
        return
    end
    
    exponent = (n - 1) ÷ 2
    r = powermod(a, exponent, n)
    
    if r == (jacobi % n)
        println("Число $n, вероятно, простое")
        return
    end
    
    println("Число $n составное")
end

function miller_rabin(n)
    if n < 5
        throw(ArgumentError("n must be >= 5"))
    end
    
    r = n - 1
    s = 0
    while r % 2 == 0
        r ÷= 2
        s += 1
    end

    a = rand(2:(n-2))
    y = powermod(a, r, n)
    
    if y != 1 && y != n-1
        j = 1
        while j < s && y != n-1
            y = powermod(y, 2, n)
            if y == 1
                println("Число $n составное")
                return
            end
            j += 1
        end
        
        if y != n-1
            println("Число $n составное")
            return
        end
    end
    
    println("Число $n, вероятно, простое")
end

# Тестирование функций
println("Тест Ферма:")
test_ferma(17)
test_ferma(21)

println("\nТест Соловея-Штрассена:")
solovei_shtrassen(17)
solovei_shtrassen(21)

println("\nТест Миллера-Рабина:")
miller_rabin(17)
miller_rabin(21)