@AbapCatalog.sqlViewName: 'ZCUSTOMERCODE1'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Code with Company Data'
@Metadata.ignorePropagatedAnnotations: true
define view ZCUSTOMER_CODE as select from I_Customer as A
left outer join I_CustomerCompany as CC on A.Customer = CC.Customer
{
  key A.Customer                         as CustomerCode,
      A.BPCustomerFullName               as CustomerName,
      CC.CompanyCode                     as CompanyCode,
      CC.ReconciliationAccount           as ReconciliationAcct
}
