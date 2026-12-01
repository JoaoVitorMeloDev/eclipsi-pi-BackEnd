-- Instalações anteriores ao ajuste podem conservar um ou ambos os nomes antigos.
DO $$
BEGIN
    IF EXISTS (SELECT FROM information_schema.columns
               WHERE table_schema = 'public' AND table_name = 'disponibilidades'
                 AND column_name = 'professional_id') THEN
        ALTER TABLE public.disponibilidades RENAME COLUMN professional_id TO medico_id;
    END IF;
    IF EXISTS (SELECT FROM information_schema.columns
               WHERE table_schema = 'public' AND table_name = 'triagens'
                 AND column_name = 'patient_id') THEN
        ALTER TABLE public.triagens RENAME COLUMN patient_id TO paciente_id;
    END IF;
END
$$;
