# Cadena de entrada a analizar
entrada = "int total = 45 = 5;"

palabras_reservadas = {"int"}

tokens_simples = {
    "=": "OPERADOR_ASIGNACION",
    "+": "OPERADOR_SUMA",
    "*": "OPERADOR_MULTIPLICACION",
    ";": "DELIMITADOR"
}

tokens = []
i = 0

while i < len(entrada):
    caracter = entrada[i]

    # Ignorar espacios
    if caracter.isspace():
        i += 1
        continue

    # Identificadores o palabras reservadas
    if caracter.isalpha():
        lexema = ""
        while i < len(entrada) and (entrada[i].isalnum() or entrada[i] == "_"):
            lexema += entrada[i]
            i += 1

        if lexema in palabras_reservadas:
            tokens.append(("PALABRA_RESERVADA", lexema))
        else:
            tokens.append(("IDENTIFICADOR", lexema))
        continue

    # Números enteros
    if caracter.isdigit():
        lexema = ""
        while i < len(entrada) and entrada[i].isdigit():
            lexema += entrada[i]
            i += 1

        tokens.append(("NUMERO_ENTERO", lexema))
        continue

    # Operadores y delimitadores simples
    if caracter in tokens_simples:
        tokens.append((tokens_simples[caracter], caracter))
        i += 1
        continue

    # Error léxico
    print(f"Error léxico: carácter no reconocido '{caracter}'")
    i += 1

for token in tokens:
    print(token)