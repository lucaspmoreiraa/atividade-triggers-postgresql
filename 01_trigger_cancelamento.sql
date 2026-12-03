CREATE OR REPLACE FUNCTION impedir_cancelamento_sessao()
RETURNS TRIGGER AS $$
BEGIN

    IF OLD.status = 'realizada'
       AND NEW.status = 'cancelada' THEN

        RAISE EXCEPTION
        'Não é possível cancelar uma sessão já realizada.';

    END IF;

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_impedir_cancelamento_sessao
BEFORE UPDATE ON sessoes
FOR EACH ROW
EXECUTE FUNCTION impedir_cancelamento_sessao();
