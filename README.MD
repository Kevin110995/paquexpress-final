Paquexpress Logística - Sistema Móvil de Entregas

Este repositorio contiene la solución tecnológica integral para la empresa Paquexpress S.A. de C.V., diseñada para optimizar la logística de última milla mediante una aplicación móvil para agentes de campo y una API de gestión centralizada.


Características del Sistema

Arquitectura Full Stack: Backend en Python (FastAPI) y Frontend móvil en Flutter.

Seguridad: Autenticación vía JWT (JSON Web Tokens) y encriptación de contraseñas con Bcrypt.

Geolocalización: Rastreo GPS en tiempo real y visualización de rutas con Google Maps.

Evidencia Digital: Captura y subida de fotografías como prueba de entrega (POD).

Persistencia: Base de datos relacional MySQL para integridad transaccional.


Tecnologías Utilizadas

Lenguajes: Dart 3.0, Python 3.10+, SQL.

Frameworks: Flutter (Mobile/Web), FastAPI (Backend).

Base de Datos: MySQL 8.0 / MariaDB.

Librerías Clave: Maps_flutter, image_picker, geolocator, SQLAlchemy, Pydantic.


Instrucciones de Instalación

Sigue estos pasos para desplegar el entorno de desarrollo localmente.

1. Configuración de Base de Datos (MySQL)

Asegúrese de tener un servidor MySQL corriendo (ej. XAMPP, WAMP, Docker).

Cree una base de datos llamada paquexpress_db o ejecute los scripts ubicados en la carpeta /database:

Ejecute primero bd_schema.sql para crear las tablas.

Ejecute data_seed.sql para poblar con datos de prueba.

Nota: El sistema está configurado por defecto para conectar al puerto 3307 con usuario root sin contraseña. Ajuste la cadena de conexión en api/main.py si su configuración difiere.

2. Despliegue del Backend (API)

Navegue a la carpeta api/ desde su terminal:

cd api
# Instalar dependencias (Recomendado usar entorno virtual)
pip install -r requirements.txt

# Iniciar el servidor
uvicorn main:app --host 0.0.0.0 --port 8000 --reload


El servidor estará disponible en: http://localhost:8000

3. Ejecución de la Aplicación Móvil (Flutter)

Navegue a la carpeta mobile_app/ desde otra terminal:

cd mobile_app
# Descargar dependencias de Flutter
flutter pub get

# Ejecutar la aplicación
# Opción A: Web (Chrome)
flutter run -d chrome

# Opción B: Android (Requiere Emulador o Dispositivo Físico)
flutter run


Credenciales de Prueba

El sistema cuenta con usuarios pre-cargados para pruebas funcionales:

// Usuario 1
ID Usuario: 1

Rol: Agente CDMX

Usuario: agente1

Contraseña: password123

// Usuario 2
ID Usuario: 2

Rol: Agente Nacional

Usuario: erik

Contraseña: 12345


Funcionalidades Principales (Guía de Uso)

Inicio de Sesión: Ingrese con las credenciales de prueba. El sistema validará y guardará su sesión de forma segura.

Lista de Envíos: Visualice los paquetes asignados con estado "PENDIENTE".

Detalle de Entrega:

Haga clic en un paquete para ver el mapa interactivo con la ubicación del destino.

Utilice el botón de cámara para capturar la evidencia de entrega (obligatorio).

Presione "Confirmar Entrega" para enviar la foto y sus coordenadas GPS actuales al servidor.

Validación: El paquete desaparecerá de la lista de pendientes y su estado cambiará a "ENTREGADO" en la base de datos.

Autores

Kevin Cruz Hernández

Materia: Desarrollo de Aplicaciones Móviles

Fecha: Noviembre 2024