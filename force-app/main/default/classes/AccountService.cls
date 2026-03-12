/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class AccountService {
    public static List<Account> getAccounts(){
        AccountStrategy strategy = AccountStrategyFactory.getStrategy();
        return strategy.getAccounts();
    }
}