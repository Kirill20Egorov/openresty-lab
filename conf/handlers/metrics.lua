local dict = ngx.shared.metrics
local cjson = require "cjson.safe"

ngx.header.content_type = "application/json; charset=utf-8"

local metrics = {
    general = {
        requests_total = dict:get("requests_total") or 0
    },
    users = {
        requests = dict:get("users_requests") or 0,
        cache_hits = dict:get("users_cache_hits") or 0,
        cache_misses = dict:get("users_cache_miss") or 0,
        db_queries = dict:get("users_db_queries") or 0
    }
}

local output_json = cjson.encode(metrics)

ngx.say(output_json)
