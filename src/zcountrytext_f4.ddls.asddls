@AbapCatalog.sqlViewName: 'ZXCVFESSDF'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'COUNTRY TEXT F4'
@Metadata.ignorePropagatedAnnotations: true
define view ZCOUNTRYTEXT_F4 as select from I_CountryText as A
{
    
    key A.Country,
        A.CountryName
}

where A.Language = 'E'
