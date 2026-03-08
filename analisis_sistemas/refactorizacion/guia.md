# Guía inicial para comenzar un proyecto de aplicación Java de escritorio
## Técnicas de refactorización y nomenclatura de código

## 1. Objetivo
Definir lineamientos técnicos básicos para desarrollar una aplicación Java de escritorio con código claro, mantenible y ordenado desde el inicio del proyecto.

---

## 2. Alcance
Estas indicaciones aplican para:
- Nombre del proyecto
- Nombre de paquetes
- Nombre de clases
- Nombre de métodos
- Nombre de variables
- Nombre de parámetros
- Uso de técnicas básicas de refactorización durante el desarrollo

---

## 3. Lineamientos de nomenclatura

### 3.1 Nombre del proyecto
Debe ser descriptivo, sin espacios, y representar la función principal del sistema.

**Formato recomendado:** PascalCase

**Ejemplos:**
- `SistemaReclutamiento`
- `ControlPersonalDesktop`
- `GestionContratacionApp`

**Indicación:**  
Evitar nombres genéricos como `ProyectoJava`, `Sistema1` o `AppFinal`.

---

### 3.2 Nombre de paquetes
Los paquetes deben escribirse en minúsculas y organizarse por responsabilidad.

**Formato recomendado:**  
`com.empresa.modulo`

**Ejemplos:**
- `com.empresa.reclutamiento`
- `com.empresa.reclutamiento.vista`
- `com.empresa.reclutamiento.modelo`
- `com.empresa.reclutamiento.controlador`

**Indicación:**  
No usar mayúsculas, espacios ni nombres ambiguos como `Paquete1` o `UtilsGeneral` si no está justificado.

---

### 3.3 Nombre de clases
Las clases deben usar nombres sustantivos y escribirse en PascalCase.

**Formato recomendado:** PascalCase

**Ejemplos:**
- `Candidato`
- `PerfilLaboral`
- `RangoSalarial`
- `VentanaPrincipal`
- `CandidatoController`

**Indicación:**  
Cada clase debe representar una sola entidad o responsabilidad principal.

---

### 3.4 Nombre de métodos
Los métodos deben escribirse en camelCase y comenzar preferiblemente con un verbo.

**Formato recomendado:** camelCase

**Ejemplos:**
- `guardarCandidato()`
- `buscarPerfil()`
- `calcularSalario()`
- `mostrarResultados()`
- `registrarEntrevista()`

**Indicación:**  
El nombre del método debe reflejar exactamente la acción que realiza.

---

### 3.5 Nombre de variables
Las variables deben escribirse en camelCase y describir claramente su propósito.

**Formato recomendado:** camelCase

**Ejemplos:**
- `nombreCompleto`
- `salarioEsperado`
- `fechaEntrevista`
- `resultadoEvaluacion`
- `cantidadCandidatos`

**Indicación:**  
Evitar nombres poco claros como `x`, `dato`, `valor1`, `obj`.

---

### 3.6 Nombre de parámetros
Los parámetros deben escribirse en camelCase y reflejar el dato que reciben.

**Ejemplos:**
```java
public void guardarCandidato(String nombreCompleto, double salarioEsperado)
public void asignarPerfil(int idCandidato, String nombrePerfil)