-- Таблица фактов: ПРОДАЖИ
DO $$
BEGIN

    BEGIN
        DROP TABLE IF EXISTS fact_sales CASCADE;
        DROP SEQUENCE IF EXISTS seq_fact_sales CASCADE;
    END;

    BEGIN
        CREATE SEQUENCE seq_fact_sales;
        COMMENT ON SEQUENCE seq_fact_sales IS 'Последовательность для таблицы fact_sales';

        CREATE TABLE fact_sales
        (
            id BIGINT PRIMARY KEY DEFAULT nextval('public.seq_fact_sales'),
            time_id INT NOT NULL,
            company_id BIGINT,
            storage_id BIGINT NOT NULL,
            product_id BIGINT NOT NULL,
            range_id BIGINT NOT NULL,
            quantity NUMERIC(18,4) NOT NULL,
            amount NUMERIC(18,2) NOT NULL,
            checks_count INT NOT NULL
        );

        COMMENT ON TABLE fact_sales IS 'Факт: продажи';
        COMMENT ON COLUMN fact_sales.id IS 'Внутренний код';
        COMMENT ON COLUMN fact_sales.time_id IS 'Код временной отметки (ГГГГММ01)';
        COMMENT ON COLUMN fact_sales.company_id IS 'Код организации';
        COMMENT ON COLUMN fact_sales.storage_id IS 'Код склада';
        COMMENT ON COLUMN fact_sales.product_id IS 'Код продукции';
        COMMENT ON COLUMN fact_sales.range_id IS 'Код единицы измерения';
        COMMENT ON COLUMN fact_sales.quantity IS 'Количество';
        COMMENT ON COLUMN fact_sales.amount IS 'Сумма (выручка)';
        COMMENT ON COLUMN fact_sales.checks_count IS 'Количество чеков';
    END;

    BEGIN
        ALTER TABLE fact_sales ADD CONSTRAINT fk_fact_sales_time
            FOREIGN KEY (time_id) REFERENCES dim_time (time_id);
        ALTER TABLE fact_sales ADD CONSTRAINT fk_fact_sales_storage
            FOREIGN KEY (storage_id) REFERENCES dim_storages (external_id);
        ALTER TABLE fact_sales ADD CONSTRAINT fk_fact_sales_product
            FOREIGN KEY (product_id) REFERENCES dim_products (external_id);
        ALTER TABLE fact_sales ADD CONSTRAINT fk_fact_sales_range
            FOREIGN KEY (range_id) REFERENCES dim_ranges (external_id);
    END;

END $$;


-- Таблица фактов: ПЕРСОНАЛ
DO $$
BEGIN

    BEGIN
        DROP TABLE IF EXISTS fact_personnel CASCADE;
        DROP SEQUENCE IF EXISTS seq_fact_personnel CASCADE;
    END;

    BEGIN
        CREATE SEQUENCE seq_fact_personnel;
        COMMENT ON SEQUENCE seq_fact_personnel IS 'Последовательность для таблицы fact_personnel';

        CREATE TABLE fact_personnel
        (
            id BIGINT PRIMARY KEY DEFAULT nextval('public.seq_fact_personnel'),
            time_id INT NOT NULL,
            person_id BIGINT NOT NULL,
            worked_hours NUMERIC(18,2) NOT NULL,
            salary NUMERIC(18,2)
        );

        COMMENT ON TABLE fact_personnel IS 'Факт: персонал (рабочие смены)';
        COMMENT ON COLUMN fact_personnel.id IS 'Внутренний код';
        COMMENT ON COLUMN fact_personnel.time_id IS 'Код временной отметки (ГГГГММ01)';
        COMMENT ON COLUMN fact_personnel.person_id IS 'Код сотрудника';
        COMMENT ON COLUMN fact_personnel.worked_hours IS 'Отработано часов за месяц';
        COMMENT ON COLUMN fact_personnel.salary IS 'Зарплата за месяц';
    END;

    BEGIN
        ALTER TABLE fact_personnel ADD CONSTRAINT fk_fact_personnel_time
            FOREIGN KEY (time_id) REFERENCES dim_time (time_id);
        ALTER TABLE fact_personnel ADD CONSTRAINT fk_fact_personnel_person
            FOREIGN KEY (person_id) REFERENCES dim_personnel (external_id);
    END;

END $$;