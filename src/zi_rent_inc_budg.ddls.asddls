@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rent Income Budget'
@Metadata.ignorePropagatedAnnotations: true
//@Analytics.dataExtraction.enabled: true
//@Analytics.dataCategory: #CUBE
define root view entity ZI_RENT_INC_BUDG 
as select from I_REContractData as _contract

//association [0..*] to I_REContrOrglAssgmtTerm as _Org
//on $projection.InternalRealEstateNumber = _Org.InternalRealEstateNumber

left outer join I_REContrOrglAssgmtTerm as _org on _contract.InternalRealEstateNumber = _org.InternalRealEstateNumber

left outer join I_REContrPartnerAssgmt as _partner on _contract.InternalRealEstateNumber = _partner.InternalRealEstateNumber

left outer join I_BusinessPartner as _partnerName on _partner.BusinessPartner = _partnerName.BusinessPartner

left outer join I_REUsblObjAddlAcctAssgmtObj as _WBS on _contract.REStatusObject = _WBS.REStatusObjectSource

left outer join I_REContrCondition as _cond on _contract.InternalRealEstateNumber = _cond.InternalRealEstateNumber
{
  key _contract.InternalRealEstateNumber,
  _contract.RealEstateContract,
  _contract.REStatusObject,
  _contract.ContractStartDate,
  _contract.ContractEndDate,
  _org.ProfitCenter,
  _partner.BusinessPartner,
  _partnerName.BusinessPartnerFullName,
  _WBS.WBSElementExternalID,
  _cond.REUnitPrice
}
