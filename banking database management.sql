show databases;
create database BankingDB;
use BankingDB;

create table customers(
customerID int primary key,
firstname varchar(50),
lastname varchar(50),
email varchar(100),
phone varchar(15),
accountcreationdate date
);
describe customers;