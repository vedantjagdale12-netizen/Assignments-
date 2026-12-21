
 /*  function f1(a,b) {
    let c = a + b;
    console.log(`c->${c}`);
 } */

/*function alias  */
/* let my=f1
f1(10,20)
my(100,200)
 */


 
/* const minus=function (n1,n2){

console.log(`sub->${n1-n2}`)

}
minus(120,20)
 */




/* const dev= n => console.log("Sqare of n->"+n*n)
dev(10) */

/* function addition(n1,n2,n3 ){
    const sum=n1+n2+n3;
    return sum;


}

function average(addition){

console.log(`average->${addition/3}`)

}

average(addition(10,20,30)) */

const p1={}
console.log(p1);

p1.name="vedant"
p1.age=21
p1.city="pune"
p1["country"]="India"
console.log(p1);

const a1=[]

a1.push(10)
a1.push(20)
a1.push(30)
a1.push(40)
a1.push(50)
a1.push(60)


console.log(a1[5]);


let i;
/* for(i=0;i<a1.length;i++){

    console.log(a1[i])
} */



const a2=[1,2,3,4,5,6,7,8]

const a3=a2.filter(n=>n%2==0)
console.log(a3);
