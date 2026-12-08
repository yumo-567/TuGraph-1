// ============================================================
// 04_aggregation.cypher
// 校园选课知识图谱 —— 自设计聚合查询
// ============================================================

// ---------- 聚合查询1:课程维度选课统计 ----------
// 统计每门课程的选课人数、平均成绩、最高分、最低分,
// 并按平均成绩降序排列,观察各课程成绩分布差异。
MATCH (s:Student)-[e:enroll]->(c:Course)
RETURN c.name AS cname,
       count(s) AS cnt,
       avg(e.grade) AS avg_g,
       max(e.grade) AS max_g,
       min(e.grade) AS min_g
ORDER BY avg_g DESC;

// ---------- 聚合查询2:教师维度带课统计 ----------
// 统计每位教师的授课门数、带课学生人次、学生平均成绩,
// 按带课人次降序排列。该查询跨两跳(Teacher->Course->Student),
// 使用了 count(DISTINCT c) 与 count(s) 两种聚合口径。
MATCH (t:Teacher)-[:teach]->(c:Course)<-[e:enroll]-(s:Student)
RETURN t.name AS tname,
       count(DISTINCT c) AS c_cnt,
       count(s) AS s_cnt,
       avg(e.grade) AS avg_g
ORDER BY s_cnt DESC;
