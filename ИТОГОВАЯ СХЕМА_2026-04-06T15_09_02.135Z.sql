CREATE TABLE IF NOT EXISTS `Изделие` (
	`Заводской номер изделия` INTEGER UNSIGNED NOT NULL UNIQUE,
	`Наименование изделия` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`Заводской номер изделия`)
);


CREATE TABLE IF NOT EXISTS `Состав изделия` (
	`Заводской номер изделия` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE,
	`Наименование детали` VARCHAR(255) NOT NULL,
	`Количество детали` INTEGER UNSIGNED NOT NULL,
	PRIMARY KEY(`Заводской номер изделия`, `Наименование детали`)
);


CREATE TABLE IF NOT EXISTS `Деталь` (
	`Наименование детали` VARCHAR(255) NOT NULL UNIQUE,
	`Масса детали` INTEGER UNSIGNED NOT NULL,
	`Наименование материала` VARCHAR(255) NOT NULL,
	PRIMARY KEY(`Наименование детали`)
);


CREATE TABLE IF NOT EXISTS `Материал` (
	`Наименование материала` VARCHAR(255) NOT NULL UNIQUE,
	`Цена материала` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT UNIQUE,
	PRIMARY KEY(`Наименование материала`)
);


ALTER TABLE `Состав изделия`
ADD FOREIGN KEY(`Наименование детали`) REFERENCES `Деталь`(`Наименование детали`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `Деталь`
ADD FOREIGN KEY(`Наименование материала`) REFERENCES `Материал`(`Наименование материала`)
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE `Состав изделия`
ADD FOREIGN KEY(`Заводской номер изделия`) REFERENCES `Изделие`(`Заводской номер изделия`)
ON UPDATE NO ACTION ON DELETE NO ACTION;