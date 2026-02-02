@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZMAT_DOC'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZMAT_DOC
  as select from I_MaterialDocumentItem_2 as A
{
  key A.MaterialDocument,
  key A.MaterialDocumentYear,
      A.GoodsMovementIsCancelled
}
where
  A.GoodsMovementIsCancelled <> 'X'
  and A.ReversedMaterialDocument is initial
group by
  A.MaterialDocument,
  A.MaterialDocumentYear,
  A.GoodsMovementIsCancelled
