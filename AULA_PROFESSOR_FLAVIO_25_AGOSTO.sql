create schema if not exists biblioteca;
use biblioteca;

create table if not exists livro (
    pk_livro_id int not null,
    titulo varchar(200) not null,
    autor varchar(100) not null,
    primary key (pk_livro_id)
);

create table if not exists usuario (
    pk_usuario_id int not null,
    nome varchar(200) not null,
    email varchar(100) not null,
    primary key (pk_usuario_id)
);

create table if not exists livro_has_usuario (
    pk_livro_has_usuario_id int not null,
    fk_livro_id int not null,
    fk_usuario_id int not null,
    data_retira date not null,
    data_prevista_devolucao date not null,
    primary key (pk_livro_has_usuario_id),
    constraint fk_livro_id foreign key (fk_livro_id) references livro(pk_livro_id),
    constraint fk_usuario_id foreign key (fk_usuario_id) references usuario(pk_usuario_id)
);

-- Inserção dos dados
insert ignore into livro (pk_livro_id, titulo, autor) values 
(1, 'Dom Casmurro', 'Machado de Assis'),
(2, 'Iracema', 'Jose de Alencar'),
(3, 'Dracula', 'Bram Stoker');

-- Consulta final
select pk_livro_id, titulo, autor from livro;

INSERT INTO livro (pk_livro_id, titulo, autor) 
VALUES (4, 'O Hobbit', 'J.R.R. Tolkien');
