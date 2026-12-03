# Aureum Bank — Entrega final CRUD

Aplicación de finanzas personales de demostración. Frontend HTML/CSS/JavaScript; backend PHP; base de datos MySQL. **No usar como banco real ni almacenar información sensible.**

## Requisitos
- PHP 8.1+ con PDO MySQL, Fileinfo y sesiones.
- MySQL 8+ (o MariaDB compatible con procedimientos, vistas y triggers).
- Servidor local Apache/Nginx/PHP; no abrir los HTML mediante `file://`.

## Instalación local (XAMPP)
1. Copia el directorio `AureumBankFinal` dentro de `htdocs`.
2. Inicia Apache y MySQL.
3. En phpMyAdmin, importa `database.sql`.
4. Abre `api/config.php` y ajusta host, base, usuario y contraseña MySQL.
5. Asegúrate de que `uploads/` tenga permiso de escritura para PHP. En producción, configura uploads fuera del webroot.
6. Abre `http://localhost/AureumBankFinal/`.

## Usuarios demo
- `demo` / `1234`
- `ana` / `ana2026`

## Funciones
- Login con sesión PHP, regeneración de ID de sesión, cookies HttpOnly/SameSite y token CSRF en operaciones que modifican datos.
- CRUD de movimientos con búsqueda; cada movimiento se relaciona con categoría del catálogo (FK).
- CRUD de catálogo de categorías, que no permite borrar categorías utilizadas.
- Subida y descarga segura de archivos PDF/PNG/JPG (2 MB, validación MIME; nombres aleatorios).
- Conversor de moneda externo usando Fetch/AJAX y JSON.
- Cookie de última visita y LocalStorage para conservar la búsqueda del usuario.
- Vista `v_movimientos_resumen`, procedimiento `sp_saldo_usuario` y triggers de auditoría `trg_movimiento_*`.
- Validaciones en cliente y servidor, consultas preparadas, escape de salida, límite de archivo y controles de sesión.
- Diseño responsive y estilos de impresión.

## Archivos principales
`api/index.php` API PHP JSON y endpoints; `database.sql` estructura y objetos MySQL; `js/` lógica de frontend; `css/estilos.css` diseño y media queries; `uploads/` archivos cargados.

## Consideraciones
El token CSRF se entrega al login/endpoint `me`; este proyecto de clase no implementa roles ni recuperación de contraseña. Para despliegue real, HTTPS, credenciales seguras, almacenamiento de archivos fuera de la raíz pública, controles de privacidad, monitoreo y revisión de seguridad son obligatorios.
