import { Router } from "express";
import aboutController from "../controllers/aboutController.js";

const router = Router();
//=================Render view=================
//about
router.get("/", aboutController.getAbout);

export default router;
