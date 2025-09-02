
DROP TABLE IF EXISTS EmployeeMaster;

CREATE TABLE EmployeeMaster (
    EmpCode INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    CustomerCode VARCHAR(50),
    MobileNo VARCHAR(15),
    DoJ DATE,
    DateOfResignation DATE
);


INSERT INTO EmployeeMaster (EmpCode, EmpName, CustomerCode, MobileNo, DoJ, DateOfResignation) VALUES

(1, 'madurai', 'digisme', '9999990001', '2023-01-10', NULL),
(2, 'madurai', 'digisme', '9999990002', '2023-02-14', '2024-05-01'),
(3, 'madurai', 'digisme', '9999990003', '2023-03-21', NULL),
(4, 'madurai', 'digisme', '9999990004', '2023-04-01', NULL),
(5, 'madurai', 'digisme', '9999990005', '2023-05-01', NULL),


(6, 'chennai', 'infotech', '9999990006', '2023-02-01', NULL),
(7, 'chennai','infotech', '9999990007', '2023-03-11', '2024-06-01'),
(8, 'chennai', 'infotech', '9999990008', '2023-04-20', NULL),
(9, 'chennai', 'infotech', '9999990009', '2023-05-25', NULL),
(10, 'chennai','infotech', '9999990010', '2023-06-12', NULL),


(11, 'mysore', 'digisme my', '9999990011', '2023-01-15', NULL),
(12, 'mysorei',   'digisme my', '9999990012', '2023-02-18', '2024-07-01'),
(13, 'mysore',  'digisme my', '9999990013', '2023-03-25', NULL),
(14, 'mysore','digisme my', '9999990014', '2023-04-02', NULL),
(15, 'mysore', 'digisme my', '9999990015', '2023-05-09', NULL),


(16, 'singapore','digisme sg', '9999990016', '2023-02-01', NULL),
(17, 'singapore',  'digisme sg', '9999990017', '2023-03-12', NULL),
(18, 'singapore', 'digisme sg', '9999990018', '2023-04-21', NULL),
(19, 'singapore', 'digisme sg', '9999990019', '2023-05-19', '2024-08-01'),
(20, 'singapore',  'digisme sg', '9999990020', '2023-06-01', NULL),


(21, 'hongkang',   'digisme hk', '9999990021', '2023-02-03', NULL),
(22, 'hongkang', 'digisme hk', '9999990022', '2023-03-14', NULL),
(23, 'hongkang',  'digisme hk', '9999990023', '2023-04-18', NULL),
(24, 'hongkang','digisme hk', '9999990024', '2023-05-28', NULL),
(25, 'hongkang','digisme hk', '9999990025', '2023-06-30', '2024-08-15'),


(26, 'australia','digisme aus', '9999990026', '2023-02-05', NULL),
(27, 'australia','digisme aus', '9999990027', '2023-03-19', NULL),
(28, 'australia','digisme aus', '9999990028', '2023-04-22', NULL),
(29, 'australia','digisme aus','9999990029', '2023-05-30', '2024-09-01'),
(30, 'australia','digisme aus','9999990030', '2023-06-10', NULL),


(31, 'newzland','digisme nz','9999990031', '2023-02-08', NULL),
(32, 'newzland','digisme nz', '9999990032', '2023-03-16', NULL),
(33, 'newzland', 'digisme nz', '9999990033', '2023-04-25', NULL),
(34, 'newzland',  'digisme nz', '9999990034', '2023-05-14', '2024-07-10'),
(35, 'newzland','digisme nz','9999990035','2023-06-20', NULL);


SELECT * 
FROM EmployeeMaster
WHERE CustomerCode = 'digisme hk';


SELECT * 
FROM EmployeeMaster
WHERE DateOfResignation IS NOT NULL;


SELECT CustomerCode, COUNT(*) AS ResignedEmployees
FROM EmployeeMaster
WHERE DateOfResignation IS NOT NULL
GROUP BY CustomerCode;

SELECT CustomerCode, COUNT(*) AS TotalEmployees
FROM EmployeeMaster
GROUP BY CustomerCode;
