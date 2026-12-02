SELECT
    t.`_id` AS pracownik_id,
    x.umiejetnosc,
    x.lata_doswiadczenia
FROM {{ source('raw_mongo', 'raw_pracownicy') }} AS t,
UNNEST([
    STRUCT('Java' AS umiejetnosc, t.Doswiadczenie.`Java` AS lata_doswiadczenia),
    STRUCT('C++' AS umiejetnosc, t.Doswiadczenie.`C++` AS lata_doswiadczenia),
    STRUCT('MongoDB' AS umiejetnosc, t.Doswiadczenie.MongoDB AS lata_doswiadczenia),
    STRUCT('C#' AS umiejetnosc, t.Doswiadczenie.`C#` AS lata_doswiadczenia),
    STRUCT('Python' AS umiejetnosc, t.Doswiadczenie.Python AS lata_doswiadczenia),
    STRUCT('Angular' AS umiejetnosc, t.Doswiadczenie.Angular AS lata_doswiadczenia),
    STRUCT('Elixir' AS umiejetnosc, t.Doswiadczenie.Elixir AS lata_doswiadczenia),
    STRUCT('Robot' AS umiejetnosc, t.Doswiadczenie.Robot AS lata_doswiadczenia),
    STRUCT('Selenium' AS umiejetnosc, t.Doswiadczenie.Selenium AS lata_doswiadczenia),
    STRUCT('SapERP' AS umiejetnosc, t.Doswiadczenie.SapERP AS lata_doswiadczenia)
]) AS x
WHERE x.lata_doswiadczenia IS NOT NULL
