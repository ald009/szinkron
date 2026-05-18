function olvas(input) {
    let file = input.files[0];
    let reader = new FileReader();
    reader.readAsText(file);
    reader.onload = function() {
        let szoveg = reader.result;

        class Szavazas{
            constructor(korzet, szavazatok, vnev, knev, part){
                this.korzet = korzet;
                this.szavazatok = szavazatok;
                this.vnev = vnev;
                this.knev = knev;
                this.part = part;
            }
        }


        let szavazas = [];
        let sorok = szoveg.split("\r\n");
        for(let i = 0; i < sorok.length-1; i++){
            let adatok = sorok[i].split(" ");

            let h = new Szavazas(parseInt(adatok[0]), parseInt(adatok[1]), adatok[2], adatok[3], adatok[4]);
            szavazas.push(h);
        }
        console.log(szavazas);

        console.log("Az indult jelöltek száma: " + szavazas.length);

        let tisz = 0;
        for(let i = 0; i < szavazas.length; i++){
            if(szavazas[i].part == "TISZ"){
                tisz++;
            }
        }    

        console.log("Ennyi jelöltet indított a TISZ nevű párt: " + tisz);

        let kis = 300;

        for(let i = 0; i < szavazas.length; i++){
            if(szavazas[i].korzet == 8 && szavazas[i].szavazatok <= kis){
                kis = szavazas[i].szavazatok;
            }
        }

        console.log("A 8. körzetben a legkevesebb szavazatot kapó jelölt: " + kis);

        let korzetenkent = [0, 0, 0, 0, 0, 0, 0, 0];
        let epkor = 0;

        for(let i = 0; i < 8; i++){
            for (const h of szavazas) {
                if(h.korzet == epkor+1){
                    korzetenkent[epkor] = korzetenkent[epkor] + h.szavazatok;
                }
            }
            console.log((epkor+1) + ". körzetben összesen " + korzetenkent[epkor] + " ember szavazott.");
            epkor++;
        }
        
        for (const h of szavazas){
            if(h.korzet == 1){
                console.log("1. körzetben induló jelölt: " + h.vnev + " " + h.knev + " és szavazatainak száma: " + h.szavazatok);
            }
        }

    }
}