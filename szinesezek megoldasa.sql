-- 2
select nev from szineszek where nemzetiseg != "amerikai" order by nev;
-- 3
select cim, megjelenes_eve, rendezo from filmek where mufaj = "vígjáték" order by megjelenes_eve asc;
-- 4
select cim, mufaj, megjelenes_eve, jegy_ar from filmek where jegy_ar > 2500 and megjelenes_eve > 2019 order by jegy_ar desc, megjelenes_eve desc limit 5;
-- 5
select mufaj, count(id) as filmszam from filmek group by mufaj order by filmszam;
-- 6
select sz.nev, sz.nemzetiseg, f.cim, szerepnev, foszerep from szerepek 
join szineszek sz on szerepek.szineszid = sz.id join filmek f on szerepek.filmid = f.id 
where f.rendezo = "Christopher Nolan" order by f.cim, foszerep desc, sz.nev;
-- 7
select cim, megjelenes_eve, mufaj, rendezo from filmek left join szerepek sz on filmek.id = sz.filmid 
where sz.filmid is NULL order by megjelenes_eve;
-- 8
select nev, szuletesi_ev from szineszek where nemzetiseg = (select nemzetiseg from szineszek where nev = "Cillian Murphy") and nev != "Cillian Murphy";
-- 9
update filmek set rendezo = "Denis Villeneuve-Tremblay" where rendezo = "Denis Villeneuve";
-- 10
delete from szerepek where foszerep = 0;
-- 11
select sz.nev, sz.nemzetiseg, count(distinct szr.filmid) as filmek_szama from szineszek sz join szerepek szr on sz.id = szr.szineszid group by sz.id, sz.nev having count(distinct szr.filmid) > 1 order by filmek_szama desc;