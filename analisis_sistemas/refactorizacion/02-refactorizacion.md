# Definición de técnicas para refactorizar código

La refactorización es el proceso de mejorar la estructura interna del código sin cambiar su funcionamiento. Su objetivo es hacer que el sistema sea más claro, reutilizable y fácil de mantener.

## Técnicas básicas de refactorización

### Extraer método
Consiste en mover un bloque de código a un método independiente con un nombre claro.  
**Uso:** mejora la lectura y divide responsabilidades.

### Renombrar elementos
Consiste en cambiar nombres poco claros por nombres descriptivos en clases, métodos o variables.  
**Uso:** facilita la comprensión del código.

### Eliminar código duplicado
Consiste en unificar lógica repetida en un solo método o componente reutilizable.  
**Uso:** reduce errores y simplifica mantenimiento.

### Dividir métodos largos
Consiste en separar métodos que hacen muchas tareas en varios métodos pequeños.  
**Uso:** mejora orden y pruebas.

### Reemplazar valores fijos por constantes
Consiste en sustituir números o textos escritos directamente por constantes con nombre.  
**Uso:** mejora claridad y facilita cambios.

### Encapsular atributos
Consiste en restringir el acceso directo a los atributos de una clase.  
**Uso:** protege la información y mejora control interno.

### Eliminar código muerto
Consiste en borrar variables, métodos o clases que ya no se utilizan.  
**Uso:** mantiene limpio el proyecto.

### Simplificar condicionales
Consiste en reducir estructuras complejas de decisión.  
**Uso:** mejora legibilidad y disminuye errores lógicos.