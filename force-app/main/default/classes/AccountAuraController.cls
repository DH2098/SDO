/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class AccountAuraController {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(){
        return AccountService.getAccounts();
    }
}