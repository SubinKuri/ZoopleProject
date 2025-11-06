// document.getElementById("customerForm").addEventListener("submit", async (e) => {
//     e.preventDefault();
//     const userData = {
//         name: document.getElementById("name").value,
//         email: document.getElementById("email").value,
//         password: document.getElementById("password").value,
//         iscustomer: true,
//         phoneNumber: document.getElementById("phoneNumber").value,
//         Dob: document.getElementById("Dob").value,
//         street: document.getElementById("street").value
//     };
//     await fetch("http://localhost:5000/api/users/add", {
//         method: "POST",
//         headers: { "Content-Type": "application/json" },
//         body: JSON.stringify(userData)
//     });
// });