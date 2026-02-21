CREATE TABLE IF NOT EXISTS "Reader(читатель)" (
	"id_reader" serial NOT NULL UNIQUE,
	"Last_name" varchar(50) NOT NULL,
	"First_name" varchar(50) NOT NULL,
	"Date_of_birth" date NOT NULL,
	"Id_bilet" integer NOT NULL UNIQUE,
	"Passp_num" varchar(6) NOT NULL UNIQUE,
	"City" bigint NOT NULL,
	"Passp_seria" varchar(4) NOT NULL UNIQUE,
	"Address" varchar(500) NOT NULL,
	"Type_reader" boolean NOT NULL,
	PRIMARY KEY ("id_reader")
);

CREATE TABLE IF NOT EXISTS "City" (
	"id_city" serial NOT NULL UNIQUE,
	"City_name" varchar(50) NOT NULL UNIQUE,
	PRIMARY KEY ("id_city")
);

CREATE TABLE IF NOT EXISTS "Publishing_house" (
	"id_publishung" serial NOT NULL UNIQUE,
	"City_publishing" bigint NOT NULL,
	"Address_publishing" varchar(500) NOT NULL,
	"Last_name_publishing" varchar(50) NOT NULL,
	"Phone_publishing" varchar(13) NOT NULL UNIQUE,
	"First_name_publishing" varchar(50) NOT NULL,
	PRIMARY KEY ("id_publishung")
);

CREATE TABLE IF NOT EXISTS "Book_journal" (
	"id_entry" serial NOT NULL UNIQUE,
	"Date_issue" date NOT NULL,
	"Return_date0" date NOT NULL,
	"Return_date" date NOT NULL,
	"Id_reader" integer NOT NULL,
	"Rare_books_pay" boolean NOT NULL,
	"Books_kod" varchar(13) NOT NULL,
	PRIMARY KEY ("id_entry")
);

CREATE TABLE IF NOT EXISTS "Books" (
	"Books_kod" serial NOT NULL UNIQUE,
	"Index_udk" varchar(23) NOT NULL,
	"id_tariffs" integer NOT NULL,
	PRIMARY KEY ("Books_kod")
);

CREATE TABLE IF NOT EXISTS "Children" (
	"id_small_reader" integer NOT NULL UNIQUE,
	"id_reader" integer NOT NULL,
	"num_certificate" integer NOT NULL UNIQUE,
	"id_children_bilet" integer NOT NULL UNIQUE,
	"date_certificate" date NOT NULL UNIQUE,
	"First_name_child" varchar(50) NOT NULL,
	"Last_name_child" varchar(50) NOT NULL,
	"City_child" bigint NOT NULL,
	"Adress_child" varchar(500) NOT NULL,
	PRIMARY KEY ("id_small_reader")
);

CREATE TABLE IF NOT EXISTS "Tariffs" (
	"id_tariffs" integer NOT NULL UNIQUE,
	"rental" boolean NOT NULL UNIQUE,
	"collatera_value" numeric(10,0) NOT NULL UNIQUE,
	"rental_cost" numeric(10,0) NOT NULL UNIQUE,
	"max_days" bigint NOT NULL UNIQUE,
	PRIMARY KEY ("id_tariffs")
);

CREATE TABLE IF NOT EXISTS "Manuscript" (
	"Last_name_author" serial NOT NULL UNIQUE,
	"First_name_author" varchar(50) NOT NULL UNIQUE,
	"Zhanr_book" varchar(20) NOT NULL,
	"Name_book" varchar(50) NOT NULL,
	PRIMARY KEY ("Last_name_author", "First_name_author")
);

CREATE TABLE IF NOT EXISTS "Publication" (
	"Isbn_kod" serial NOT NULL UNIQUE,
	"Format_pages" varchar(15) NOT NULL,
	"Year_book" bigint NOT NULL,
	"Type_book" varchar(10) NOT NULL,
	"id_pablishing" varchar(40) NOT NULL,
	"Last_name_author" varchar(50) NOT NULL,
	"First_name_author" varchar(50) NOT NULL,
	PRIMARY KEY ("Isbn_kod")
);

ALTER TABLE "Reader(читатель)" ADD CONSTRAINT "Reader(читатель)_fk6" FOREIGN KEY ("City") REFERENCES "City"("id_city");

ALTER TABLE "Publishing_house" ADD CONSTRAINT "Publishing_house_fk1" FOREIGN KEY ("City_publishing") REFERENCES "City"("id_city");
ALTER TABLE "Book_journal" ADD CONSTRAINT "Book_journal_fk4" FOREIGN KEY ("Id_reader") REFERENCES "Reader(читатель)"("id_reader");

ALTER TABLE "Book_journal" ADD CONSTRAINT "Book_journal_fk6" FOREIGN KEY ("Books_kod") REFERENCES "Books"("Books_kod");
ALTER TABLE "Books" ADD CONSTRAINT "Books_fk2" FOREIGN KEY ("id_tariffs") REFERENCES "Tariffs"("id_tariffs");
ALTER TABLE "Children" ADD CONSTRAINT "Children_fk1" FOREIGN KEY ("id_reader") REFERENCES "Reader(читатель)"("id_reader");


ALTER TABLE "Publication" ADD CONSTRAINT "Publication_fk4" FOREIGN KEY ("id_pablishing") REFERENCES "Publishing_house"("id_publishung");