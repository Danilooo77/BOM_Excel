-- dbo.BOM_Excel source

--CREATE VIEW dbo.BOM_Excel AS
WITH T3 AS (
    SELECT 
        CONCAT(wz.Przewod ,'/', wz.Tuleja ,'/', wz.TulejaAlu ) AS "3in1",
        wz.*,
        CONCAT(wz.Przewod ,'/', wz.Tuleja ,'/', wz.TulejaAlu ,'/', REPLACE(wz.Zakucie, '.', ',')) AS "4in1"
    FROM dbo.HS_WymiaryZakucia AS wz
)
SELECT  DISTINCT--WISUALIZACJA DLA EXCELA 
'' "1 kolumna"
, "Hose"
, "Symbol1"
, "OpisWęża"
,"DN" "Średnica"
, "SymbolWęża" 
,CASE WHEN T1."Ciecie" IS NULL AND T2."Ciecie" IS NULL AND T4."Ciecie" IS NULL AND "SymbolKońcówka1" IS NOT NULL AND "SymbolKońcówka2" IS NOT NULL AND "SymbolKońcówka3" IS NOT NULL THEN 'BrakObu'
      WHEN T1."Ciecie" IS NULL AND "SymbolKońcówka1" IS NOT NULL THEN 'BrakPierwsej' 
      WHEN T2."Ciecie" IS NULL AND "SymbolKońcówka2" IS NOT NULL THEN 'BrakDrugiej'
      WHEN T4."Ciecie" IS NULL AND "SymbolKońcówka3" IS NOT NULL THEN 'BrakTrzeciej'
      ElSE REPLACE("Długość całkowita" - ISNULL(T1."Ciecie",0) - ISNULL(T2."Ciecie",0) - ISNULL(T4."Ciecie",0), '.', ',')
END"Ciąć"
--,"Długość całkowita" - ISNULL(T1."Ciecie",0) - ISNULL(T2."Ciecie",0) - ISNULL(T4."Ciecie",0) "Cięcie2"
,"Ochrona1"
,"końcówka1"
,"Opiskońcówka1"
,"SymbolKońcówka1"
,"kąt1"
,"końcówka2"
,"Opiskońcówka2"
,"SymbolKońcówka2"
,"kąt2"
,CONCAT("Układ Końcówek",CASE WHEN "Układkońcówka3" IS NOT NULL THEN ' +' END,"Układkońcówka3") "Układ Końcówek"
, "ilość w zestawie"
, "Symbol0"
,"Długość całkowita"
,"Tuleja1"
,"NazwaTuleja1"
,"Tuleja2"
,"NazwaTuleja2"
,ISNULL("TulejaOchronna1",'NULL') "TulejaOchronna1"
,"NazwaTulejaOchronna1"
,ISNULL("TulejaOchronna2",'NULL') "TulejaOchronna2"
,"NazwaTulejaOchronna2"
,"Szybkozłącze"
,"Uwagi0"
,"końcówka3"
,"Opiskońcówka3"
,"SymbolKońcówka3"
,"DN"
,REPLACE(T1."Ciecie", '.', ',') "Ciecie1"
,REPLACE(T2."Ciecie", '.', ',') "Ciecie2"
,REPLACE(T4."Ciecie", '.', ',') "Ciecie3","Gruppa0",Nazwa0
,CASE WHEN "SymbolKońcówka1" IS NULL AND Tuleja1 IS NULL THEN 0 
      WHEN SymbolWęża = '06.AERO.EC112-04' AND "Tuleja1" = '11.0301.060000VA' AND "SymbolKońcówka1" IN ('10.1011.061001VA','10.1011.061091VA') THEN 17.0
      ELSE ISNULL(T3_1.Zakucie,T3_2.Zakucie) END "Zakucie1"
,CASE WHEN "SymbolKońcówka2" IS NULL AND Tuleja2 IS NULL THEN 0 
   	  WHEN SymbolWęża = '06.AERO.EC112-04' AND "Tuleja2" = '11.0301.060000VA' AND "SymbolKońcówka2" IN ('10.1011.061001VA','10.1011.061091VA') THEN 17.0
      ELSE ISNULL(T3_3.Zakucie,T3_4.Zakucie) END "Zakucie2"
