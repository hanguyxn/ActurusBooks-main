# Migration Guide: From OldDb to NewDb

## Tóm tắt thay đổi chính

### 1. Cấu trúc Database đã thay đổi:

#### Books Table:
- `sold` → `sold_count`
- Thêm `created_at`, `updated_at`
- Loại bỏ cột `category` string
- Quan hệ many-to-many với Categories thông qua BookCategories

#### Users Table:
- `password` → `password_hash`
- `role` string → `role_id` (foreign key to Roles table)
- Thêm `created_at`, `updated_at`
- Loại bỏ `phone`, `address` (chuyển sang UserAddresses)

#### New Tables:
- **Roles**: Quản lý vai trò người dùng
- **Categories**: Thay thế bảng `category` cũ
- **BookCategories**: Bảng trung gian Book-Category
- **CartItems**: Thay thế `Cart`, sử dụng composite key
- **WishlistItems**: Thay thế `Wish_List`, sử dụng composite key
- **ViewHistory**: Thay thế `Saw_Book`
- **Suppliers**: Nhà cung cấp
- **GoodsReceipts**: Thay thế `phieu_nhap`
- **GoodsReceiptDetails**: Thay thế `phieu_nhap_chi_tiet`

#### Updated Tables:
- **UserAddresses**: Loại bỏ `province_code`, `ward_code`, thêm `district_name`
- **Orders**: Tái cấu trúc với `discount_id`, thay đổi tên cột
- **OrderDetails**: `price` → `price_at_purchase`
- **Notifications**: Thêm `user_id`, `is_read`
- **Discounts**: Thêm `max_discount_amount`

### 2. Entity Classes đã cập nhật:

#### Entities mới:
- Role.java
- Supplier.java  
- CartItemEntity.java (với CartItemEntityId.java)
- WishlistItem.java (với WishlistItemId.java)
- ViewHistory.java
- GoodsReceipt.java
- GoodsReceiptDetail.java
- BookCategory.java (với BookCategoryId.java)

#### Entities đã cập nhật:
- User.java: Thêm relationship với Role, timestamps
- Book.java: Many-to-many với Categories, timestamps, BigDecimal cho price
- Category.java: Cấu trúc mới với parent-child relationship
- UserAddress.java: Thêm district_name, timestamps
- Orders.java: Tái cấu trúc fields, BigDecimal cho amounts
- OrderDetail.java: price_at_purchase
- Notification.java: user relationship, is_read
- Discount.java: max_discount_amount

### 3. Repository Classes:

#### Repositories mới:
- RoleRepository.java
- SupplierRepository.java
- CartItemRepository.java
- WishlistItemRepository.java
- ViewHistoryRepository.java
- GoodsReceiptRepository.java
- GoodsReceiptDetailRepository.java

#### Repositories đã cập nhật:
Tất cả repositories đều được cập nhật queries để tương thích với cấu trúc mới.

### 4. Service Classes đã cập nhật:

- **RoleService.java**: Service mới cho quản lý roles
- **UserService.java**: Tích hợp với RoleService
- **WishlistService.java**: Sử dụng WishlistItem thay vì Wishlist

## Hướng dẫn Migration:

### Bước 1: Backup dữ liệu cũ
```sql
-- Backup toàn bộ database cũ
BACKUP DATABASE ActurusBook4 TO DISK = 'C:\Backup\ActurusBook4_backup.bak'
```

### Bước 2: Tạo database mới
```sql
-- Chạy script NewDb.sql để tạo cấu trúc mới
-- Sau đó chạy InsertDefaultData.sql để insert roles mặc định
```

### Bước 3: Migration dữ liệu

#### Migrate Users:
```sql
-- Insert roles trước
INSERT INTO Roles (role_name) VALUES ('admin'), ('customer');

-- Migrate users với role_id
INSERT INTO Users (username, email, password_hash, full_name, role_id, created_at, updated_at)
SELECT 
    username, 
    email, 
    password as password_hash,
    full_name,
    CASE 
        WHEN role = 'admin' THEN (SELECT role_id FROM Roles WHERE role_name = 'admin')
        ELSE (SELECT role_id FROM Roles WHERE role_name = 'customer')
    END as role_id,
    GETDATE() as created_at,
    GETDATE() as updated_at
FROM OldUsers;
```

#### Migrate Books:
```sql
-- Migrate books
INSERT INTO Books (title, description, price, stock, sold_count, image_url, created_at, updated_at)
SELECT 
    title,
    description,
    price,
    stock,
    ISNULL(sold, 0) as sold_count,
    image_url,
    GETDATE() as created_at,
    GETDATE() as updated_at
FROM OldBooks;

-- Migrate categories
INSERT INTO Categories (category_name, description, is_active)
SELECT DISTINCT 
    category as category_name,
    'Migrated from old system' as description,
    1 as is_active
FROM OldBooks 
WHERE category IS NOT NULL AND category != '';

-- Create book-category relationships
INSERT INTO BookCategories (book_id, category_id)
SELECT 
    nb.book_id,
    c.category_id
FROM Books nb
JOIN OldBooks ob ON nb.title = ob.title
JOIN Categories c ON c.category_name = ob.category
WHERE ob.category IS NOT NULL AND ob.category != '';
```

#### Migrate Cart:
```sql
INSERT INTO CartItems (user_id, book_id, quantity, added_at)
SELECT 
    user_id,
    book_id,
    quantity,
    GETDATE() as added_at
FROM OldCart;
```

#### Migrate Wishlist:
```sql
INSERT INTO WishlistItems (user_id, book_id, added_at)
SELECT 
    user_id,
    book_id,
    GETDATE() as added_at
FROM OldWish_List;
```

#### Migrate Orders:
```sql
INSERT INTO Orders (user_id, order_date, shipping_address, shipping_phone, payment_method, status, payment_status, subtotal, shipping_fee, discount_amount, total_amount)
SELECT 
    user_id,
    order_date,
    address as shipping_address,
    phone as shipping_phone,
    payment_method,
    status,
    payment_status,
    ISNULL(subtotal, total_amount) as subtotal,
    ISNULL(shipping_fee, 0) as shipping_fee,
    ISNULL(discount_amount, 0) as discount_amount,
    total_amount
FROM OldOrders;
```

#### Migrate OrderDetails:
```sql
INSERT INTO OrderDetails (order_id, book_id, quantity, price_at_purchase)
SELECT 
    order_id,
    book_id,
    quantity,
    price as price_at_purchase
FROM OldOrder_Details;
```

### Bước 4: Kiểm tra và deploy code mới

1. Update application.properties để trỏ đến database mới
2. Deploy code với các entity và repository mới
3. Test toàn bộ chức năng

### Bước 5: Cleanup (sau khi test thành công)
- Remove các entity, repository, service cũ không sử dụng
- Remove các method compatibility nếu không cần thiết

## Lưu ý quan trọng:

1. **Backup**: Luôn backup data trước khi migration
2. **Test**: Test kỹ lưỡng trên môi trường development trước
3. **Rollback Plan**: Chuẩn bị kế hoạch rollback nếu có vấn đề
4. **Performance**: Monitor performance sau migration
5. **Data Integrity**: Kiểm tra tính toàn vẹn dữ liệu sau migration
