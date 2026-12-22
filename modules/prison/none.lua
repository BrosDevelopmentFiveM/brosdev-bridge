local Prison = {}

if IsDuplicityVersion() then
    function Prison.Jail() return false end
    function Prison.Unjail() return false end
    function Prison.IsJailed() return false end
else
    function Prison.IsJailed() return false end
end

return Prison