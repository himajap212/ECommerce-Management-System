@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Status Interface View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZI_STATUS 
    as select from ztravel_status

{
    key status_id   as StatusId,
        status_name as StatusName,
        description as Description
   
}
