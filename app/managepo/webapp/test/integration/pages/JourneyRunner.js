sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ats/pos/managepo/test/integration/pages/POsList",
	"ats/pos/managepo/test/integration/pages/POsObjectPage"
], function (JourneyRunner, POsList, POsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ats/pos/managepo') + '/test/flp.html#app-preview',
        pages: {
			onThePOsList: POsList,
			onThePOsObjectPage: POsObjectPage
        },
        async: true
    });

    return runner;
});

