const students = [
{
id: 1,
name: "Rahul Patil",
email: "rahul@gmail.com",
course: "MERN Stack",
marks: 85,
city: "Pune",
isActive: true,
},
{
id: 2,
name: "Priya Sharma",
email: "priya@gmail.com",
course: "Java",
marks: 92,
city: "Mumbai",
isActive: true,
},
{
id: 3,
name: "Amit Deshmukh",
email: "amit@gmail.com",
course: "Python",
marks: 68,
city: "Pune",
isActive: false,
},
{
id: 4,
name: "Sneha Joshi",
email: "sneha@gmail.com",
course: "MERN Stack",
marks: 75,
city: "Nashik",
isActive: true,
},
{
id: 5,
name: "Rohan Shinde",
email: "rohan@gmail.com",
course: "Java",
marks: 55,
city: "Mumbai",
isActive: true,
},

{id: 5,
name: "Rohan Shinde",
email: "rohan@gmail.com",
course: "Java",
marks: 55,
city: "Mumbai",
isActive: true,
},
{
id: 6,
name: "Neha Pawar",
email: "neha@gmail.com",
course: "Python",
marks: 88,
city: "Pune",
isActive: true
}
];
/*Q1--------->*/ 
let i;
 for(i=0;i<students.length;i++){

console.log(students[i]); 
 }


/*Q2--------->*/
 students.map((student)=>{
console.log(student.name +"->"+student.course+"->"+student.marks)

})
 
/*Q3--------->*/
 let subject=students.filter((student)=>{
    return student.course=="MERN Stack";

});
console.log(subject);

/*Q4--------->*/
let topper=students.filter((student)=>{
return student.marks>75
});

console.log(topper);
 
/*Q5--------->*/
let num=students.find((student)=>{
        return student.id==3

})
console.log(num);

/*Q6--------->*/

let dec=students.sort((a,b)=>{
    return b.marks-a.marks
})
console.log(dec);

/*Q7--------->*/
let up=students.map((student)=>{
    return student.name.toUpperCase()
})
console.log(up)
 
