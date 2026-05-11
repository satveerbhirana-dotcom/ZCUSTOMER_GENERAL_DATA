@AbapCatalog.sqlViewName: 'ZGENCUSTDATA'
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'General Customer Data with Address'
define view ZGENERAL_DATA_TAB as select from I_Customer as A
left outer join I_Address_2 as B on A.AddressID = B.AddressID
left outer join I_CountryText as C  on C.Country = B.Country  and C.Language = 'E' 
left outer join I_RegionText as D on D.Region = B.Region and D.Language = 'E' and D.Country = 'IN'
left outer join I_BuPaIdentification as P on P.BusinessPartner = A.Customer  and P.BPIdentificationType = 'PAN'


left outer join I_BusinessPartnerBank as f on f.BusinessPartner = A.Customer


left outer join ZEmailAddress as E on A.Customer = E.Customer
{
  key A.Customer                        as CustomerCode,
      A.BPCustomerFullName              as CustomerName,
      B.AddressSearchTerm1              as SearchTerm1,
      B.AddressSearchTerm2              as SearchTerm2,
      B.CareOfName                      as CareOfName,
      B.StreetName                      as Street,
      B.StreetPrefixName1               as Street2,
      B.StreetPrefixName2               as Street3,
      B.StreetSuffixName1               as Street4,
      B.StreetSuffixName2               as Street5,
      B.PostalCode                      as PinCode,
      B.CityName                        as City,
      B.DistrictName                    as District,
      B.Country                         as CountryCode,
      C.CountryName                     as CountryName,
      B.Region                          as RegionCode,
      D.RegionName                      as RegionName,
      B.TransportZone                   as TransportationZone,
      E.Email1                          as Email1,
      E.Email2                          as Email2,
      E.Email3                          as Email3,
      E.Email4                          as Email4,
      E.Email5                          as Email5,
      E.Email6                          as Email6,
      E.Email7                          as Email7,
      E.Email8                          as Email8,
      E.Email9                          as Email9,
      E.Email10                         as Email10,
       
      P.BPIdentificationNumber          as PanNumber,
      A.TaxNumber3                      as GstNumber,
      
      f.BankName                        as bankname,
      f.BankNumber                      as bankifscnumber,
      f.BankAccountHolderName           as bankaccountholdername,
      f.BankAccount                     as bankaccountnumber,
      A.CreatedByUser                   as createdby,
      A.CreationDate                    as createdbydate,
case when A.OrderIsBlockedForCustomer = 'Y1' then 'X' else A.OrderIsBlockedForCustomer end as Customerblockedfororder
     
}
