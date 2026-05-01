namespace myviews.views;

using {
    mydb.db.master,
    mydb.db.transaction
} from './data-model';

context CDSViews {
    /*     define view ![POWorklist] as
            select from transaction.poitems {
                key PARENT_KEY.PO_ID        as ![PurchaseOrder],
                key PO_ITEM_POS             as ![ItemPosition],
                PARENT_KEY.PARTNER_GUID.BP_ID       as ![PartnerId],
                PARENT_KEY.PARTNER_GUID.COMPANY_NAME as ![CompanyName],
                GROSS_AMOUNT                as ![GrossAmount],
                NET_AMOUNT                  as ![NetAmount],
                TAX_AMOUNT                  as ![TaxAmount],
                CURRENCY_CODE               as ![CurrencyCode],
                PARENT_KEY.OVERALL_STATUS   as ![Status],
                PRODUCT_GUID.CATEGORY       as ![Category],
                PRODUCT_GUID.DESCRIPTION    as ![ProductName],
                PARENT_KEY.PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
                PARENT_KEY.PARTNER_GUID.ADDRESS_GUID.CITY    as ![City]
            }; */

    define view ![ProductHelpViews] as
        select from master.product {
            PRODUCT_ID                 as ![ProductId],
            DESCRIPTION                as ![Description],
            CATEGORY                   as ![Category],
            PRICE                      as ![Price],
            CURRENCY_CODE              as ![CurrencyCode],
            SUPPLIER_GUID.COMPANY_NAME as ![SupplierName]
        };

    define view ![ItemView] as
        select from transaction.poitems {
                key ID AS ![ItemNodeKey],
                PARENT_KEY.PARTNER_GUID.NODE_KEY as ![SupplierId],
                PRODUCT_GUID.NODE_KEY            as ![ProductKey],
                GROSS_AMOUNT                     as ![GrossAmount],
                NET_AMOUNT                       as ![NetAmount],
                TAX_AMOUNT                       as ![TaxAmount],
                CURRENCY_CODE                    as ![CurrencyCode],
                PARENT_KEY.OVERALL_STATUS        as ![Status]
        };

    define view ![ProductView] as
        select from master.product
        mixin {
            PO_ITEMS : Association to many ItemView
                           on PO_ITEMS.ProductKey = $projection.ProductId
        }
        into {
            NODE_KEY                           as ![ProductId],
            DESCRIPTION                        as ![ProductName],
            CATEGORY                           as ![Category],
            SUPPLIER_GUID.BP_ID                as ![SupplierId],
            SUPPLIER_GUID.COMPANY_NAME         as ![SupplierName],
            SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
            PO_ITEMS                           as ![TO_Items]
        };

    define view CProductSalesAnalytics as
        select from ProductView {
            key ProductName,
                Country,
                round(
                    sum(TO_Items.GrossAmount), 2
                ) as ![TotalPurchaseAmount] : Decimal(15, 2),
                TO_Items.CurrencyCode
        }
        group by
            ProductName,
            Country,
            TO_Items.CurrencyCode;


}