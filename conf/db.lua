local mysql = require "resty.mysql"
local cache = require "conf.cache"

local db = {}

function db.get_users()
    local conn, err = db.connect()
    if not conn then return nil, err end
    local res, err = conn:query("SELECT id, name, email FROM users")
    if not res then return nil, err end
    conn:set_keepalive(10000, 10)
    return res
end

function db.get_user(id)
    local conn, err = db.connect()
    if not conn then return nil, err end
    local safe_id = ngx.quote_sql_str(id)
    local res, err = conn:query("SELECT id, name, email FROM users WHERE id=" .. safe_id)
    if not res or #res == 0 then return nil, "Пользователь не найден" end
    conn:set_keepalive(10000, 10)
    return res[1]
end

function db.add_user(name, email)
    local conn, err = db.connect()  
    if not conn then return nil, err end

    local sql = string.format("INSERT INTO users (name, email) VALUES (%s, %s)",
        ngx.quote_sql_str(name),
        ngx.quote_sql_str(email)
    )

    local res, err = conn:query(sql)
    conn:set_keepalive(10000, 10)

    if res then
        cache.invalidate("users_html")
        ngx.log(ngx.INFO, "Cache invalidated after new user insert")
    end

    return res, err
end

function db.update_user(id, name, email)
    local conn, err = db.connect()  
    if not conn then return nil, err end
    local sql = string.format("UPDATE users SET name=%s, email=%s WHERE id=%s",
        ngx.quote_sql_str(name), ngx.quote_sql_str(email), ngx.quote_sql_str(id))
    local res, err = conn:query(sql)
    conn:set_keepalive(10000, 10)
    if res then cache.invalidate("users_html") end
    return res, err
end

function db.delete_user(id)
    local conn, err = db.connect()  
    if not conn then return nil, err end
    local sql = string.format("DELETE FROM users WHERE id=%s", ngx.quote_sql_str(id))
    local res, err = conn:query(sql)
    conn:set_keepalive(10000, 10)
    if res then cache.invalidate("users_html") end
    return res, err
end


return db
