-- Cari kart bilgilerini adres ve iletişim bilgileriyle birleştirir.
-- E-fatura e-posta adresinin başındaki "urn:mail:" önekini kaldırır.

SELECT
    CKT.CARKOD AS HESAP_KODU,
    CKT.CARUNVAN AS HESAP_ADI,
    CKT.CARVERHESNO AS [VERGİ_NO],
    CKT.CARVERDAIRE AS [VERGİ_DAİRESİ],
    CONCAT(
        ADR.ADRADRES1, '/',
        ADR.ADRADRES2, '/',
        ADR.ADRULKE, '/',
        ADR.ADRIL, '/',
        ADR.ADRILCE
    ) AS ADRES,
    CASE
        WHEN LEFT(CKT.CAREFATEMAIL, 9) = 'urn:mail:'
            THEN STUFF(CKT.CAREFATEMAIL, 1, 9, '')
        ELSE CKT.CAREFATEMAIL
    END AS [MAİL_1],
    ADR.ADREMAIL1 AS [MAİL_2],
    ADR.ADREMAIL2 AS [MAİL_3],
    ADR.ADRTEL1 AS TELEFON_1,
    ADR.ADRTEL2 AS TELEFON_2,
    ADR.ADRTEL3 AS TELEFON_3
FROM CARKART AS CKT
LEFT JOIN ADRESLER AS ADR
    ON CKT.CARKOD = ADR.ADRKOD1;
