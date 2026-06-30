# Optimización del Problema de las N-Reinas mediante Algoritmos Genéticos

Proyecto desarrollado como parte de la asignatura **Sistemas Inteligentes (SSII)** del Grado en Ingeniería Informática.

**Autores:** María Ballester Martínez y Lucía Olmos Martínez  
**Fecha de creación:** Octubre de 2024

---

## Descripción

Este proyecto implementa un **Algoritmo Genético (AG)** en C++ diseñado para resolver el clásico problema combinatorio de las **N-Reinas**. 

El objetivo principal es posicionar $N$ reinas en un tablero de ajedrez de $N \times N$ sin que se amenacen entre sí. El motor evolutivo explota el espacio de soluciones mediante operadores de selección por torneo, cruce en un punto y mutación adaptativa para minimizar los jaques concurrentes.

---

## Características

- Representación eficiente del genotipo/cromosoma del tablero.
- **Operador de Cruce:** One-Point Crossover (`ONEP`).
- **Operador de Mutación:** Bit-Flip Mutation (`FLIP`).
- **Mecanismo de Selección:** Selección por Torneo (`TOUR`).
- Pruebas experimentales escalables desde tableros pequeños ($N=3$) hasta configuraciones complejas ($N=80$).
- Automatización de baterías de pruebas mediante scripts de consola.

---

## Tecnologías utilizadas

- C++ (Optimizado para ejecuciones de alto rendimiento)
- Scripting en Batch de Windows (`.bat`) para la automatización de testeo
- Análisis de Complejidad Algorítmica (Temporal y Espacial)

---

## Estructura del proyecto

```bash
N-Reinas/
├── doc/
│   └── ProyectoSSII-P1.pdf
├── ejecutable/
│   └── AG-n_Reinas.exe
├── Casos de Validacion/
│   ├── Casos_Validacion.bat
│   ├── resultado_03.txt
│   ├── resultado_04.txt
│   ├── ...
│   └── resultado_80.txt
└── README.md
```

---

## Parámetros de Configuración del Algoritmo

El ejecutable acepta los siguientes parámetros por línea de comandos:
1. `N`: Número de reinas (tamaño del tablero).
2. `Población`: Tamaño de la población de cromosomas.
3. `Generaciones`: Límite máximo de iteraciones evolutivas.
4. `Selección`: Tipo de selección (ej. `TOUR`).
5. `Cruce`: Tipo de operador de cruce (ej. `ONEP`).
6. `Mutación`: Tipo de operador de mutación (ej. `FLIP`).
7. `ProbCruce`: Probabilidad de cruce (ej. `0.85`).
8. `ProbMutación`: Tasa de mutación aleatoria.

---

## Automatización y Validación

El proyecto incluye el script `Casos_Validacion.bat`, el cual automatiza de forma secuencial la ejecución del algoritmo variando el tamaño del problema ($N$) y las probabilidades de mutación (`0.05`, `0.025`, etc.). Los resultados y la disposición final del tablero se guardan de forma automática en ficheros individuales de resultados dentro del repositorio.

---

## Documentación

En la carpeta `doc/` se incluye la memoria técnica (`ProyectoSSII-P1.pdf`), que detalla:
- Justificación matemática de las heurísticas utilizadas.
- Análisis formal de la complejidad temporal $\mathcal{O}(k \cdot g \cdot n^2)$ y espacial $\mathcal{O}(k \cdot n)$.
- Conclusiones sobre el comportamiento global del algoritmo y las tasas de convergencia.