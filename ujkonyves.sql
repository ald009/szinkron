-- 2
select cim, szerzo, kiadas_ev from konyvek order by kiadas_ev desc, cim;
-- 3
select nev, kor, foglalkozas from olvasok where varos = "Budapest" order by kor desc;
-- 4
select cim, szerzo, oldalszam from konyvek where oldalszam < (select avg(oldalszam) from konyvek) order by oldalszam desc;