,ISNULL(T3_11.Zakucie,T3_12.Zakucie) "ZakucieALU1"
,ISNULL(T3_13.Zakucie,T3_14.Zakucie) "ZakucieALU2","DlaSortKo1","DlaSortKo2","Nazwa1",CASE WHEN LEFT("Symbol1",7) = 'Ochrona' THEN 'Y' ELSE T5.Pila END "Pila",T6.PelnaCharakterystyka
FROM(SELECT DISTINCT T0.Symbol0,T0.Nazwa0,T0."Uwagi0"
		,T0."Skladnik_id1"
		,T0.Symbol1
		,T0."Nazwa1","Gruppa0"
		,MAX(CASE WHEN "specSymb" LIKE 'Dodatek%' OR "Symbol1" Like 'ochrona%' THEN T0.Nazwa2 END) "Hose"
		,MAX(CASE WHEN "specSymb" = 'Wąż1' THEN T0.Symbol2 END) "SymbolWęża"
		,MAX(CASE WHEN "specSymb" = 'Wąż1' THEN T0.NazwaNasza ELSE 'Dodatek' END) "Wąż"
		,MAX(CASE WHEN "specSymb" = 'Wąż1' THEN CASE WHEN ISNULL(T0."Wyznacznik_kontrachenta",'') = '' THEN 'BRAK' ELSE T0."Wyznacznik_kontrachenta" END END) "OpisWęża"
		,MAX(CASE WHEN "specSymb" = 'Końcówka1' AND ( T0."Gruppa2" like 'Zak%' or "symbD" in ('DICSA(1)')) THEN T0."Wyznacznik_kontrachenta" +"Materiał"
				  WHEN "specSymb" = 'Końcówka1' THEN T0.NazwaNasza +"Materiał"END) "końcówka1"
		,MAX(CASE WHEN "specSymb" = 'Końcówka1' THEN T0."Wyznacznik_kontrachenta" END) "Opiskońcówka1"
		,MAX(CASE WHEN "specSymb" = 'Końcówka1' THEN T0.Stopnie END) "kąt1"
		,MAX(CASE WHEN "specSymb" = 'Końcówka2' AND (T0."Gruppa2" like 'Zak%' or "symbD" in ('DICSA(1)')) THEN T0."Wyznacznik_kontrachenta" +"Materiał"
			      WHEN "specSymb" = 'Końcówka2' THEN T0.NazwaNasza +"Materiał"
				  ELSE CASE WHEN "specSymb" = 'Końcówka1' AND T0."Ilość2" >= 2  AND (T0."Gruppa2" like 'Zak%' or "symbD" in ('DICSA(1)'))  THEN T0."Wyznacznik_kontrachenta" +"Materiał"
				  			WHEN "specSymb" = 'Końcówka1' AND T0."Ilość2" >= 2  THEN T0.NazwaNasza +"Materiał" END END) "końcówka2"
		,MAX(CASE WHEN "specSymb" LIKE 'Końcówka11%' AND (T0."Gruppa2" like 'Zak%' or "symbD" in ('DICSA(1)')) THEN T0."Wyznacznik_kontrachenta" +"Materiał" END) "końcówka3"
		,MAX(CASE WHEN "specSymb" = 'Końcówka2' THEN T0."Wyznacznik_kontrachenta" ELSE CASE WHEN "specSymb" = 'Końcówka1' AND T0."Ilość2" >= 2 THEN T0."Wyznacznik_kontrachenta" END END) "Opiskońcówka2"--T0.* ,
		,MAX(CASE WHEN "specSymb" LIKE 'Końcówka11%' THEN T0."Wyznacznik_kontrachenta" END) "Opiskońcówka3"
		,MAX(CASE WHEN "specSymb" LIKE 'Końcówka11%' THEN SUBSTRING(T0."Nazwa2",CHARINDEX('Złącze',T0."Nazwa2",1)+7,2) END) "Układkońcówka3"
		,MAX(CASE WHEN "specSymb" = 'Końcówka2' THEN T0.Stopnie ELSE CASE WHEN "specSymb" = 'Końcówka1' AND T0."Ilość2" >= 2 THEN T0.Stopnie END END) "kąt2"
		,MAX(CASE WHEN "specSymb" = 'Wąż1' OR "Symbol1" Like 'ochrona%' THEN T0."Ilość2" END)  * 1000 "Długość całkowita"
		,MIN(CAST(REPLACE(T0."Ilość1", ',', '.') AS FLOAT)) "ilość w zestawie"
		,MAX(CASE WHEN "specSymb" = 'Ochrona1' AND "Symbol1" NOT Like 'ochrona%' THEN
		               CASE WHEN T0."Wyznacznik_kontrachenta" like 'SKW%' THEN 
		                         CASE WHEN SUBSTRING(T0.Nazwa1,CHARINDEX('SKW',T0.Nazwa1,1),50) = 'SKW' THEN T0."Wyznacznik_kontrachenta" ELSE SUBSTRING(T0.Nazwa1,CHARINDEX('SKW',T0.Nazwa1,1),50) END
		                    WHEN T0."Wyznacznik_kontrachenta" like 'TEX%' THEN 
		                         CASE WHEN SUBSTRING(T0.Nazwa1,CHARINDEX('TEX',T0.Nazwa1,1),50) = 'TEX' THEN T0."Wyznacznik_kontrachenta" ELSE SUBSTRING(T0.Nazwa1,CHARINDEX('TEX',T0.Nazwa1,1),50) END
		                    ELSE T0."Wyznacznik_kontrachenta" 
		               END  END) "Ochrona1"
--		,MAX(CASE WHEN "specSymb" = 'Ochrona1' AND "Symbol1" NOT Like 'ochrona%' THEN SUBSTRING(T0.Nazwa1,CHARINDEX(T0."Wyznacznik_kontrachenta",T0.Nazwa1,1),50)  END) "Ochrona1"   --12.03.2025
		,MAX(T0. "Układ Końcówek") "Układ Końcówek"
		,MAX(CASE WHEN "specSymb" = 'Tuleja1' THEN T0.Symbol2 END) "Tuleja1"
		,MAX(CASE WHEN "specSymb" = 'Tuleja1' THEN T0."Wyznacznik_kontrachenta" +"Materiał" END) "NazwaTuleja1"
		,MAX(CASE WHEN "specSymb" = 'Tuleja2' THEN T0.Symbol2 ELSE CASE WHEN "specSymb" = 'Tuleja1' AND T0."Ilość2"  >= 2 THEN T0.Symbol2  END END) "Tuleja2"
		,MAX(CASE WHEN "specSymb" = 'Tuleja2' THEN T0."Wyznacznik_kontrachenta" ELSE CASE WHEN "specSymb" = 'Tuleja1' AND T0."Ilość2" >= 2 THEN T0."Wyznacznik_kontrachenta" +"Materiał" END END) "NazwaTuleja2"
		,MAX(CASE WHEN "specSymb" = 'TulejaALU1' THEN T0.Symbol2 +"Materiał" END) "TulejaOchronna1"
		,MAX(CASE WHEN "specSymb" = 'TulejaALU1' THEN T0."Wyznacznik_kontrachenta" END) "NazwaTulejaOchronna1"
		,MAX(CASE WHEN "specSymb" = 'TulejaALU2' THEN T0.Symbol2 ELSE CASE WHEN "specSymb" = 'TulejaALU1' AND "Ilość2" >= 2 THEN T0.Symbol2 +"Materiał" END END) "TulejaOchronna2"
		,MAX(CASE WHEN "specSymb" = 'TulejaALU2' THEN T0."Wyznacznik_kontrachenta" ELSE CASE WHEN "specSymb" = 'TulejaALU1' AND T0."Ilość2" >= 2 THEN T0."Wyznacznik_kontrachenta" END END) "NazwaTulejaOchronna2"		
		,MAX(CASE WHEN "specSymb" = 'Końcówka1' THEN T0.Symbol2 END) "SymbolKońcówka1"
		,MAX(CASE WHEN "specSymb" = 'Końcówka2' THEN T0.Symbol2 ELSE CASE WHEN "specSymb" = 'Końcówka1' AND T0."Ilość2" >= 2 THEN T0.Symbol2 END END) "SymbolKońcówka2"
		,MAX(CASE WHEN "specSymb" LIKE 'Końcówka11%' THEN T0.Symbol2 END) "SymbolKońcówka3"
		,MAX(CASE WHEN "specSymb" = 'Szybkozłącze1' THEN T0."Wyznacznik_kontrachenta" END) "Szybkozłącze"
		,MAX(CASE WHEN "specSymb" = 'Wąż1' THEN T0."DN" END) "DN"
		,MAX(CASE WHEN "specSymb" = 'Końcówka1'THEN "DlaSortKo" END) "DlaSortKo1"
		,MAX(CASE WHEN "specSymb" = 'Końcówka2' THEN T0.NazwaNasza
			     WHEN "specSymb" = 'Końcówka1' AND T0."Ilość2" >= 2  THEN  "DlaSortKo" END) "DlaSortKo2"
		FROM(
			SELECT T0.*
			,CASE WHEN T0."Nazwa2" LIKE '%DN__ %' THEN SUBSTRING(T0."Nazwa2",CHARINDEX('DN', T0."Nazwa2",1),4) END "DN"
			,CASE WHEN SUM(CASE WHEN T0."specSymb" IN ('Końcówka1','Końcówka2') THEN T0."Ilość2" ELSE 0 END ) OVER (PARTITION BY Symbol0, T0."Symbol(1)" ORDER BY Stopnie) >= 2
 					AND SUM(CASE WHEN T0."Stopnie" NOT IN ('0°') THEN T0."Ilość2" ELSE 0 END) OVER (PARTITION BY Symbol0, T0."Symbol(1)" ORDER BY Stopnie) >= 2 
 				  THEN CASE 
	 				   WHEN T0."Nazwa(1)" like '%0-%' THEN SUBSTRING(T0."Nazwa(1)", CHARINDEX('0-', T0."Nazwa(1)")-1 ,10) 
	 				   WHEN T0."Nazwa(1)" like '%0°-%' THEN SUBSTRING(T0."Nazwa(1)", CHARINDEX('0°-', T0."Nazwa(1)")-1 ,10) 
	 				   ELSE 'Standart' END
			END "Układ Końcówek",
			CASE WHEN "specSymb" like '%Dodatek%'  OR 
					  "specSymb" like '%Ochrona%' AND T0."Symbol(1)" = T0."Symbol0" AND "Spr" = 'Check' THEN "specSymb" ELSE T0."Symbol(1)" END "Symbol1",
			CASE WHEN "specSymb" like '%Dodatek%' OR 
					  "specSymb" like '%Ochrona%'AND T0."Symbol(1)" = T0."Symbol0" AND "Spr" = 'Check' THEN CONCAT("specSymb",'_',T0."Nazwa(1)") ELSE T0."Nazwa(1)" END "Nazwa1"
FROM(SELECT T0.ID0,
          "Gruppa0",
		T0.Symbol0, 
		T0.Nazwa0,
		T0."Uwagi0",
		T0."Skladnik_id1",
		T0.Symbol1 "Symbol(1)",
		T0."Nazwa1" "Nazwa(1)",
		--CASE WHEN T0."Nazwa1" AND T0."Stopnie" like '%0-%' THEN '0-' ELSE NULL END "układ",
		T0."Gruppa1",
		T0."Ilość1",
		--CASE WHEN "Nazwa1" = "Nazwa0" THEN '1,0' ELSE "Ilość1" END "Ilość1",
		T0."SymbolDlaUrzadzeniaFiskalnego1",
		T0."Nazwa_u_Kontrahenta1",
		T0."Gruppa2",
		--CONCAT(T0."wąż2",ROW_NUMBER() OVER (PARTITION BY T0."Nazwa1" ,T0.id0,T0."wąż2",T0."Skladnik_id1" ORDER BY T0.id0,(CASE WHEN T0.Nazwa2 like '%Zaku%' THEN 1 ELSE 0 END),ISNULL(CHARINDEX(CONCAT(T1.Rodzaj,' ',T1.Rozmiar),Nazwa1,1),0),T0.Stopnie)) "specSymb",
		CONCAT(T0."wąż2",ROW_NUMBER() OVER (PARTITION BY T0.id0,T0."wąż2",T0."Skladnik_id1" ORDER BY T0.id0,"CzyZak","CzyJestWNazwie",T0.Stopnie)) "specSymb",
		T0."Skladnik_Id2" ,
		T0.Symbol2,
		CASE WHEN T0."wąż2" = 'Końcówka' THEN CASE WHEN CONCAT(T0.Rodzaj,' ',T0.Rozmiar) <>  ' ' THEN CONCAT(T0.Rodzaj,' ',T0.Rozmiar) ELSE "Nazwa_u_Kontrahenta2" END ELSE T0."Nazwa2" END "NazwaNasza" ,
		T0.Nazwa2,
		T0."Stopnie",
		T0."Ilość2",
		T0."SymbolDlaUrzadzeniaFiskalnego2",
		T0."Nazwa_u_Kontrahenta2" "Wyznacznik_kontrachenta",
		--CASE WHEN T0."wąż2" IN('Wąż','Szybkozłącze1') THEN T0."Nazwa_u_Kontrahenta2" ELSE T0."Symbol_u_Kontrahenta2" END "Wyznacznik_kontrachenta",
		T0.Rodzaj1,T0."Spr"
		,CASE WHEN T0."wąż2" = 'Końcówka' THEN CONCAT(T0.Rodzaj,' ',T0.Rozmiar) END "DlaSortKo","Materiał"
FROM(SELECT T0.ID0,T0.Symbol0, T0."Gruppa1",T0."Nazwa0",T0."Uwagi0","Gruppa0",
		case when T0.Nazwa1 = T0."Nazwa2" AND "Gruppa0" <> 'X: BL KOMPLETY' THEN T0."Nazwa0" ELSE T0.Nazwa1 END "Nazwa1",  ----X: BL KOMPLETY
		case when T0.Skladnik_Id1 = T0.Skladnik_Id2 AND "Gruppa0" <> 'X: BL KOMPLETY'  THEN T0.ID0 ELSE T0.Skladnik_Id1 END "Skladnik_id1",
		case when T0.Symbol1 = T0."Symbol2"  AND "Gruppa0" <> 'X: BL KOMPLETY' THEN T0."Symbol0" ELSE T0.Symbol1 END "Symbol1", 
		case when T0.Symbol1 = T0."Symbol2" AND "Gruppa0" <> 'X: BL KOMPLETY' THEN  
		     CASE WHEN T0."SymbolDlaUrzadzeniaFiskalnego1" = 'm' THEN 1 ELSE T0."Ilość1" END ELSE T0."Ilość1" END "Ilość1",
		(CASE WHEN T0.Nazwa2 like '%Zaku%' THEN 1 ELSE 0 END) "CzyZak",
		ISNULL(CHARINDEX(CONCAT(T2.Rodzaj,' ',T2.Rozmiar),Nazwa1,1),0) "CzyJestWNazwie",
		T2.Rodzaj,
		T2.Rozmiar,
		--REPLACE(CAST(T0."Ilość1" AS VARCHAR), '.', ',') "Ilość1",
		--CASE WHEN T0.Symbol0 = case when T0.Symbol1 = T0."Symbol2" AND T0.Rodzaj1 != 'KT' THEN T0."Symbol0" ELSE T0.Symbol1 END  THEN 1 ELSE T0."Ilość1" END "Ilość1",
		T0."SymbolDlaUrzadzeniaFiskalnego1",
		T1."Nazwa" "Nazwa_u_Kontrahenta1",
		T1."Symbol" "Symbol_u_Kontrahenta1",
		T0."Gruppa2",
		T0.Skladnik_Id2 ,
		T0.Symbol2,
		T0.Nazwa2 ,
		T0.Rodzaj1,
		T2.Stopnie,
		--CASE 
		--	WHEN T0.Nazwa2 like '%90° K %' THEN '90K°'
		--	--WHEN T0.Nazwa2 like '%90°%' THEN '90KCS°'
		--	WHEN T0.Nazwa2 like '%90K°%' THEN '90K°'
		--	WHEN T0.Nazwa2 like '%90°%' THEN '90°'
		--	WHEN T0.Nazwa2 like '%45°%' THEN '45°'
		--	--WHEN T0.Nazwa2 like '%90°%' THEN '90°'
		--ELSE '0°' END "Stopnie",
		T0."Ilość2",
		T0."SymbolDlaUrzadzeniaFiskalnego2",
		CASE WHEN T10."Nazwa" IS NULL THEN T1."Nazwa" ELSE T10."Nazwa" END "Nazwa_u_Kontrahenta2" ,
		CASE WHEN T10."Symbol" IS NULL THEN T1."Symbol" ELSE T10."Symbol" END "Symbol_u_Kontrahenta2" ,
		CASE 
			 WHEN "Cechy2" LIKE '%Wąż,%' THEN 'Wąż'
		     WHEN "Cechy2" LIKE '%Końcówka,%' OR "Cechy2" LIKE '%Zakucie%' THEN 'Końcówka' 
		     WHEN T0.Gruppa2 like '%adapt%' AND T0.Nazwa2 like '%Złącze%' AND "Spr" = 'Check' THEN 'Dodatek'
			 WHEN T0.Gruppa2 like '%adapt%' AND T0.Nazwa2 like '%Złącze%' THEN concat('Końcówka11','',SUBSTRING(T0."Nazwa2",CHARINDEX('Złącze', T0."Nazwa2",1),2))
		     WHEN "Cechy2" LIKE '%Ochrona,%' AND T0.Nazwa2 NOT LIKE 'Taśma' THEN 'Ochrona'
		     WHEN "Cechy2" LIKE '%Etykieta,%' THEN 'Etyketa'
		     WHEN "Cechy2" LIKE '%Tulejka,%' THEN 'Tuleja'
		     WHEN "Cechy2" LIKE '%TulejkaALU,%'  THEN 'TulejaALU'
		     WHEN "Cechy2" LIKE '%Szybkozłącze,%' THEN 'Szybkozłącze'
		     WHEN "Cechy2" LIKE '%Zaślepka,%' AND "Nazwa2" NOT LIKE 'Zaślepka męska%' AND "Nazwa2" NOT LIKE 'Zaślepka żeńska%'  THEN 'Zaślepka'
		     WHEN T0.Symbol0 = case when T0.Symbol1 = T0."Symbol2" AND T0.Rodzaj1 != 'KT' THEN T0."Symbol0" ELSE T0.Symbol1 END 
		                       AND T0.Gruppa2 NOT LIKE 'Ochrona Stop%' 
		                       AND T0.Gruppa2 NOT LIKE 'Uszcze%%'Then 'Dodatek'
		     WHEN T0.Symbol0 = case when T0.Symbol1 = T0."Symbol2" AND T0.Rodzaj1 != 'KT' THEN T0."Symbol0" ELSE T0.Symbol1 END 
		                       AND ((T0.Gruppa2 NOT LIKE 'Ochrona Stop%' 
		                       AND T0.Gruppa2 NOT LIKE 'Uszcze%%') OR (T0.Gruppa2 like '%adapt%' AND T0.Nazwa2 like '%Złącze%')) Then 'Dodatek'
		     WHEN "Cechy2" LIKE '%Dodatek,%' THEN 'Dodatek'   
		     END "wąż2",T0."Spr",
		     CASE WHEN Nazwa2 like '%1.4571' OR Nazwa2 like '%1.4571%' THEN ' | 1.4571'
		     	  WHEN Nazwa2 like '%1.4404' OR Nazwa2 like '%1.4404%' THEN ' | 1.4404'
		     	  ELSE ''
		     END "Materiał"
FROM(SELECT DISTINCT T0.ID "ID0",
		T0.Symbol "Symbol0",
		T0.Nazwa  "Nazwa0",
		--CASE WHEN T3_1.Nazwa like '%X: OEM%' AND T3.Nazwa like '%SZYBKOZŁĄCZA SUCHOODCINAJĄCE%' THEN 'dawaj kurwo' ELSE T0.Uwagi END 
		T0.Uwagi "Uwagi0",
		T9."All" "Cechy0",
		ISNULL(T8.Symbol,'TW') "Rodzaj1",
		T2.Nazwa "Nazwa1",
		T1.Skladnik_Id "Skladnik_Id1",
		T2.Symbol "Symbol1",
		T3.Nazwa "Gruppa1",
		T1.Ilosc "Ilość1",
		T90."All" "Cechy1",
		T3_1.Nazwa "Gruppa0",
		--CASE WHEN T1.Ilosc = CASE WHEN T10.Ilosc IS NULL THEN T1.Ilosc ELSE T10.Ilosc END THEN T1.Ilosc ELSE 1 END "Ilość1",
		--CASE WHEN T3.Nazwa NOT IN ('ZAŚLEPKI / ZNACZNIKI') THEN 1 ELSE T1.Ilosc END "Ilość1",
		T7.SymbolDlaUrzadzeniaFiskalnego "SymbolDlaUrzadzeniaFiskalnego1",
		CASE WHEN T10.Skladnik_Id IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T1.Skladnik_Id ELSE T10.Skladnik_Id END "Skladnik_Id2" ,
		CASE WHEN T30.Nazwa IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T3.Nazwa ELSE T30.Nazwa END "Gruppa2",
		CASE WHEN T20.Symbol IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T2.Symbol ELSE T20.Symbol END "Symbol2",
		CASE WHEN T20.Nazwa IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T2.Nazwa ELSE T20.Nazwa END "Nazwa2",
		CASE WHEN T10.Ilosc IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T1.Ilosc ELSE T10.Ilosc END "Ilość2",
		CASE WHEN T20.Nazwa IS NULL  AND T3_1.Nazwa IN ('X: BL KOMPLETY','X: Zentex') THEN 'Check' ELSE 'OK' END "Spr", --'X: Zentex',
		CASE WHEN T70.SymbolDlaUrzadzeniaFiskalnego IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T7.SymbolDlaUrzadzeniaFiskalnego ELSE T70.SymbolDlaUrzadzeniaFiskalnego END "SymbolDlaUrzadzeniaFiskalnego2",
				CASE WHEN T20.Nazwa IS NULL OR T90."All" LIKE '%Dodatek,%' THEN T90."All" ELSE T92."All" END "Cechy2",CASE WHEN T20.Id = NULL THEN 'Y' END "Changed"
FROM Nexo_HS.ModelDanychContainer.Asortymenty T0
	left join Nexo_HS.ModelDanychContainer.SkladnikiKompletu T1 ON T1.Komplet_Id = T0.Id  
    left join Nexo_HS.ModelDanychContainer.SkladnikiKompletu T10 ON T10.Komplet_Id = T1.Skladnik_Id AND T10.Komplet_Id NOT IN (SELECT ID FROM ModelDanychContainer.Asortymenty WHERE Nazwa LIKE 'Trójnik pomi%EVL%')
    LEFT JOIN Nexo_HS.ModelDanychContainer.Asortymenty T2 ON T1.Skladnik_Id = T2.Id  
    LEFT JOIN Nexo_HS.ModelDanychContainer.Asortymenty T20 ON T10.Skladnik_Id = T20.Id 
    LEFT JOIN Nexo_HS.ModelDanychContainer.GrupyAsortymentu T3_1 ON T3_1.ID = T0.Grupa_Id 
    LEFT JOIN Nexo_HS.ModelDanychContainer.GrupyAsortymentu T3 ON T3.ID = T2.Grupa_Id 
    LEFT JOIN Nexo_HS.ModelDanychContainer.GrupyAsortymentu T30 ON T30.ID = T20.Grupa_Id 
    left join Nexo_HS.ModelDanychContainer.JednostkiMiarAsortymentow T6 On T6.ID = T1.JednostkaMiaryAsortymentu_Id
LEFT JOIN Nexo_HS.ModelDanychContainer.JednostkiMiar T7 ON T7.id = T6.JednostkaMiary_Id 
    left join Nexo_HS.ModelDanychContainer.JednostkiMiarAsortymentow T60 On T60.ID = T10.JednostkaMiaryAsortymentu_Id
    LEFT JOIN Nexo_HS.ModelDanychContainer.JednostkiMiar T70 ON T70.id = T60.JednostkaMiary_Id 
  LEFT JOIN Nexo_HS.ModelDanychContainer.RodzajeAsortymentu T8 ON T8.Id = T0.Rodzaj_Id 
    LEFT JOIN dbo.CechyAsortymentuPodzielone T9 ON T9.NazwaAsortymentu = T0.Symbol
    LEFT JOIN dbo.CechyAsortymentuPodzielone T90 ON T90.NazwaAsortymentu = T2.Symbol
    LEFT JOIN dbo.CechyAsortymentuPodzielone T92 ON T92.NazwaAsortymentu = T20.Symbol
    Where T8.Nazwa NOT IN('Towar','Materiał','Usługa') 
          AND T0.Nazwa NOT LIKE 'Zaśl%' AND T0.Nazwa NOT LIKE 'Taśma%' AND T0.Nazwa NOT LIKE 'Rur%' AND T3.Nazwa NOT LIKE '%RURY%' AND T3.Nazwa NOT LIKE '%RURA%'
           AND T2.Nazwa NOT LIKE 'Taśma%' AND ISNULL(T30.Nazwa,'1') NOT LIKE '%RURY%' AND ISNULL(T30.Nazwa,'1') NOT LIKE '%RURA%'
          AND T3_1.Nazwa NOT IN ('AA GOTOWE PRZEWODY','MOCOWANIA RUR DIN3015 KOMPLETNE','Y: ZASILACZE','ZZ VIBRO','Y: BLOKI ZAWOROWE','X: FADROMA','FLANSZE: SAE','FLANSZE: DO SPAWANIA / INNE','MOCOWANIA RUR DIN3015 ELEMENTY','Y: POMPY MOOG','WĘŻE PRZEMYSŁOWE: RÓŻNE / STALOWE','KOŃCÓWKI SAE: SFL / SFS / SFC','KOŃCÓWKI: INTERLOCK','KOŃCÓWKI DKOL / CEL','KOŃCÓWKI JIC: DKJ / AGJ',
								'Y: FILTRY','RURY: Gotowe','ZZ KOMPLETY SKŁADANKI','X: STADLER','PNEUMATYKA WĘŻE / PISTOLETY','X: Serveone','USZCZELKI: Cu','Y: MIKROZASILACZE',
								'Y: ELEMENTY METALOWE','POMIARÓWKA ELEMENTY','KARCHER: GOTOWE PRZEWODY','USZCZELNIENIA','Y: SIŁOWNIKI','PNEUMATYKA: PRZYGOTOWANIE POWIETRZA',
								'ARMATURA PRZEMYSŁOWA','ZAWORY: OSPRZĘT','ZAWORY: KULOWE','Ż MASZYNY: RÓŻNE','Y: DZIELNIKI STRUMIENIA','AA USŁUGI','ZZ USŁUGI WŁASNE','ŻŻ: nieużywane',
								'Y: SPRZĘGŁA','POMIARÓWKA GOTOWE PRZEWODY','Y: NORMALIA','ADAPTERY: BSP','Y: ZBIORNIKI + OSPRZĘT','Y: ROZDZIELACZE NG06 - CETOP 3','ADAPTERY: DIN','Y: ROZDZIELACZE NG10 - CETOP 5',
								'ZZ USŁUGI ZEWNĘTRZNE','Y: ELEKTRYKA','Y: MIKROZASILACZE - KOMPONENTY','Y: ROZDZIELACZE MOBILNE','ZAŚLEPKI / ZNACZNIKI','Y: ROZDZIELACZE CETOP - OSPRZĘT','ZAKUCIA: AEROQUIP'
							    ,'ADAPTERY: INSTRUMENTATION','SZYBKOZŁĄCZA PUSH/PULL','ADAPTERY: JIC','Y: SILNIKI ELEKTRYCZNE','MANOMETRY','ADAPTERY: ORFS','Y: POMPY ZĘBATE','Y: POMPY CZĘŚCI ZAMIENNE',
								'Y: ZAWORY NABOJOWE','SMAROWNICZE','KÄRCHER','WATERBLAST','Y: AKUMULATORY')
		--AND T0.Symbol IN ('6009185_B')
		--AND T0.Symbol IN ('BL.5306298')
		AND T2.Symbol IN ('BL.00405_P14-H04053')
		--AND T2.Nazwa like('Zaś%')			
    )T0  
    left join (SELECT DISTINCT "Symbol", Asortyment_Id, CASE WHEN Nazwa IS NULL or Nazwa = ' ' THEN 'Brak' ELSE Nazwa END "Nazwa",Podmiot_Id  "PD"
    			FROM Nexo_HS.ModelDanychContainer.DaneAsortymentuDlaPodmiotow 
    			WHERE Podmiot_Id = 117426)T1 ON T1.Asortyment_Id  = case when T0.Skladnik_Id1 = T0."Skladnik_Id2" THEN T0.ID0 ELSE T0.Skladnik_Id1 END 
    left join (SELECT DISTINCT "Symbol", Asortyment_Id, CASE WHEN Nazwa IS NULL or Nazwa = ' ' THEN 'Brak' ELSE Nazwa END "Nazwa",Podmiot_Id  "PD"
    			FROM Nexo_HS.ModelDanychContainer.DaneAsortymentuDlaPodmiotow 
    			WHERE Podmiot_Id = 117426)T10 ON T10.Asortyment_Id = T0.Skladnik_Id2 
    			LEFT JOIN Nexo_HS.dbo.TabelaKoncowek T2 on T2."ID" = T0."Skladnik_Id2"
    LEFT JOIN (SELECT T12.Id, T12.PelnaCharakterystyka,nr3,nr4,nr5,nr6
    			FROM  ModelDanychContainer.Asortymenty T12
				OUTER APPLY (
				    SELECT  MAX(CASE WHEN ItemOrder = 3 THEN Item END) AS nr3, --Stopnie1
					        MAX(CASE WHEN ItemOrder = 4 THEN Item END) AS nr4, --Koncowka1
					        MAX(CASE WHEN ItemOrder = 5 THEN Item END) AS nr5, --Stopnie2
					        MAX(CASE WHEN ItemOrder = 6 THEN Item END) AS nr6 --Koncowka2
				    FROM (
				        SELECT LTRIM(RTRIM(REPLACE(value, '&nbsp;', ''))) AS Item, ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS ItemOrder
				        FROM STRING_SPLIT(REPLACE(REPLACE(T12.PelnaCharakterystyka, '<br>',''), '&nbsp;\|/&nbsp;', '|'), '|') ) AS SplitWithOrder
				) AS S)T3 on T3.id = case when T0.Skladnik_id1 = T0.Skladnik_id2 THEN T0.Id0 END
     --WHERE T0."Gruppa0" ='X: BL KOMPLETY'
   )T0
     WHERE T0.Gruppa2 NOT LIKE '%RURY%' 
     )T0  --AND T0.Symbol = '6000709' WHERE T0.Symbol0 ='BL.309_9014157.B'
     )T0
              left join (SELECT DISTINCT T0."Symbol" "SymbolUDostawcy", T1.Symbol,T2.NazwaSkrocona,T2.Sygnatura_PelnaSygnatura "symbD" ,CASE WHEN T0.Nazwa IS NULL or T0.Nazwa = ' ' THEN 'Brak' ELSE T0.Nazwa END "Nazwa",AsortymentDlaKtoregoDostawcaPodstawowy_Id  "PD"
    			FROM ModelDanychContainer.DaneAsortymentuDlaPodmiotow T0
    			LEFT JOIN ModelDanychContainer.Asortymenty T1 on T1.Id = T0.Asortyment_Id
    			LEFT JOIN ModelDanychContainer.Podmioty T2 ON T2.Id  = T0.Podmiot_Id  
    			WHERE AsortymentDlaKtoregoDostawcaPodstawowy_Id IS NOT NULL)T11 ON T11.Symbol  = T0.Symbol2
    WHERE T0.Nazwa2 NOT like '%Tablic%' --AND T0.Symbol0 = '5308927_B'
    --and "Gruppa0" = 'X: OEM'
 	GROUP BY T0.Symbol0
 		,T0.Nazwa0
		,T0."Skladnik_id1"
		,T0."Nazwa1"
		,T0.Symbol1
		,T0."Uwagi0"
		,"Gruppa0"
		)Final
