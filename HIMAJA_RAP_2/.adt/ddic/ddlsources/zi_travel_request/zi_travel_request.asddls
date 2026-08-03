@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Request Interface View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_TRAVEL_REQUEST
  as select from ztravel_requesth

  association [1..1] to ZI_EMPLOYEEH as _Employee on $projection.EmployeeId = _Employee.EmployeeId

  association [1..1] to ZI_STATUS    as _Status   on $projection.StatusId = _Status.StatusId

  composition [0..*] of ZI_BOOKINGH  as _Booking
  composition [0..*] of ZI_EXPENSE   as _Expense
  composition [0..*] of ZI_APPROVAL  as _Approval
{
  key travel_id             as TravelId,
      employee_id           as EmployeeId,
      manager_id            as ManagerId,
      from_location         as FromLocation,
      to_location           as ToLocation,
      travel_purpose        as TravelPurpose,
      travel_type           as TravelType,
      start_date            as StartDate,
      end_date              as EndDate,
      @Semantics.amount.currencyCode: 'Currency'
      estimated_cost        as EstimatedCost,
      currency              as Currency,
      status_id             as StatusId,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,
      _Employee,
      _Status,
      _Booking,
      _Expense,
      _Approval
}
