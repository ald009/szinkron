select	datum, hazai_pontok, vendeg_pontok from merkozesek where hazai_pontok = (select MAX(hazai_pontok) from merkozesek);

select nev, pozicio, magassag_cm from jatekosok where magassag_cm = (select max(magassag_cm) from jatekosok);

select nev, szuletesi_ev from jatekosok where szuletesi_ev = (select max(szuletesi_ev) from jatekosok);

select id, datum, nezoszam from merkozesek where nezoszam = (select max(nezoszam) from merkozesek);

select nev, magassag_cm from jatekosok where magassag_cm > (select avg(magassag_cm) from jatekosok);

select a.nev, hazai_pontok from merkozesek join csapatok a on merkozesek.hazai_csapat_id = a.id
 where hazai_pontok = (select max(hazai_pontok) from merkozesek);
 
 select id, datum, hazai_pontok, vendeg_pontok from merkozesek where hazai_pontok < (select avg(hazai_pontok) from merkozesek);
 
 select j.nev , jatekos_id from statisztikak join jatekosok j on statisztikak.jatekos_id = j.id where pontok = (select max(pontok) from statisztikak);
 
 -- 2
 select nev, csapat_id
 
 -- 11 es feladat:
 -- where id (jatekos?) in (select ...)