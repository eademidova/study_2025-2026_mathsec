function gamma_cypher(text, gamma; mod=33)
    russian_alphabet = collect("абвгдежзийклмнопрстуфхцчшщьыъэюя")
    
    # Фильтруем текст, оставляя только буквы и приводим к нижнему регистру
    filtered_text = [c for c in lowercase(text) if c in russian_alphabet]
    
    # Преобразуем гамму в числовые значения
    gamma_nums = [findfirst(==(c), russian_alphabet) for c in gamma]
    
    # Создаем повторяющуюся гамму нужной длины
    repeated_gamma = repeat(gamma_nums, ceil(Int, length(filtered_text) / length(gamma_nums)))
    
    cyphered_text = ""
    
    for (a, b) in zip(filtered_text, repeated_gamma)
        # Находим индекс буквы в алфавите
        char_index = findfirst(==(a), russian_alphabet)
        # Вычисляем новый индекс
        new_index = (char_index + b) % mod
        if new_index == 0
            new_index = mod
        end
        # Добавляем соответствующую букву
        cyphered_text *= russian_alphabet[new_index]
    end
    
    return cyphered_text
end

# Основная программа
function main()
    text = "приказ"
    gamma = "гамма"
    cyphered_text = gamma_cypher(text, gamma)
    println("Исходный текст: ", text)
    println("Гамма: ", gamma)
    println("Зашифрованный текст: ", cyphered_text)
end

# Запуск программы
main()