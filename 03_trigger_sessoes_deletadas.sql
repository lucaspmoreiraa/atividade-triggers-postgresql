CREATE TABLE log_sessoes_deletadas (
    id SERIAL PRIMARY KEY,
    sessao_id INTEGER,
    paciente_id INTEGER,
    terapeuta_id INTEGER,
    data_hora TIMESTAMP,
    valor NUMERIC,
    status VARCHAR(50),
    data_exclusao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION registrar_sessao_deletada()
RETURNS TRIGGER AS $$
BEGIN

    INSERT INTO log_sessoes_deletadas (
        sessao_id,
        paciente_id,
        terapeuta_id,
        data_hora,
        valor,
        status,
        data_exclusao
    )
    VALUES (
        OLD.id,
        OLD.paciente_id,
        OLD.terapeuta_id,
        OLD.data_hora,
        OLD.valor,
        OLD.status,
        CURRENT_TIMESTAMP
    );

    RETURN OLD;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_registrar_sessao_deletada
AFTER DELETE ON sessoes
FOR EACH ROW
EXECUTE FUNCTION registrar_sessao_deletada();
