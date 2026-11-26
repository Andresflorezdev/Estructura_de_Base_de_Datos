# Ratón de Biblioteca: base de datos del equipo Coudex

Proyecto de diseño e implementación de una base de datos relacional para una
biblioteca enfocada en libros y autores colombianos. El modelo permite registrar
usuarios, libros, pedidos y los libros incluidos en cada pedido. Está diseñado
para PostgreSQL.

## Relación con el proyecto Coudex

Este repositorio contiene el diseño y los scripts SQL de la base de datos del
proyecto **Ratón de Biblioteca**. El frontend del proyecto se encuentra en
[COUDEX_FRONT_GROUP_6](https://github.com/Andresflorezdev/COUDEX_FRONT_GROUP_6).

Actualmente, el frontend guarda los datos en `localStorage` del navegador y no
se conecta a esta base de datos. Este repositorio documenta la estructura
relacional prevista; la integración entre el frontend y PostgreSQL el cual requiere un
backend o una API.

## Estructura del proyecto

```text
.
├── Backup_raton_de_biblioteca.sql
├── consultas.sql
├── creacion_database_Raton_de_biblioteca.sql
├── Diagramas/
│   ├── diagrama_PostgreSQL.pgerd
│   └── drawSQL-image-export-2026-11-26.webp
└── Insertaciones/
    ├── insertacion_detalle_pedido.sql
    ├── insertacion_libros.sql
    ├── insertacion_pedidos_usuarios.sql
    └── insertacion_usuarios.sql
```

## Descripción de los archivos

- `creacion_database_Raton_de_biblioteca.sql`: define los tipos enumerados,
  las tablas, sus claves primarias y foráneas, y un índice para los detalles de
  los pedidos.
- `Backup_raton_de_biblioteca.sql`: respaldo de PostgreSQL que contiene la
  estructura y datos de ejemplo de la base de datos.
- `consultas.sql`: consultas para listar pedidos con sus usuarios, consultar
  los libros de cada pedido y contar libros por categoría.
- `Diagramas/diagrama_PostgreSQL.pgerd`: archivo editable del diagrama
  entidad-relación.
- `Diagramas/drawSQL-image-export-2026-11-26.webp`: exportación visual del
  diagrama entidad-relación.
- [Abrir el diagrama en DrawSQL](https://drawsql.app/teams/afedev/diagrams/raton-de-biblioteca).
- `Insertaciones/insertacion_usuarios.sql`: datos de ejemplo para usuarios.
- `Insertaciones/insertacion_libros.sql`: datos de ejemplo para libros.
- `Insertaciones/insertacion_pedidos_usuarios.sql`: datos de ejemplo para
  pedidos de usuarios.
- `Insertaciones/insertacion_detalle_pedido.sql`: datos de ejemplo para los
  libros asociados a cada pedido.

## Modelo de datos

El diagrama contiene cuatro entidades principales:

- `usuarios`: información y rol de cada usuario.
- `libro`: catálogo de libros, con su categoría, región, precio y existencias.
- `pedidos_usuario`: pedidos realizados por los usuarios.
- `detalle_pedido`: libros y cantidades incluidos en cada pedido.

Un usuario puede tener varios pedidos. Cada pedido puede incluir varios libros
mediante `detalle_pedido`, que también conserva la cantidad y el precio
unitario de cada libro.

## Ejecución

Con PostgreSQL instalado, crea primero una base de datos vacía y ejecuta el
script de estructura. Después, ejecuta las inserciones en el orden indicado:

```bash
createdb -U <usuario> <base_de_datos>
psql -U <usuario> -d <base_de_datos> -f creacion_database_Raton_de_biblioteca.sql
```

### Orden de ejecución de las inserciones

1. **Insertar usuarios**, necesarios antes de crear pedidos:

   ```bash
   psql -U <usuario> -d <base_de_datos> -f Insertaciones/insertacion_usuarios.sql
   ```

2. **Insertar libros**, que luego se relacionan con los detalles de pedidos:

   ```bash
   psql -U <usuario> -d <base_de_datos> -f Insertaciones/insertacion_libros.sql
   ```

3. **Insertar pedidos**, asociados a los usuarios existentes:

   ```bash
   psql -U <usuario> -d <base_de_datos> -f Insertaciones/insertacion_pedidos_usuarios.sql
   ```

4. **Insertar detalles de pedidos**, que relacionan cada pedido con sus libros:

   ```bash
   psql -U <usuario> -d <base_de_datos> -f Insertaciones/insertacion_detalle_pedido.sql
   ```

5. **Ejecutar las consultas de comprobación** para revisar pedidos, sus libros
   y el resumen por categoría:

   ```bash
   psql -U <usuario> -d <base_de_datos> -f consultas.sql
   ```

Las inserciones deben ejecutarse en este orden: usuarios, libros, pedidos y
detalles de pedidos. Para restaurar el respaldo en lugar de crear la estructura
y cargar las inserciones por separado, ejecútalo con `psql` sobre una base de
datos vacía:

```bash
psql -U <usuario> -d <base_de_datos> -f Backup_raton_de_biblioteca.sql
```

## Criterios del proyecto

1. El diagrama entidad-relación incluye al menos cuatro entidades.
2. Las sentencias SQL se pueden ejecutar sin errores.
3. El script de creación de la estructura de la base de datos se puede ejecutar
   sin errores.

## Integrantes

- Felipe Flórez
- Santiago López
- Felipe Ortiz Gamboa
- Jenssen Quintero

**Hecho con código y amor por los libros en Colombia.**