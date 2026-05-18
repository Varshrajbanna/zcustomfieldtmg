@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'f for help'
define view entity ZCUSTOM_FIELD_F4 as select from zdescription_tmg
{

   
      key  freight as Freight,
      key  insurance as Insurance,
      key  shipment as Shipment,
      key  portofentry as Portofentry,
      key  finaldes as Finaldes     
        
}  group by 

      freight,          
      insurance,      
      shipment,        
      portofentry,  
      finaldes         
