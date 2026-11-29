DO $$
BEGIN

	-- СОЗДАНИЕ ТАБЛИЦЫ 
	CREATE SEQUENCE IF NOT EXISTS fact_buy_id_seq;
	CREATE TABLE IF NOT EXISTS fact_buy (
	    id BIGINT PRIMARY KEY DEFAULT nextval('fact_buy_id_seq'),
	    product_id BIGINT NOT NULL,
	    unit_id BIGINT NOT NULL,
	    category_id BIGINT NOT NULL,
	    vendor_id BIGINT NOT NULL,
	    quantity NUMERIC(15,2) NOT NULL,
	    amount NUMERIC(15,2) NOT NULL,
	    insert_date TIMESTAMP NOT NULL DEFAULT now(),
	    time_id BIGINT NOT NULL
	);
	
	COMMENT ON TABLE fact_buy IS 'Таблица фактов закупки';
	COMMENT ON COLUMN fact_buy.id IS 'Код';
	COMMENT ON COLUMN fact_buy.product_id IS 'Код номенклатуры';
	COMMENT ON COLUMN fact_buy.unit_id IS 'Код единицы измерения';
	COMMENT ON COLUMN fact_buy.category_id IS 'Код группы номенклатуры';
	COMMENT ON COLUMN fact_buy.vendor_id IS 'Код поставщика';
	COMMENT ON COLUMN fact_buy.quantity IS 'Количество';
	COMMENT ON COLUMN fact_buy.amount IS 'Сумма';
	COMMENT ON COLUMN fact_buy.insert_date IS 'Дата вставки';
	COMMENT ON COLUMN fact_buy.time_id IS 'Код временного отрезка';
	
	-- СВЯЗИ С ДРУГИМИ ТАБЛИЦАМИ
	ALTER TABLE IF EXISTS fact_buy
	    ADD CONSTRAINT fk_fact_buy_product
	    FOREIGN KEY (product_id) REFERENCES dim_products (id);
	
	ALTER TABLE IF EXISTS fact_buy
	    ADD CONSTRAINT fk_fact_buy_category
	    FOREIGN KEY (category_id) REFERENCES dim_categories (id);
	
	ALTER TABLE IF EXISTS fact_buy
	    ADD CONSTRAINT fk_fact_buy_vendor
	    FOREIGN KEY (vendor_id) REFERENCES dim_vendors (id);
	
	ALTER TABLE IF EXISTS fact_buy
	    ADD CONSTRAINT fk_fact_buy_time
	    FOREIGN KEY (time_id) REFERENCES dim_time (id);
	
	ALTER TABLE IF EXISTS fact_buy
	    ADD CONSTRAINT fk_fact_buy_unit
	    FOREIGN KEY (unit_id) REFERENCES dim_ranges (id);

END $$;