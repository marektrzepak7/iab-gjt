SELECT
    transakcja_id,
    pracownik_id,
    data_transakcji,
    projekt,
    typ_transakcji,
    godziny,
    stawka_godzinowa,
    kwota,
    waluta
FROM {{ source('raw_parquet', 'raw_transakcje') }}
