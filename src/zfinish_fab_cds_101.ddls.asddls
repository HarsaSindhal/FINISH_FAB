@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZFINISH_FAB_CDS_101'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZFINISH_FAB_CDS_101
  as select from    zpp_conf_screen      as A
    left outer join zpp_conf_item        as B    on  B.matdocno   = A.matdocno
                                                 and B.matdocyear = A.matdocyear

  //    inner join      ZMAT_DOC        as M101 on  M101.MaterialDocument     = A.matdocno
  //                                            and M101.MaterialDocumentYear = A.matdocyear
    inner join      ZMAT_DOC_CANCEL_ITEM as M101 on  M101.MaterialDocument     = A.matdocno
                                                 and M101.MaterialDocumentYear = A.matdocyear
                                                 and M101.Batch                = B.takabatch

{
  key A.matdocno         as Doc101,
      A.matdocyear       as Year101,
      A.plant            as Plant,
      A.sonumber         as Sonumber,
      A.soitem           as Soitem,
      A.productionorder  as Productionorder,
      A.lotno            as Lotno,
      A.postingdate      as Postingdate,
      A.material         as Material,
      A.matdec           as Matdec,
      A.shade            as Shade,
      A.totshrinkage     as totshrinkage,

      B.matdocitem        as matdocitem,
      B.takabatch        as Takabatch,
      B.takaqty          as Takaqty,
      B.actualfinishqty  as Actualfinishqty,
      B.markingshrinkage as markingshrinkage,
      B.shrinkageper     as ShrinkagePer,
      B.shrinkage        as Shrinkage,
      B.ewmwarehouse     as Warehousenumber,
      B.ewmstoragebin    as Storagebin




}
where
  A.movmenttype = '101'
