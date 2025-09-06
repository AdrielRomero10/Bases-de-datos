DROP USER if exists 'AdrielRomero'@'localhost';
CREATE USER 'AdrielRomero'@'localhost' IDENTIFIED BY 'AdrielRomero';
GRANT ALL PRIVILEGES ON *.* to 'AdrielRomero'@'localhost' WITH GRANT OPTION;
FLUSH PRIVILEGES;

-- CREANDO BD
CREATE DATABASE Adriel_Romero_BD1;
USE Adriel_Romero_BD1;

-- CREAR TABLA
CREATE TABLE tabla1
( col1 int,
col2 char(3));