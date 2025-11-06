document.getElementById("employeeForm").addEventListener("submit", async (e) => {
    e.preventDefault();

    const userData = {
        name: document.getElementById("name").value.trim(),
        email: document.getElementById("email").value.trim(),
        password: document.getElementById("password").value.trim(),
        iscustomer: false,
        branch: document.getElementById("branch").value.trim(),
        position: document.getElementById("position").value.trim(),
        salary: document.getElementById("salary").value.trim()
    };

    try {
        console.log("Sending Data:", userData);

        const response = await fetch("http://localhost:5000/api/users/add", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(userData)
        });

        const result = await response.json();
        console.log("Server Response:", result);

        if (!response.ok) {
            throw new Error(result.message || "Failed to add employee.");
        }

        alert("Employee added successfully!");
        document.getElementById("employeeForm").reset();
    } catch (error) {
        console.error("Fetch Error:", error);
        alert("Error: " + error.message);
    }
});
