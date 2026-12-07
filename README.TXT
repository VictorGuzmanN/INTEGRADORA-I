# 🏥 SIRCRA — Sistema de Integración de Registros para Centros de Rehabilitación de Adicciones

**SIRCRA** es una plataforma integral de gestión clínica y operativa desarrollada en **Python** bajo el patrón arquitectónico **Modelo-Vista-Controlador (MVC)** y conectada a una base de datos relacional **MySQL**. Incluye una **aplicación de escritorio en Tkinter** (`main.py`), una **versión web complementaria** (`app_web.py`) lista para ejecución silenciosa (`iniciar_web.vbs`) o despliegue en la nube (`Procfile`), y la configuración completa para generar su **ejecutable independiente para Windows** (`SIRCRA_v2.spec`), todo regido por un control de acceso basado en roles (**RBAC**).

---

## 📋 Tabla de Contenidos

- [Características Principales](#-características-principales)
- [Roles y Permisos (RBAC)](#-roles-y-permisos-rbac)
- [Tecnologías y Librerías Utilizadas](#-tecnologías-y-librerías-utilizadas)
- [Estructura Completa del Proyecto](#-estructura-completa-del-proyecto)
- [Requisitos Previos e Instalación Paso a Paso](#-requisitos-previos-e-instalación-paso-a-paso)
- [Modos de Ejecución (Escritorio, Web y Ejecutable)](#-modos-de-ejecución-escritorio-web-y-ejecutable)
- [Credenciales de Prueba Iniciales](#-credenciales-de-prueba-iniciales)
- [Prototipo y Diseño UI/UX](#-prototipo-y-diseño-uiux)
- [Equipo de Desarrollo](#-equipo-de-desarrollo)

---

## ✨ Características Principales

- **Autenticación y Control de Acceso por Roles (RBAC):** Inicio de sesión seguro con validación de credenciales y filtrado dinámico de vistas según los privilegios del perfil autenticado.
- **Gestión Integral de Expedientes (CRUD):** Registro, consulta, actualización y baja controlada de pacientes, médicos especialistas, usuarios y tratamientos.
- **Módulo Centralizado de Validaciones (`utils_validacion.py`):** Verificación estricta de formatos (teléfonos de 10 dígitos numéricos, fechas `AAAA-MM-DD`, campos obligatorios), listas desplegables cerradas para estados clínicos (`Registrado`, `Diagnosticado`, `En_Tratamiento`, `En_Seguimiento`, `Egresado`, `Reingresado`) y diálogos modales preventivos antes de eliminar expedientes.
- **Sincronización Directa Tabla-Formulario:** Al seleccionar una fila en las tablas de consulta (`ttk.Treeview`), los datos se cargan automáticamente en los campos superiores para agilizar ediciones o bajas.
- **Arquitectura Híbrida (Escritorio + Web + `.exe`):** Soporta ejecución nativa en Python/Tkinter, servidor web complementario en segundo plano y compilación a ejecutable de Windows mediante PyInstaller.
- **Accesibilidad y Diseño Centrado en el Usuario:** Interfaz auditada con *Color Contrast Analyser* y *Accessibility Insights for Windows*, cumpliendo estándares de contraste **WCAG 2.1 nivel AA** y las 10 heurísticas de Nielsen.

---

## 🔐 Roles y Permisos (RBAC)

| Rol | Módulos Accesibles | Permisos y Operaciones |
| :--- | :--- | :--- |
| **Administrador (`Total`)(admin | 1234)** | • Gestión de pacientes<br>• Gestión de doctores<br>• Tratamientos y diagnósticos<br>• Gestión de usuarios | Acceso total (CRUD completo) sobre todos los catálogos, cuentas de usuario (con formulario dinámico para perfil médico) y expedientes clínicos del centro. |
| **Doctor (`Doctor`)(LUIS | 123)** | • Gestión de pacientes<br>• Tratamientos y diagnósticos | Registro, consulta, actualización y baja de pacientes; emisión de diagnósticos iniciales y asignación de terapias. |
| **Paciente (`Paciente`)(VICTOR | 2807)** | • Mi historial | Portal de consulta de solo lectura para visualizar datos personales registrados, especialista asignado y tratamientos activos. |

---

## 🛠️ Tecnologías y Librerías Utilizadas

- **Lenguaje de Programación:** Python 3.10 o superior
- **Interfaz Gráfica de Escritorio:** Tkinter (`tkinter` / `ttk`)
- **Interfaz Web Complementaria:** Python Web (`app_web.py`) + lanzador VBScript (`iniciar_web.vbs`)
- **Base de Datos Relacional:** MySQL / MariaDB
- **Librerías Principales (`requirements.txt`):**
  - `mysql-connector-python` (conexión y ejecución de consultas SQL en MySQL)
  - `python-dotenv` (lectura segura de credenciales desde el archivo `.env`)
  - `Pillow` (procesamiento y renderizado del logotipo institucional en `utils_logo.py`)
  - Dependencias web asociadas a `app_web.py`
- **Empaquetado Ejecutable:** PyInstaller (`SIRCRA.spec`, `SIRCRA_v2.spec`)
- **Despliegue en la Nube:** `Procfile`
- **Diseño y Auditoría UI/UX:** Figma, Color Contrast Analyser y Accessibility Insights for Windows

---

## 🏗️ Estructura Completa del Proyecto

El repositorio está organizado siguiendo la separación de responsabilidades **MVC** y módulos auxiliares:

```text
SIRCRA/
├── assets/                 # Logotipo institucional e íconos optimizados del sistema
├── build/                  # Archivos temporales de compilación generados por PyInstaller
├── controller/             # Controladores: lógica de negocio y enlace entre vistas y modelos
├── database/               # Scripts SQL con la estructura de tablas y datos iniciales de MySQL
├── dist/                   # Carpeta de distribución donde se genera el ejecutable (.exe)
├── model/                  # Modelos: conexión y consultas SQL (Usuarios, Doctores, Pacientes, Tratamientos)
├── view/                   # Vistas: interfaces gráficas en Tkinter segmentadas por rol y módulo
├── .env                    # Variables de entorno privadas de conexión a MySQL (ignorado en Git)
├── .env.example            # Plantilla de ejemplo para configurar las credenciales de base de datos
├── .gitignore              # Exclusiones de Git (.env, __pycache__, build, dist)
├── app_web.py              # Aplicación web complementaria de SIRCRA
├── iniciar_web.vbs         # Script VBScript para iniciar la versión web en segundo plano sin consola
├── main.py                 # Punto de entrada principal de la aplicación de escritorio (Tkinter)
├── Procfile                # Archivo de comandos para despliegue web en servidores en la nube
├── requirements.txt        # Lista de dependencias y librerías de Python requeridas
├── SIRCRA.spec             # Especificaciones de empaquetado PyInstaller (versión 1)
├── SIRCRA_v2.spec          # Especificaciones de empaquetado PyInstaller (versión 2 estable)
├── utils_logo.py           # Módulo auxiliar para carga, escalado y renderizado del logotipo
├── utils_validacion.py     # Módulo centralizado de validaciones de formularios y formatos
└── README.md               # Documentación técnica del repositorio

