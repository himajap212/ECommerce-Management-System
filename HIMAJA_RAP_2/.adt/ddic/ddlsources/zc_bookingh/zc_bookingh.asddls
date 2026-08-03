@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_BOOKINGH 
    as projection on ZI_BOOKINGH
{
    key BookingId,
    TravelId,
    EmployeeId,
    BookingType,
    VendorName,
    ReferenceNumber,
    FromLocation,
    ToLocation,
    BookingDate,
    TravelDate,
    @Semantics.amount.currencyCode: 'Currency'
    BookingAmount,
    Currency,
    BookingStatus,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    LocalLastChangedAt,
    /* Associations */
    _TravelRequest :redirected to parent ZC_TRAVEL_REQUEST
}
