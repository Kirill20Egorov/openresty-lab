local html = {}

function html.header(title)
    return [[
<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="utf-8">
<title>]] .. title .. [[</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="/static/script.js"></script>
</head>
<body class="p-4 bg-light">
<div class="container">
<h1 class="mb-4">]] .. title .. [[</h1>
]]
end

function html.footer()
    return [[
</div>
</body>
</html>
]]
end

function html.user_list(users)
    local content = [[
<button class="btn btn-primary mb-3" onclick="showAddModal()">➕ Добавить пользователя</button>
<table class="table table-bordered bg-white shadow-sm">
<thead><tr><th>ID</th><th>Имя</th><th>Email</th><th>Действия</th></tr></thead><tbody>
]]
    for _, u in ipairs(users) do
        content = content .. string.format(
            "<tr><td>%d</td><td>%s</td><td>%s</td><td>" ..
            "<button class='btn btn-sm btn-warning me-2' onclick='editUser(%d, \"%s\", \"%s\")'>✏️</button>" ..
            "<button class='btn btn-sm btn-danger' onclick='deleteUser(%d)'>🗑️</button></td></tr>",
            u.id, u.name, u.email, u.id, u.name, u.email, u.id
        )
    end
    content = content .. "</tbody></table>"

    -- модальные окна Add/Edit
    content = content .. [[
<!-- Добавление -->
<div class="modal" tabindex="-1" id="addModal">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header"><h5 class="modal-title">Добавить пользователя</h5></div>
      <div class="modal-body">
        <input type="text" id="addName" class="form-control mb-2" placeholder="Имя">
        <input type="email" id="addEmail" class="form-control" placeholder="Email">
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Отмена</button>
        <button class="btn btn-primary" onclick="submitAdd()">Добавить</button>
      </div>
    </div>
  </div>
</div>

<!-- Редактирование -->
<div class="modal" tabindex="-1" id="editModal">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header"><h5 class="modal-title">Редактировать пользователя</h5></div>
      <div class="modal-body">
        <input type="hidden" id="editId">
        <input type="text" id="editName" class="form-control mb-2">
        <input type="email" id="editEmail" class="form-control">
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Отмена</button>
        <button class="btn btn-success" onclick="submitEdit()">Сохранить</button>
      </div>
    </div>
  </div>
</div>
]]
    return content
end

return html
