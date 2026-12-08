// ============================================================
// 02_import_data.cypher
// 校园选课知识图谱 —— 数据导入
// 数据来源:data/ 目录下 CSV(students.csv / courses.csv /
//          teachers.csv / enroll.csv / teach.csv)
// 导入方式:逐条 CREATE 语句写入默认图 default
// ============================================================

// ---------- 1. 导入学生点(8 名) ----------
CREATE (:Student {sid:'S01', name:'张伟', gender:'男', class:'数据科学2101'});
CREATE (:Student {sid:'S02', name:'王芳', gender:'女', class:'数据科学2101'});
CREATE (:Student {sid:'S03', name:'李强', gender:'男', class:'数据科学2101'});
CREATE (:Student {sid:'S04', name:'刘洋', gender:'男', class:'数据科学2102'});
CREATE (:Student {sid:'S05', name:'陈静', gender:'女', class:'数据科学2102'});
CREATE (:Student {sid:'S06', name:'杨帆', gender:'男', class:'数据科学2102'});
CREATE (:Student {sid:'S07', name:'赵敏', gender:'女', class:'数据科学2101'});
CREATE (:Student {sid:'S08', name:'孙磊', gender:'男', class:'数据科学2102'});

// ---------- 2. 导入课程点(5 门) ----------
CREATE (:Course {cid:'C01', name:'数据结构', credit:4});
CREATE (:Course {cid:'C02', name:'数据库原理', credit:3});
CREATE (:Course {cid:'C03', name:'机器学习', credit:4});
CREATE (:Course {cid:'C04', name:'高等数学', credit:5});
CREATE (:Course {cid:'C05', name:'大学英语', credit:2});

// ---------- 3. 导入教师点(4 名) ----------
CREATE (:Teacher {tid:'T01', name:'周建国', title:'教授', college:'计算机学院'});
CREATE (:Teacher {tid:'T02', name:'吴丽华', title:'副教授', college:'计算机学院'});
CREATE (:Teacher {tid:'T03', name:'郑海涛', title:'讲师', college:'数学学院'});
CREATE (:Teacher {tid:'T04', name:'冯秀兰', title:'副教授', college:'外国语学院'});

// ---------- 4. 导入选课边 enroll(33 条,含学期与成绩) ----------
MATCH (s:Student {sid:'S01'}), (c:Course {cid:'C01'}) CREATE (s)-[:enroll {term:'2025秋', grade:88}]->(c);
MATCH (s:Student {sid:'S01'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:76}]->(c);
MATCH (s:Student {sid:'S01'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:91}]->(c);
MATCH (s:Student {sid:'S01'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:65}]->(c);
MATCH (s:Student {sid:'S01'}), (c:Course {cid:'C05'}) CREATE (s)-[:enroll {term:'2025秋', grade:83}]->(c);
MATCH (s:Student {sid:'S02'}), (c:Course {cid:'C01'}) CREATE (s)-[:enroll {term:'2025秋', grade:92}]->(c);
MATCH (s:Student {sid:'S02'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:85}]->(c);
MATCH (s:Student {sid:'S02'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:89}]->(c);
MATCH (s:Student {sid:'S02'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:78}]->(c);
MATCH (s:Student {sid:'S03'}), (c:Course {cid:'C01'}) CREATE (s)-[:enroll {term:'2025秋', grade:58}]->(c);
MATCH (s:Student {sid:'S03'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:72}]->(c);
MATCH (s:Student {sid:'S03'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:84}]->(c);
MATCH (s:Student {sid:'S03'}), (c:Course {cid:'C05'}) CREATE (s)-[:enroll {term:'2025秋', grade:90}]->(c);
MATCH (s:Student {sid:'S04'}), (c:Course {cid:'C01'}) CREATE (s)-[:enroll {term:'2025秋', grade:95}]->(c);
MATCH (s:Student {sid:'S04'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:88}]->(c);
MATCH (s:Student {sid:'S04'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:77}]->(c);
MATCH (s:Student {sid:'S04'}), (c:Course {cid:'C05'}) CREATE (s)-[:enroll {term:'2025秋', grade:82}]->(c);
MATCH (s:Student {sid:'S05'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:69}]->(c);
MATCH (s:Student {sid:'S05'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:85}]->(c);
MATCH (s:Student {sid:'S05'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:55}]->(c);
MATCH (s:Student {sid:'S05'}), (c:Course {cid:'C05'}) CREATE (s)-[:enroll {term:'2025秋', grade:87}]->(c);
MATCH (s:Student {sid:'S06'}), (c:Course {cid:'C01'}) CREATE (s)-[:enroll {term:'2025秋', grade:45}]->(c);
MATCH (s:Student {sid:'S06'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:73}]->(c);
MATCH (s:Student {sid:'S06'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:60}]->(c);
MATCH (s:Student {sid:'S06'}), (c:Course {cid:'C05'}) CREATE (s)-[:enroll {term:'2025秋', grade:94}]->(c);
MATCH (s:Student {sid:'S07'}), (c:Course {cid:'C01'}) CREATE (s)-[:enroll {term:'2025秋', grade:81}]->(c);
MATCH (s:Student {sid:'S07'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:97}]->(c);
MATCH (s:Student {sid:'S07'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:66}]->(c);
MATCH (s:Student {sid:'S07'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:75}]->(c);
MATCH (s:Student {sid:'S08'}), (c:Course {cid:'C02'}) CREATE (s)-[:enroll {term:'2025秋', grade:79}]->(c);
MATCH (s:Student {sid:'S08'}), (c:Course {cid:'C03'}) CREATE (s)-[:enroll {term:'2026春', grade:93}]->(c);
MATCH (s:Student {sid:'S08'}), (c:Course {cid:'C04'}) CREATE (s)-[:enroll {term:'2025秋', grade:86}]->(c);
MATCH (s:Student {sid:'S08'}), (c:Course {cid:'C05'}) CREATE (s)-[:enroll {term:'2025秋', grade:71}]->(c);

// ---------- 5. 导入授课边 teach(5 条) ----------
MATCH (t:Teacher {tid:'T01'}), (c:Course {cid:'C01'}) CREATE (t)-[:teach]->(c);
MATCH (t:Teacher {tid:'T01'}), (c:Course {cid:'C02'}) CREATE (t)-[:teach]->(c);
MATCH (t:Teacher {tid:'T02'}), (c:Course {cid:'C03'}) CREATE (t)-[:teach]->(c);
MATCH (t:Teacher {tid:'T03'}), (c:Course {cid:'C04'}) CREATE (t)-[:teach]->(c);
MATCH (t:Teacher {tid:'T04'}), (c:Course {cid:'C05'}) CREATE (t)-[:teach]->(c);
