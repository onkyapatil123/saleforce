public class EmployeeManagement {

    // Add Employee
    public static void addEmployee(Integer empId, String empName, String email,
                                   Date birthDate, String department) {

        Employee__c emp = new Employee__c();

        emp.Emp_ID__c = empId;
        emp.Name = empName;
        emp.Email__c = email;
        emp.Birth_Date__c = birthDate;
        emp.Department__c = department;

        insert emp;

        System.debug('Employee Added Successfully');
    }

    // View Employees
    public static void viewEmployees() {

        List<Employee__c> empList = [
            SELECT Id, Name, Emp_ID__c, Email__c, Birth_Date__c, Department__c
            FROM Employee__c
        ];

        System.debug('Employee Records:');

        for(Employee__c emp : empList) {
            System.debug(
                'Emp ID: ' + emp.Emp_ID__c +
                ', Name: ' + emp.Name +
                ', Email: ' + emp.Email__c +
                ', Birth Date: ' + emp.Birth_Date__c +
                ', Department: ' + emp.Department__c
            );
        }
    }

    // Update Employee
    public static void updateEmployee(Integer empId, String newDept) {

        Employee__c emp = [
            SELECT Id, Department__c
            FROM Employee__c
            WHERE Emp_ID__c = :empId
            LIMIT 1
        ];

        emp.Department__c = newDept;

        update emp;

        System.debug('Employee Updated Successfully');
    }

    // Delete Employee
    public static void deleteEmployee(Integer empId) {

        Employee__c emp = [
            SELECT Id
            FROM Employee__c
            WHERE Emp_ID__c = :empId
            LIMIT 1
        ];

        delete emp;

        System.debug('Employee Deleted Successfully');
    }
}