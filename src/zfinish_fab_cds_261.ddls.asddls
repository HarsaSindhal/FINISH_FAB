@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZFINISH_FAB_CDS_261'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZFINISH_FAB_CDS_261   
  as select from I_MaterialDocumentItem_2 as A
  left outer join I_ManufacturingOrder as B on (B.ManufacturingOrder = A.ManufacturingOrder and B.ProductionPlant = A.Plant)
    inner join   ZMAT_DOC        as M101 on(
      M101.MaterialDocument         = A.MaterialDocument 
      and M101.MaterialDocumentYear = A.MaterialDocumentYear
    )
{
  key A.MaterialDocument        as Doc261,
      A.MaterialDocumentYear      as Year261,
      A.Plant           as Plant,
      A.ManufacturingOrder as Productionorder,
      B.Batch           as Lotno 
//       A.Material


}
where
  A.GoodsMovementType = '261' 
   and A.Material like  'G%' 
//   and A.MaterialDocument <> '4900000907'

group by
A.MaterialDocument,
A.MaterialDocumentYear,
 A.Plant,
 A.ManufacturingOrder,
 B.Batch
//  A.Material
