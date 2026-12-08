// ============================================================
// 01_create_schema.cypher
// 校园选课知识图谱 —— 图模型建立
// 执行方式:TuGraph Browser 查询控制台逐条执行(默认图 default)
// ============================================================

// 1. 点类型:学生 Student
//    extra 参数 'sid' 表示主键为学号字段
CALL db.createLabel('vertex', 'Student', 'sid',
    ['sid', 'string', false],
    ['name', 'string', true],
    ['gender', 'string', true],
    ['class', 'string', true]);

// 2. 点类型:课程 Course
//    主键为课程号 cid
CALL db.createLabel('vertex', 'Course', 'cid',
    ['cid', 'string', false],
    ['name', 'string', true],
    ['credit', 'int32', true]);

// 3. 点类型:教师 Teacher
//    主键为工号 tid
CALL db.createLabel('vertex', 'Teacher', 'tid',
    ['tid', 'string', false],
    ['name', 'string', true],
    ['title', 'string', true],
    ['college', 'string', true]);

// 4. 边类型:选课 enroll(Student -> Course)
//    extra 参数为约束 JSON:允许的源点/目标点类型组合
//    属性:学期 term、成绩 grade
CALL db.createLabel('edge', 'enroll', '[["Student","Course"]]',
    ['term', 'string', true],
    ['grade', 'int32', true]);

// 5. 边类型:授课 teach(Teacher -> Course)
//    无附加属性
CALL db.createLabel('edge', 'teach', '[["Teacher","Course"]]');
