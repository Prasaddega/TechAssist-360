trigger ITServiceRequestTrigger on IT_Service_Request__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        ITServiceRequestTriggerHandler.calculatePriority(Trigger.new);
    }
}