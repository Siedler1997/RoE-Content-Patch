-----------------------------------------------------------------------------------------
-- Generic overwrites
-----------------------------------------------------------------------------------------
function InitLocalOverwriteEx2()

    do
        local OldGameCallback_LocalSetDefaultValues = GameCallback_LocalSetDefaultValues
    
        function GameCallback_LocalSetDefaultValues()
        
            OldGameCallback_LocalSetDefaultValues()
       
            KnightGender[Entities.U_KnightSaraya] = "female"
            KnightGender[Entities.U_KnightKhana] = "female"
            KnightGender[Entities.U_KnightPraphat] = "male"
            KnightGender[Entities.U_NPC_Castellan_ME] = "male"
            KnightGender[Entities.U_NPC_Castellan_NE] = "male"
            KnightGender[Entities.U_NPC_Castellan_NA] = "male"
            KnightGender[Entities.U_NPC_Castellan_SE] = "male"
            KnightGender[Entities.U_NPC_Castellan_AS] = "male"
        end
    end    

    do
        function InitMultiselection()
            g_MultiSelection = {}
            g_MultiSelection.EntityList = {}
            g_MultiSelection.Highlighted = {}
            --g_MultiSelection.IgnoreCreate = 0
            
            LeaderSortOrder = {
                Entities.U_MilitarySword,
                Entities.U_MilitaryBow,
                Entities.U_MilitarySword_RedPrince,
                Entities.U_MilitaryBow_RedPrince,
                Entities.U_MilitarySword_Khana,
                Entities.U_MilitaryBow_Khana,
                Entities.U_MilitarySpear,
                Entities.U_MilitaryBandit_Melee_ME,
                Entities.U_MilitaryBandit_Melee_NA,
                Entities.U_MilitaryBandit_Melee_NE,
                Entities.U_MilitaryBandit_Melee_SE,
                Entities.U_MilitaryBandit_Melee_AS,
                Entities.U_MilitaryBandit_Ranged_ME,
                Entities.U_MilitaryBandit_Ranged_NA,
                Entities.U_MilitaryBandit_Ranged_NE,
                Entities.U_MilitaryBandit_Ranged_SE,
                Entities.U_MilitaryBandit_Ranged_AS,
                Entities.U_MilitaryCatapult,
                Entities.U_MilitaryCannon,
                Entities.U_MilitarySiegeTower,
                Entities.U_MilitaryBatteringRam,
                Entities.U_MilitaryTrebuchet,
                Entities.U_CatapultCart,
                Entities.U_CannonCart,
                Entities.U_SiegeTowerCart,
                Entities.U_BatteringRamCart,
                Entities.U_TrebuchetCart,
                Entities.U_Thief,
                Entities.U_Bear,
                Entities.U_BlackBear,
                Entities.U_PolarBear,
                Entities.U_Lion_Male,
                Entities.U_Lion_Female,
                Entities.U_Wolf_Grey,
                Entities.U_Wolf_White,
                Entities.U_Wolf_Black,
                Entities.U_Wolf_Brown,
                Entities.U_Tiger,
                Entities.U_Tiger_White,
                Entities.U_Cat1,
                Entities.U_Cat2,
                Entities.U_Cat3,
                Entities.U_Cat4,
                Entities.U_Dog1,
                Entities.U_Dog2,
                Entities.U_Dog3,
                Entities.U_Dragon
            }
        end
    end
end

