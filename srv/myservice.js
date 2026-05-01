module.exports = (srv) => {
    srv.on("myFunction", (req,res) => {
        return "Hello " + req.data.input
    })
}