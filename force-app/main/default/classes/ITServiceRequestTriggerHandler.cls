public class ITServiceRequestTriggerHandler {
    public static void calculatePriority(List<IT_Service_Request__c> newList) {
        for (IT_Service_Request__c req : newList) {
            String impact  = req.Impact__c;
            String urgency = req.Urgency__c;

            if (impact == 'High' && urgency == 'High') {
                req.Priority__c = 'Critical';
            } else if ((impact == 'High' && urgency == 'Medium') ||
                       (impact == 'Medium' && urgency == 'High')) {
                req.Priority__c = 'High';
            } else if ((impact == 'High' && urgency == 'Low') ||
                       (impact == 'Medium' && urgency == 'Medium') ||
                       (impact == 'Low' && urgency == 'High')) {
                req.Priority__c = 'Medium';
            } else if (impact != null && urgency != null) {
                req.Priority__c = 'Low';
            }
        }
    }
}