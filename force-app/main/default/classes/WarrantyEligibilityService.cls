public with sharing class WarrantyEligibilityService {

    // What the agent sends in: two pieces of information.
    public class Request {
        @InvocableVariable(label='Order Number' description='The customer order number, for example NH-1000.' required=true)
        public String orderNumber;

        @InvocableVariable(label='Customer Email' description='The email the order was placed with.' required=true)
        public String customerEmail;
    }

    // What we send back to the agent.
    public class Result {
        @InvocableVariable(label='Is Eligible' description='True if the order is still under warranty.')
        public Boolean isEligible;

        @InvocableVariable(label='Warranty Status' description='Active, Expired, Claimed or Not Found.')
        public String status;

        @InvocableVariable(label='Message' description='A sentence the agent can read to the customer.')
        public String message;
    }

    // The agent calls this method. The description tells the agent when to use it.
    @InvocableMethod(
        label='Check Warranty Eligibility'
        description='Checks if a NovaHome order is still under warranty. Needs the order number and the customer email.'
    )
    public static List<Result> checkEligibility(List<Request> requests) {

        // Step 1: collect every order number we were asked about.
        Set<String> orderNumbers = new Set<String>();
        for (Request req : requests) {
            orderNumbers.add(req.orderNumber);
        }

        // Step 2: ask the database once for all matching warranties.
        List<Warranty__c> warranties = [
            SELECT Order_Number__c, Customer_Email__c, Status__c, Expiry_Date__c
            FROM Warranty__c
            WHERE Order_Number__c IN :orderNumbers
            WITH USER_MODE
        ];

        // Step 3: build one answer for each request.
        List<Result> results = new List<Result>();
        for (Request req : requests) {

            // Start by assuming we find nothing.
            Result result = new Result();
            result.isEligible = false;
            result.status = 'Not Found';
            result.message = 'No warranty was found for that order number and email.';

            // Look for a warranty that matches the order number AND the email.
            // (In Apex, == on text ignores upper/lower case.)
            for (Warranty__c w : warranties) {
                if (w.Order_Number__c == req.orderNumber && w.Customer_Email__c == req.customerEmail) {

                    result.status = w.Status__c;

                    if (w.Status__c == 'Claimed') {
                        result.message = 'A claim was already made on this warranty.';
                    } else if (w.Status__c == 'Expired' || w.Expiry_Date__c < Date.today()) {
                        result.status = 'Expired';
                        result.message = 'This warranty expired on ' + w.Expiry_Date__c.format() + '.';
                    } else {
                        result.isEligible = true;
                        result.message = 'This order is under warranty until ' + w.Expiry_Date__c.format() + '.';
                    }
                }
            }

            results.add(result);
        }
        return results;
    }
}
