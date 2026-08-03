@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Order Header Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@UI.headerInfo: {typeName: 'Order',
                 typeNamePlural: 'Orders',
                 title: { value: 'OrderId' }
                 }

define root view entity ZC_ORDERHDRHP
  provider contract transactional_query
  as projection on ZI_ORDERHDRHP
{
      @UI.lineItem: [{ position: 10 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZI_ORDERID_VH_HP', element: 'OrderId' }
      }]
      key OrderId,

      @UI.lineItem: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZI_CUSTOMERVH_HP', element: 'CustomerId' }
      }]
      CustomerId,

      @UI.lineItem: [{ position: 30 }]
      @Consumption.filter: { selectionType: #INTERVAL, 
                             multipleSelections: false }
      OrderDate,

      @Semantics.amount.currencyCode: 'Currency'
      TotalAmount,
      Currency,

      @UI.lineItem: [{ position: 40 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZI_ORDERSTATUS_VH_HP', element: 'OrderStatus' }
      }]
      OrderStatus,

      PaymentStatus,
      ShippingStatus,
      CreatedBy,
      CreatedAt,
      ChangedBy,
      ChangedAt,
      /* Associations */
      _Customer,
      _Items : redirected to composition child ZC_ORDERITMHP,
      _Payment,
      _Shipping
}
