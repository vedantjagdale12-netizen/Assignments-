let count=0;
let inc=document.querySelector(".increment");

let dec=document.querySelector(".decrement");
let midd=document.querySelector(".counter-display");
let reset=document.querySelector(".reset");


dec.addEventListener("click",()=>{
    count--;
    midd.innerHTML=count;
});




inc.addEventListener("click",()=>{
    count++;
    midd.innerHTML=count;

}); 

reset.addEventListener("click",()=>{
    count=0;
    midd.innerHTML=count;
})


