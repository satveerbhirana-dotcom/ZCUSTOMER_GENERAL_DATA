@AbapCatalog.sqlViewName: 'ZCREDLMT03'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Credit Limit Data'
@Metadata.ignorePropagatedAnnotations: true

define view ZCUSTOMER_CREDIT_LIMIT_DATA as select from I_Customer as A
 left outer  join I_CreditManagementAccount as B  on A.Customer = B.BusinessPartner
{
    key A.Customer               as CustomerCode,
    A.BPCustomerFullName         as CustomerName,
    B.CustomerCreditLimitAmount  as Credit_Limit_Amount

}
