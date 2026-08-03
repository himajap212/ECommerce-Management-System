@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Order Item Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_ORDERITMHP
  as projection on ZI_ORDERITMHP
{
    key OrderId,
    key ItemNo,
    ProductId,
    Quantity,
    @Semantics.amount.currencyCode: 'Currency'
    UnitPrice,
    @Semantics.amount.currencyCode: 'Currency'
    Amount,
    Currency,
    /* Associations */
    _Order :redirected to parent ZC_ORDERHDRHP,
    _Product
}
