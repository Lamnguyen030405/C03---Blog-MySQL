import connection from "../config/database.js";

const createSubscriber = async (email) => {
  try {
    const sql = `INSERT INTO subscribers (email) VALUES (?)`;
    const result = await connection.query(sql, [email]);
    return result;
  } catch (error) {
    if (error.code === "ER_DUP_ENTRY") {
      return null;
    }
    throw error;
  }
};

export default {
  createSubscriber,
};
