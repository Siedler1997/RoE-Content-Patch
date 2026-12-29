
-----------------------------------------------------------------------------------------
-- Overwrites for DiplomacyMenu
-----------------------------------------------------------------------------------------

function InitOverwriteDiplomacyMenuEx2()

    do
        function DiplomacyMenu_SetOffers(player)

        --	XGUIEng.ShowWidget(DiplomacyMenu.Widget.OffersContainer,0)

            for i = 1,8 do
            
                DiplomacyMenu_Tool_HideGoodOffer(i)
                
            end
            
            local storehouse = Logic.GetStoreHouse(player)

            if storehouse == 0 then
            
                return
                
            end

            if Diplomacy_GetRelationBetween(GUI.GetPlayerID(),player) < -1 then

                return

            end

            local numberOfTraders = Logic.GetNumberOfMerchants(storehouse)

            if numberOfTraders == 0 then
            
                return
                
            end
            
            local widgetIndex = 1
            
            g_DiplomacyMenuOffers = {}
            g_DiplomacyMenuOffers[player] = {}
            
            for traderIndex = 0,numberOfTraders -1 do
            
                local trader = DiplomacyMenu_Tool_GetTrader(traderIndex,storehouse)

                local offers = { Logic.GetMerchantOfferIDs(storehouse,traderIndex,player) }

                for offerIndex = 1,#offers do
            
                    local goodType,offerGoodAmount,offerAmount,amountPrices = 0,0,0,0
            
                    if trader == g_Merchant.GoodTrader then
                    
                        goodType,offerGoodAmount,offerAmount,amountPrices = Logic.GetGoodTraderOffer(storehouse,offers[offerIndex],player)
                        
                        if goodType == Goods.G_Sheep
                        or goodType == Goods.G_Cow then
                            offerGoodAmount = 5
                        end
                    
                        widgetIndex = DiplomacyMenu_Tool_ShowGoodOffer(widgetIndex,goodType,offerAmount,offerGoodAmount,false)     
                    
                    elseif trader == g_Merchant.MercenaryTrader then
            
                        goodType,offerGoodAmount,offerAmount,amountPrices = Logic.GetMercenaryOffer(storehouse,offers[offerIndex],player)

                        widgetIndex = DiplomacyMenu_Tool_ShowGoodOffer(widgetIndex,goodType,offerAmount,offerGoodAmount,true)
            
                    elseif trader == g_Merchant.EntertainerTrader then
            
                        goodType,offerGoodAmount,offerAmount,amountPrices = Logic.GetEntertainerTraderOffer(storehouse,offers[offerIndex],player)
                    
                        if not(Logic.CanHireEntertainer(player) == true and Logic.EntertainerIsOnTheMap(goodType) == false) then
                        
                            offerAmount = 0
                        
                        end
                    
                        goodType = Goods.G_EntertainmentBard
                    
                        widgetIndex = DiplomacyMenu_Tool_ShowGoodOffer(widgetIndex,goodType,offerAmount,offerGoodAmount,false)
                        
                    end
                    
                    g_DiplomacyMenuOffers[player][widgetIndex - 1] = {trader, goodType}
                
                end
                
                for i = widgetIndex + 1, 4 do
                    g_DiplomacyMenuOffers[player][i] = nil
                end
                
            end
            
        end
    end

end