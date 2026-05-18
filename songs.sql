-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema songs
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema songs
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `songs` DEFAULT CHARACTER SET utf8 COLLATE utf8_hungarian_ci ;
USE `songs` ;

-- -----------------------------------------------------
-- Table `songs`.`countries`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`countries` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`))
  comment 'Országok'
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `songs`.`genres`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`genres` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`))
  comment 'Zenei műfajok'
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `songs`.`record_labels`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`record_labels` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `founded_year` INT NULL,
  PRIMARY KEY (`id`))
  comment 'Lemezkiadók'
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `songs`.`formats`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`formats` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`))
  comment 'Album formátumok'
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `songs`.`artists`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`artists` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `founded_year` INT NULL,
  `is_active` TINYINT NULL DEFAULT 1,
  `member_count` TINYINT NULL COMMENT 'null ha szolo\n',
  `country_id` INT UNSIGNED NOT NULL,
  `genre_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`, `country_id`, `genre_id`),
  INDEX `fk_artists_countries_idx` (`country_id` ASC) VISIBLE,
  INDEX `fk_artists_genres1_idx` (`genre_id` ASC) VISIBLE,
  CONSTRAINT `fk_artists_countries`
    FOREIGN KEY (`country_id`)
    REFERENCES `songs`.`countries` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_artists_genres1`
    FOREIGN KEY (`genre_id`)
    REFERENCES `songs`.`genres` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
    comment 'Előadók és zenekarok'
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `songs`.`albums`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`albums` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(150) NOT NULL,
  `release_date` DATE NOT NULL,
  `price` INT NULL,
  `copies_sold` INT NULL DEFAULT 0,
  `rating` DECIMAL(3,2) NULL COMMENT 'értékeles 1.00 - 5.00',
  `artists_id` INT UNSIGNED NOT NULL,
  `artists_country_id` INT UNSIGNED NOT NULL,
  `artists_genre_id` INT UNSIGNED NOT NULL,
  `record_labels_id` INT UNSIGNED NOT NULL,
  `formats_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`, `artists_id`, `artists_country_id`, `artists_genre_id`, `record_labels_id`, `formats_id`),
  INDEX `fk_albums_artists1_idx` (`artists_id` ASC, `artists_country_id` ASC, `artists_genre_id` ASC) VISIBLE,
  INDEX `fk_albums_record_labels1_idx` (`record_labels_id` ASC) VISIBLE,
  INDEX `fk_albums_formats1_idx` (`formats_id` ASC) VISIBLE,
  CONSTRAINT `fk_albums_artists1`
    FOREIGN KEY (`artists_id` , `artists_country_id` , `artists_genre_id`)
    REFERENCES `songs`.`artists` (`id` , `country_id` , `genre_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_albums_record_labels1`
    FOREIGN KEY (`record_labels_id`)
    REFERENCES `songs`.`record_labels` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_albums_formats1`
    FOREIGN KEY (`formats_id`)
    REFERENCES `songs`.`formats` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
    comment 'Zenei albumok'
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `songs`.`songs`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `songs`.`songs` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(200) NOT NULL,
  `track_number` TINYINT NOT NULL,
  `duration` INT NOT NULL,
  `plays` INT NULL DEFAULT 0,
  `is_single` TINYINT NULL DEFAULT 0,
  `writer` VARCHAR(100) NULL,
  `genres_id` INT UNSIGNED NOT NULL,
  `albums_id` INT UNSIGNED NOT NULL,
  `albums_artists_id` INT UNSIGNED NOT NULL,
  `albums_artists_country_id` INT UNSIGNED NOT NULL,
  `albums_artists_genre_id` INT UNSIGNED NOT NULL,
  `albums_record_labels_id` INT UNSIGNED NOT NULL,
  `albums_formats_id` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id`, `genres_id`, `albums_id`, `albums_artists_id`, `albums_artists_country_id`, `albums_artists_genre_id`, `albums_record_labels_id`, `albums_formats_id`),
  INDEX `fk_songs_genres1_idx` (`genres_id` ASC) VISIBLE,
  INDEX `fk_songs_albums1_idx` (`albums_id` ASC, `albums_artists_id` ASC, `albums_artists_country_id` ASC, `albums_artists_genre_id` ASC, `albums_record_labels_id` ASC, `albums_formats_id` ASC) VISIBLE,
  CONSTRAINT `fk_songs_genres1`
    FOREIGN KEY (`genres_id`)
    REFERENCES `songs`.`genres` (`id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_songs_albums1`
    FOREIGN KEY (`albums_id` , `albums_artists_id` , `albums_artists_country_id` , `albums_artists_genre_id` , `albums_record_labels_id` , `albums_formats_id`)
    REFERENCES `songs`.`albums` (`id` , `artists_id` , `artists_country_id` , `artists_genre_id` , `record_labels_id` , `formats_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
    comment 'Dalok/számok'
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
