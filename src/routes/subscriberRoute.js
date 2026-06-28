import { Router } from "express";
import subscriberController from "../controllers/subscriberController.js";

const router = Router();

router.post("/subscribe", subscriberController.subscribe);

export default router;
