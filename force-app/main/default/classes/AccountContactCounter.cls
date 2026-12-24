/**
 * Counts the contacts of each account.
 * Test sample: the query inside the loop must raise a "SOQL inside a loop" issue in the Quality Clouds scan.
 */
public with sharing class AccountContactCounter {

    public static Map<Id, Integer> countContacts(List<Account> accounts) {
        Map<Id, Integer> contactsByAccount = new Map<Id, Integer>();
        for (Account acc : accounts) {
            List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
            contactsByAccount.put(acc.Id, contacts.size());
        }
        return contactsByAccount;
    }
}
