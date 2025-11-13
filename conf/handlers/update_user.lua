local db = require "conf.db"
local utils = require "conf.utils"

local start_time = ngx.now()

ngx.req.read_body()
local args = ngx.req.get_post_args()
local id = args.id
local name = args.name
local email = args.email

if not id or not name or not email then
    ngx.say("Укажите id, имя и email")
    utils.log(start_time)
    return
end

local res, err = db.update_user(id, name, email)
if not res then
    ngx.say("Ошибка: ", utils.escape(err))
    utils.log(start_time)
    return
end

utils.log(start_time)
ngx.redirect("/users")
