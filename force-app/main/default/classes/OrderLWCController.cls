/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class OrderLWCController {
    @AuraEnabled
    public static void processOrder(Id orderId){
        OrderService.processOrder(orderId);
    }
}