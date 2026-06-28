import subscriberModel from "../models/subscriberModel.js";

const subscribe = async (req, res) => {
  const { email } = req.body;
  const result = await subscriberModel.createSubscriber(email);
  if (!result) {
    return res.status(400).json({ message: "Email already exists" });
  }
  res.status(201).json({ message: "Subscribed successfully" });
};

export default {
  subscribe,
};
