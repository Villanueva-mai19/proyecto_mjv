/*
  Warnings:

  - You are about to drop the column `Nombre` on the `roles` table. All the data in the column will be lost.
  - Added the required column `Nombre_rol` to the `roles` table without a default value. This is not possible if the table is not empty.

*/
-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_roles" (
    "Id_rol" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Nombre_rol" TEXT NOT NULL
);
INSERT INTO "new_roles" ("Id_rol") SELECT "Id_rol" FROM "roles";
DROP TABLE "roles";
ALTER TABLE "new_roles" RENAME TO "roles";
CREATE UNIQUE INDEX "roles_Nombre_rol_key" ON "roles"("Nombre_rol");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
