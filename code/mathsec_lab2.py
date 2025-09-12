import random
import numpy as np 
import math

def route_cipher(text, password):
    words = [list(word) for word in text.split()]
    letters = [symbol for word in words for symbol in word]
    len_password = len(password)
    order = sorted(list(enumerate(list(password))), key=lambda x: x[1])

    while len(letters)%len(password) != 0:
        letters.append(chr(random.randrange(ord('а'), ord('я'))))

    route_table = np.array([letters[j:j+len_password] for j in range(0, len(text)-1, len_password)]).T
    ciphered_text = ["".join(route_table[ind[0]]) for ind in order]

    return "".join(ciphered_text)

def grid_cipher(text, password=None):
    """
    Шифрование текста с помощью решётки Кардано
    с циклическим созданием прорезей по квадрантам
    """
    # Очищаем текст
    text = ''.join([c.lower() for c in text if c.isalpha()])
    letters = list(text)
    
    # Определяем размер решётки
    n = math.ceil(math.sqrt(len(letters)))
    if n % 2 != 0:
        n += 1
    
    # Дополняем текст случайными буквами
    while len(letters) < n * n:
        letters.append(chr(random.randrange(ord('а'), ord('я'))))
    
    k = n // 2
    
    # Собираем решётку
    square_base = np.array([[i + j for i in range(k)] for j in range(1, k**2 + 1, k)])
    
    square1 = square_base.copy() 
    square2 = np.rot90(square_base)
    square3 = np.rot90(square_base, 2) 
    square4 = np.rot90(square_base, 3)

    top = np.vstack([square1, square2])
    bottom = np.vstack([square4, square3])
    grid = np.hstack([top, bottom])
    
    # Создаём маску прорезей (заменяем числа на 0 в циклическом порядке)
    mask = np.ones_like(grid, dtype=int)  # Изначально все ячейки закрыты (1)
    
    # Циклически заменяем числа от 1 до k² на 0 (прорези)
    for number in range(1, k**2 + 1):
        # Определяем в каком квадранте искать текущее число
        quadrant_order = (number - 1) % 4
        
        if quadrant_order == 0:  
            quadrant = grid[:k, :k]
            indices = np.where(quadrant == number)
            if len(indices[0]) > 0:
                i, j = indices[0][0], indices[1][0]
                mask[i, j] = 0 
                
        elif quadrant_order == 1: 
            quadrant = grid[:k, k:]
            indices = np.where(quadrant == number)
            if len(indices[0]) > 0:
                i, j = indices[0][0], indices[1][0]
                mask[i, j + k] = 0
                
        elif quadrant_order == 2:
            quadrant = grid[k:, k:]
            indices = np.where(quadrant == number)
            if len(indices[0]) > 0:
                i, j = indices[0][0], indices[1][0]
                mask[i + k, j + k] = 0
                
        elif quadrant_order == 3:
            quadrant = grid[k:, :k]
            indices = np.where(quadrant == number)
            if len(indices[0]) > 0:
                i, j = indices[0][0], indices[1][0]
                mask[i + k, j] = 0
    
    # Создаём матрицу для шифротекста
    matrix = np.full((n, n), ' ', dtype='U1')
    text_index = 0
    
    # Записываем текст через решётку с поворотами
    for rotation in range(4):
        # Поворачиваем маску
        rotated_mask = np.rot90(mask, rotation)
        
        # Записываем символы в позиции прорезей
        for i in range(n):
            for j in range(n):
                if rotated_mask[i, j] == 0:  # Прорезь
                    if text_index < len(letters):
                        matrix[i, j] = letters[text_index]
                        text_index += 1

    order = sorted(list(enumerate(list(password))), key=lambda x: x[1])
    
    ciphered_text = ["".join(matrix[ind[0]]) for ind in order]
    return "".join(ciphered_text)

def vizhener_cipher(text, password):
    russianAlphabet = list('абвгдежзийклмнопрстуфхцчшщьыэюя')
    russianAlphabet = list('abcdefghijklmnopqrstuvwxyz')
    table = [[russianAlphabet[(i+j)%len(russianAlphabet)] for i in range(len(russianAlphabet))] for j in range(len(russianAlphabet))]
    shift = [russianAlphabet.index(letter) for letter in password]
    
    text = ''.join([c.lower() for c in text if c.isalpha()])
    ciphered_text = ""
    count = 0
    for letter in text:
        ind1 = russianAlphabet.index(letter)
        ind2 = shift[count%len(password)]
        count+=1
        ciphered_text+=table[ind1][ind2]
    return ciphered_text
    

if __name__ == "__main__":
    text = "нельзя недооценивать противника"
    password = "пароль"

    ciphered_text = route_cipher(text, password)
    print(ciphered_text)

    text = "договор подписали"
    password = "шифр"

    ciphered_text = grid_cipher(text, password)
    print(ciphered_text)

    text = "beautiful sunny day"
    password = "master"
    ciphered_text = vizhener_cipher(text,password)
    print(ciphered_text)