@IsTest
private class WarrantyEligibilityServiceTest {

    // Small helper so each test stays short.
    private static WarrantyEligibilityService.Result check(String orderNumber, String email) {
        WarrantyEligibilityService.Request req = new WarrantyEligibilityService.Request();
        req.orderNumber = orderNumber;
        req.customerEmail = email;
        return WarrantyEligibilityService.checkEligibility(new List<WarrantyEligibilityService.Request>{ req })[0];
    }

    // Runs before each test: creates three sample warranties.
    @TestSetup
    static void makeData() {
        insert new List<Warranty__c>{
            new Warranty__c(Order_Number__c = 'T-1', Customer_Email__c = 'a@example.com', Status__c = 'Active',
                Purchase_Date__c = Date.today().addDays(-30), Expiry_Date__c = Date.today().addDays(335)),
            new Warranty__c(Order_Number__c = 'T-2', Customer_Email__c = 'b@example.com', Status__c = 'Active',
                Purchase_Date__c = Date.today().addDays(-500), Expiry_Date__c = Date.today().addDays(-135)),
            new Warranty__c(Order_Number__c = 'T-3', Customer_Email__c = 'c@example.com', Status__c = 'Claimed',
                Purchase_Date__c = Date.today().addDays(-60), Expiry_Date__c = Date.today().addDays(305))
        };
    }

    @IsTest
    static void activeWarrantyIsEligible() {
        System.assertEquals(true, check('T-1', 'a@example.com').isEligible);
    }

    @IsTest
    static void pastExpiryDateIsNotEligible() {
        WarrantyEligibilityService.Result result = check('T-2', 'b@example.com');
        System.assertEquals(false, result.isEligible);
        System.assertEquals('Expired', result.status);
    }

    @IsTest
    static void claimedWarrantyIsNotEligible() {
        WarrantyEligibilityService.Result result = check('T-3', 'c@example.com');
        System.assertEquals(false, result.isEligible);
        System.assertEquals('Claimed', result.status);
    }

    @IsTest
    static void wrongEmailIsNotFound() {
        System.assertEquals('Not Found', check('T-1', 'wrong@example.com').status);
    }
}
