<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>User Management</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f9fafb;
      /* padding: 2rem; */
      /* max-width: 600px; */
      /* margin: auto; */
      margin: 0;
      padding: 20px;
      text-align: center;
    }
    h1 {
      font-size: 1.8rem;
      margin-bottom: 1rem;
    }
    .form {
      margin-bottom: 2rem;
    }
    input {
      padding: 0.5rem;
      margin: 0.2rem;
      border: 1px solid #ccc;
      border-radius: 6px;
    }
    button {
      padding: 0.6rem 1.2rem;
      border: none;
      background: #2563eb;
      color: white;
      border-radius: 6px;
      cursor: pointer;
    }
    button:hover {
      background: #1e40af;
    }
    ul {
      list-style: none;
      padding: 0;
      border: 1px solid #ddd;
      border-radius: 6px;
      background: white;
    }
    li {
      padding: 0.6rem;
      border-bottom: 1px solid #eee;
    }
    li:last-child {
      border-bottom: none;
    }

    footer {
      background: #2c3e50;
      color: #ecf0f1;
      /* padding: 20px 10px; */
      margin-left: -30px;
      margin-right: -20px;
      margin-top: 50px;
      margin-bottom: -50px;
      padding-top: 20px;
      padding-bottom: 10px;
      font-size: 14px;
    }
    footer a {
      color: #f39c12;
      text-decoration: none;
      margin: 0 10px;
    }
    footer a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <h1>User Management</h1>

  <div class="form">
    <input id="userId" type="text" placeholder="User ID" />
    <input id="userName" type="text" placeholder="Name" />
    <button onclick="createUser()">Create User</button>
  </div>

  <h2>All Users</h2>
  <ul id="userList"><li>Loading...</li></ul>

  <script>
    // const API_URL = "${api_url}";
    // const API_KEY = "${api_key}";
    const API_URL = "%%API_URL%%";
    const API_KEY = "%%API_KEY%%";

    async function fetchUsers() {
    const query = `
        query {
        getAllUsers {
            userId
            name
            email
        }
        }
    `;
    
    try {
        const res = await fetch(API_URL, {
        method: "POST",
        headers: {
            "Content-Type": "application/json",
            "x-api-key": API_KEY
        },
        body: JSON.stringify({ query })
        });
        const result = await res.json();
        renderUsers(result.data.getAllUsers);
    } catch (err) {
        console.error("Error fetching users:", err);
    }
    }

    async function createUser() {
    const userId = document.getElementById("userId").value.trim();
    const name = document.getElementById("userName").value.trim();
    const email = userId + "@example.com";

    if (!userId || !name) return alert("Please fill in all fields.");

    // const mutation = `
    //     mutation {
    //     createUser(userId: "${userId}", name: "${name}", email: "${userId}@example.com") {
    //         userId
    //         name
    //         email
    //     }
    //     }
    // `;

    const mutation = `
        mutation {
        createUser(userId: "${userId}", name: "${name}", email: "${email}") {
            userId
            name
            email
        }
        }
    `;


    try {
        await fetch(API_URL, {
        method: "POST",
        headers: {
            "Content-Type": "application/json",
            "x-api-key": API_KEY
        },
        body: JSON.stringify({ query: mutation })
        });

        document.getElementById("userId").value = "";
        document.getElementById("userName").value = "";
        fetchUsers();
    } catch (err) {
        console.error("Error creating user:", err);
    }
    }

    function renderUsers(users) {
    const list = document.getElementById("userList");
    list.innerHTML = "";
    if (!users || users.length === 0) {
        list.innerHTML = "<li>No users found</li>";
        return;
    }
    users.forEach(u => {
        const li = document.createElement("li");
        li.textContent = `${u.userId}: ${u.name} (${u.email})`;
        list.appendChild(li);
    });
    }

    // Load users on startup
    fetchUsers();
    </script>

  <footer>
    <p>&copy; 2025 Kids Flashcards. All Rights Reserved.</p>
    <p>
      <a href="#">Contact Us</a> | 
      <a href="#">Privacy Policy</a> | 
      <a href="#">Terms of Use</a>
    </p>
  </footer>
</body>
</html>
