USE TechStoreDB;
GO

SELECT 
    C.[First-Name] + ' ' + C.[Last-Name] AS [Customer Name],
    O.[Order_Date] AS [Date],
    P.[Product_Name] AS [Product],
    CT.[Quantity] AS [Qty],
    CT.[Unit_Price] AS [Price at Sale],
    (CT.[Quantity] * CT.[Unit_Price]) AS [Total Line Amount]
FROM [Customers] C
JOIN [Orders] O ON C.CID = O.CID
JOIN [Contains] CT ON O.[Order ID] = CT.[Order ID]
JOIN [Products] P ON CT.ProID = P.ProID;