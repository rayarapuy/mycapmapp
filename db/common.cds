namespace mycommons.common;

using {
    sap,
    Currency,
    temporal,
    managed
} from '@sap/cds/common';


type Gender : String(1) enum {
    male = 'M';
    female = 'F';
    nonBinary = 'N';
    noDisclosure = 'D';
    selfDescribe = 'S';
};

type AmountT : Decimal(10,2)@(
    Semantics.amount.currencyCode: 'CURRENCY_CODE',
    sap.unit: 'CURRENCY_CODE'
);

aspect Amount : {
    CURRENCY_CODE: String(4) @title : '{i18n>XLBL_CURRENCYCODE}';
    GROSS_AMOUNT:AmountT @title : '{i18n>XLBL_GROSSAMOUNT}';
    NET_AMOUNT:AmountT @title : '{i18n>XLBL_NETAMOUNT}';
    TAX_AMOUNT:AmountT @title : '{i18n>XLBL_TAXAMOUNT}';
}

//type PhoneNumber : String(30)@assert.format : '((?:\+|00)[17](?: |\-)?|(?:\+|00)[1-9]\d{0,2}(?: |\-)?|(?:\+|00)1\-\d{3}(?: |\-)?)?(0\d|\([0-9]{3}\)|[1-9]{0,3})(?:((?: |\-)[0-9]{2}){4}|((?:[0-9]{2}){4})|((?: |\-)[0-9]{3}(?: |\-)[0-9]{4})|([0-9]{7}))';
type Email: String(255);
type PhoneNumber : String(30)