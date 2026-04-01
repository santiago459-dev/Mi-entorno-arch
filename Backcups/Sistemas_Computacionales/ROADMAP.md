# Arquitectura de Computadoras

## Matemáticas discretas (solo lo necesario)

1. [x] ~Lógica proposicional~
   - [x] ~Tablas de verdad~
   - [x] ~Conectores lógicos~
   - [x] ~Leyes de De Morgan~
2. [x] ~Conjuntos y relaciones básicas~
3. [x] ~Funciones y relaciones binarias~
4. [x] ~Principios de conteo básicos (binomio, combinaciones, permutaciones)~

## Aritmética modular (aplicada a computadores)

1. [x] ~Congruencias~
2. [-] Operaciones modulares
   - [ ] Suma y resta modular
   - [ ] Multiplicación modular
3. [ ] Aritmética en base 2 (binaria)
   - [ ] Complemento a 1
   - [ ] Complemento a 2
4. [ ] Aplicaciones en arquitectura
   - [ ] Overflow y underflow
   - [ ] Operaciones aritméticas en CPU

## Fundamentos

1. [ ] Historia y evolución de las computadoras
2. [ ] Sistemas de numeración
   - [ ] Binario
   - [ ] Octal
   - [ ] Decimal
   - [ ] Hexadecimal
3. [ ] Álgebra booleana
   - [ ] Operadores lógicos
   - [ ] Tablas de verdad
   - [ ] Simplificación de expresiones
4. [ ] Concepto de hardware y software
5. [ ] Representación de la información
   - [ ] Enteros con signo y sin signo
   - [ ] Punto flotante
   - [ ] Códigos de caracteres (ASCII, Unicode)

## Organización de computadoras

1. [ ] Estructura de un computador
   - [ ] Unidad central de procesamiento (CPU)
   - [ ] Memoria principal
   - [ ] Dispositivos de entrada/salida
   - [ ] Buses
2. [ ] Jerarquía de memoria
   - [ ] Memoria caché
   - [ ] RAM
   - [ ] Memoria secundaria
3. [ ] Ciclo de instrucción
   - [ ] Fetch
   - [ ] Decode
   - [ ] Execute
   - [ ] Write-back
4. [ ] Conjunto de instrucciones (ISA)
   - [ ] Tipos de instrucciones
   - [ ] Modos de direccionamiento

## Arquitectura del procesador

1. [ ] Unidad aritmético-lógica (ALU)
2. [ ] Unidad de control
   - [ ] Cableada
   - [ ] Microprogramada
3. [ ] Registros
   - [ ] Registros de propósito general
   - [ ] Registros especiales (PC, IR, SP, etc.)
4. [ ] Arquitecturas de conjunto de instrucciones
   - [ ] CISC
   - [ ] RISC
   - [ ] EPIC (IA-64)

## Paralelismo y rendimiento

1. [ ] Principio de paralelismo
2. [ ] Pipelining
   - [ ] Riesgos de datos
   - [ ] Riesgos de control
   - [ ] Técnicas de resolución
3. [ ] Ejecución superscalar
4. [ ] Multiprocesadores y multinúcleo
5. [ ] GPU y cómputo paralelo

## Entrada/Salida

1. [ ] Tipos de dispositivos de E/S
2. [ ] Métodos de transferencia
   - [ ] Programada
   - [ ] Interrupciones
   - [ ] DMA (acceso directo a memoria)
3. [ ] Jerarquía de almacenamiento externo
   - [ ] Discos magnéticos
   - [ ] SSD
   - [ ] Sistemas RAID

## Temas avanzados

1. [ ] Arquitecturas Harvard vs. Von Neumann
2. [ ] Computación distribuida
3. [ ] Arquitecturas paralelas
   - [ ] SIMD
   - [ ] MIMD
4. [ ] Virtualización
5. [ ] Procesadores modernos
   - [ ] ARM
   - [ ] x86
   - [ ] RISC-V

---

# Sistemas Operativos

## Fundamentos

