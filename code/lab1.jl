function caesar_cipher(text::String, k::Int)
    russianAlphabet = "абвгдеёжзийклмнопрстуфхцчшщъыьэюя"
    ciphered_text = []
    
    for symbol in text
        lower_char = lowercase(string(symbol))[1]
        if occursin(string(lower_char), russianAlphabet)
            alphabet_chars = collect(russianAlphabet)
            index = findfirst(isequal(lower_char), alphabet_chars)
            new_index = mod(index + k - 1, 33) + 1
            
            if isuppercase(symbol)
                push!(ciphered_text, uppercase(alphabet_chars[new_index]))
            else
                push!(ciphered_text, alphabet_chars[new_index])
            end
        else
            push!(ciphered_text, symbol)
        end
    end
    
    return join(ciphered_text)
end

function atbash_cipher(text::String)
    a = Int('а')
    ya = Int('я')
    ciphered_text = []
    
    for symbol in text
        ascii_symbol = Int(lowercase(symbol)[1])
        if a <= ascii_symbol <= ya
            new_letter = Char(ya - ascii_symbol + a)
            if isuppercase(symbol)
                push!(ciphered_text, uppercase(new_letter))
            else
                push!(ciphered_text, new_letter)
            end
        else
            push!(ciphered_text, symbol)
        end
    end
    
    return join(ciphered_text)
end

# Основная программа
function main()
    text = "Привет, мир!"
    k = 3
    ciphered_text_caesar = caesar_cipher(text, k)
    println("Шифр Цезаря (k=$k): $ciphered_text_caesar")
    ciphered_text_atbash = atbash_cipher(text)
    println("Шифр Атбаш: $ciphered_text_atbash")
end

# Вызов основной функции
main()