local cache = ngx.shared.cache
local cache_module = {}

function cache_module.get(key)
    if not cache then return nil end
    local val = cache:get(key)
    if val then
        ngx.log(ngx.INFO, "Cache HIT for ", key)
        return val, true
    else
        ngx.log(ngx.INFO, "Cache MISS for ", key)
        return nil, false
    end
end

function cache_module.set(key, value, ttl)
    if not cache then return false end
    local ok, err = cache:set(key, value, ttl or 30)
    if not ok then
        ngx.log(ngx.ERR, "Cache set failed for ", key, ": ", tostring(err))
    else
        ngx.log(ngx.INFO, "Cache SET for ", key)
    end
    return ok
end

function cache_module.invalidate(key)
    if not cache then return false end
    local ok, err = cache:delete(key)
    if not ok then
        ngx.log(ngx.ERR, "Cache invalidate failed for ", key, ": ", tostring(err))
    else
        ngx.log(ngx.INFO, "Cache INVALIDATED for ", key)
    end
    return ok
end


return cache_module
