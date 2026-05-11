@AbapCatalog.sqlViewName: 'ZPARTNERFUNCTION'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PARTNER FUNCTION'
define view ZPARTNER_FUNCTION
  as select from    I_Customer             as A
    inner join      I_CustSalesPartnerFunc as B on A.Customer = B.Customer
    left outer join I_PartnerFunctionText  as C on  C.PartnerFunction = B.PartnerFunction
                                                and C.Language        = 'E'
    left outer join I_Customer             as D on D.Customer = B.BPCustomerNumber
    
    left outer join I_DistributionChannelText as DCT on DCT.DistributionChannel = B.DistributionChannel and DCT.Language = 'E'
    left outer join I_DivisionText as DT on DT.Division = B.Division  and DT.Language = 'E'
    left outer join ZMarketing_Personal as E on E.Customer = A.Customer
    
    
    
{
  key A.Customer                                    as Customer,
  key A.BPCustomerFullName                          as Customer_Name,
  key B.SalesOrganization                           as SalesOrganization,
  key B.DistributionChannel                         as DistributionChannel,
  key B.Division                                    as Division,
      cast(  B.PartnerFunction as abap.char( 2 )  ) as PartnerFunctionCode,
      C.PartnerFunctionName                         as PartnerFunctionDescription,
      B.BPCustomerNumber                            as PartnerFunctionCustomerCode,
     case when  D.BPCustomerFullName  = '' or  D.BPCustomerFullName  is null  then   E.PersonFullName else D.BPCustomerFullName  end      as PartnerFunctionCustomerName,
      DCT.DistributionChannelName                   as DISTCHANNELNAME,
      DT.DivisionName                               as DIVNAME,
      E.PersonFullName                              as Marketingperson
}
