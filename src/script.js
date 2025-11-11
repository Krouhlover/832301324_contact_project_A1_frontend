const API_PROTOCOL = window.location.protocol === "https:" ? "https" : "http";
const API_HOST = window.location.hostname || "127.0.0.1";
const API_PORT = "5000";
const API_URL = `${API_PROTOCOL}://${API_HOST}:${API_PORT}/contacts`;

document.addEventListener("DOMContentLoaded", () => {
  loadContacts();

  const form = document.getElementById("contactForm");
  form.addEventListener("submit", handleFormSubmit);
  document.getElementById("resetBtn").addEventListener("click", resetForm);
});

function loadContacts() {
  fetch(API_URL)
    .then(res => res.json())
    .then(data => {
      const tbody = document.querySelector("#contactsTable tbody");
      tbody.innerHTML = "";
      data.forEach(contact => {
        const row = document.createElement("tr");
        row.innerHTML = `
          <td>${contact.id}</td>
          <td>${contact.name}</td>
          <td>${contact.phone}</td>
          <td>${contact.email || ""}</td>
          <td>${contact.note || ""}</td>
          <td>
            <button class="action-btn" onclick="editContact(${contact.id}, '${contact.name}', '${contact.phone}', '${contact.email}', '${contact.note}')">Edit</button>
            <button class="action-btn delete" onclick="deleteContact(${contact.id})">Delete</button>
          </td>
        `;
        tbody.appendChild(row);
      });
    });
}

function handleFormSubmit(e) {
  e.preventDefault();
  const id = document.getElementById("contactId").value;
  const contact = {
    name: document.getElementById("name").value,
    phone: document.getElementById("phone").value,
    email: document.getElementById("email").value,
    note: document.getElementById("note").value
  };

  const method = id ? "PUT" : "POST";
  const url = id ? `${API_URL}/${id}` : API_URL;

  fetch(url, {
    method: method,
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(contact)
  })
  .then(res => res.json())
  .then(() => {
    resetForm();
    loadContacts();
  });
}

function editContact(id, name, phone, email, note) {
  document.getElementById("contactId").value = id;
  document.getElementById("name").value = name;
  document.getElementById("phone").value = phone;
  document.getElementById("email").value = email;
  document.getElementById("note").value = note;
}

function deleteContact(id) {
  if (confirm("Are you sure you want to delete this contact?")) {
    fetch(`${API_URL}/${id}`, { method: "DELETE" })
      .then(res => res.json())
      .then(() => loadContacts());
  }
}

function resetForm() {
  document.getElementById("contactId").value = "";
  document.getElementById("contactForm").reset();
}
