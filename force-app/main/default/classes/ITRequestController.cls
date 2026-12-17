public with sharing class ITRequestController {
    @AuraEnabled(cacheable=true)
    public static List<IT_Service_Request__c> getRequests(String searchKey, String statusFilter) {
        String key = '%' + (searchKey == null ? '' : searchKey.trim()) + '%';
        String query = 'SELECT Id, Name, Subject__c, Request_Category__c, Priority__c, Status__c, Related_Asset__r.Asset_Name__c ' +
                       'FROM IT_Service_Request__c ' +
                       'WHERE (Subject__c LIKE :key OR Name LIKE :key)';

        if (String.isNotBlank(statusFilter) && statusFilter != 'All') {
            query += ' AND Status__c = :statusFilter';
        }

        query += ' ORDER BY CreatedDate DESC LIMIT 50';
        return Database.query(query);
    }

    @AuraEnabled
    public static void updateRequestStatus(Id requestId, String newStatus, String resolutionNotes) {
        IT_Service_Request__c req = new IT_Service_Request__c(
            Id = requestId,
            Status__c = newStatus
        );
        if (String.isNotBlank(resolutionNotes)) {
            req.Resolution_Notes__c = resolutionNotes;
        }
        update req;
    }
}