/*
  Warnings:

  - You are about to drop the `projectlinknotes` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `projectnote` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE `projectlinknotes` DROP FOREIGN KEY `ProjectLinkNotes_project_link_id_fkey`;

-- DropForeignKey
ALTER TABLE `projectnote` DROP FOREIGN KEY `ProjectNote_project_id_fkey`;

-- DropTable
DROP TABLE `projectlinknotes`;

-- DropTable
DROP TABLE `projectnote`;

-- CreateTable
CREATE TABLE `project_link_notes` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `note` TEXT NOT NULL,
    `project_link_id` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `project_notes` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `note` TEXT NOT NULL,
    `project_id` INTEGER NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `project_link_notes` ADD CONSTRAINT `project_link_notes_project_link_id_fkey` FOREIGN KEY (`project_link_id`) REFERENCES `projects`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `project_notes` ADD CONSTRAINT `project_notes_project_id_fkey` FOREIGN KEY (`project_id`) REFERENCES `projects`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