LEFT JOIN dbo.HS_DostawcaPodstawowyCiecie T1 ON T1.Nazwa = Final."Opiskońcówka1"
LEFT JOIN dbo.HS_DostawcaPodstawowyCiecie T2 ON T2.Nazwa = Final."Opiskońcówka2"
LEFT JOIN dbo.HS_DostawcaPodstawowyCiecie T4 ON T4.Nazwa = Final."Opiskońcówka3"
LEFT JOIN T3 AS T3_1 ON T3_1."3in1" = CONCAT("SymbolWęża", '/', "Tuleja1", '/NULL')
LEFT JOIN T3 AS T3_2 ON T3_2."3in1" = CONCAT("SymbolWęża", '/', "SymbolKońcówka1", '/NULL')
LEFT JOIN T3 AS T3_3 ON T3_3."3in1" = CONCAT("SymbolWęża", '/', "Tuleja2", '/NULL')
LEFT JOIN T3 AS T3_4 ON T3_4."3in1" = CONCAT("SymbolWęża", '/', "SymbolKońcówka2", '/NULL')
LEFT JOIN T3 AS T3_11 ON T3_11."3in1" = CONCAT("SymbolWęża", '/', "Tuleja1", '/' , CASE WHEN "TulejaOchronna1" != 'NULL' THEN "TulejaOchronna1" END )
LEFT JOIN T3 AS T3_12 ON T3_12."3in1" = CONCAT("SymbolWęża", '/', "SymbolKońcówka1", '/', CASE WHEN "TulejaOchronna1" != 'NULL' THEN "TulejaOchronna1" END)
LEFT JOIN T3 AS T3_13 ON T3_13."3in1" = CONCAT("SymbolWęża", '/', "Tuleja2", '/', CASE WHEN "TulejaOchronna2" != 'NULL' THEN "TulejaOchronna2" END)
LEFT JOIN T3 AS T3_14 ON T3_14."3in1" = CONCAT("SymbolWęża", '/', "SymbolKońcówka2", '/', CASE WHEN "TulejaOchronna2" != 'NULL' THEN "TulejaOchronna2" END)
LEFT JOIN HS_CofiguracjaWeza T5 on T5.SymbolUDostawcy LIKE Final."OpisWęża"
LEFT JOIN ModelDanychContainer.Asortymenty T6 ON T6.Symbol = final.Symbol1 
--where symbol1 = 'M-0618-160-0058'
--WHERE Symbol1 = 'BL.5305722_5305721' 
--where Symbol0 = 'STADLER.12755736'
--SymbolKońcówka3 IS NOT NULL
--WHERE "Symbol0" = '6017496_A'
--Where ("OpisWęża" = 'DK26S' AND "końcówka1" = 'T2041-0609' AND "końcówka2" = 'T2241-0609' AND [Długość całkowita] = '375' ) OR ("OpisWęża" = 'DK26S' AND "końcówka2" = 'T2041-0609' AND "końcówka1" = 'T2241-0609' AND [Długość całkowita] = '375')
--IS NOT NULL Symbol0 = 'BL.2004.1' --
--WHERE "SymbolWęża" = '06.AERO.EC112-04'
--WHERE symbol0 IN ('H-PRZ-0001','H-PRZ-0029','H-PRZ-0356')--WHERE "SymbolKońcówka2";