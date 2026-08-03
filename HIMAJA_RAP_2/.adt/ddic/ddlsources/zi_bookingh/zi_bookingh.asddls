@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Interface View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKINGH
  as select from ztravel_bookingh

  association to parent ZI_TRAVEL_REQUEST as _TravelRequest on $projection.TravelId = _TravelRequest.TravelId
{
  key booking_id            as BookingId,
      travel_id             as TravelId,
      employee_id           as EmployeeId,
      booking_type          as BookingType,
      vendor_name           as VendorName,
      reference_number      as ReferenceNumber,
      from_location         as FromLocation,
      to_location           as ToLocation,
      booking_date          as BookingDate,
      travel_date           as TravelDate,
      @Semantics.amount.currencyCode: 'Currency'
      booking_amount        as BookingAmount,
      currency              as Currency,
      booking_status        as BookingStatus,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,
      _TravelRequest
}
