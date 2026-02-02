@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZMAT_DOC_CANCEL_ITEM'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZMAT_DOC_CANCEL_ITEM
  as select from I_MaterialDocumentItem_2 as A
{
  key A.MaterialDocument,
  key A.MaterialDocumentYear,
      A.Material,
      A.Batch,
      A.GoodsMovementIsCancelled
}
where
      A.GoodsMovementIsCancelled <> 'X'
  and A.ReversedMaterialDocument is initial
group by
  A.MaterialDocument,
  A.Material,
  A.Batch,
  A.MaterialDocumentYear,
  A.GoodsMovementIsCancelled
