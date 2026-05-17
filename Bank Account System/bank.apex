public class BankAccountSystem {

    // Add Customer
    public static void addCustomer(Integer custId, String custName,
                                   String email, Date birthDate,
                                   String department) {

        Customer__c cust = new Customer__c();

        cust.Customer_ID__c = custId;
        cust.Name = custName;
        cust.Email__c = email;
        cust.Birth_Date__c = birthDate;
        cust.Department__c = department;

        insert cust;

        System.debug('Customer added successfully.');
    }

    // View Customers
    public static void viewCustomers() {

        List<Customer__c> custList = [
            SELECT Id, Name, Customer_ID__c,
                   Email__c, Birth_Date__c, Department__c
            FROM Customer__c
        ];

        for(Customer__c c : custList) {
            System.debug(
                'Customer ID: ' + c.Customer_ID__c +
                ', Name: ' + c.Name +
                ', Email: ' + c.Email__c +
                ', Birth Date: ' + c.Birth_Date__c +
                ', Department: ' + c.Department__c
            );
        }
    }

    // Update Customer
    public static void updateCustomer(Integer custId, String newDept) {

        Customer__c cust = [
            SELECT Id, Department__c
            FROM Customer__c
            WHERE Customer_ID__c = :custId
            LIMIT 1
        ];

        cust.Department__c = newDept;

        update cust;

        System.debug('Customer updated successfully.');
    }

    // Delete Customer
    public static void deleteCustomer(Integer custId) {

        Customer__c cust = [
            SELECT Id
            FROM Customer__c
            WHERE Customer_ID__c = :custId
            LIMIT 1
        ];

        delete cust;

        System.debug('Customer deleted successfully.');
    }
}