1. [ ] Historia y evolución de los sistemas operativos
2. [ ] Concepto de sistema operativo
3. [ ] Funciones principales
   - [ ] Administración de procesos
   - [ ] Administración de memoria
   - [ ] Administración de archivos
   - [ ] Administración de dispositivos de entrada/salida
4. [ ] Estructura de un sistema operativo
   - [ ] Núcleo (kernel)
   - [ ] Llamadas al sistema
   - [ ] Modo usuario vs. modo kernel
5. [ ] Tipos de sistemas operativos
   - [ ] Monotarea vs. multitarea
   - [ ] Monousuario vs. multiusuario
   - [ ] Tiempo compartido
   - [ ] Tiempo real
   - [ ] Distribuidos

## Procesos e hilos

1. [ ] Concepto de proceso
   - [ ] Estados de un proceso
   - [ ] PCB (Process Control Block)
2. [ ] Planificación de procesos
   - [ ] FIFO (First In, First Out)
   - [ ] SJF (Shortest Job First)
   - [ ] Round Robin
   - [ ] Prioridades
3. [ ] Hilos (threads)
   - [ ] Diferencias entre hilos y procesos
   - [ ] Hilos a nivel de usuario vs. hilos a nivel de kernel
4. [ ] Comunicación entre procesos (IPC)
   - [ ] Pipes
   - [ ] Señales
   - [ ] Memoria compartida
   - [ ] Colas de mensajes
   - [ ] Sockets

## Concurrencia y sincronización

1. [ ] Problemas de concurrencia
   - [ ] Condiciones de carrera
   - [ ] Sección crítica
2. [ ] Mecanismos de sincronización
   - [ ] Semáforos
   - [ ] Monitores
   - [ ] Mutex
3. [ ] Problemas clásicos
   - [ ] Productor-consumidor
   - [ ] Lectores-escritores
   - [ ] Filósofos comensales
4. [ ] Interbloqueo (deadlock)
   - [ ] Condiciones necesarias
   - [ ] Prevención
   - [ ] Detección
   - [ ] Recuperación

## Administración de memoria

1. [ ] Memoria principal
   - [ ] Particiones fijas
   - [ ] Particiones variables
2. [ ] Paginación
   - [ ] Tablas de páginas
   - [ ] TLB (Translation Lookaside Buffer)
3. [ ] Segmentación
4. [ ] Memoria virtual
   - [ ] Algoritmos de reemplazo de página
     - [ ] FIFO
     - [ ] LRU (Least Recently Used)
     - [ ] Optimal
5. [ ] Swapping

## Sistemas de archivos

1. [ ] Concepto de sistema de archivos
2. [ ] Organización de archivos
   - [ ] Jerarquía de directorios
   - [ ] Archivos secuenciales
   - [ ] Archivos indexados
3. [ ] Métodos de asignación
   - [ ] Contigua
   - [ ] Encadenada
   - [ ] Indexada
4. [ ] Administración del espacio en disco
   - [ ] Bitmaps
   - [ ] Listas enlazadas
5. [ ] Sistemas de archivos comunes
   - [ ] FAT
   - [ ] NTFS
   - [ ] ext2/ext3/ext4

## Entrada/Salida

1. [ ] Dispositivos de E/S
2. [ ] Controladores de dispositivos
3. [ ] Técnicas de E/S
   - [ ] Programada
   - [ ] Con interrupciones
   - [ ] DMA (acceso directo a memoria)
4. [ ] Spooling

## Seguridad y protección

1. [ ] Conceptos de seguridad
2. [ ] Control de acceso
   - [ ] Listas de control de acceso (ACL)
   - [ ] Capabilities
3. [ ] Mecanismos de protección
   - [ ] Autenticación
   - [ ] Encriptación básica
4. [ ] Malware y amenazas comunes

## Sistemas operativos modernos

1. [ ] Arquitecturas de núcleo
   - [ ] Monolítico
   - [ ] Microkernel
   - [ ] Híbrido
2. [ ] Sistemas operativos populares
   - [ ] UNIX/Linux
   - [ ] Windows
   - [ ] macOS
   - [ ] Android / iOS
3. [ ] Virtualización y contenedores
   - [ ] Máquinas virtuales
   - [ ] Docker y cgroups
