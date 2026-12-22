local Voice = {}

if IsDuplicityVersion() then
    function Voice.SetRadioChannel() end
    function Voice.SetCallChannel() end
else
    function Voice.SetRadioChannel() end
    function Voice.SetCallChannel() end
    function Voice.IsTalking() return false end
end

return Voice