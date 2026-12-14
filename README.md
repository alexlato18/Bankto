# Bankto

**Economía virtual e interacción entre usuarios.**

![Estado](https://img.shields.io/badge/Estado-Desarrollo_avanzado-167D68)
![Progreso](https://img.shields.io/badge/Avance_estimado-80%25-26364A)
![Flutter](https://img.shields.io/badge/Flutter-Dart-027DFD)
![API](https://img.shields.io/badge/Integración-REST_API-26364A)

## Sobre el proyecto

Bankto es una aplicación funcional de economía social que permite gestionar puntos entre perfiles de usuario. Fue desarrollada para explorar sistemas de saldo, transacciones e interacciones gamificadas mediante una arquitectura cliente-servidor.

## Funcionalidades

| Módulo | Descripción |
| --- | --- |
| Perfiles | Selección de usuarios obtenidos desde una API. |
| Saldos | Consulta de los puntos asociados a cada perfil. |
| Transferencias | Envío de puntos entre usuarios. |
| Robos de puntos | Mecánica de interacción dentro de la economía virtual del juego. |

## Arquitectura

```mermaid
flowchart LR
    A[Cliente Flutter] -->|HTTP y JSON| B[API REST externa]
    B --> A
```

**Stack:** Flutter, Dart, Material Design, HTTP, JSON y ngrok como túnel empleado durante el desarrollo.

## Estructura y ejecución

Este repositorio conserva el cliente original en `main.dart`, junto con sus dependencias en `pubspec.yaml`. Para retomarlo, integra el código en un proyecto Flutter convencional (punto de entrada `lib/main.dart`), instala las dependencias con `flutter pub get` y configura un servidor de pruebas propio antes de ejecutar la aplicación.

El servicio remoto original no forma parte del repositorio. Sus direcciones de desarrollo deben reemplazarse por las de una API propia. No se garantiza que el backend histórico siga disponible.

## Estado y evolución

**Desarrollo avanzado · 80 % estimado.** Las operaciones principales fueron funcionales en el entorno original. Quedan mejoras de infraestructura, autenticación, validación de operaciones y manejo de errores.

---

Proyecto personal de **Alejandro Latorre López**. Economía exclusivamente virtual; no gestiona dinero real.
