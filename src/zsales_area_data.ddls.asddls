@AbapCatalog.sqlViewName: 'ZSALESAREADATA'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Area Data with Texts'
define view ZSALES_AREA_DATA
as select from I_Customer as A
inner join I_CustomerSalesArea as B on A.Customer = B.Customer
left outer join I_DistributionChannelText as DCT on DCT.DistributionChannel = B.DistributionChannel and DCT.Language = 'E'
left outer join I_DivisionText as DT on DT.Division = B.Division  and DT.Language = 'E'
left outer join I_SalesDistrictText as SDT on SDT.SalesDistrict = B.SalesDistrict and SDT.Language = 'E'
left outer join I_CustomerGroupText as CGT on CGT.CustomerGroup = B.CustomerGroup and CGT.Language = 'E'
left outer join I_SalesOfficeText as SOT on SOT.SalesOffice = B.SalesOffice and SOT.Language = 'E'
left outer join I_SalesGroupText as SGT on SGT.SalesGroup = B.SalesGroup and SGT.Language = 'E'
left outer join I_PaymentTermsText as PTT on PTT.PaymentTerms = B.CustomerPaymentTerms and PTT.Language = 'E'
left outer join I_CustomerAccountAssgmtGroup as AAT on AAT.CustomerAccountAssignmentGroup = B.CustomerAccountAssignmentGroup 

{
  key A.Customer                       as CustomerCode,
  key B.SalesOrganization,
  key B.DistributionChannel,
  key B.Division,
      A.BPCustomerFullName             as CustomerName,
      B.SalesDistrict,
      SDT.SalesDistrictName            as SalesDistrictDesc,
      B.CustomerGroup,
      CGT.CustomerGroupName            as CustomerGroupDesc,
      B.SalesOffice,
      SOT.SalesOfficeName              as SalesOfficeDesc,
      B.SalesGroup,
      SGT.SalesGroupName               as SalesGroupDesc,
      DCT.DistributionChannelName      as DistributionChannelDesc,
      DT.DivisionName                  as DivisionDesc,
      B.Currency                       as Currency,
      B.IncotermsClassification        as Incoterms,
      B.IncotermsTransferLocation      as IncotermsLocation,
      B.CustomerPaymentTerms           as PaymentTerms,
      PTT.PaymentTermsName             as PaymentTermsDesc,
      B.CustomerAccountAssignmentGroup as AccountAssignmentGroup,
      AAT._Text[ Language = 'E' ].CustomerAccountAssgmtGrpName as AccountAssignmentGroupDesc,
      
      B.SalesBlockForCustomer          as salesareablock
}
