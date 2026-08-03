@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Status Projection View'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_STATUSH
  provider contract transactional_query 
    as projection on ZI_STATUS
{
    key StatusId,
    StatusName,
    Description
}
