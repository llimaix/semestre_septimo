reservadas = {"if", "else", "while", "int", "float"}
operadores_simples = {"+", "-", "*", "/", "=", "<", ">"}
simbolos = {"(", ")", "{", "}", ";", ","}

def analizador_lexico(cadena):
    tokens = []
    i = 0

    while i < len(cadena):
        c = cadena[i]

        # Ignorar espacios
        if c.isspace():
            i += 1
            continue

        # Identificadores o palabras reservadas
        if c.isalpha() or c == "_":
            lexema = ""
            while i < len(cadena) and (cadena[i].isalnum() or cadena[i] == "_"):
                lexema += cadena[i]
                i += 1

            if lexema in reservadas:
                tokens.append((lexema, "Palabra reservada"))
            else:
                tokens.append((lexema, "Identificador"))
            continue

        # Números enteros o decimales simples
        if c.isdigit():
            lexema = ""
            punto = False

            while i < len(cadena) and (cadena[i].isdigit() or (cadena[i] == "." and not punto)):
                if cadena[i] == ".":
                    punto = True
                lexema += cadena[i]
                i += 1

            tokens.append((lexema, "Número"))
            continue

        # Operadores dobles
        if i + 1 < len(cadena) and cadena[i:i+2] == "==":
            tokens.append(("==", "Operador"))
            i += 2
            continue

        # Operadores simples
        if c in operadores_simples:
            tokens.append((c, "Operador"))
            i += 1
            continue

        # Símbolos especiales
        if c in simbolos:
            tokens.append((c, "Símbolo especial"))
            i += 1
            continue

        # Error léxico
        tokens.append((c, "Error léxico"))
        i += 1

    return tokens


# Programa principal
cadena = input("Ingrese una cadena: ")
resultado = analizador_lexico(cadena)

print("\nTabla de tokens:")
print("{:<15} {:<20}".format("Lexema", "Tipo"))
print("-" * 35)

for lexema, tipo in resultado:
    print("{:<15} {:<20}".format(lexema, tipo))