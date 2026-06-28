import postModel from "../models/postModel.js";

const getAllPosts = async (req, res) => {
  const posts = await postModel.getAllPosts();
  res.status(200).json(posts);
};

const getPostBySlug = async (req, res) => {
  const { slug } = req.params;
  if (!slug) {
    return res.status(400).json({ message: "Thiếu slug bài viết" });
  }

  const post = await postModel.getPostBySlug(slug);
  if (!post) {
    return res.status(404).json({ message: "Bài viết không tồn tại" });
  }
  res.status(200).json(post);
};

export default {
  getAllPosts,
  getPostBySlug,
};
