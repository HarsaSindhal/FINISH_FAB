@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZFINISH_FAB_CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZFINISH_FAB_CDS
  as select from    ZFINISH_FAB_CDS_101 as A
//    left outer join ZFINISH_FAB_CDS_261 as B on(
//      B.Lotno     = A.Lotno
//      and B.Plant = A.Plant
//    )
    left outer join ZITEM_SUM2          as c on(
      c.lotnumber = A.Lotno
    )


{
  key A.Doc101,
  key A.Year101,
  key A.matdocitem,
      A.Plant,
      A.Sonumber,
      A.Soitem,
      A.Productionorder,
      A.Lotno,
      A.Postingdate,
      A.Material,
      A.Matdec,
      A.Shade,
      A.totshrinkage,

      A.Takabatch,
      A.Takaqty,
      A.Actualfinishqty,
      A.Shrinkage,
      A.markingshrinkage,
      A.ShrinkagePer,
      A.Warehousenumber,
      A.Storagebin,


    ' ' as Doc261 ,
    ' ' as Year261 ,
//      B.Doc261,
//      B.Year261,


      cast( A.totshrinkage * 100 / c.TotLotQty as abap.dec( 16, 3 ) ) as Averageshrinkage,

      c.TotLotQty,
      c.TotactQty


}
