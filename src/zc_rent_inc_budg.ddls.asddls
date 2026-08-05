@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view - Rent Income Budgeting'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

//define transient view entity ZC_RENT_INC_BUDG
//  provider contract analytical_query
//  as projection on ZI_RENT_INC_BUDG
define root view entity ZC_RENT_INC_BUDG 
as projection on ZI_RENT_INC_BUDG
{
    key InternalRealEstateNumber,
    @EndUserText.label: 'Contract Id'
    RealEstateContract,
    @EndUserText.label: 'Contract Status'
    REStatusObject,
    @EndUserText.label: 'Contract Date'
    ContractStartDate,
    @EndUserText.label: 'Contract Expiry'
    ContractEndDate,
    @EndUserText.label: 'Profit Center'
    ProfitCenter,
    BusinessPartner,
    @EndUserText.label: 'Tenant Name'
    BusinessPartnerFullName,
    @EndUserText.label: 'WBS'
    WBSElementExternalID,
    @EndUserText.label: 'Contract Amount'
    REUnitPrice
}
