import aboutModel from "../models/aboutModel.js";

const getAbout = async (req, res) => {
  const about = await aboutModel.getAbout();
  res.status(200).json(about);
};

export default {
  getAbout,
};
