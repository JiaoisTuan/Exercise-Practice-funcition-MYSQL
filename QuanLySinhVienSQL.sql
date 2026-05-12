create database Quanlysinhvien ;
use Quanlysinhvien;
create table Class(
ClassID int not null primary key auto_increment ,
ClassName varchar(60) not null,
StartDate  Datetime  not null ,
Status bit
);
create table Student (
StudentID int not null primary key auto_increment ,
StudentName varchar(30) not null ,
Address varchar(50),
Phone varchar(20),
Status Bit ,
ClassID int not null,
foreign key (ClassID) references Class(ClassID)
);
create table Subject (
SubID int not null primary key auto_increment ,
SubName varchar(30) not null ,
Credit tinyint not null default 1 check (Credit >=1 ),
Status bit default 1 
);
create table Mark (
MarkID int not null primary key auto_increment ,
SubID int unique not null ,
StudentID int unique not null ,
Mark float default 0 check ( Mark between 0 and 100),
ExamTimes tinyint default 1,
unique (SubID , StudentID),
foreign key(SubID) references Subject(SubID),
foreign key(StudentID) references Student(StudentID)
);
ALTER TABLE Mark
DROP FOREIGN KEY mark_ibfk_1,
DROP FOREIGN KEY mark_ibfk_2;
ALTER TABLE Mark
DROP INDEX SubID,
DROP INDEX StudentID;
ALTER TABLE Mark
ADD CONSTRAINT mark_ibfk_1
FOREIGN KEY (SubID) REFERENCES Subject(SubID),

ADD CONSTRAINT mark_ibfk_2
FOREIGN KEY (StudentID) REFERENCES Student(StudentID);

select StudentName from student 
where StudentName LIKE  'H%';

SELECT C.ClassID, C.ClassName, C.StartDate, S.StudentName
FROM Class C
JOIN Student S ON S.ClassID = C.ClassID
WHERE C.StartDate LIKE '2008-12%';
 select * from subject 
 where Credit between 3 and 5 ;
 update student
 set ClassID =2 
 where StudentID = 1;
 select StudentName , ClassID from student ;
 SELECT S.StudentName, Su.SubName, M.Mark
FROM Mark M
JOIN Student S ON M.StudentID = S.StudentID
JOIN Subject Su ON M.SubID = Su.SubID
ORDER BY M.Mark DESC, S.StudentName ASC;

select Address ,COUNT(StudentID) AS 'so luong hoc vien'
from student 
group by Address;

SELECT S.StudentID,
       S.StudentName,
       AVG(M.Mark) AS MarkAVG
FROM student S
JOIN mark M
ON M.StudentID = S.StudentID
GROUP BY S.StudentID, S.StudentName;

SELECT S.StudentID,
       S.StudentName,
       AVG(M.Mark) AS MarkAVG
FROM student S
JOIN mark M
ON M.StudentID = S.StudentID
GROUP BY S.StudentID, S.StudentName;

SELECT S.StudentId, S.StudentName, AVG(Mark)
FROM Student S join Mark M on S.StudentId = M.StudentId
GROUP BY S.StudentId, S.StudentName
HAVING AVG(Mark) >= ALL (SELECT AVG(Mark) FROM Mark GROUP BY Mark.StudentId);








