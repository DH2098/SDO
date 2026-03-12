/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
@RestResource(urlMapping='/accounts')
global with sharing class AccountRestApiController {
    @HttpGet
    global static List<Account> getAccounts(){
        return AccountService.getAccounts();
    }
}