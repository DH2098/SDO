/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public class OrderCleanupBatch implements Database.Batchable<SObject> {
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator(
            'SELECT Id FROM Order__c'
        );
    }

    public void execute(Database.BatchableContext bc, List<Order__c> scope){
        OrderService.processOrder(null);
    }

    public void finish(Database.BatchableContext bc){}

}