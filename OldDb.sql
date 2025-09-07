CREATE DATABASE ActurusBook4
GO

USE [ActurusBook4]
GO
/****** Object:  Table [dbo].[Books]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Books](
	[book_id] [int] IDENTITY(1,1) NOT NULL,
	[title] [nvarchar](200) NOT NULL,
	[description] [nvarchar](max) NULL,
	[price] [decimal](10, 2) NOT NULL,
	[stock] [int] NOT NULL,
	[sold] [int] NOT NULL,
	[category] [nvarchar](50) NULL,
	[image_url] [nvarchar](200) NULL,
PRIMARY KEY CLUSTERED 
(
	[book_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Cart]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Cart](
	[cart_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
	[quantity] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[cart_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[category]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[category](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ten] [nvarchar](255) NOT NULL,
	[parent_id] [int] NULL,
	[description] [ntext] NULL,
	[folder_path] [nvarchar](500) NULL,
	[is_active] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Discounts]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Discounts](
	[discount_id] [int] IDENTITY(1,1) NOT NULL,
	[code] [nvarchar](50) NOT NULL,
	[value] [decimal](5, 2) NOT NULL,
	[expiry_date] [datetime] NOT NULL,
	[is_active] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[discount_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employees]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[employee_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[role] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[employee_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Notifications]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Notifications](
	[notification_id] [int] IDENTITY(1,1) NOT NULL,
	[title] [nvarchar](200) NOT NULL,
	[content] [nvarchar](max) NOT NULL,
	[sent_date] [datetime] NOT NULL,
	[recipient] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[notification_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Order_Details]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Order_Details](
	[order_detail_id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
	[quantity] [int] NOT NULL,
	[price] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[order_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderDetails]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetails](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
	[book_title] [nvarchar](255) NOT NULL,
	[quantity] [int] NOT NULL,
	[price] [decimal](18, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[order_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[order_date] [datetime] NOT NULL,
	[total_amount] [decimal](10, 2) NOT NULL,
	[phone] [nvarchar](15) NOT NULL,
	[address] [nvarchar](200) NOT NULL,
	[payment_method] [nvarchar](50) NOT NULL,
	[status] [nvarchar](50) NOT NULL,
	[proof_image] [nvarchar](200) NULL,
	[discount_code] [nvarchar](50) NULL,
	[subtotal] [decimal](10, 2) NULL,
	[discount_amount] [decimal](10, 2) NULL,
	[discount_percentage] [float] NULL,
	[shipping_fee] [decimal](10, 2) NULL,
	[shipping_method] [nvarchar](50) NULL,
	[invoice_number] [nvarchar](20) NULL,
	[payment_status] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[order_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[phieu_nhap]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[phieu_nhap](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ma_phieu_nhap] [nvarchar](50) NULL,
	[ngay_nhap] [datetime] NULL,
	[nha_cung_cap] [nvarchar](100) NULL,
	[tong_tien] [decimal](10, 2) NULL,
	[ghi_chu] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[phieu_nhap_chi_tiet]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[phieu_nhap_chi_tiet](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[id_phieu_nhap] [int] NOT NULL,
	[ten_san_pham] [nvarchar](255) NOT NULL,
	[so_luong] [int] NOT NULL,
	[gia_nhap] [decimal](10, 2) NOT NULL,
	[ngay_san_xuat] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Reviews]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Reviews](
	[review_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
	[rating] [int] NOT NULL,
	[comment] [nvarchar](max) NULL,
	[created_date] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Saw_Book]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Saw_Book](
	[saw_book_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
	[viewed_date] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[saw_book_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[User_Addresses]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[User_Addresses](
	[address_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[full_name] [nvarchar](255) NOT NULL,
	[phone] [nvarchar](20) NOT NULL,
	[province_code] [nvarchar](10) NOT NULL,
	[province_name] [nvarchar](255) NOT NULL,
	[ward_code] [nvarchar](10) NOT NULL,
	[ward_name] [nvarchar](255) NOT NULL,
	[street_address] [nvarchar](500) NOT NULL,
	[is_default] [bit] NULL,
	[created_at] [datetime2](7) NULL,
	[updated_at] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[address_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[user_id] [int] IDENTITY(1,1) NOT NULL,
	[username] [nvarchar](50) NOT NULL,
	[email] [nvarchar](100) NOT NULL,
	[password] [nvarchar](100) NOT NULL,
	[full_name] [nvarchar](100) NULL,
	[phone] [nvarchar](15) NULL,
	[address] [nvarchar](200) NULL,
	[role] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Wish_List]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Wish_List](
	[wish_list_id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[wish_list_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Wishlist]    Script Date: 8/16/2025 12:18:17 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Wishlist](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[book_id] [int] NOT NULL,
	[added_date] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Books] ON 

INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (1, N'Tắt Đèn 1', N'Tác phẩm nổi tiếng của Ngô Tất Tố', CAST(75000.00 AS Decimal(10, 2)), 37, 0, N'Văn học', N'/img/new-book1.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (2, N'Thơ Tố Hữu', N'Tuyển tập thơ của Tố Hữu', CAST(65000.00 AS Decimal(10, 2)), 40, 0, N'Thơ', N'/img/new-book2.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (3, N'Hà Nội 36 phố phường', N'Tác phẩm của Thạch Lam về Hà Nội xưa', CAST(90000.00 AS Decimal(10, 2)), 30, 0, N'Văn học', N'/img/new-book3.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (4, N'30 ngày rèn luyện phẩm chất', N'Sách kỹ năng của NXB Phụ nữ Việt Nam', CAST(55000.00 AS Decimal(10, 2)), 54, 0, N'Kỹ năng sống', N'/img/new-book4.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (5, N'Doraemon Tập 1', N'Truyện tranh thiếu nhi nổi tiếng Nhật Bản.', CAST(25000.00 AS Decimal(10, 2)), 100, 0, N'Truyện tranh, mới', N'/img/book1.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (6, N'Harry Potter và Hòn Đá Phù Thủy', N'Tập đầu tiên trong loạt truyện Harry Potter.', CAST(96000.00 AS Decimal(10, 2)), 80, 0, N'Văn học, sale', N'/img/book2.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (7, N'Đắc Nhân Tâm', N'Cuốn sách kỹ năng sống nổi tiếng.', CAST(89000.00 AS Decimal(10, 2)), 47, 0, N'Kỹ năng sống, mới', N'/img/book3.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (8, N'Tuổi Trẻ Đáng Giá Bao Nhiêu', N'Sách truyền cảm hứng cho giới trẻ.', CAST(90000.00 AS Decimal(10, 2)), 0, 0, N'Văn học, sale', N'/img/book4.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (9, N'Hehe', N'Tác phẩm nổi tiếng của Ngô Tất Tố', CAST(500000.00 AS Decimal(10, 2)), 0, 0, N'Văn học', N'/uploads/fceadd4a-8ec0-4c2e-9e89-b9d346c5ca95.jpg')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (10, N'Sach 1', N'Sach 1', CAST(123123.00 AS Decimal(10, 2)), 0, 0, N'Văn học', N'/uploads/66a64e33-f2e9-4b29-b547-59f5f4fe846d.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (11, N'Tắt Đèn 2', N'', CAST(123123.00 AS Decimal(10, 2)), 29, 0, N'Văn học', N'/uploads/39a807fb-ccd8-428f-9705-34c5e1433ec5.png')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (12, N'Sách hay quá đi', N'URL ảnh trực tiếp (jpg, png, gif). Tối đa 500 ký tự.', CAST(125000.00 AS Decimal(10, 2)), 5, 0, N'Kinh tế', N'/uploads/5abd7395-44b0-464d-8152-b4700af2c2c6.jpg')
INSERT [dbo].[Books] ([book_id], [title], [description], [price], [stock], [sold], [category], [image_url]) VALUES (13, N'Sách hehe', N'aaaaaaa', CAST(123123.00 AS Decimal(10, 2)), 5, 0, N'Văn học', N'')
SET IDENTITY_INSERT [dbo].[Books] OFF
GO
SET IDENTITY_INSERT [dbo].[category] ON 

INSERT [dbo].[category] ([id], [ten], [parent_id], [description], [folder_path], [is_active]) VALUES (2, N'Văn học', NULL, NULL, NULL, 1)
INSERT [dbo].[category] ([id], [ten], [parent_id], [description], [folder_path], [is_active]) VALUES (3, N'Anime', NULL, NULL, NULL, 1)
INSERT [dbo].[category] ([id], [ten], [parent_id], [description], [folder_path], [is_active]) VALUES (4, N'Kinh tế', NULL, N'Sách về kinh tế và kinh doanh', N'/books/kinh-te', 1)
INSERT [dbo].[category] ([id], [ten], [parent_id], [description], [folder_path], [is_active]) VALUES (5, N'Aime', NULL, NULL, NULL, 0)
SET IDENTITY_INSERT [dbo].[category] OFF
GO
SET IDENTITY_INSERT [dbo].[Discounts] ON 

INSERT [dbo].[Discounts] ([discount_id], [code], [value], [expiry_date], [is_active]) VALUES (1, N'WELCOME10', CAST(10.00 AS Decimal(5, 2)), CAST(N'2025-12-31T23:59:59.000' AS DateTime), 1)
INSERT [dbo].[Discounts] ([discount_id], [code], [value], [expiry_date], [is_active]) VALUES (2, N'SAVE20', CAST(20.00 AS Decimal(5, 2)), CAST(N'2025-12-31T23:59:59.000' AS DateTime), 1)
INSERT [dbo].[Discounts] ([discount_id], [code], [value], [expiry_date], [is_active]) VALUES (3, N'VIP30', CAST(30.00 AS Decimal(5, 2)), CAST(N'2025-12-31T23:59:59.000' AS DateTime), 1)
INSERT [dbo].[Discounts] ([discount_id], [code], [value], [expiry_date], [is_active]) VALUES (4, N'ENDSS2', CAST(90.00 AS Decimal(5, 2)), CAST(N'2050-12-12T12:12:00.000' AS DateTime), 1)
SET IDENTITY_INSERT [dbo].[Discounts] OFF
GO
SET IDENTITY_INSERT [dbo].[Order_Details] ON 

INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (1, 4, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (2, 5, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (3, 6, 7, 2, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (4, 7, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (5, 8, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (6, 9, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (7, 10, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (8, 11, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (9, 12, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (10, 13, 7, 1, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (11, 14, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (12, 15, 7, 1, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (13, 16, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (14, 17, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (15, 18, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (16, 19, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (17, 20, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (18, 21, 7, 4, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (19, 22, 7, 4, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (20, 23, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (21, 24, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (22, 25, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (23, 26, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (24, 27, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (25, 28, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (26, 28, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (27, 29, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (28, 29, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (29, 30, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (30, 31, 8, 5, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (31, 32, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (32, 33, 9, 3, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (33, 34, 8, 10, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (34, 35, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (35, 36, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (36, 37, 9, 5, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (37, 38, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (38, 39, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (39, 40, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (40, 41, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (41, 42, 9, 1, CAST(500000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (42, 43, 8, 1, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (43, 44, 8, 70, CAST(90000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (44, 45, 7, 5, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (45, 46, 1, 1, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (46, 47, 10, 1, CAST(123123.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (47, 47, 11, 1, CAST(123123.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (48, 51, 1, 2, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (49, 62, 1, 1, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (50, 63, 1, 3, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (51, 64, 1, 1, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (52, 65, 1, 3, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (53, 66, 11, 1, CAST(123123.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (54, 67, 1, 1, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (55, 68, 11, 1, CAST(123123.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (56, 69, 4, 5, CAST(55000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (57, 70, 4, 5, CAST(55000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (58, 71, 1, 3, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (59, 72, 7, 3, CAST(89000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (60, 72, 1, 1, CAST(75000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (61, 73, 4, 1, CAST(55000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (62, 74, 5, 1, CAST(25000.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (63, 75, 11, 1, CAST(123123.00 AS Decimal(10, 2)))
INSERT [dbo].[Order_Details] ([order_detail_id], [order_id], [book_id], [quantity], [price]) VALUES (64, 76, 4, 3, CAST(55000.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Order_Details] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 

INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (1, 3, CAST(N'2025-08-11T01:52:40.483' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Đã thanh toán', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130001', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (2, 3, CAST(N'2025-08-11T01:53:10.133' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130002', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (3, 3, CAST(N'2025-08-11T01:53:17.670' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130003', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (4, 3, CAST(N'2025-08-11T01:56:03.320' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130004', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (5, 3, CAST(N'2025-08-11T01:57:05.477' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130005', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (6, 3, CAST(N'2025-08-11T02:00:44.967' AS DateTime), CAST(178000.00 AS Decimal(10, 2)), N'0325765504', N'Kültür Park Club Altın Ceylan', N'momo', N'Chờ xác nhận', NULL, N'', CAST(178000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130006', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (7, 3, CAST(N'2025-08-11T02:02:02.220' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130007', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (8, 3, CAST(N'2025-08-11T02:02:30.630' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130008', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (9, 3, CAST(N'2025-08-11T02:02:43.093' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'vnpay', N'Chờ xác nhận', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130009', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (10, 3, CAST(N'2025-08-11T02:02:51.687' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'zalopay', N'Đã hủy', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130010', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (11, 4, CAST(N'2025-08-11T02:08:42.407' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130011', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (12, 4, CAST(N'2025-08-11T02:09:16.223' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Kültür Park Club Altın Ceylan', N'momo', N'Chờ xác nhận', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130012', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (13, 4, CAST(N'2025-08-11T02:18:30.190' AS DateTime), CAST(89000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(89000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130013', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (14, 4, CAST(N'2025-08-11T02:25:46.357' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130014', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (15, 4, CAST(N'2025-08-11T02:34:42.040' AS DateTime), CAST(89000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'', CAST(89000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130015', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (16, 4, CAST(N'2025-08-11T02:40:54.467' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130016', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (17, 4, CAST(N'2025-08-11T02:43:08.437' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130017', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (18, 4, CAST(N'2025-08-11T09:10:11.367' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Đã hủy', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130018', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (19, 4, CAST(N'2025-08-11T09:11:11.147' AS DateTime), CAST(450000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Đã hủy', NULL, N'', CAST(450000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130019', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (20, 3, CAST(N'2025-08-11T17:52:11.537' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Đã hủy', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130020', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (21, 3, CAST(N'2025-08-11T22:46:38.727' AS DateTime), CAST(356000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(356000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130021', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (22, 3, CAST(N'2025-08-11T22:47:24.823' AS DateTime), CAST(356000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Đã hủy', NULL, N'', CAST(356000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130022', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (23, 3, CAST(N'2025-08-12T01:00:14.423' AS DateTime), CAST(90000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'momo', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130023', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (24, 1, CAST(N'2025-08-12T01:41:34.020' AS DateTime), CAST(500000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'', CAST(500000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130024', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (25, 1, CAST(N'2025-08-12T01:43:20.217' AS DateTime), CAST(500000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'CANCELLED', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130025', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (26, 1, CAST(N'2025-08-12T01:43:53.197' AS DateTime), CAST(500000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130026', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (27, 4, CAST(N'2025-08-12T01:44:56.430' AS DateTime), CAST(500000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'CANCELLED', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130027', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (28, 4, CAST(N'2025-08-12T02:41:27.840' AS DateTime), CAST(492000.00 AS Decimal(10, 2)), N'0325765504', N'Thôn Ải', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(492000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130028', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (29, 4, CAST(N'2025-08-12T14:31:06.037' AS DateTime), CAST(610000.00 AS Decimal(10, 2)), N'0325765504', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'', CAST(610000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130029', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (30, 4, CAST(N'2025-08-13T01:50:26.753' AS DateTime), CAST(550000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'', CAST(550000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130030', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (31, 4, CAST(N'2025-08-13T01:52:19.880' AS DateTime), CAST(380000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(380000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), 0, CAST(0.00 AS Decimal(10, 2)), N'TiÃªu chuáº©n', N'INV202508130031', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (32, 4, CAST(N'2025-08-13T02:15:34.880' AS DateTime), CAST(420000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'DELIVERED', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(100000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508136016', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (33, 4, CAST(N'2025-08-13T02:25:04.323' AS DateTime), CAST(1250000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(1500000.00 AS Decimal(10, 2)), CAST(300000.00 AS Decimal(10, 2)), 20, CAST(50000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508133281', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (34, 4, CAST(N'2025-08-13T02:28:31.817' AS DateTime), CAST(740000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(900000.00 AS Decimal(10, 2)), CAST(180000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508132866', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (35, 4, CAST(N'2025-08-13T02:35:43.470' AS DateTime), CAST(110000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508132376', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (36, 4, CAST(N'2025-08-13T02:42:12.917' AS DateTime), CAST(110000.00 AS Decimal(10, 2)), N'0123456789', N'Kültür Park Club Altın Ceylan', N'cod', N'Chờ xác nhận', NULL, N'', CAST(90000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508132199', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (37, 4, CAST(N'2025-08-13T17:35:57.577' AS DateTime), CAST(2520000.00 AS Decimal(10, 2)), N'0325765504', N'Kültür Park Club Altın Ceylan, Xã Ngọc Thiện, Bắc Ninh', N'cod', N'Chờ xác nhận', NULL, NULL, CAST(2500000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508130171', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (38, 4, CAST(N'2025-08-13T21:49:12.480' AS DateTime), CAST(420000.00 AS Decimal(10, 2)), N'0123456789', N'Thôn Ải, Xã Ngọc Thiện, Bắc Ninh', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(100000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508130222', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (39, 4, CAST(N'2025-08-13T22:28:13.263' AS DateTime), CAST(520000.00 AS Decimal(10, 2)), N'0123456789', N'Thôn Ải, Xã Ngọc Thiện, Bắc Ninh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(500000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508138647', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (40, 4, CAST(N'2025-08-13T22:35:15.797' AS DateTime), CAST(420000.00 AS Decimal(10, 2)), N'0123456789', N'Thôn Ải, Xã An Lạc, Bắc Ninh', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(100000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508136585', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (41, 4, CAST(N'2025-08-13T22:43:00.307' AS DateTime), CAST(420000.00 AS Decimal(10, 2)), N'0123456789', N'Thôn Ải, Xã Bảo Lâm, Cao Bằng', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(100000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508138104', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (42, 6, CAST(N'2025-08-13T22:45:35.190' AS DateTime), CAST(420000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Bảo Đài, Bắc Ninh', N'cod', N'PENDING', NULL, N'SAVE20', CAST(500000.00 AS Decimal(10, 2)), CAST(100000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508133827', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (43, 6, CAST(N'2025-08-13T22:55:01.973' AS DateTime), CAST(92000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Ca Thành, Cao Bằng', N'cod', N'Đã xác nhận', NULL, N'SAVE20', CAST(90000.00 AS Decimal(10, 2)), CAST(18000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508136941', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (44, 6, CAST(N'2025-08-13T23:14:52.510' AS DateTime), CAST(5060000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Bảo Đài, Bắc Ninh', N'cod', N'PENDING', NULL, N'SAVE20', CAST(6300000.00 AS Decimal(10, 2)), CAST(1260000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508135382', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (45, 6, CAST(N'2025-08-13T23:16:56.073' AS DateTime), CAST(465000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã An Châu, An Giang', N'cod', N'Đã hủy', NULL, N'', CAST(445000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508136570', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (46, 6, CAST(N'2025-08-13T23:57:01.483' AS DateTime), CAST(95000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã An Cư, An Giang', N'cod', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508138724', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (47, 6, CAST(N'2025-08-14T00:05:14.490' AS DateTime), CAST(266246.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã An Lạc, Bắc Ninh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(246246.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508143920', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (48, 6, CAST(N'2025-08-14T00:37:57.687' AS DateTime), CAST(170000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Cẩm Trung, Hà Tĩnh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(150000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508141015', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (49, 6, CAST(N'2025-08-14T00:47:24.527' AS DateTime), CAST(170000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Bắc Thái Ninh, Hưng Yên', N'momo', N'Chờ xác nhận', NULL, N'', CAST(150000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508147730', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (50, 6, CAST(N'2025-08-14T00:53:35.167' AS DateTime), CAST(170000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Cẩm Lạc, Hà Tĩnh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(150000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508144710', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (51, 6, CAST(N'2025-08-14T00:54:19.890' AS DateTime), CAST(170000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã An Biên, An Giang', N'cod', N'Chờ xác nhận', NULL, N'', CAST(150000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508149661', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (52, 6, CAST(N'2025-08-14T00:55:36.610' AS DateTime), CAST(212000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Cẩm Lý, Bắc Ninh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(192000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508148085', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (53, 6, CAST(N'2025-08-14T00:55:56.990' AS DateTime), CAST(212000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã An Cư, An Giang', N'momo', N'Chờ xác nhận', NULL, N'', CAST(192000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508140466', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (54, 6, CAST(N'2025-08-14T00:59:26.610' AS DateTime), CAST(110000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Bảo Lâm, Cao Bằng', N'momo', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(35000.00 AS Decimal(10, 2)), N'Nhanh', N'INV202508149390', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (55, 6, CAST(N'2025-08-14T01:02:43.847' AS DateTime), CAST(95000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Phường Bắc Giang, Bắc Ninh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508141529', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (56, 6, CAST(N'2025-08-14T01:24:00.467' AS DateTime), CAST(170000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Phường Bắc Giang, Bắc Ninh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(150000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508145654', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (57, 6, CAST(N'2025-08-14T01:24:26.790' AS DateTime), CAST(170000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Phường Bắc Giang, Bắc Ninh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(150000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508142219', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (58, 6, CAST(N'2025-08-14T01:26:55.400' AS DateTime), CAST(416246.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Biển Động, Bắc Ninh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(396246.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508149260', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (59, 6, CAST(N'2025-08-14T01:33:22.533' AS DateTime), CAST(275000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Bắc Thụy Anh, Hưng Yên', N'momo', N'Chờ xác nhận', NULL, N'', CAST(225000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(50000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508145289', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (60, 6, CAST(N'2025-08-14T01:43:54.303' AS DateTime), CAST(116000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã An Châu, An Giang', N'momo', N'Chờ xác nhận', NULL, N'', CAST(96000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508144065', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (61, 6, CAST(N'2025-08-14T01:46:11.590' AS DateTime), CAST(110000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Cẩm Lạc, Hà Tĩnh', N'momo', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(35000.00 AS Decimal(10, 2)), N'Nhanh', N'INV202508140809', N'Chua thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (62, 6, CAST(N'2025-08-14T01:59:09.387' AS DateTime), CAST(125000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Cẩm Trung, Hà Tĩnh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(50000.00 AS Decimal(10, 2)), N'Trong ngày', N'INV202508149676', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (63, 6, CAST(N'2025-08-14T02:00:38.897' AS DateTime), CAST(230000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Đồng Lương, Thanh Hóa', N'momo', N'Đã thanh toán', NULL, N'SAVE20', CAST(225000.00 AS Decimal(10, 2)), CAST(45000.00 AS Decimal(10, 2)), 20, CAST(50000.00 AS Decimal(10, 2)), N'Trong ngày', N'INV202508143463', N'Đã thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (64, 6, CAST(N'2025-08-14T02:04:39.627' AS DateTime), CAST(95000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Bảo Lâm, Cao Bằng', N'momo', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508140411', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (65, 6, CAST(N'2025-08-14T02:08:32.220' AS DateTime), CAST(275000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Bắc Thụy Anh, Hưng Yên', N'momo', N'Đã hủy', NULL, N'', CAST(225000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(50000.00 AS Decimal(10, 2)), N'Trong ngày', N'INV202508149002', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (66, 6, CAST(N'2025-08-14T02:26:21.030' AS DateTime), CAST(143123.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Đồng Lộc, Hà Tĩnh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(123123.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508140703', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (67, 6, CAST(N'2025-08-14T02:27:52.277' AS DateTime), CAST(95000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Bế Văn Đàn, Cao Bằng', N'momo', N'Chờ xác nhận', NULL, N'', CAST(75000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508140858', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (68, 6, CAST(N'2025-08-14T02:29:47.513' AS DateTime), CAST(143123.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Cẩm Trung, Hà Tĩnh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(123123.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508142178', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (69, 6, CAST(N'2025-08-14T02:32:44.757' AS DateTime), CAST(240000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Phường Bắc Giang, Bắc Ninh', N'cod', N'Chờ xác nhận', NULL, N'SAVE20', CAST(275000.00 AS Decimal(10, 2)), CAST(55000.00 AS Decimal(10, 2)), 20, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508140798', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (70, 6, CAST(N'2025-08-14T02:37:08.683' AS DateTime), CAST(295000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Diên Hà, Hưng Yên', N'cod', N'Đã hủy', NULL, N'', CAST(275000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508142034', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (71, 6, CAST(N'2025-08-14T03:14:10.623' AS DateTime), CAST(245000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Đại Đồng, Hưng Yên', N'cod', N'Chờ xác nhận', NULL, N'', CAST(225000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508142707', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (72, 6, CAST(N'2025-08-14T03:20:29.883' AS DateTime), CAST(392000.00 AS Decimal(10, 2)), N'0325765503', N'Kültür Park Club Altın Ceylan, Xã Chợ Rã, Thái Nguyên', N'cod', N'Chờ xác nhận', NULL, N'', CAST(342000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(50000.00 AS Decimal(10, 2)), N'Trong ngày', N'INV202508148597', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (73, 6, CAST(N'2025-08-14T03:22:18.400' AS DateTime), CAST(75000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Đức Thịnh, Hà Tĩnh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(55000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508143387', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (74, 6, CAST(N'2025-08-14T03:23:46.263' AS DateTime), CAST(45000.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã An Châu, An Giang', N'momo', N'Đã hủy', NULL, N'', CAST(25000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(20000.00 AS Decimal(10, 2)), N'Tiêu chuẩn', N'INV202508148197', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (75, 6, CAST(N'2025-08-15T01:53:51.850' AS DateTime), CAST(158123.00 AS Decimal(10, 2)), N'0325765503', N'Thôn Ải, Xã Cẩm Lạc, Hà Tĩnh', N'cod', N'Chờ xác nhận', NULL, N'', CAST(123123.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), NULL, CAST(35000.00 AS Decimal(10, 2)), N'Nhanh', N'INV202508151785', N'Chưa thanh toán')
INSERT [dbo].[Orders] ([order_id], [user_id], [order_date], [total_amount], [phone], [address], [payment_method], [status], [proof_image], [discount_code], [subtotal], [discount_amount], [discount_percentage], [shipping_fee], [shipping_method], [invoice_number], [payment_status]) VALUES (76, 6, CAST(N'2025-08-15T01:54:47.340' AS DateTime), CAST(182000.00 AS Decimal(10, 2)), N'0325765503', N'ngu, Xã Ca Thành, Cao Bằng', N'momo', N'Đã hủy', NULL, N'SAVE20', CAST(165000.00 AS Decimal(10, 2)), CAST(33000.00 AS Decimal(10, 2)), 20, CAST(50000.00 AS Decimal(10, 2)), N'Trong ngày', N'INV202508151328', N'Chưa thanh toán')
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[User_Addresses] ON 

INSERT [dbo].[User_Addresses] ([address_id], [user_id], [full_name], [phone], [province_code], [province_name], [ward_code], [ward_name], [street_address], [is_default], [created_at], [updated_at]) VALUES (1, 4, N'hehe', N'0123456789', N'24', N'Bắc Ninh', N'07351', N'Xã Ngọc Thiện', N'Thôn Ải', 0, CAST(N'2025-08-13T21:49:12.4366667' AS DateTime2), CAST(N'2025-08-13T21:49:12.4366667' AS DateTime2))
SET IDENTITY_INSERT [dbo].[User_Addresses] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 

INSERT [dbo].[Users] ([user_id], [username], [email], [password], [full_name], [phone], [address], [role]) VALUES (1, N'Huy', N'admin@example.com', N'123456', N'Huy Admin', N'0123456789', N'Hà Nội', N'admin')
INSERT [dbo].[Users] ([user_id], [username], [email], [password], [full_name], [phone], [address], [role]) VALUES (2, N'admin', N'admin@bookstore.com', N'admin123', N'Administrator', N'0123456789', N'Admin Office', N'admin')
INSERT [dbo].[Users] ([user_id], [username], [email], [password], [full_name], [phone], [address], [role]) VALUES (3, N'user', N'ads.hnq@gmail.com', N'123456', N'Nguyễn Huy', N'0325765504', N'HUHU', N'customer')
INSERT [dbo].[Users] ([user_id], [username], [email], [password], [full_name], [phone], [address], [role]) VALUES (4, N'hehe', N'hehe@gmail.com', N'123456', N'hehe', N'0123456789', N'Kültür Park Club Altın Ceylan', N'customer')
INSERT [dbo].[Users] ([user_id], [username], [email], [password], [full_name], [phone], [address], [role]) VALUES (6, N'hehe1', N'8ybebplp@tempmail.ckvn.edu.vn', N'123456', N'Nguyễn Quang Hà', N'0325765503', N'hehe,hehe, Xã Bảo Lạc, Cao Bằng', N'customer')
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
SET IDENTITY_INSERT [dbo].[Wishlist] ON 

INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (1, 4, 7, CAST(N'2025-08-11T02:34:23.530' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (2, 3, 8, CAST(N'2025-08-11T17:38:28.130' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (3, 3, 7, CAST(N'2025-08-11T22:46:20.027' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (6, 6, 8, CAST(N'2025-08-13T23:45:25.967' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (7, 6, 6, CAST(N'2025-08-13T23:45:34.717' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (8, 6, 1, CAST(N'2025-08-13T23:51:08.097' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (10, 6, 5, CAST(N'2025-08-14T03:32:32.910' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (11, 6, 7, CAST(N'2025-08-14T03:32:36.157' AS DateTime))
INSERT [dbo].[Wishlist] ([id], [user_id], [book_id], [added_date]) VALUES (13, 6, 4, CAST(N'2025-08-15T23:50:14.790' AS DateTime))
SET IDENTITY_INSERT [dbo].[Wishlist] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Discount__357D4CF948442F57]    Script Date: 8/16/2025 12:18:17 AM ******/
ALTER TABLE [dbo].[Discounts] ADD UNIQUE NONCLUSTERED 
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__AB6E6164E8754775]    Script Date: 8/16/2025 12:18:17 AM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ__Wishlist__BD2EE6A030DA8D4B]    Script Date: 8/16/2025 12:18:17 AM ******/
ALTER TABLE [dbo].[Wishlist] ADD UNIQUE NONCLUSTERED 
(
	[user_id] ASC,
	[book_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Books] ADD  DEFAULT ((0)) FOR [sold]
GO
ALTER TABLE [dbo].[Cart] ADD  DEFAULT ((1)) FOR [quantity]
GO
ALTER TABLE [dbo].[category] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[Discounts] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[Notifications] ADD  DEFAULT (getdate()) FOR [sent_date]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT (getdate()) FOR [order_date]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT (N'processing') FOR [status]
GO
ALTER TABLE [dbo].[Orders] ADD  DEFAULT ('Chua thanh toán') FOR [payment_status]
GO
ALTER TABLE [dbo].[phieu_nhap] ADD  DEFAULT (getdate()) FOR [ngay_nhap]
GO
ALTER TABLE [dbo].[Reviews] ADD  DEFAULT (getdate()) FOR [created_date]
GO
ALTER TABLE [dbo].[Saw_Book] ADD  DEFAULT (getdate()) FOR [viewed_date]
GO
ALTER TABLE [dbo].[User_Addresses] ADD  DEFAULT ((0)) FOR [is_default]
GO
ALTER TABLE [dbo].[User_Addresses] ADD  DEFAULT (getdate()) FOR [created_at]
GO
ALTER TABLE [dbo].[User_Addresses] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (N'customer') FOR [role]
GO
ALTER TABLE [dbo].[Wishlist] ADD  DEFAULT (getdate()) FOR [added_date]
GO
ALTER TABLE [dbo].[Cart]  WITH CHECK ADD FOREIGN KEY([book_id])
REFERENCES [dbo].[Books] ([book_id])
GO
ALTER TABLE [dbo].[Cart]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
GO
ALTER TABLE [dbo].[category]  WITH CHECK ADD FOREIGN KEY([parent_id])
REFERENCES [dbo].[category] ([id])
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
GO
ALTER TABLE [dbo].[Order_Details]  WITH CHECK ADD FOREIGN KEY([book_id])
REFERENCES [dbo].[Books] ([book_id])
GO
ALTER TABLE [dbo].[Order_Details]  WITH CHECK ADD FOREIGN KEY([order_id])
REFERENCES [dbo].[Orders] ([order_id])
GO
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD FOREIGN KEY([order_id])
REFERENCES [dbo].[Orders] ([order_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
GO
ALTER TABLE [dbo].[phieu_nhap_chi_tiet]  WITH CHECK ADD FOREIGN KEY([id_phieu_nhap])
REFERENCES [dbo].[phieu_nhap] ([id])
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD FOREIGN KEY([book_id])
REFERENCES [dbo].[Books] ([book_id])
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
GO
ALTER TABLE [dbo].[Saw_Book]  WITH CHECK ADD FOREIGN KEY([book_id])
REFERENCES [dbo].[Books] ([book_id])
GO
ALTER TABLE [dbo].[Saw_Book]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
GO
ALTER TABLE [dbo].[User_Addresses]  WITH CHECK ADD  CONSTRAINT [FK_UserAddresses_User] FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[User_Addresses] CHECK CONSTRAINT [FK_UserAddresses_User]
GO
ALTER TABLE [dbo].[Wish_List]  WITH CHECK ADD FOREIGN KEY([book_id])
REFERENCES [dbo].[Books] ([book_id])
GO
ALTER TABLE [dbo].[Wish_List]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
GO
ALTER TABLE [dbo].[Wishlist]  WITH CHECK ADD FOREIGN KEY([book_id])
REFERENCES [dbo].[Books] ([book_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Wishlist]  WITH CHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([user_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Reviews]  WITH CHECK ADD CHECK  (([rating]>=(1) AND [rating]<=(5)))
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Payment status: Chưa thanh toán, Đã thanh toán, Hoàn tiền' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Orders', @level2type=N'COLUMN',@level2name=N'payment_status'
GO
