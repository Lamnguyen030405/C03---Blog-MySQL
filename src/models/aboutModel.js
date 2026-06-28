import connection from "../config/database.js";

const getAbout = async () => {
  try {
    const [rows] = await connection.query("SELECT * FROM about_info");
    return rows[0];
  } catch (error) {
    throw error;
  }
};

export default {
  getAbout,
};
