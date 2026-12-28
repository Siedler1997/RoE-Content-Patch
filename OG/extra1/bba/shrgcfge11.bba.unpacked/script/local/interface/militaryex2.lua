
-----------------------------------------------------------------------------------------
-- Overwrites for Military
-----------------------------------------------------------------------------------------

function InitOverwriteMilitaryEx2()

    do
        function GUI_Military.DisassembleUpdate()
    
            local CurrentWidgetID = XGUIEng.GetCurrentWidgetID()
            local PlayerID = GUI.GetPlayerID()
            local SiegeEngineID = GUI.GetSelectedEntity()
            local CanDisassembleBoolean = false
            --potential additional SiegeEngineCart types are ignored
            local CartType = Logic.GetAvailableSiegeCartType(SiegeEngineID)
            local DisassembleIcon
    
            if CartType == Entities.U_BatteringRamCart then
                DisassembleIcon = {12, 10}
            elseif CartType == Entities.U_CatapultCart or CartType == Entities.U_TrebuchetCart then
                DisassembleIcon = {12, 9}
            elseif CartType == Entities.U_SiegeTowerCart then
                DisassembleIcon = {12, 11}
            elseif CartType == Entities.U_CannonCart then
                DisassembleIcon = {3, 4, 2}
            end

            SetIcon(CurrentWidgetID, DisassembleIcon)

            if CartType ~= nil then
                CanDisassembleBoolean = Logic.CanCreateCartFromSiegeEngine(PlayerID, SiegeEngineID, CartType)
            end

            if CanDisassembleBoolean == false then
                XGUIEng.DisableButton(CurrentWidgetID, 1)
            else
                XGUIEng.DisableButton(CurrentWidgetID, 0)
            end
        end
    end

    do
        function GUI_Military.ErectMouseOver()
            local CurrentWidgetID = XGUIEng.GetCurrentWidgetID()
            local SiegeCartID = GUI.GetSelectedEntity()
            local SiegeEngineType = Logic.GetAvailableSiegeEngineTypes(SiegeCartID)
            local TooltipTextKey
    
            if SiegeEngineType == Entities.U_MilitaryBatteringRam then
                TooltipTextKey = "ErectBatteringRam"
            elseif SiegeEngineType == Entities.U_MilitaryCatapult then
                TooltipTextKey = "ErectCatapult"
            elseif SiegeEngineType == Entities.U_MilitarySiegeTower then
                TooltipTextKey = "ErectSiegeTower"
            elseif SiegeEngineType == Entities.U_MilitaryTrebuchet then
                TooltipTextKey = "ErectTrebuchet"
            elseif SiegeEngineType == Entities.U_MilitaryCannon then
                TooltipTextKey = "ErectCannon"
            end
    
            local TooltipDisabledTextKey
    
            if Logic.IsCartUnderConstruction(SiegeCartID) == true then
                TooltipDisabledTextKey = "Erect"
            else
                TooltipDisabledTextKey = "ErectNoSoldiersAttached"
            end

            GUI_Tooltip.TooltipNormal(TooltipTextKey, TooltipDisabledTextKey)
        end
    end

    do
        function GUI_Military.ErectUpdate()
    
            local CurrentWidgetID = XGUIEng.GetCurrentWidgetID()
            local SiegeCartID = GUI.GetSelectedEntity()
            local PlayerID = GUI.GetPlayerID()
            local SiegeEngineType = Logic.GetAvailableSiegeEngineTypes(SiegeCartID)
    
            --check if soldiers attached
            if Logic.CanCreateSiegeEngineFromCart(PlayerID, SiegeCartID, SiegeEngineType, true) == false then
                XGUIEng.DisableButton(CurrentWidgetID, 1)
            else
                XGUIEng.DisableButton(CurrentWidgetID, 0)
            end
    
            --potential additional SiegeEngine types are ignored
            local SiegeEngineType = Logic.GetAvailableSiegeEngineTypes(SiegeCartID)
            local ErectIcon
    
            if SiegeEngineType == Entities.U_MilitaryBatteringRam then
                ErectIcon = {12, 7}
            elseif SiegeEngineType == Entities.U_MilitaryCatapult or SiegeEngineType == Entities.U_MilitaryTrebuchet then
                ErectIcon = {12, 6}
            elseif SiegeEngineType == Entities.U_MilitarySiegeTower then
                ErectIcon = {12, 8}
            elseif SiegeEngineType == Entities.U_MilitaryCannon then
                ErectIcon = {3, 3, 2}
            end

            SetIcon(CurrentWidgetID, ErectIcon)
        end
    end

end