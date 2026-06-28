import { Router } from "express";
import postRoute from "./postRoute.js";
import aboutRoute from "./aboutRoute.js";
import subscriberRoute from "./subscriberRoute.js";

const router = Router();

router.use("/posts", postRoute);
router.use("/about", aboutRoute);
router.use("/newsletter", subscriberRoute);

export default router;
