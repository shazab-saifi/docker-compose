import express from "express"
import { prisma } from "../lib/prisma"

const app = express()

app.get("/", async (req, res) => {
    const data = await prisma.user.findMany();
    
    res.json({
        msg: "found data",
        data
    })
})

app.post("/", async (req, res) => {
    await prisma.user.create({
        data: {
            name: Math.random().toString(),
            password: Math.random().toString()
        }
    })

    res.send("user created")
})

app.listen(3000)