/*
  Warnings:

  - The primary key for the `empresa` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `id_empresa` on the `empresa` table. All the data in the column will be lost.
  - You are about to drop the column `Metodo_pago` on the `patrocinador` table. All the data in the column will be lost.
  - You are about to drop the column `Monto_pago` on the `patrocinador` table. All the data in the column will be lost.
  - Added the required column `Codigo` to the `asesor_ruta` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Correo_empresa` to the `empresa` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Id_empresa` to the `empresa` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Tel_empresa` to the `empresa` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Correo` to the `patrocinador` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Telefono` to the `patrocinador` table without a default value. This is not possible if the table is not empty.

*/
-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_asesor_ruta" (
    "Id_asesor" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nombre" TEXT NOT NULL,
    "Apellido" TEXT NOT NULL,
    "Telefono" INTEGER NOT NULL,
    "Codigo" TEXT NOT NULL,
    "Id_ruta" INTEGER NOT NULL,
    CONSTRAINT "asesor_ruta_Id_ruta_fkey" FOREIGN KEY ("Id_ruta") REFERENCES "ruta" ("Id_ruta") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_asesor_ruta" ("Apellido", "Id_asesor", "Id_ruta", "Nombre", "Telefono") SELECT "Apellido", "Id_asesor", "Id_ruta", "Nombre", "Telefono" FROM "asesor_ruta";
DROP TABLE "asesor_ruta";
ALTER TABLE "new_asesor_ruta" RENAME TO "asesor_ruta";
CREATE UNIQUE INDEX "asesor_ruta_Codigo_key" ON "asesor_ruta"("Codigo");
CREATE TABLE "new_empresa" (
    "Id_empresa" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Tip_empresa" TEXT NOT NULL,
    "Nom_empresa" TEXT NOT NULL,
    "Tel_empresa" INTEGER NOT NULL,
    "Correo_empresa" TEXT NOT NULL,
    "Direccion" TEXT NOT NULL,
    "Correo" TEXT NOT NULL
);
INSERT INTO "new_empresa" ("Correo", "Direccion", "Nom_empresa", "Tip_empresa") SELECT "Correo", "Direccion", "Nom_empresa", "Tip_empresa" FROM "empresa";
DROP TABLE "empresa";
ALTER TABLE "new_empresa" RENAME TO "empresa";
CREATE UNIQUE INDEX "empresa_Correo_key" ON "empresa"("Correo");
CREATE TABLE "new_patrocinador" (
    "Id_patrocina" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nombre" TEXT NOT NULL,
    "Correo" TEXT NOT NULL,
    "Telefono" INTEGER NOT NULL,
    "Id_empresa" INTEGER NOT NULL,
    CONSTRAINT "patrocinador_Id_empresa_fkey" FOREIGN KEY ("Id_empresa") REFERENCES "empresa" ("Id_empresa") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_patrocinador" ("Id_empresa", "Id_patrocina", "Nombre") SELECT "Id_empresa", "Id_patrocina", "Nombre" FROM "patrocinador";
DROP TABLE "patrocinador";
ALTER TABLE "new_patrocinador" RENAME TO "patrocinador";
CREATE UNIQUE INDEX "patrocinador_Correo_key" ON "patrocinador"("Correo");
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
    CONSTRAINT "usuarios_Id_empresa_fkey" FOREIGN KEY ("Id_empresa") REFERENCES "empresa" ("Id_empresa") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "usuarios_Id_rol_fkey" FOREIGN KEY ("Id_rol") REFERENCES "roles" ("Id_rol") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_usuarios" ("Apellido", "Contraseña", "Correo", "Direccion", "Id_empresa", "Id_rol", "Id_usuario", "Nombre", "Telefono") SELECT "Apellido", "Contraseña", "Correo", "Direccion", "Id_empresa", "Id_rol", "Id_usuario", "Nombre", "Telefono" FROM "usuarios";
DROP TABLE "usuarios";
ALTER TABLE "new_usuarios" RENAME TO "usuarios";
CREATE UNIQUE INDEX "usuarios_Correo_key" ON "usuarios"("Correo");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
