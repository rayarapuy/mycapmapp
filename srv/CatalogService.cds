using {
    mydb.db.master,
    mydb.db.transaction
} from '../db/data-model';
using {myviews.views} from '../db/CDSView';

service CatalogService @(
    path    : 'CatalogService',
    requires: 'authenticated-user'
) {

    entity EmployeeSet  as projection on master.employees;

    entity BusinessPartnerSet as projection on master.businesspartner;

    entity AddressSet as projection on master.address;
    //entity POs as projection on transaction.purchaseorder;

    entity POs @(Common.DefaultValuesFunction: 'getOrderDefault') as projection on transaction.purchaseorder {
            *,
            case
                OVERALL_STATUS
                when 'A' then 'Approved'
                when 'X' then 'Rejected'
                when 'N' then 'New'
                When 'D' then 'Delivered'
                else 'Pending'
            end as OverallStatusText: String(10),

            case
                OVERALL_STATUS
                when 'A'
                     then 3
                when 'X'
                     then 1
                when 'N'
                     then 2
                When 'D'
                     then 4
                else 2
            end as IconColor: Integer
        }
        actions {
            action boost() returns POs;
            action setDelivered() returns POs;
        };

    entity POItems            as projection on transaction.poitems;

    entity ProductSet         as projection on views.CDSViews.ProductView;

    function getMostExpensiveOrder() returns POs;
    function getOrderDefault() returns POs;

}
