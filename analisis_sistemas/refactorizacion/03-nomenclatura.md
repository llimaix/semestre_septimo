# Definición de nomenclatura de código en Java de escritorio

La nomenclatura de código es el conjunto de reglas utilizadas para asignar nombres a los elementos del sistema. Su propósito es mantener uniformidad, facilitar lectura y permitir que el proyecto sea entendible para cualquier integrante del equipo.

## Reglas de nomenclatura

### Proyecto
Debe tener un nombre descriptivo, sin espacios y relacionado con la función del sistema.  
**Ejemplo:** `SistemaReclutamiento`

### Paquete
Debe escribirse en minúsculas y organizarse según responsabilidad o módulo.  
**Ejemplo:** `com.empresa.reclutamiento.modelo`

### Clases
Deben escribirse en PascalCase y representar una entidad o responsabilidad específica.  
**Ejemplo:** `Candidato`, `PerfilLaboral`, `VentanaPrincipal`

### Métodos
Deben escribirse en camelCase y comenzar preferiblemente con un verbo.  
**Ejemplo:** `guardarCandidato()`, `calcularSalario()`, `mostrarResultados()`

### Variables
Deben escribirse en camelCase y tener nombres claros.  
**Ejemplo:** `nombreCompleto`, `salarioEsperado`, `fechaEntrevista`

### Parámetros
Deben escribirse en camelCase y describir claramente el dato recibido.  
**Ejemplo:** `nombrePerfil`, `correoElectronico`, `salarioBase`

### Constantes
Deben escribirse en mayúsculas y separarse con guion bajo.  
**Ejemplo:** `SALARIO_MINIMO`, `MAX_CANDIDATOS`