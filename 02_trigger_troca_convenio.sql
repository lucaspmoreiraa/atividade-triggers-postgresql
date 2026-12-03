CREATE TABLE log_trocas_convenio (
    id SERIAL PRIMARY KEY,
    paciente_id INTEGER,
    convenio_anterior INTEGER,
    convenio_novo INTEGER,
    data_troca TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION registrar_troca_convenio()
RETURNS TRIGGER AS $$
BEGIN

    IF OLD.convenio_id IS DISTINCT FROM NEW.convenio_id THEN

        INSERT INTO log_trocas_convenio (
            paciente_id,
            convenio_anterior,
            convenio_novo,
            data_troca
        )
        VALUES (
            OLD.id,
            OLD.convenio_id,
            NEW.convenio_id,
            CURRENT_TIMESTAMP
        );

    END IF;

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_registrar_troca_convenio
AFTER UPDATE ON pacientes
FOR EACH ROW
EXECUTE FUNCTION registrar_troca_convenio();
