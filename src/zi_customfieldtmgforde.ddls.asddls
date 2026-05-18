@EndUserText.label: 'CUSTOM FIELD TMG FOR DESCRIPTION'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_CustomFieldTmgForDe
  as select from ZDESCRIPTION_TMG
  association to parent ZI_CustomFieldTmgForDe_S as _CustomFieldTmgFoAll on $projection.SingletonID = _CustomFieldTmgFoAll.SingletonID
{
  key SRNO as Srno,
  FREIGHT as Freight,
  INSURANCE as Insurance,
  SHIPMENT as Shipment,
  PORTOFENTRY as Portofentry,
  FINALDES as Finaldes,
  @Consumption.hidden: true
  1 as SingletonID,
  _CustomFieldTmgFoAll
}
