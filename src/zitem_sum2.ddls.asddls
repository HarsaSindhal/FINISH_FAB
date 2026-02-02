@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZITEM_SUM2'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZITEM_SUM2
  as select from ZITEM_SUM as a
{
  key a.lotnumber,
      sum(a.actualfinishqty ) as TotactQty ,
      sum(a.takaqty ) as TotLotQty
}
group by
  a.lotnumber
