def сaesar_cipher(text, k):
    russianAlphabet = 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
    ciphered_text = []
    
    for symbol in text:
        if symbol.lower() in russianAlphabet:
            new_index = (russianAlphabet.index(symbol.lower())+k)%33
            if symbol.isupper():
                ciphered_text.append(russianAlphabet[new_index].upper())
            else:
                ciphered_text.append(russianAlphabet[new_index])
        else:
            ciphered_text.append(symbol)
        
    return "".join(ciphered_text)

def atbash_cipher(text):
    a = ord('а')
    ya = ord('я')
    ciphered_text = []
    for symbol in text:
        ascii_symbol = ord(symbol.lower())
        if a<= ascii_symbol <=ya:
            new_letter = chr(ya - ascii_symbol + a)
            print(new_letter)
            if symbol.isupper():
                ciphered_text.append(new_letter.upper())
            else:
                ciphered_text.append(new_letter)
        else:
            ciphered_text.append(symbol)
        
    return "".join(ciphered_text)


if __name__ == "__main__":
    text = "Привет, мир!"
    k = 3
    ciphered_text = сaesar_cipher(text, k)
    print(ciphered_text)
    ciphered_text = atbash_cipher(text)
    print(ciphered_text)

    print(10**20%107)
    print(pow(10, 20, 107))