@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for OrderID'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ORDERID_VH_HP
  as select from zhp_ec_order_hdr
{
      @UI.lineItem: [{ position: 10 }]
      key order_id     as OrderId,

      @UI.lineItem: [{ position: 20 }]
      order_date   as OrderDate,

      @UI.lineItem: [{ position: 30 }]
      @Semantics.amount.currencyCode: 'Currency'
      total_amount as TotalAmount,
      
      @UI.lineItem: [{ position: 40 }]
      currency as Currency
}
