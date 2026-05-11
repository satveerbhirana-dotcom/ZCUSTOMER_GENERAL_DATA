@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EmailAddress'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZEmailAddress
  as select from I_Customer as BP

  association [0..*] to I_AddressEmailAddress_2 as _Email on BP.AddressID = _Email.AddressID       and  _Email.CommMediumSequenceNumber       = '001'  
  association [0..*] to I_AddressEmailAddress_2 as _Email2 on BP.AddressID = _Email2.AddressID     and  _Email2.CommMediumSequenceNumber      = '002'
  association [0..*] to I_AddressEmailAddress_2 as _Email3 on BP.AddressID = _Email3.AddressID     and  _Email3.CommMediumSequenceNumber      = '003'
  
  
  
  association [0..*] to I_AddressEmailAddress_2 as _Email4 on BP.AddressID = _Email4.AddressID     and  _Email4.CommMediumSequenceNumber      = '004'
  association [0..*] to I_AddressEmailAddress_2 as _Email5 on BP.AddressID = _Email5.AddressID     and  _Email5.CommMediumSequenceNumber      = '005'
  association [0..*] to I_AddressEmailAddress_2 as _Email6 on BP.AddressID = _Email6.AddressID     and  _Email6.CommMediumSequenceNumber      = '006'
  association [0..*] to I_AddressEmailAddress_2 as _Email7 on BP.AddressID = _Email7.AddressID     and  _Email7.CommMediumSequenceNumber      = '007'
  association [0..*] to I_AddressEmailAddress_2 as _Email8 on BP.AddressID = _Email8.AddressID     and  _Email8.CommMediumSequenceNumber      = '008'
  association [0..*] to I_AddressEmailAddress_2 as _Email9 on BP.AddressID = _Email9.AddressID     and  _Email9.CommMediumSequenceNumber      = '009'
  association [0..*] to I_AddressEmailAddress_2 as _Email10 on BP.AddressID = _Email10.AddressID   and  _Email10.CommMediumSequenceNumber     = '010'

{
  key BP.Customer,
      BP.BPCustomerFullName,
      BP.AddressID,
      _Email.EmailAddress       as Email1,
      _Email2.EmailAddress      as Email2,
      _Email3.EmailAddress      as Email3,
      
      
      
      
      _Email4.EmailAddress      as Email4,
      _Email5.EmailAddress      as Email5,
      _Email6.EmailAddress      as Email6,
      _Email7.EmailAddress      as Email7,
      _Email8.EmailAddress      as Email8,
      _Email9.EmailAddress      as Email9,
      _Email10.EmailAddress     as Email10
     

}

 