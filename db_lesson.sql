     Q1
     CREATE TABLE departments(
     `department_id` INT UNSIGNED AUTO_INCREMENT PRIMARY KEY NOT NULL,
     `name` VARCHAR(20) NOT NULL,
     `created_at`  TIMESTAMP DEFAULT CURRENT_TIMESTAMP NULL,
     `updated_at`  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP NULL
     );
     
     
    Q2
    ALTER TABLE people ADD department_id INT UNSIGNED NULL AFTER email;
    
    Q3
    INSERT INTO departments (name)
    VALUES('営業'),('開発'),('経理'),('人事'),('情報システム');
    
    INSERT INTO people (name,email,department_id,age,gender)
    VALUES 
    ('①','user01@example.com',1,23,1),
    ('②','user02@example.com',1,34,2),
    ('③','user03@example.com',1,29,1),
    ('④','user04@example.com',2,43,2),
    ('⑤','user05@example.com',2,19,1),
    ('⑥','user06@example.com',2,22,2),
    ('⑦','user07@example.com',2,28,1),
    ('⑧','user08@example.com',3,47,2),
    ('⑨','user09@example.com',4,29,1),
    ('⑩','user10@example.com',5,36,2);
    
    INSERT INTO reports (person_id,content)
    VALUES
    (32,'今日はとても天気が良いですね。'),
    (33,'美味しいお寿司を食べたいです。'),
    (34,'明日の会議は午後から始まります。'),
    (35,'新しいパソコンが欲しいです。'),
    (36,'駅前のカフェでコーヒーを飲む。'),
    (37,'週末は公園でゆっくり過ごす。'),
    (38,'プログラミングは楽しい勉強だ。'),
    (39,'昨日は夜遅くまで本を読んだ。'),
    (40,'旅行の計画を立てるのが好き。'),
    (41,'毎日コツコツと練習を続ける。');
    
    Q4
     UPDATE people SET department_id = 1 WHERE person_id IN(1,2);
     UPDATE people SET department_id = 2 WHERE person_id IN(3,4);
     UPDATE people SET department_id = 3 WHERE person_id IN(6,7);
     UPDATE people SET department_id = 4 WHERE person_id IN(8,9);
     UPDATE people SET department_id = 5 WHERE person_id IN(10,11);

	Q5
	SELECT name,age FROM people WHERE gender = 1 ORDER BY age DESC; 
	
	Q6
	peopleテーブルから、name,email,ageのカラムを表示します。
	取得する条件は、同じレコードのdepartment_idが1であり、
	並び順はcreated_atの昇順で表示してください。
	
	Q7
	SELECT name FROM people WHERE 
	(age BETWEEN 20 AND 29 AND gender = 2)
    OR 
    (age BETWEEN 40 AND 49 AND gender = 1);
    
    Q8
    SELECT * FROM people WHERE department_id =1 ORDER BY age;
    
    Q9
    SELECT AVG(age) average_age FROM people WHERE department_id = 2;
    
    Q10
    people.name
    departments.name
    reports.content

    SELECT people.name 名前,departments.name 部署名,reports.content 日報
    FROM people 
    INNER JOIN departments ON people.department_id = departments.department_id
    INNER JOIN reports ON people.person_id = reports.person_id;
    
    Q11
    SELECT people.name 未提出者
    FROM people
    LEFT OUTER JOIN reports ON people.person_id = reports.person_id
    WHERE content IS NULL;