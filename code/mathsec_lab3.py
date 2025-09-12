# Шифрование гаммированием

import math

def gamma_cypher(text, gamma, mod=33):
    russianAlphabet = list('абвгдежзийклмнопрстуфхцчшщьыъэюя')
    text = [c.lower() for c in text if c.isalpha()]
    gamma_num = [russianAlphabet.index(c)+1 for c in gamma]*(math.ceil(len(text)/len(gamma)))
    cyphered_text = ""

    for a, b in zip(text, gamma_num):
        new_c = (russianAlphabet.index(a)+1) + b%mod
        print(new_c)
        cyphered_text += russianAlphabet[new_c-1]

    return cyphered_text

if __name__ == "__main__":
    text = "приказ"
    gamma = "гамма"
    cyphered_text = gamma_cypher(text, gamma)
    print(cyphered_text)