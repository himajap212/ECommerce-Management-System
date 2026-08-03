@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Request Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_TRAVEL_REQUEST
  provider contract transactional_query
  as projection on ZI_TRAVEL_REQUEST
{
  key TravelId,
      EmployeeId,
      ManagerId,
      FromLocation,
      ToLocation,
      TravelPurpose,
      TravelType,
      StartDate,
      EndDate,
      @Semantics.amount.currencyCode: 'Currency'
      EstimatedCost,
      Currency,
      StatusId,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt,
      /* Associations */
      /* Associations */
      _Approval : redirected to composition child ZC_APPROVAL,
      _Booking  : redirected to composition child ZC_BOOKINGH,
      _Employee,
      _Expense  : redirected to composition child ZC_EXPENSE,
      _Status

}
