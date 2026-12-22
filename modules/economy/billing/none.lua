local Billing = {}

if IsDuplicityVersion() then
    function Billing.CreateInvoice()
        return false
    end
else
    function Billing.CreateInvoice()
        return false
    end
end

return Billing