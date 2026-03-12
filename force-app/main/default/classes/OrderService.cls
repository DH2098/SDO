/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class OrderService {
    public static void processOrder(Id orderId){
        Quiddity q = Request.getCurrent().getQuiddity();

        switch on q {
            when AURA       { createOrder(orderId); }       // LWC에서 호출
            when REST       { updateOrderStatus(orderId); } // REST API에서 호출
            when BATCH_APEX { cleanupOrders(); }            // 배치에서 호출
            when else { }
        }
    }

    private static void createOrder(Id orderId){
        Order__c ord = new Order__c();
        ord.Name        = 'New Order';
        ord.Status__c   = 'Created';
        insert ord;
    }

    private static void updateOrderStatus(Id orderId){
        Order__c ord = [
            SELECT  Id, Status__c
            FROM    Order__c
            WHERE   Id = :orderId
            LIMIT   1
        ];
        ord.Status__c = 'Processed';
        update ord;
    }

    private static void cleanupOrders(){
        List<Order__c> oldOrders = [
            SELECT  Id
            FROM    Order__c
            WHERE   Status__c = 'Completed'
            AND     LastModifiedDate < LAST_N_DAYS:30
        ];
        delete oldOrders;
    }

}