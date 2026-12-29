dse.on("player.moved", function(event)
    local n = (dse.get("moves") or 0) + 1
    dse.set("moves", n)
    dse.log("Recorded move " .. n .. " at " .. event.to.x .. ", " .. event.to.y)
    if n % 5 == 0 then
        local ok, reason = dse.adjust_gold(1)
        if not ok then dse.log("Request refused. " .. reason) end
    end
end)

dse.on("action.result", function(e)
    if e.status == "applied" then
        dse.log("Balance is now " .. e.after)
    else
        dse.log("Reward " .. e.status .. " (" .. (e.reason or "unknown") .. ")")
    end
end)
