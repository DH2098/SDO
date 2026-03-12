/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class AuraAccountStrategy implements AccountStrategy {
    // LWC를 통해 호출되었을 때 실행되는 쿼리
    public List<Account> getAccounts() {
        return [
            SELECT  Id, Name
            FROM    Account
            WHERE   OwnerId = :UserInfo.getUserId()
        ];
    }

}