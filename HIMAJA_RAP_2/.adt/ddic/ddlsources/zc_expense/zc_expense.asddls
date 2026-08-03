@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Expense Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_EXPENSE
    as projection on ZI_EXPENSE
{
    key ExpenseId,
    TravelId,
    EmployeeId,
    ExpenseType,
    ExpenseDate,
    BillNumber,
    VendorName,
    @Semantics.amount.currencyCode: 'Currency'
    ExpenseAmount,
    Currency,
    ReimbursementStatus,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    LocalLastChangedAt,
    /* Associations */
    _TravelRequest :redirected to parent ZC_TRAVEL_REQUEST
}
