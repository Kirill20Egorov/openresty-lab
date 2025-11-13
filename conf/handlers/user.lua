local db = require "conf.db"
local html = require "conf.html"
local utils = require "conf.utils"

local start_time = ngx.now()
local id = ngx.var.arg_id

ngx.header.content_type = "text/html; charset=utf-8"

if not id then
    ngx.say("<div class='alert alert-warning'>Укажите ?id=N</div>")
    return
end

local user, err = db.get_user(id)
if not user then
    ngx.say("<div class='alert alert-danger'>", utils.escape(err), "</div>")
    return
end

local output = html.header("Пользователь") .. html.user_card(user) .. html.footer()

utils.log(start_time)
ngx.say(output)
    