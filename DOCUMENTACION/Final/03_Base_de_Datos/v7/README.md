# Diccionario y esquema documental v7

El anexo 2 y Diccionario.xlsx describen 52 tablas, 405 columnas almacenadas y 43 columnas de siete vistas. La hoja Comparación contrasta los campos de tablas con v6. Se conservan las 41 tablas anteriores y se incorporan once. El diagrama representa las referencias físicas entre tablas, con flechas hacia la tabla referenciada. Las vistas y asociaciones polimórficas se consultan en el diccionario.

El 4 de diciembre de 2026 se cargó estructura.sql en PostgreSQL 16.2 y se consultó el catálogo para obtener los tipos. En una copia vacía, ejecutar primero estructura.sql y después prueba_vistas.sql, con parada ante errores. La prueba usa datos ficticios y revierte las filas. Las secuencias pueden avanzar. Los resultados esperados de B53 a B59 son 4,50 puntos, 28 horas disponibles, un alquiler, cuatro participantes, tres llegadas, 50 % de ocupación y una participación.

El esquema se reconstruyó mediante lectura de migraciones. Omite datos, disparadores de auditoría, permisos y almacenamiento del servicio independiente. Sirve para consulta y pruebas documentales. Para instalar la aplicación se deben usar sus migraciones. Queda pendiente ejecutar Laravel en una base temporal y comparar el catálogo resultante, incluidos valores por defecto, nombres de índices y disparadores.
