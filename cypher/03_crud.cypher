// ============================================================
// 03_crud.cypher
// 校园选课知识图谱 —— 增删改查演示
// 在 02_import_data.cypher 导入完成后执行
// ============================================================

// ---------- 一、查(3 条查询) ----------

// 查询1:查询学号 S01 学生的全部选课及成绩
MATCH (s:Student {sid:'S01'})-[e:enroll]->(c:Course)
RETURN s.name, c.name, e.term, e.grade;

// 查询2:查询课程 C02(数据库原理)的选课学生名单,按成绩降序
MATCH (s:Student)-[e:enroll]->(c:Course {cid:'C02'})
RETURN s.sid, s.name, s.class, e.grade
ORDER BY e.grade DESC;

// 查询3:两跳查询——学生 S07 所选课程及对应授课教师
MATCH (s:Student {sid:'S07'})-[e:enroll]->(c:Course)<-[:teach]-(t:Teacher)
RETURN s.name, c.name, t.name, t.title;

// ---------- 二、增(新增学生、课程及选课关系) ----------

// 新增1:新增学生 S09
CREATE (:Student {sid:'S09', name:'王小明', gender:'男', class:'数据科学2102'});

// 新增2:新增课程 C06(数据可视化)
CREATE (:Course {cid:'C06', name:'数据可视化', credit:3});

// 新增3:新增选课关系 S09 选修 C06,学期 2026 春,成绩 88
MATCH (s:Student {sid:'S09'}), (c:Course {cid:'C06'})
CREATE (s)-[:enroll {term:'2026春', grade:88}]->(c);

// ---------- 三、改(更新成绩) ----------

// 修改:S01 的 C04(高等数学)成绩由 65 改为 82
MATCH (s:Student {sid:'S01'})-[e:enroll]->(c:Course {cid:'C04'})
SET e.grade = 82
RETURN s.name, c.name, e.grade;

// ---------- 四、删(删除一条选课关系) ----------

// 删除:S06 退选 C01(数据结构)
MATCH (s:Student {sid:'S06'})-[e:enroll]->(c:Course {cid:'C01'})
DELETE e;
