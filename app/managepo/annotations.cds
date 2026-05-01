using CatalogService as service from '../../srv/CatalogService';

annotate service.POs with @(
    UI.SelectionFields   : [
        PO_ID,
        PARTNER_GUID.COMPANY_NAME,
        PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        GROSS_AMOUNT,
        CURRENCY_CODE,
        OVERALL_STATUS
    ],

    UI.HeaderInfo        : {
        TypeName      : 'Purchase Order',
        TypeNamePlural: 'Purchase Orders',
        Title         : {Value: PO_ID},
        Description   : {Value: PARTNER_GUID.COMPANY_NAME},
        ImageUrl      : 'https://tse1.mm.bing.net/th/id/OIP.qPFHhaO7N4kyE6heezQuXwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3'
    },

    UI.LineItem          : [
        {
            $Type: 'UI.DataField',
            Value: PO_ID,
        },
        {
            $Type: 'UI.DataField',
            Value: PARTNER_GUID.COMPANY_NAME,
        },
        {
            $Type: 'UI.DataField',
            Value: PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        },
        {
            $Type: 'UI.DataField',
            Value: GROSS_AMOUNT,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Label : 'boost',
            Inline: true,
            Action: 'CatalogService.boost'
        },
        {
            $Type: 'UI.DataField',
            Value: CURRENCY_CODE,
        },
        {
            $Type      : 'UI.DataField',
            Value      : OverallStatusText,
            Criticality: IconColor,
        }
    ],

    UI.Facets            : [
        {
            $Type : 'UI.CollectionFacet',
            Label : 'General Information',
            Facets: [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Order Details',
                    Target: '@UI.Identification'
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Price Details',
                    Target: '@UI.FieldGroup#First',
                },
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Status Info',
                    Target: '@UI.FieldGroup#Second',
                },
            ]
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Order Items',
            Target: 'Items/@UI.LineItem'
        }
    ],

    UI.Identification    : [
        {
            $Type: 'UI.DataField',
            Value: PO_ID,
        },
        {
            $Type: 'UI.DataField',
            Value: PARTNER_GUID_NODE_KEY,
        },
        {
            $Type: 'UI.DataField',
            Value: LIFECYCLE_STATUS,
        },
        {
            $Type: 'UI.DataFieldForAction',
            Label: 'Delivered',
            Action: 'CatalogService.setDelivered'
        },


    ],

    UI.FieldGroup #First : {
        Label: 'Pricing',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: GROSS_AMOUNT,
            },
            {
                $Type: 'UI.DataField',
                Value: NET_AMOUNT,
            },
            {
                $Type: 'UI.DataField',
                Value: TAX_AMOUNT,
            }
        ]
    },

    UI.FieldGroup #Second: {
        Label: 'Status Info',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: CURRENCY_CODE,
            },
            {
                $Type: 'UI.DataField',
                Value: OVERALL_STATUS,
            }
        ]
    }

);


annotate service.POItems @(

    UI.HeaderInfo: {
        TypeName: 'Order Item',
        TypeNamePlural: 'Order Items',
        Title: {Value: PO_ITEM_POS},
        Description: {Value: PRODUCT_GUID.ProductName}
    },

    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Value: PO_ITEM_POS,
        },
        {
            $Type: 'UI.DataField',
            Value: PRODUCT_GUID_NODE_KEY,
        },
        {
            $Type: 'UI.DataField',
            Value: GROSS_AMOUNT,
        },
        {
            $Type: 'UI.DataField',
            Value: CURRENCY_CODE,
        },
        {
            $Type: 'UI.DataField',
            Value: TAX_AMOUNT,
        },
    ], 

    UI.Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Item Details',
            Target: '@UI.Identification',
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Product Details',
            Target: '@UI.FieldGroup#ProdInfo',
        }
    ],

    UI.Identification    : [
        {
            $Type: 'UI.DataField',
            Value: PO_ITEM_POS,
        },
        {
            $Type: 'UI.DataField',
            Value: PRODUCT_GUID_NODE_KEY,
        },
        {
            $Type: 'UI.DataField',
            Value: GROSS_AMOUNT,
        },
        {
            $Type: 'UI.DataField',
            Value: NET_AMOUNT,
        },
        {
            $Type: 'UI.DataField',
            Value: TAX_AMOUNT,
        },
        {
            $Type: 'UI.DataField',
            Value: CURRENCY_CODE,
        },        

    ],

    UI.FieldGroup#ProdInfo : {
        Label: 'Product Info',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: PRODUCT_GUID.ProductId,
            },
            {
                $Type: 'UI.DataField',
                Value: PRODUCT_GUID.ProductName,
            },
            {
                $Type: 'UI.DataField',
                Value: PRODUCT_GUID.Category,
            },
            {
                $Type: 'UI.DataField',
                Value: PRODUCT_GUID.SupplierName,
            }     
        ]
    },
);


annotate service.POs with {
    PARTNER_GUID @(
        Common.Text: PARTNER_GUID.COMPANY_NAME,
    );
    OVERALL_STATUS @(
        Common.Text: OverallStatusText
    )
};

annotate service.POItems with {
    PRODUCT_GUID @(
        Common.Text: PRODUCT_GUID.ProductName,
        //valuelist.entity: service.BusinessPartnerSet
    );
} ;

@cds.odata.valuelist
annotate service.BusinessPartnerSet with @(
    UI.Identification:[
        {
            $Type: 'UI.DataField',
            Value: COMPANY_NAME,
        }
    ]
) ;

@cds.odata.valuelist
annotate service.ProductSet with @(
    UI.Identification:[
        {
            $Type: 'UI.DataField',
            Value: ProductName,
        }
    ]
) ;



