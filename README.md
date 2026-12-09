# Aura Boutique

![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![FlutterFlow](https://img.shields.io/badge/FlutterFlow-6F61EF?logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?logo=supabase&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)

Aplicación móvil de comercio electrónico desarrollada para **Aura Boutique**, un emprendimiento de venta de ropa ubicado en Ciudad Colón, Costa Rica.

Proyecto académico del curso **Programación para Dispositivos Móviles (SC-703)** de la Universidad Fidélitas, Grupo 2, 2026.

## Descripción del proyecto

Aura Boutique busca digitalizar la gestión de su catálogo, inventario y pedidos mediante una aplicación móvil. Anteriormente, estos procesos dependían de publicaciones manuales en redes sociales y de la atención presencial, lo que dificultaba mantener actualizados los precios y las existencias.

La aplicación centraliza la información comercial y ofrece una interfaz sencilla tanto para los clientes como para la administración del negocio.

## Objetivo

Desarrollar una aplicación móvil que optimice la gestión del catálogo, inventario y proceso de ventas, facilite la interacción con los clientes y reduzca las barreras tecnológicas del emprendimiento.

## Funcionalidades

### Módulo de clientes

- Registro e inicio de sesión.
- Consulta del catálogo de prendas disponibles.
- Visualización de fotografías, precios y detalles de productos.
- Carrito de compras con cálculo de subtotales y total.
- Generación y seguimiento de pedidos.
- Selección de modalidad de entrega: retiro coordinado o envío a domicilio.
- Consulta de notificaciones relacionadas con los pedidos.

### Módulo administrativo

- Registro y modificación de productos.
- Gestión de fotografías del catálogo.
- Consulta y actualización de inventario.
- Consulta de pedidos y sus detalles.
- Actualización de estados de pedidos.
- Acceso diferenciado según el rol del usuario.

## Tecnologías utilizadas

| Tecnología | Función |
| --- | --- |
| Dart | Lenguaje de programación base. |
| Flutter | Framework para el desarrollo de la aplicación móvil. |
| FlutterFlow | Diseño visual de interfaces, navegación y acciones. |
| Supabase | Servicios de backend e integración de datos. |
| Supabase Authentication | Registro e inicio de sesión. |
| PostgreSQL | Base de datos relacional. |
| Supabase Storage | Almacenamiento de fotografías de productos. |
| GitHub | Control de versiones y colaboración. |

## Arquitectura de la solución

```mermaid
flowchart TD
    C[Cliente] --> A[Aplicación móvil]
    D[Administrador] --> A
    A --> F[Flutter / Dart / FlutterFlow]
    F --> S[Supabase]
    S --> AU[Authentication]
    S --> DB[(PostgreSQL)]
    S --> ST[Storage]
```

La aplicación utiliza una arquitectura de interfaces basada en widgets y servicios de backend centralizados en Supabase. Los roles permiten diferenciar las funcionalidades de compra y administración.

## Base de datos

| Tabla | Descripción |
| --- | --- |
| `usuarios` | Información de usuarios y roles. |
| `categorias` | Clasificación de las prendas. |
| `productos` | Nombre, descripción, precio, categoría, imagen y estado. |
| `inventario` | Cantidades disponibles de productos. |
| `carritos` | Carritos de compras de los clientes. |
| `carrito_items` | Productos y cantidades de cada carrito. |
| `pedidos` | Información general, total, entrega y estado de cada pedido. |
| `pedido_items` | Detalle de los productos incluidos en los pedidos. |
| `notificaciones` | Mensajes relacionados con el proceso de compra. |

## Flujo de navegación

**Cliente:** Inicio de sesión → Catálogo → Detalle del producto → Carrito → Opciones de entrega → Confirmación del pedido.

**Administrador:** Inicio de sesión → Gestión de productos / Gestión de inventario / Gestión de pedidos.

### Estados del pedido

```mermaid
flowchart LR
    P[Pendiente] --> E[En preparación]
    E --> L[Listo]
    L --> T[Entregado]
```

## Lógica de negocio

- Autenticación y diferenciación de usuarios según su rol.
- Consulta dinámica de productos activos.
- Cálculo de subtotales: precio unitario × cantidad.
- Cálculo del total mediante la suma de subtotales.
- Validación de existencias antes de confirmar pedidos.
- Actualización del inventario al generar un pedido.
- Registro de notificaciones asociadas a los cambios de estado.

## Diseño de interfaz

La interfaz se diseñó bajo principios de simplicidad, consistencia visual y facilidad de uso.

| Elemento | Estilo |
| --- | --- |
| Color principal | Rojo vino `#921717` |
| Fondos | Blanco y tonos claros |
| Tipografía | Títulos elegantes y textos de alta legibilidad |
| Navegación | Sencilla y consistente entre pantallas |

## Ejecución local

Para ejecutar el código Flutter exportado desde FlutterFlow, se requiere tener instalado Flutter SDK, Git y un emulador o dispositivo compatible.

1. Clonar este repositorio y abrir la carpeta que contiene `pubspec.yaml`.
2. Verificar el entorno e instalar las dependencias:

   ```bash
   flutter doctor
   flutter pub get
   ```

3. Configurar la conexión con el proyecto Supabase correspondiente, incluyendo la URL, la clave pública, las tablas, la autenticación, el almacenamiento y las políticas de acceso necesarias.
4. Conectar un dispositivo o iniciar un emulador y ejecutar:

   ```bash
   flutter run
   ```

> Estas instrucciones son una guía general para un proyecto Flutter exportado. La configuración exacta depende del código disponible en el repositorio y del entorno Supabase. No se deben publicar claves privadas ni credenciales administrativas.

## Metodología de desarrollo

El proyecto se desarrolló de manera incremental, siguiendo un enfoque relacionado con los principios iterativos de Scrum:

1. Levantamiento y análisis de requerimientos.
2. Definición de historias de usuario.
3. Diseño de interfaces.
4. Implementación de autenticación y navegación.
5. Desarrollo del catálogo y proceso de compra.
6. Implementación de herramientas administrativas.
7. Pruebas de los principales flujos y revisión de funcionalidades.

## Resultados

Según las pruebas documentadas en el artículo científico, se obtuvo una aplicación funcional que centraliza el catálogo, facilita la gestión del inventario y organiza el proceso de pedidos mediante una interfaz diferenciada para clientes y administradores.

## Mejoras futuras

- Integración de pagos digitales.
- Historial de compras y productos favoritos.
- Promociones y productos destacados.
- Reportes de ventas e inventario.
- Servicios de ubicación, cálculo de distancias y seguimiento de entregas.

## Integrantes del equipo

| Integrante |
| --- |
| Jessica Marín Céspedes |
| Jonathan Cruz Marín |
| Mauricio Quesada Aguilar |
| Melissa Quesada Gutiérrez |

## Información académica

- **Universidad:** Universidad Fidélitas.
- **Curso:** Programación para Dispositivos Móviles (SC-703).
- **Grupo:** 2.
- **Año:** 2026.
- **Artículo científico:** Diseño y Desarrollo de Aplicación Móvil para Aura Boutique.

## Documentación de referencia

- [Dart](https://dart.dev/)
- [Flutter](https://docs.flutter.dev/)
- [FlutterFlow](https://docs.flutterflow.io/)
- [Supabase](https://supabase.com/docs)
- [PostgreSQL](https://www.postgresql.org/docs/)

---

Proyecto académico desarrollado para apoyar la digitalización de un emprendimiento costarricense mediante tecnología móvil.
