import { Router } from "express";
import postController from "../controllers/postController.js";

const router = Router();
//=================Render view=================
//posts
router.get("/", postController.getAllPosts);

//posts/:slug
router.get("/:slug", postController.getPostBySlug);

export default router;
