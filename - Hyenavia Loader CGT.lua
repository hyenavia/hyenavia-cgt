-- Hyenavia Loader Bootstrap (PC & Android - Auto-Update)
if __hyenavia_boot then return end
__hyenavia_boot = true
if type(MakeRequest) ~= "function" or type(RunThread) ~= "function" then
  LogToConsole("`4[Hyenavia] Requires CGT v1.55+ (MakeRequest & RunThread).")
  return
end
LogToConsole("`9[Hyenavia] Loading latest Loader...")
local r = MakeRequest("https://raw.githubusercontent.com/hyenavia/hyenavia-cgt/main/core/loader.lua", "GET", {}, "", 15000)
if r and not r.error and r.status == 200 and type(r.content) == "string" and #r.content > 0 then
  if #r.content > 1048576 then
    LogToConsole("`4[Hyenavia] Loader exceeds 1 MiB limit.")
    return
  end
  local ok, err = RunThread(r.content, "Hyenavia Loader")
  if not ok then LogToConsole("`4[Hyenavia] Launch failed: " .. tostring(err)) end
else
  LogToConsole("`4[Hyenavia] Download failed (status=" .. tostring(r and r.status or 0) .. ")")
end
