-- Questão 1
CREATE TABLE tarefas (
    id BIGINT,
    descricao TEXT,
    func_resp_cpf CHAR(11),
    prioridade INTEGER,
    status CHAR(1)  
)

-- QUESTÃO 3
ALTER TABLE tarefas
ADD CONSTRAINT chk_prioridade_limite
CHECK (prioridade <= 32767);

-- QUESTÃO 4
ALTER TABLE tarefas RENAME COLUMN coluna1 TO id;
ALTER TABLE tarefas RENAME COLUMN coluna2 TO descricao;
ALTER TABLE tarefas RENAME COLUMN coluna3 TO func_resp_cpf;
ALTER TABLE tarefas RENAME COLUMN coluna4 TO prioridade;
ALTER TABLE tarefas RENAME COLUMN coluna5 TO status;

DELETE FROM tarefas
WHERE id IS NULL;

ALTER TABLE tarefas ALTER COLUMN id SET NOT NULL;
ALTER TABLE tarefas ALTER COLUMN descricao SET NOT NULL;
ALTER TABLE tarefas ALTER COLUMN func_resp_cpf SET NOT NULL;
ALTER TABLE tarefas ALTER COLUMN prioridade SET NOT NULL;
ALTER TABLE tarefas ALTER COLUMN status SET NOT NULL;

-- QUESTÃO 5
ALTER TABLE tarefas
ADD CONSTRAINT pk_tarefas PRIMARY KEY (id);

-- QUESTAO 6A
ALTER TABLE tarefas
ADD CONSTRAINT chk_cpf_tamanho
CHECK (char_length(func_resp_cpf) = 11);

-- QUESTÃO 6B
UPDATE tarefas SET status = 'P' WHERE status = 'A';
UPDATE tarefas SET status = 'E' WHERE status = 'R';
UPDATE tarefas SET status = 'C' WHERE status = 'F';

-- QUESTÃO 7
UPDATE tarefas
SET prioridade = 5
WHERE prioridade > 5;

ALTER TABLE tarefas
ADD CONSTRAINT chk_prioridade
CHECK (prioridade BETWEEN 0 AND 5);

-- QUESTÃO 8
CREATE TABLE funcionario (
    cpf CHAR(11),
    data_nasc DATE NOT NULL,
    nome VARCHAR(150) NOT NULL,
    funcao VARCHAR(15) NOT NULL,
    nivel CHAR(1) NOT NULL,
    superior_cpf CHAR(11),

    CONSTRAINT pk_funcionario PRIMARY KEY (cpf),

    CONSTRAINT chk_funcao
        CHECK (funcao IN ('LIMPEZA','SUP_LIMPEZA')),

    CONSTRAINT chk_nivel
        CHECK (nivel IN ('J','P','S')),

    CONSTRAINT fk_superior
        FOREIGN KEY (superior_cpf)
        REFERENCES funcionario(cpf),

    CONSTRAINT chk_superior_obrigatorio
        CHECK (
            (funcao = 'SUP_LIMPEZA') OR
            (funcao = 'LIMPEZA' AND superior_cpf IS NOT NULL)
        )
);

-- QUESTÃO 10
ALTER TABLE tarefas
ADD CONSTRAINT fk_tarefa_funcionario
FOREIGN KEY (func_resp_cpf)
REFERENCES funcionario(cpf)
ON DELETE CASCADE;

-- QUEASTÃO 11
ALTER TABLE tarefas
ALTER COLUMN func_resp_cpf DROP NOT NULL;

ALTER TABLE tarefas
ADD CONSTRAINT chk_resp_planejada
CHECK (
    status = 'P'
    OR func_resp_cpf IS NOT NULL
);