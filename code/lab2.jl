using Random
using LinearAlgebra

# Функция для поворота матрицы на 90 градусов
function rot90(matrix, k=1)
    for _ in 1:k
        matrix = reverse(matrix, dims=2)
        matrix = permutedims(matrix, (2, 1))
    end
    return matrix
end

function route_cipher(text, password)
    words = split(text)
    letters = collect(join(words))
    len_password = length(password)
    order = sort(collect(enumerate(collect(password))), by=x -> x[2])
    
    while length(letters) % len_password != 0
        push!(letters, rand('а':'я'))
    end
    
    num_rows = length(letters) ÷ len_password
    route_table = reshape(letters, (len_password, num_rows))
    
    ciphered_text = join([join(route_table[ind[1], :]) for ind in order])
    return ciphered_text
end

function grid_cipher(text, password=nothing)
    # Очищаем текст
    text = lowercase(filter(c -> isletter(c), text))
    letters = collect(text)
    
    # Определяем размер решётки
    n = ceil(Int, sqrt(length(letters)))
    if n % 2 != 0
        n += 1
    end
    
    # Дополняем текст случайными буквами
    while length(letters) < n * n
        push!(letters, rand('а':'я'))
    end
    
    k = n ÷ 2
    
    # Создаём базовый квадрат
    square_base = reshape(1:k^2, (k, k))
    
    # Создаём повёрнутые квадраты
    square1 = copy(square_base)
    square2 = rot90(square_base)
    square3 = rot90(square_base, 2)
    square4 = rot90(square_base, 3)
    
    # Собираем полную решётку
    top = vcat(square1, square2)
    bottom = vcat(square4, square3)
    grid = hcat(top, bottom)
    
    # Создаём маску прорезей
    mask = ones(Int, size(grid))
    
    # Циклически создаём прорези
    for number in 1:k^2+1
        quadrant_order = (number - 1) % 4
        
        if quadrant_order == 0
            quadrant = grid[1:k, 1:k]
            indices = findall(x -> x == number, quadrant)
            if !isempty(indices)
                i, j = indices[1].I
                mask[i, j] = 0
            end
            
        elseif quadrant_order == 1
            quadrant = grid[1:k, k+1:end]
            indices = findall(x -> x == number, quadrant)
            if !isempty(indices)
                i, j = indices[1].I
                mask[i, j + k] = 0
            end
            
        elseif quadrant_order == 2
            quadrant = grid[k+1:end, k+1:end]
            indices = findall(x -> x == number, quadrant)
            if !isempty(indices)
                i, j = indices[1].I
                mask[i + k, j + k] = 0
            end
            
        elseif quadrant_order == 3
            quadrant = grid[k+1:end, 1:k]
            indices = findall(x -> x == number, quadrant)
            if !isempty(indices)
                i, j = indices[1].I
                mask[i + k, j] = 0
            end
        end
    end
    
    # Создаём матрицу для шифротекста
    matrix = fill(' ', n, n)
    text_index = 1
    
    # Записываем текст через решётку с поворотами
    for rotation in 0:3
        # Поворачиваем маску
        rotated_mask = rot90(mask, rotation)
        
        # Записываем символы в позиции прорезей
        for i in 1:n
            for j in 1:n
                if rotated_mask[i, j] == 0 && text_index <= length(letters)
                    matrix[i, j] = letters[text_index]
                    text_index += 1
                end
            end
        end
    end
    
    order = sort(collect(enumerate(collect(password))), by=x -> x[2])
    
    # Формируем зашифрованный текст из строк матрицы в отсортированном порядке
    ciphered_text = [join(matrix[ind[1], :]) for ind in order]
    
    return join(ciphered_text)
end

function vizhener_cipher(text, password)
    russianAlphabet = collect("абвгдежзийклмнопрстуфхцчшщьыэюя")
    
    # Создаём таблицу Виженера
    table = Matrix{Char}(undef, length(russianAlphabet), length(russianAlphabet))
    for i in 1:length(russianAlphabet)
        for j in 1:length(russianAlphabet)
            idx = (i + j - 2) % length(russianAlphabet) + 1
            table[i, j] = russianAlphabet[idx]
        end
    end
    
    # Получаем сдвиги для пароля
    shift = [findfirst(==(letter), russianAlphabet) for letter in collect(password)]
    
    # Очищаем текст
    text = lowercase(filter(c -> isletter(c) && c ∈ 'а':'я', text))
    ciphered_text = Char[]
    count = 1
    
    for letter in text
        ind1 = findfirst(==(letter), russianAlphabet)
        ind2 = shift[(count - 1) % length(shift) + 1]
        count += 1
        push!(ciphered_text, table[ind1, ind2])
    end
    
    return join(ciphered_text)
end

# Тестирование функций
function main()
    println("Route cipher:")
    text = "нельзя недооценивать противника"
    password = "пароль"
    ciphered_text = route_cipher(text, password)
    println("Original: ", text)
    println("Encrypted: ", ciphered_text)
    println()

    println("Grid cipher:")
    text = "договор подписали"
    password = "шифр"
    ciphered_text = grid_cipher(text, password)
    println("Original: ", text)
    println("Encrypted: ", ciphered_text)
    println()

    println("Vizhener cipher:")
    text = "криптография серьезная наука"
    password = "математика"
    ciphered_text = vizhener_cipher(text, password)
    println("Original: ", text)
    println("Encrypted: ", ciphered_text)
end

main()