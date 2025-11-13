local utils = {}

-- Безопасное экранирование HTML
function utils.escape(s)
    if not s then return "" end
    return (s:gsub("&", "&amp;")
              :gsub("<", "&lt;")
              :gsub(">", "&gt;")
              :gsub('"', "&quot;")
              :gsub("'", "&#039;"))
end

function utils.inc_metric(name, n)
    n = n or 1
    local dict = ngx.shared.metrics
    if not dict then
        ngx.log(ngx.ERR, "metrics dict not found")
        return
    end
    local ok, err = dict:incr(name, n)
    if not ok then
        -- если ключа ещё не было, add установит начальное значение
        local added, add_err = dict:add(name, n)
        if not added then
            ngx.log(ngx.ERR, "metrics add failed: ", tostring(add_err))
        end
    end
end

-- Логирование времени запроса и общий счётчик
function utils.log(start_time)
    local elapsed = (ngx.now() - (start_time or ngx.now())) * 1000
    ngx.log(ngx.INFO, "Request ", ngx.var.request_uri, " handled in ", string.format("%.2f", elapsed), " ms")
    -- общий счётчик всех запросов
    utils.inc_metric("requests_total", 1)
end

return utils
