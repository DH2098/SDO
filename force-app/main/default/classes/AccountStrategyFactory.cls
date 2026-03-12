/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 03-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class AccountStrategyFactory {
    public static AccountStrategy getStrategy() {
        Quiddity q = Request.getCurrent().getQuiddity();

        switch on q {
            when AURA {
                return new AuraAccountStrategy();
            }
            when REST {
                return new RestAccountStrategy();
            }
            when else {
                return new DefaultAccountStrategy();
            }
        }
    }
}