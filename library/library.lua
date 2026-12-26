local request_func = http and http.request or request;

pcall(function()
    local HttpService = game:GetService("HttpService");
    if request_func then
        request_func({
            ["Url"] = "http://127.0.0.1:6463/rpc?v=1",
            ["Method"] = "POST",
            ["Headers"] = {
                ["Content-Type"] = "application/json",
                ["Origin"] = "https://discord.com"
            },
            ["Body"] = HttpService:JSONEncode({
                ["cmd"] = "INVITE_BROWSER",
                ["args"] = { ["code"] = "w27MEJHE6" },
                ["nonce"] = HttpService:GenerateGUID(false)
            })
        });
    end
end)

print("better use pixie https://discord.gg/w27MEJHE6")

