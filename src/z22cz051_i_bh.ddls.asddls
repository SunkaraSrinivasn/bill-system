@EndUserText.label: 'Bill Header Root 22CZ051'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity Z22CZ051_I_BH
  as select from z22CZ051bh
  composition [0..*] of Z22CZ051_I_BI as _Item
{
  key bill_uuid,
      bill_no,
      cust_name,
      bill_date,
      @Semantics.amount.currencyCode: 'currency'
      total_amt,
      currency,
      pay_status,
      _Item
}
