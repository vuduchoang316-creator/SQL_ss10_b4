create database b4ss10;
use b4ss10;

	CREATE TABLE Pharmacy_Inventory (
	Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
	Drug_Name VARCHAR(255),
	Batch_Number VARCHAR(50),
	Expiry_Date DATE,
	Quantity INT
	);
    
    INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol 500mg', 'BATCH001', '2026-12-31', 100),
('Ibuprofen 200mg', 'BATCH002', '2026-11-30', 80),
('Amoxicillin 500mg', 'BATCH003', '2026-10-15', 120),
('Ciprofloxacin 250mg', 'BATCH004', '2026-09-20', 60),
('Vitamin C 1000mg', 'BATCH005', '2027-01-10', 200),
('Omeprazole 20mg', 'BATCH006', '2026-08-25', 90),
('Metformin 500mg', 'BATCH007', '2027-03-15', 150),
('Aspirin 100mg', 'BATCH008', '2026-07-18', 70),
('Loratadine 10mg', 'BATCH009', '2026-06-30', 110),
('Azithromycin 500mg', 'BATCH010', '2026-12-05', 50),
('Cetirizine 10mg', 'BATCH011', '2027-02-20', 140),
('Dexamethasone 4mg', 'BATCH012', '2026-10-01', 65),
('Salbutamol Inhaler', 'BATCH013', '2026-09-12', 40),
('Hydrochlorothiazide 25mg', 'BATCH014', '2027-04-10', 95),
('Losartan 50mg', 'BATCH015', '2027-05-22', 130),
('Pantoprazole 40mg', 'BATCH016', '2026-11-11', 85),
('Prednisolone 5mg', 'BATCH017', '2026-08-08', 55),
('Clindamycin 300mg', 'BATCH018', '2026-07-25', 75),
('Diclofenac 50mg', 'BATCH019', '2026-09-05', 160),
('Vitamin D3 1000IU', 'BATCH020', '2027-06-30', 220);

create index idx_Drug_Name
on Pharmacy_Inventory (Drug_Name);
create index idx_Expiry_Date
on Pharmacy_Inventory (Expiry_Date);
drop index idx_Drug_Name on Pharmacy_Inventory;
drop index idx_Expiry_Date on Pharmacy_Inventory;
explain analyze select *  from Pharmacy_Inventory
 where Drug_name = 'Prednisolone 5mg'
 order by Expiry_Date Desc 
;

create  index idx_Drug_Name_Expiry_Date 
on Pharmacy_Inventory (Drug_Name, Expiry_Date);
drop index idx_Drug_Name_Expiry_Date on Pharmacy_Inventory;
-- Theo như kiểm thử khi ta sử dụng cả 2 index riêng ra tgian thực hiện truy suất trong khoảng từ 0.04-0.1s  
-- khi gộp ta thấy tgian chạy nhanh hơn , từ 0.02 s đã cho ra kết quả , điều này cho thấy việc sử dụng composite sẽ tối ưu hơn , nhanh hơn .

-- lỗi Index bị "vô hiệu hóa" khi sử dụng LIKE '%keyword%' vì  chỉ mục duyệt theo kiểu từ trái sang khi dùng theo kiểu like như v sẽ khiến nó phải quét lại lần lượt tug3wf dòng -> giống full scan index bị vô hiệu hóa .
-- cách tối ưu : dùng like đúng cách : 
-- SELECT *
-- FROM Pharmacy_Inventory
-- WHERE Drug_Name LIKE 'Para%';
