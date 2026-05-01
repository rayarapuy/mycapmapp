module.exports = cds.service.impl(async function () {

    const { EmployeeSet } = this.entities;
    const { POs } = this.entities;

    this.before(['UPDATE', 'CREATE'], EmployeeSet, (req, res) => {
        console.log('HI Bro! ' + JSON.stringify(req.data));
        var jsonData = req.data;

        if (jsonData.hasOwnProperty('salaryAmount')) {
            const salary = parseFloat(req.data.salaryAmount);
            if (salary > 1000000) {
                req.error(500, 'The salary cant be more 1 million');

            }
        }
    });


    /*     this.after('READ', EmployeeSet, (req, res) => {
            var finalData = [];
            for (let index = 0; index < res.results.length; index++) {
                const element = res.results[index];
                element.salaryAmount = element.salaryAmount * 1.10;
                finalData.push(element);
            }
            finalData.push({
                "nameFirst": String(40),
                "nameMiddle": String(40),
                "nameLast": String(40)
            });
            res.results = finalData;
    
        }); */


    this.after('READ', EmployeeSet, (req, res) => {
        /*        var finalData = [];
               for (let index = 0; index < res.results.length; index++) {
                   const element = res.results[index];
                   element.salaryAmount = element.salaryAmount * 1.10;
                   finalData.push(element);
               }
               res.results = finalData; */

        var finalData1 = [];
        res.results.map((element) => {
            element.salaryAmount = element.salaryAmount + 2;
            finalData1.push(element);
        })
        res.results = finalData1;

    });

    this.on('getMostExpensiveOrder', async (req, res) => {
        try {
            const tx = cds.tx(req);
            const myData = await tx.read(POs).orderBy({
                'GROSS_AMOUNT': 'desc'
            }).limit(1);
            return myData;
        } catch (error) {
            return 'Hey !' + error.toString();
        }
    });

    this.on('getOrderDefault', async (req, res) => {
        try {
            return { OVERALL_STATUS: 'N' };
        } catch (error) {
            return 'Hey !' + error.toString();
        }
    });

    this.on('boost', async (req, res) => {
//        if (req.user.is('Viewer')) return req.reject(403, 'Insufficient privileges');
        try {

            const POID = req.params[0];
            //console.log("Bro your ID is " + JSON.stringify(POID))
            const tx = cds.tx(req);
            await tx.update(POs).with({
                "GROSS_AMOUNT": { '+=': 20000 }
            }).where(POID);
            const reply = tx.read(POs).where(POID);
            return reply;
        } catch (error) {
            return 'Hey !' + error.toString();
        }
    });

    this.on('setDelivered', async (req, res) => {
        try {
            const POID = req.params[0];
            console.log("Bro your ID is " + JSON.stringify(POID))
            const tx = cds.tx(req);
            await tx.update(POs).with({
                "OVERALL_STATUS": 'D'
            }).where(POID);
            const reply = tx.read(POs).where(POID);
            return reply;
        } catch (error) {
            return 'Hey !' + error.toString();
        }
    });
}

)

