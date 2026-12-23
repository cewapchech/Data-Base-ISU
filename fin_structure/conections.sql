-- УДАЛИТЬ
DO $$
BEGIN
begin
    alter table fact_sales drop constraint if exists fk_fact_sales_time;
    alter table fact_sales drop constraint if exists fk_fact_sales_storage;
    alter table fact_sales drop constraint if exists fk_fact_sales_product;
    alter table fact_sales drop constraint if exists fk_fact_sales_range;
    alter table fact_personnel drop constraint if exists fk_fact_personnel_time;
    alter table fact_personnel drop constraint if exists fk_fact_personnel_person;
end;
END $$;

-- СОЗДАТЬ
DO $$
BEGIN
begin
    alter table fact_sales add constraint fk_fact_sales_time foreign key (time_id) references dim_time(time_id);
    alter table fact_sales add constraint fk_fact_sales_storage foreign key (storage_id) references dim_storages(external_id);
    alter table fact_sales add constraint fk_fact_sales_product foreign key (product_id) references dim_products(external_id);
    alter table fact_sales add constraint fk_fact_sales_range foreign key (range_id) references dim_ranges(external_id);
    alter table fact_personnel add constraint fk_fact_personnel_time foreign key (time_id) references dim_time(time_id);
    alter table fact_personnel add constraint fk_fact_personnel_person foreign key (person_id) references dim_personnel(external_id);
end;
END $$;

