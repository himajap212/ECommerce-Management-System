@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approval Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_APPROVAL
    as projection on ZI_APPROVAL
{
    key ApprovalId,
    TravelId,
    EmployeeId,
    ApproverId,
    ApprovalDate,
    StatusId,
    Comments,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    LocalLastChangedAt,
    /* Associations */
    _TravelRequest :redirected to parent ZC_TRAVEL_REQUEST
}
