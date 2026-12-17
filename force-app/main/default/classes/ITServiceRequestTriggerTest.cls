@isTest
private class ITServiceRequestTriggerTest {
    @isTest
    static void testPriorityCalculation() {
        List<IT_Service_Request__c> requests = new List<IT_Service_Request__c>{
            new IT_Service_Request__c(Subject__c='Server Down', Request_Category__c='Network', Impact__c='High', Urgency__c='High'),
            new IT_Service_Request__c(Subject__c='VPN Slow', Request_Category__c='Network', Impact__c='High', Urgency__c='Medium'),
            new IT_Service_Request__c(Subject__c='Software Install', Request_Category__c='Software', Impact__c='Medium', Urgency__c='Medium'),
            new IT_Service_Request__c(Subject__c='Minor UI Issue', Request_Category__c='Software', Impact__c='Low', Urgency__c='Low')
        };

        Test.startTest();
        insert requests;
        Test.stopTest();

        Map<String, IT_Service_Request__c> results = new Map<String, IT_Service_Request__c>();
        for (IT_Service_Request__c r : [SELECT Subject__c, Priority__c FROM IT_Service_Request__c]) {
            results.put(r.Subject__c, r);
        }

        System.assertEquals('Critical', results.get('Server Down').Priority__c);
        System.assertEquals('High',     results.get('VPN Slow').Priority__c);
        System.assertEquals('Medium',   results.get('Software Install').Priority__c);
        System.assertEquals('Low',      results.get('Minor UI Issue').Priority__c);
    }
}