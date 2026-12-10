{{ config(materialized='table') }}

SELECT
    p.Imie,
    p.Nazwisko,
    ROUND(SUM(t.godziny)) AS suma_godzin
FROM {{ ref('pracownicy') }} AS p
JOIN {{ ref('trf_transakcje') }} AS t
    ON p.pracownik_id = t.pracownik_id
GROUP BY
    p.pracownik_id,
    p.Imie,
    p.Nazwisko
