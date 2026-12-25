CREATE SCHEMA documentos;

CREATE SCHEMA usuarios;

CREATE TABLE usuarios.usuario (
	id_usuario SERIAL PRIMARY KEY,
	nome VARCHAR(256) NOT NULL
)

CREATE TABLE documentos.livro (
	id_livro SERIAL PRIMARY KEY,
	ISBN VARCHAR(14), -- pensar num check que só permita ISBN que cumpram o código correto do 000-0000000000 CHECK(ISBN)
	nome VARCHAR(256) NOT NULL,
	idioma VARCHAR(256) NOT NULL,
	autor VARCHAR(256) NOT NULL,
	formato varchar(4) NOT NULL CHECK(formato in('epub', 'pdf')),
	edicao integer CHECK(edicao > 0)
	tamanho_bytes BIGINT NOT NULL CHECK(tamanho_bytes > 0),
	chave VARCHAR(256) NOT NULL,
	id_usuario INTEGER NOT NULL,
	adicao DATE DEFAULT CURRENT_TIMESTAMP,
	UNIQUE (ISBN, edicao),
	constraint id_usuario_fk FOREIGN KEY (id_usuario) REFERENCES usuarios.usuario(id_usuario)
);