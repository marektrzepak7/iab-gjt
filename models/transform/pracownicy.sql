SELECT
    `_id` AS pracownik_id,
    Imie,
    Nazwisko,
    Staz,
    Miasto,
    Stanowisko,
    Pensja
FROM {{ source('raw_mongo', 'raw_pracownicy') }}