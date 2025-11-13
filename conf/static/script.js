function showAddModal() {
  var modal = new bootstrap.Modal(document.getElementById("addModal"));
  document.getElementById("addName").value = "";
  document.getElementById("addEmail").value = "";
  modal.show();
}

function editUser(id, name, email) {
  var modal = new bootstrap.Modal(document.getElementById("editModal"));
  document.getElementById("editId").value = id;
  document.getElementById("editName").value = name;
  document.getElementById("editEmail").value = email;
  modal.show();
}

function submitAdd() {
  const name = document.getElementById("addName").value;
  const email = document.getElementById("addEmail").value;
  fetch("/add_user", {
      method: "POST",
      headers: {"Content-Type": "application/x-www-form-urlencoded;charset=UTF-8"},
      body: `name=${encodeURIComponent(name)}&email=${encodeURIComponent(email)}`
  }).then(resp => { if(resp.ok) location.reload(); else alert("Ошибка"); });
}

function submitEdit() {
  const id = document.getElementById("editId").value;
  const name = document.getElementById("editName").value;
  const email = document.getElementById("editEmail").value;
  fetch("/update_user", {
      method: "POST",
      headers: {"Content-Type": "application/x-www-form-urlencoded;charset=UTF-8"},
      body: `id=${encodeURIComponent(id)}&name=${encodeURIComponent(name)}&email=${encodeURIComponent(email)}`
  }).then(resp => { if(resp.ok) location.reload(); else alert("Ошибка"); });
}

function deleteUser(id) {
  if(!confirm("Удалить пользователя?")) return;
  fetch(`/delete_user?id=${id}`, { method: "GET" })
      .then(resp => { if(resp.ok) location.reload(); else alert("Ошибка"); });
}
