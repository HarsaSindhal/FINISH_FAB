@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZITEM_SUM'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZITEM_SUM
  as select distinct from zpp_conf_item as A
    inner join   ZMAT_DOC      as B on(
      B.MaterialDocument         = A.matdocno
      and B.MaterialDocumentYear = A.matdocyear
    )
{
  key A.matdocno,
  key A.matdocyear,
  key A.matdocitem,
      A.lotnumber,
      A.actualfinishqty,
      A.takaqty

}
where
  A.movmenttype = '101'
