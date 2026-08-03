@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_EMPLOYEEH
  provider contract transactional_query 
    as projection on ZI_EMPLOYEEH
{
    key EmployeeId,
    FullName,
    Email,
    Phone,
    Department,
    Designation,
    ManagerId,
    JoiningDate,
    Status
}
