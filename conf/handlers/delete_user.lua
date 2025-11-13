local db = require "conf.db"
local utils = require "conf.utils"

local start_time = ngx.now()

ngx.header.content_type = "application/json; charset=utf-8"

local id = ngx.var.arg_id
if not id then
    ngx.say('{"error":"id required"}')
    utils.log(start_time)
    return
end

local res, err = db.delete_user(id)
if not res then
    ngx.say('{"error":"' .. utils.escape(err) .. '"}')
    utils.log(start_time)
    return
end

utils.log(start_time)
ngx.say('{"status":"deleted"}')
