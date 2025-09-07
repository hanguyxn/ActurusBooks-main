package com.example.bookstore.repository;

import com.example.bookstore.entity.GoodsReceiptDetail;
import com.example.bookstore.entity.GoodsReceipt;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface GoodsReceiptDetailRepository extends JpaRepository<GoodsReceiptDetail, Integer> {
    List<GoodsReceiptDetail> findByGoodsReceipt(GoodsReceipt goodsReceipt);
}
