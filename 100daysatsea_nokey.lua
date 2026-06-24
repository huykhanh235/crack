-- 100daysatsea -- key system removed
if getgenv and getgenv().__KS_100DAYSATSEA_LOADED then return end

local WORKER = "https://deuxd.suikaprogram.workers.dev/100daysatsea"

if getgenv then
    getgenv().__KS_100DAYSATSEA_LOADED = true
    getgenv().__DEUXD_RELOAD = 'loadstring(game:HttpGet("' .. WORKER .. '"))()'
end

-- Load the actual hub script directly (bypass key check)
local HttpService = game:GetService("HttpService")
local httpRequest = (syn and syn.request) or (http and http.request) or request or http_request

local ok, resp = pcall(function()
    return httpRequest({
        Method  = "POST",
        Url     = WORKER,
        Headers = { ["Content-Type"] = "application/json" },
        Body    = HttpService:JSONEncode({ bypass = true }),
    })
end)

if ok and resp then
    local body = resp.Body or resp.body
    if body and #body > 0 then
        local fn = loadstring(body)
        if fn then
            local runner = (task and task.spawn) or spawn
            runner(fn)
            return
        end
    end
end

-- Fallback: notify nếu server không chấp nhận bypass
warn("[DeuxD] Không thể load script -- server yêu cầu key hợp lệ.")
