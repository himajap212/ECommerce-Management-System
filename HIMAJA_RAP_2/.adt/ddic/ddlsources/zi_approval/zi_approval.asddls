@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approval Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_APPROVAL
  as select from ztravel_approval

  association to parent ZI_TRAVEL_REQUEST as _TravelRequest on $projection.TravelId = _TravelRequest.TravelId
{
  key approval_id           as ApprovalId,
      travel_id             as TravelId,
      employee_id           as EmployeeId,
      approver_id           as ApproverId,
      approval_date         as ApprovalDate,
      status_id             as StatusId,
      comments              as Comments,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,
      _TravelRequest
}
