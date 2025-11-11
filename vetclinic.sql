CREATE TABLE animal (
    id SERIAL PRIMARY KEY,
    animal_name VARCHAR(25) NOT NULL,
    animal_tipo VARCHAR(25) NOT NULL,
    animal_idade INTEGER NOT NULL,
    created_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tutor (
    id SERIAL PRIMARY KEY,
    tutor_name VARCHAR(25) NOT NULL,
    tutor_idade INTEGER NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    endereco TEXT,
    animal_id INTEGER REFERENCES animal(id),
    created_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE consulta (
    id SERIAL PRIMARY KEY,
    animal_id INTEGER REFERENCES animal(id),
    tutor_id INTEGER REFERENCES tutor(id),
    date_consulta TIMESTAMP(0) WITH TIME ZONE,
    created_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE vacina (
    id SERIAL PRIMARY KEY,
    vacina_name VARCHAR(30) NOT NULL,
    created_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    username VARCHAR(25) UNIQUE NOT NULL,
    senha TEXT NOT NULL,
    nivel_acesso VARCHAR(15) CHECK (nivel_acesso IN ('ADMIN', 'ASSISTENTE', 'VET')) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin WITH PASSWORD 'vetClinic_admin';
CREATE USER assistente WITH PASSWORD 'vetClinic_assistente';
CREATE USER vet WITH PASSWORD 'vetClinic_vet';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin;
GRANT UPDATE, DELETE, SELECT ON ALL TABLES IN SCHEMA public TO assistente;
GRANT CREATE ON SCHEMA public TO assistente;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO vet;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON TABLES TO admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT UPDATE, DELETE, SELECT ON TABLES TO assistente;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT SELECT ON TABLES TO vet;

INSERT INTO usuario (username, senha, nivel_acesso)
VALUES
('joao_admin', 'vetClinic_admin', 'ADMIN'),
('maria_assistente', 'vetClinic_assistente', 'ASSISTENTE'),
('pedro_vet', 'vetClinic_vet', 'VET');

INSERT INTO animal (animal_name, animal_tipo, animal_idade)
VALUES
('Rex', 'Cachorro', 5),
('Mimi', 'Gato', 3),
('Nina', 'Coelho', 2);

INSERT INTO tutor (tutor_name, tutor_idade, telefone, endereco, animal_id)
VALUES
('Carlos Silva', 40, '11988887777', 'Rua das Flores, 123', 1),
('Ana Souza', 35, '11999996666', 'Av. Paulista, 450', 2),
('Mariana Alves', 28, '11911112222', 'Rua Verde, 89', 3);

INSERT INTO vacina (vacina_name)
VALUES
('Antirrábica'),
('V8'),
('Tríplice Felina');

INSERT INTO consulta (animal_id, tutor_id, date_consulta)
VALUES
(1, 1, '2025-11-10 14:00:00-03'),
(2, 2, '2025-11-09 10:30:00-03'),
(3, 3, '2025-11-08 16:15:00-03');