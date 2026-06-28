import connection from "../config/database.js";

const getAllPosts = async () => {
  try {
    const sql = `
        SELECT
            p.id,
            p.title,
            p.slug,
            p.excerpt,
            p.thumbnail_url,
            p.published_at,

            t.id AS tag_id,
            t.name AS tag_name,
            t.slug AS tag_slug

        FROM posts p

        LEFT JOIN post_tags pt
            ON p.id = pt.post_id

        LEFT JOIN tags t
            ON pt.tag_id = t.id

        ORDER BY p.published_at DESC;
    `;

    const [rows] = await connection.execute(sql);

    const postMap = new Map();

    for (const row of rows) {
      if (!postMap.has(row.id)) {
        postMap.set(row.id, {
          id: row.id,
          title: row.title,
          slug: row.slug,
          excerpt: row.excerpt,
          thumbnail_url: row.thumbnail_url,
          published_at: row.published_at,
          tags: [],
        });
      }

      if (row.tag_id) {
        postMap.get(row.id).tags.push({
          id: row.tag_id,
          name: row.tag_name,
          slug: row.tag_slug,
        });
      }
    }

    return Array.from(postMap.values());
  } catch (error) {
    throw error;
  }
};

const getPostBySlug = async (slug) => {
  try {
    const sql = `
        SELECT
            p.id,
            p.title,
            p.slug,
            p.excerpt,
            p.content,
            p.thumbnail_url,
            p.published_at,

            u.id AS author_id,
            u.full_name,
            u.avatar_url,
            u.bio,

            t.id AS tag_id,
            t.name AS tag_name,
            t.slug AS tag_slug
        FROM posts p
        INNER JOIN users u
            ON p.author_id = u.id
        LEFT JOIN post_tags pt
            ON p.id = pt.post_id
        LEFT JOIN tags t
            ON pt.tag_id = t.id
        WHERE p.slug = ?;
    `;

    const [rows] = await connection.execute(sql, [slug]);

    if (rows.length === 0) return null;

    const post = {
      id: rows[0].id,
      title: rows[0].title,
      slug: rows[0].slug,
      excerpt: rows[0].excerpt,
      content: rows[0].content,
      thumbnail_url: rows[0].thumbnail_url,
      published_at: rows[0].published_at,

      author: {
        id: rows[0].author_id,
        full_name: rows[0].full_name,
        avatar_url: rows[0].avatar_url,
        bio: rows[0].bio,
      },

      tags: rows
        .filter((r) => r.tag_id)
        .map((r) => ({
          id: r.tag_id,
          name: r.tag_name,
          slug: r.tag_slug,
        })),
    };

    return post;
  } catch (error) {
    throw error;
  }
};

export default {
  getAllPosts,
  getPostBySlug,
};
