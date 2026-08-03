@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_EMPLOYEEH
  as select from ztravel_employee

{
  key employee_id  as EmployeeId,
      full_name    as FullName,
      email        as Email,
      phone        as Phone,
      department   as Department,
      designation  as Designation,
      manager_id   as ManagerId,
      joining_date as JoiningDate,
      status       as Status
}
