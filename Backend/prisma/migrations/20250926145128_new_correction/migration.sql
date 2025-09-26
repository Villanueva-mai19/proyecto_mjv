/*
  Warnings:

  - The primary key for the `usuarios` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `Nom_completo` on the `usuarios` table. All the data in the column will be lost.
  - You are about to drop the column `direccion` on the `usuarios` table. All the data in the column will be lost.
  - You are about to drop the column `id_usuario` on the `usuarios` table. All the data in the column will be lost.
  - Added the required column `Apellido` to the `usuarios` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Contraseña` to the `usuarios` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Direccion` to the `usuarios` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Id_usuario` to the `usuarios` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Nombre` to the `usuarios` table without a default value. This is not possible if the table is not empty.

*/
-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_ruta" (
    "Id_ruta" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Placas" TEXT NOT NULL,
    "Hora_Salida" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "Hora_Entrada" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "Id_usuario" INTEGER NOT NULL,
    CONSTRAINT "ruta_Id_usuario_fkey" FOREIGN KEY ("Id_usuario") REFERENCES "usuarios" ("Id_usuario") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_ruta" ("Hora_Entrada", "Hora_Salida", "Id_ruta", "Id_usuario", "Placas") SELECT "Hora_Entrada", "Hora_Salida", "Id_ruta", "Id_usuario", "Placas" FROM "ruta";
DROP TABLE "ruta";
ALTER TABLE "new_ruta" RENAME TO "ruta";
CREATE TABLE "new_usuarios" (
    "Id_usuario" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nombre" TEXT NOT NULL,
    "Apellido" TEXT NOT NULL,
    "Telefono" INTEGER NOT NULL,
    "Direccion" TEXT NOT NULL,
    "Correo" TEXT NOT NULL,
    "Contraseña" TEXT NOT NULL,
    "Id_empresa" INTEGER NOT NULL,
    "Id_rol" INTEGER NOT NULL DEFAULT 2,
    CONSTRAINT "usuarios_Id_empresa_fkey" FOREIGN KEY ("Id_empresa") REFERENCES "empresa" ("id_empresa") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "usuarios_Id_rol_fkey" FOREIGN KEY ("Id_rol") REFERENCES "roles" ("Id_rol") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_usuarios" ("Correo", "Id_empresa", "Id_rol", "Telefono") SELECT "Correo", "Id_empresa", "Id_rol", "Telefono" FROM "usuarios";
DROP TABLE "usuarios";
ALTER TABLE "new_usuarios" RENAME TO "usuarios";
CREATE UNIQUE INDEX "usuarios_Correo_key" ON "usuarios"("Correo");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
