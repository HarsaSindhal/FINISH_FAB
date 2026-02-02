@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZFINISH_FAB_CUBE'
@Metadata.ignorePropagatedAnnotations: true

@UI: { headerInfo: { typeName: 'Report', typeNamePlural: 'Folding Lot Report' },
    presentationVariant: [{ sortOrder: [{ by: 'Lotno', direction: #DESC
        }],
        visualizations: [{ type: #AS_LINEITEM }]
       }]
      }

define root view entity ZFINISH_FAB_CUBE
  as select  from ZFINISH_FAB_CDS as A
{

      @UI.selectionField : [{position: 10 }]
      @UI.lineItem       : [{position: 10 }]
      @EndUserText.label: 'Plant'
      @Consumption.valueHelpDefinition: [ { entity:  { name:    'ZPLANT_F4', element: 'Plant' } }]
  key A.Plant,
      @UI.selectionField : [{position: 20 }]
      @UI.lineItem       : [{position: 20 }]
      @EndUserText.label: 'SO Number'
  key A.Sonumber,
      @UI.lineItem       : [{position: 30 }]
      @EndUserText.label: 'SO Item'
  key A.Soitem,
      @UI.selectionField : [{position: 40 }]
      @UI.lineItem       : [{position: 40 }]
      @EndUserText.label: 'Production Order'
  key A.Productionorder,
      @UI.selectionField : [{position: 50 }]
      @UI.lineItem       : [{position: 50 }]
      @EndUserText.label: 'Lot Number'
  key A.Lotno,
      @Consumption.valueHelpDefinition: [ { entity:  { name:    'ZPRODUCT_F4', element: 'Product' } }]
      @UI.lineItem       : [{position: 60 }]
      @EndUserText.label: 'Material'
  key A.Material,
      @UI.lineItem       : [{position: 70 }]
      @EndUserText.label: 'Material Des.'
  key A.Matdec,
      @UI.lineItem       : [{position: 80 }]
      @EndUserText.label: 'Posting date'
  key A.Postingdate,
      @UI.lineItem       : [{position: 90 }]
      @EndUserText.label: 'Taka Batch'
  key A.Takabatch,
      @UI.lineItem       : [{position: 100 }]
      @EndUserText.label: 'Taka Qty.'
     // @DefaultAggregation: #SUM
  key A.Takaqty,
      @UI.lineItem       : [{position: 110 }]
      @EndUserText.label: 'Actual Finish Qty.'
      @Aggregation.default: #SUM
  key A.Actualfinishqty,
      @UI.lineItem       : [{position: 120 }]
      @EndUserText.label: 'Shrinkage'
      @DefaultAggregation: #SUM
  key A.Shrinkage,
      @UI.lineItem       : [{position: 120 }]
      @EndUserText.label: 'Shrinkage %'
      @DefaultAggregation: #AVG
  key A.ShrinkagePer,
      @UI.lineItem       : [{position: 120 }]
      @EndUserText.label: 'Marking Shrinkage'
      @DefaultAggregation: #SUM
  key A.markingshrinkage,
      @UI.lineItem       : [{position: 121 }]
      @EndUserText.label: 'Total Actual Qty'
      //       @DefaultAggregation: #SUM
  key A.TotactQty,
      @UI.lineItem       : [{position: 121 }]
      @EndUserText.label: 'Total Lot Qty'
      //       @DefaultAggregation: #SUM
  key A.TotLotQty,
      @UI.lineItem       : [{position: 121 }]
      @EndUserText.label: 'Average Shrinkage'
      @DefaultAggregation: #AVG
  key A.Averageshrinkage,
      @UI.lineItem       : [{position: 125 }]
      @EndUserText.label: 'Total Shrinkage'
      //@DefaultAggregation: #SUM
  key A.totshrinkage,
      @UI.lineItem       : [{position: 130 }]
      @EndUserText.label: 'Material Doc 101'
  key A.Doc101,
     // @UI.lineItem       : [{position: 140 }]
     // @EndUserText.label: 'Material Doc 261'
  //key A.Doc261,
      @UI.lineItem       : [{position: 150 }]
      @EndUserText.label: 'Shade'
  key A.Shade,
      @UI.lineItem       : [{position: 160 }]
      @EndUserText.label: 'Warehouse number'
  key A.Warehousenumber,
      @UI.lineItem       : [{position: 170 }]
      @EndUserText.label: 'Storage bin'
  key A.Storagebin,

  key A.Year101,
  key A.Year261



}
