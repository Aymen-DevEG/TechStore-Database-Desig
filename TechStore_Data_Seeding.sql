USE TechStoreDB;
GO

-- 1. إضافة الأقسام (الترقيم تلقائي للـ CatID)
INSERT INTO [Categories] ([Category-Name]) 
VALUES (N'Graphics Cards'), (N'NVMe SSD Storage');
GO

-- 2. إضافة المنتجات (الترقيم تلقائي للـ ProID)
-- هنا بنستخدم (1 و 2) للـ CatID لأننا عارفين إنهم أول قسمين دخلوا
INSERT INTO [Products] (Product_Name, Price, Stock_Quantity, CatID)
VALUES 
(N'RTX 4060 Ti 8GB', 22000.50, 10, 1),
(N'RTX 4090 24GB', 95000.00, 3, 1),
(N'Samsung 980 Pro 1TB', 4500.00, 20, 2),
(N'Crucial P3 500GB', 2100.75, 15, 2);
GO

-- 3. إضافة العملاء (الترقيم تلقائي للـ CID)
INSERT INTO [Customers] ([First-Name], [Last-Name], Email, [Phone-Number])
VALUES 
(N'Ayman', N'Dev', 'ayman.dev@email.com', 01012345678),
(N'Ali', N'Shaheen', 'ali.shaheen@email.com', 01234567890);
GO

-- 4. إضافة الأوردرات (الترقيم تلقائي للـ Order ID)
INSERT INTO [Orders] (Order_Date, CID)
VALUES 
(GETDATE(), 1), -- أوردر لأيمن بتاريخ النهاردة أوتوماتيك
(GETDATE(), 2); -- أوردر لعلي بتاريخ النهاردة أوتوماتيك
GO

-- 5. جدول Contains (ده الجدول الوحيد اللي لازم نديله الـ IDs بإيدينا)
-- لأنه ملوش ترقيم تلقائي، هو بياخد رقم الأوردر ورقم المنتج اللي موجودين فعلاً
INSERT INTO [Contains] ([Order ID], [ProID], [Quantity], [Unit_Price])
VALUES 
(1, 1, 1, 22000.50), -- أوردر 1 اشترى منتج 1
(1, 3, 2, 4500.00),  -- أوردر 1 اشترى منتجين من رقم 3
(2, 2, 1, 95000.00); -- أوردر 2 اشترى منتج 2
GO