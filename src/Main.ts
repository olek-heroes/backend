import express from "express"

const app = express()

app.disable("x-powered-by")
app.get("/health", (_request, response) => {
    response.json({ status: "ok" })
})
app.use((_request, response) => {
    response.status(404).type("text").send("Not Found")
})

app.listen(Number(process.env.PORT ?? "8080"), process.env.HOST ?? "0.0.0.0")
