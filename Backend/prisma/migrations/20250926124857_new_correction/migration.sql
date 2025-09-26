/*
  Warnings:

  - You are about to drop the column `Tip_usuario` on the `usuarios` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[Correo]` on the table `empresa` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `Id_servicio` to the `parada` table without a default value. This is not possible if the table is not empty.
  - Added the required column `Id_empresa` to the `patrocinador` table without a default value. This is not possible if the table is not empty.

*/
-- CreateTable
CREATE TABLE "roles" (
    "Id_rol" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nombre" TEXT NOT NULL
);

-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_parada" (
    "Id_parada" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Direccion" TEXT NOT NULL,
    "Barrio" TEXT NOT NULL,
    "Id_servicio" INTEGER NOT NULL,
    CONSTRAINT "parada_Id_servicio_fkey" FOREIGN KEY ("Id_servicio") REFERENCES "servicio" ("Id_servicio") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_parada" ("Barrio", "Direccion", "Id_parada") SELECT "Barrio", "Direccion", "Id_parada" FROM "parada";
DROP TABLE "parada";
ALTER TABLE "new_parada" RENAME TO "parada";
CREATE TABLE "new_patrocinador" (
    "Id_patrocina" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nombre" TEXT NOT NULL,
    "Monto_pago" INTEGER NOT NULL,
    "Metodo_pago" TEXT NOT NULL,
    "Id_empresa" INTEGER NOT NULL,
    CONSTRAINT "patrocinador_Id_empresa_fkey" FOREIGN KEY ("Id_empresa") REFERENCES "empresa" ("id_empresa") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_patrocinador" ("Id_patrocina", "Metodo_pago", "Monto_pago", "Nombre") SELECT "Id_patrocina", "Metodo_pago", "Monto_pago", "Nombre" FROM "patrocinador";
DROP TABLE "patrocinador";
ALTER TABLE "new_patrocinador" RENAME TO "patrocinador";
CREATE TABLE "new_usuarios" (
    "id_usuario" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nom_completo" TEXT NOT NULL,
    "direccion" TEXT NOT NULL,
    "Correo" TEXT NOT NULL,
    "Telefono" INTEGER NOT NULL,
    "Id_empresa" INTEGER NOT NULL,
    "Id_rol" INTEGER NOT NULL DEFAULT 2,
    CONSTRAINT "usuarios_Id_empresa_fkey" FOREIGN KEY ("Id_empresa") REFERENCES "empresa" ("id_empresa") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "usuarios_Id_rol_fkey" FOREIGN KEY ("Id_rol") REFERENCES "roles" ("Id_rol") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_usuarios" ("Correo", "Id_empresa", "Nom_completo", "Telefono", "direccion", "id_usuario") SELECT "Correo", "Id_empresa", "Nom_completo", "Telefono", "direccion", "id_usuario" FROM "usuarios";
DROP TABLE "usuarios";
ALTER TABLE "new_usuarios" RENAME TO "usuarios";
CREATE UNIQUE INDEX "usuarios_Correo_key" ON "usuarios"("Correo");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;

-- CreateIndex
CREATE UNIQUE INDEX "roles_Nombre_key" ON "roles"("Nombre");

-- CreateIndex
CREATE UNIQUE INDEX "empresa_Correo_key" ON "empresa"("Correo");
