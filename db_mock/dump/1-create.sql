

CREATE ROLE "app-user" WITH 
	NOSUPERUSER
	NOCREATEDB
	NOCREATEROLE
	NOINHERIT
	LOGIN PASSWORD 'supersecuredpassword!'
	NOREPLICATION
	NOBYPASSRLS
	CONNECTION LIMIT -1;

CREATE TABLE public."quote" (
	id serial4 NOT NULL,
	author varchar NOT NULL,
	"text" text NULL,
	CONSTRAINT quote_author_not_null NOT NULL author,
	CONSTRAINT quote_id_not_null NOT NULL id,
	CONSTRAINT quote_pk PRIMARY KEY (id)
);

GRANT SELECT ON TABLE public."quote" TO "app-user";
