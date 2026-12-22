local Phone = {}

if IsDuplicityVersion() then
    function Phone.GetPhoneNumber() return nil end
    function Phone.SendMail() return false end
    function Phone.SendNotification() return false end
else
    function Phone.SendMail() end
    function Phone.SendNotification() end
end

return Phone