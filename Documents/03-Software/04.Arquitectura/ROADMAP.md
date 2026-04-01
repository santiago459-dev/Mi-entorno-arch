**Roadmap recomendado**:

# 1. Estructura del sistema

## 1.1 Fundamentos

- **Concepto de estructura de software** → División del sistema en componentes y relaciones.
- **Componentes, conectores y configuraciones** →
  - Componentes: partes que hacen el trabajo.
  - Conectores: cómo se comunican.
  - Configuraciones: cómo se organizan.
- **Vistas arquitectónicas (3+1 de Kruchten, IEEE 42010)** →
  - Vista lógica (qué hace el sistema).
  - Vista de desarrollo (organización del código).
  - Vista de procesos (ejecución en tiempo real).
  - Vista física (infraestructura).

## 1.2 Modelos de descomposición del sistema

- **Arquitectura en capas** → separación presentación, negocio y datos.
- **Cliente-servidor** → cliente con UI/lógica ligera, servidor centralizado.
- **Modular** → módulos independientes.
- **SOA/Microservicios (intro)** → servicios autónomos con APIs.
- **Orientada a eventos** → comunicación por eventos (colas, pub/sub).

## 1.3 Principios de diseño estructural

- **Alta cohesión y bajo acoplamiento**.
- **Separación de responsabilidades (SoC)**.
- **Interfaces bien definidas**.
- **Reutilización y extensibilidad**.


# 2. Patrones y estilos arquitectónicos
# 3. Componentes y relaciones
# 4. Requisitos no funcionales
# 5. Decisiones técnicas clave
# 6. Restricciones y reglas
# 7. Documentación y comunicación

---

**Primer Roadmap**

# Fundamentos

- [ ] Que es las arquitecturas de software
- [ ] Para que sirven las arquitecturas de software
- [ ] Que tipo de arquitecturas existen

# Nivel 1 - Arquitecturas Basicas

1. [ ] Arquitectura Monolitica
2. [ ] Arquitectura en capas (Layered)

# Nivel 2 - Arquitecturas Limpias

1. [ ] Arquitecutra Hexagonal
2. [ ] Arquitectura de Onion

# Nivel 3 - Arquitecturas Empresariales

1. [ ] Arquitectura Clean

# Nivel 4 - Arquitecturas distribuidas y modulares

1. [ ] Arquitectura de Microservicios
2. [ ] Arquitectura basada en funcionalidades (Feature-Based)
3. [ ] Arquitectura orientada a eventos

# Principios comunes entre arquitecturas

- Separacion de responsabilidades
- Regla de Dependencia
- Invercion de Dependencias
- Testing friendly (Facil testeo)
- Bajo acoplamiento y alta cohesion
