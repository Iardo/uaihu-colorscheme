// comment
/* block comment */
public with sharing class AccountService {
    private static final Integer MAX_ROWS = 200;
    public enum Status { ACTIVE, INACTIVE }

    @AuraEnabled(cacheable=true)
    public static List<Account> get_accounts(String name_filter) {
        List<Account> result = new List<Account>();
        Map<Id, Account> by_id = new Map<Id, Account>();
        String pattern = '%' + name_filter + '%';

        for (Account acc : [SELECT Id, Name, Industry FROM Account
                            WHERE Name LIKE :pattern LIMIT :MAX_ROWS]) {
            if (acc.Industry == null) {
                continue;
            }
            result.add(acc);
            by_id.put(acc.Id, acc);
        }

        try {
            update result;
        } catch (DmlException e) {
            System.debug(LoggingLevel.ERROR, e.getMessage());
        } finally {
            System.debug('Done: ' + result.size());
        }
        return result;
    }
}

trigger AccountTrigger on Account (before insert, after update) {
    for (Account a : Trigger.new) {
        a.Description = 'Updated on ' + Date.today();
    }
}
