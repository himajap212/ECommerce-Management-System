@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Expense Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_EXPENSE
  as select from ztravel_expense

  association to parent ZI_TRAVEL_REQUEST as _TravelRequest on $projection.TravelId = _TravelRequest.TravelId
{
  key expense_id            as ExpenseId,
      travel_id             as TravelId,
      employee_id           as EmployeeId,
      expense_type          as ExpenseType,
      expense_date          as ExpenseDate,
      bill_number           as BillNumber,
      vendor_name           as VendorName,
      @Semantics.amount.currencyCode: 'Currency'
      expense_amount        as ExpenseAmount,
      currency              as Currency,
      reimbursement_status  as ReimbursementStatus,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,
      _TravelRequest
}
