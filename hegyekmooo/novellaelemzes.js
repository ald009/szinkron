function olvas(input) {
    let file = input.files[0];
    let reader = new FileReader();
    reader.readAsText(file);
    reader.onload = function() {
        let szoveg = reader.result;

        class Hegycsucs{
            constructor(nev, magassag, orszag){
                this.nev = nev;
                this.magassag = magassag;
                this.orszag = orszag;
            }
        }


        let hegyek = [];
        let sorok = szoveg.split("\n");
        for(let i = 1; i < sorok.length; i++){
            let adatok = sorok[i].split(";");

            let h = new Hegycsucs(adatok[0], parseInt(adatok[2]), adatok[1]);
            hegyek.push(h);
        }
        console.log(hegyek);

        console.log(`Hegycsúcsok száma: ${hegyek.length} db`);

        let osszeg = 0;
        for (const h of hegyek) {
            osszeg += h.magassag;
        }
        console.log(`Hegycsúcsok átlagos magassága: ${osszeg / hegyek.length} m`);

        let max = hegyek[0];
        for (const h of hegyek) {
            if(h.magassag > max.magassag){ 
                max = h;
            }
        }
        console.log("A legmagasabb hegycsúcs: " + max.nev + " " + max.magassag + "m " + max.orszag);

        let bemag = parseInt(window.prompt("Írj be egy magasságértéket!: "));

        let van = false;
        for (const h of hegyek) {
            if(h.magassag >= bemag && h.orszag == "Börzsöny"){
                van = true;
                break;
            }
        }
        if(van){
            console.log("Van nagyobb hegy mint", bemag, "m a Börzsönyben");
        }        else{
            console.log("Nincs nagyobb hegy mint", bemag, "m a Börzsönyben");
        }

        const lab = 3.280839895;
        let db = 0;
        for (const h of hegyek) {
            if(h.magassag * lab >= 3000){
                db++;
            }
        }
        console.log("3000 lábnál magasabb hegycsúcsok száma: " + db + " db");

        let hegysegek = new Set();
        for (const h of hegyek){ 
            hegysegek.add(h.orszag); 

        }
        for(const hegyseg of hegysegek){
            let db = 0;
            for (const h of hegyek) {
                if(h.orszag == hegyseg){
                    db++;
                }
            }
            console.log(hegyseg + ": " + db + " db");
        }

        for (const h of hegyek) {
            if(h.orszag === "Bükk-vidék"){
                let labmagas = Math.round(h.magassag *lab * 10) / 10;
                console.log(h.nev + ": " + labmagas + " láb");
            }
        }

        
    }
}