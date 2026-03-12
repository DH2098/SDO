/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
@RestResource(urlMapping='/orders/*')
global with sharing class OrderRestController {
    @HttpPost
    global static void processOrder(){
        Id orderId = RestContext.request.params.get('orderId');
        OrderService.processOrder(orderId);
    }
}