local db = require "conf.db"
local html = require "conf.html"
local utils = require "conf.utils"
local cache = require "conf.cache"

local start_time = ngx.now()
local cache_key = "users_html"

ngx.header.content_type = "text/html; charset=utf-8"

utils.inc_metric("users_requests", 1)

-- Пытаемся получить из кэша
local cached = cache.get(cache_key)
if cached then
    utils.inc_metric("users_cache_hits", 1)
    utils.log(start_time)
    ngx.say(cached)
    return
else
    utils.inc_metric("users_cache_miss", 1)
end

-- Берём из БД
local users, err = db.get_users()
if not users then
    ngx.say("<div class='alert alert-danger'>Ошибка: ", utils.escape(err), "</div>")
    return
end

local output = html.header("Список пользователей") .. html.user_list(users) .. html.footer()

-- Сохраняем в кэш
cache.set(cache_key, output, 30)
utils.inc_metric("users_db_queries", 1)

utils.log(start_time)
ngx.say(output)
