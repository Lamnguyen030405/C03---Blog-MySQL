import "dotenv/config";
import express from "express";
import morgan from "morgan";
import appRouter from "./routes/index.js";

const app = express();

app.use(morgan("dev")); // Kích hoạt Middleware ghi log chi tiết cho mọi request

app.use(express.json()); // Kích hoạt Middleware để tự động parse JSON body của request

app.use(appRouter);

const port = process.env.PORT || 8080;

app.listen(port, () => console.log(`Server is running on port ${port}`));
