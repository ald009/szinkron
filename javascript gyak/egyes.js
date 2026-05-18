let muvelet = "+";
let egyik = 0;
let masik = 0;
let szamoltunk = false;


function muv(mit){
    muvelet = mit;
    egyik = parseFloat(kijelzo.value);
    kijelzo.value = "";

}

function beir(mit){
    if (szamoltunk == true)
    {
        kijelzo.value = "";
        szamoltunk = false;
    }
    kijelzo = document.getElementById("kijelzo");
    kijelzo.value = kijelzo.value + mit;
}

function clear(){
    kijelzo.value = "";
}


function szamold() {
     masik = parseFloat(kijelzo.value)

    if (muvelet == "+"){
       kijelzo.value = egyik + masik;
    }

    if (muvelet == "-"){
       kijelzo.value = egyik - masik;
    }

    if (muvelet == "x"){
       kijelzo.value = egyik * masik;
    }

    if (muvelet == "÷"){
       kijelzo.value = egyik / masik;
    }
    szamoltunk = true;
}