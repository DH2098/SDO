/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class DefaultAccountStrategy implements AccountStrategy {
    // 기본값으로 실행되는 쿼리
    public List<Account> getAccounts() {
        return [
            SELECT  Id, Name
            FROM    Account
            LIMIT   10
        ];
    }
}