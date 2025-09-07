package com.example.bookstore.service;

import com.example.bookstore.entity.User;
import com.example.bookstore.entity.Role;
import com.example.bookstore.repository.UserRepository;
import com.example.bookstore.repository.WishlistItemRepository;
import com.example.bookstore.repository.UserAddressRepository;
import com.example.bookstore.repository.OrdersRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {
    @Autowired
    private UserRepository userRepository;

    @Autowired
    private WishlistItemRepository wishlistItemRepository;

    @Autowired
    private UserAddressRepository userAddressRepository;

    @Autowired
    private OrdersRepository ordersRepository;

    @Autowired
    private RoleService roleService;

    public Optional<User> login(String username, String password) {
        return userRepository.findByUsername(username)
                .filter(user -> user.getPasswordHash().equals(password));
    }

    public boolean isEmailExists(String email) {
        return userRepository.findByEmail(email).isPresent();
    }

    public boolean isUsernameExists(String username) {
        return userRepository.findByUsername(username).isPresent();
    }

    public User register(User user) throws DataIntegrityViolationException {
        // Check if email already exists
        if (isEmailExists(user.getEmail())) {
            throw new DataIntegrityViolationException("Email đã được sử dụng");
        }

        // Check if username already exists
        if (isUsernameExists(user.getUsername())) {
            throw new DataIntegrityViolationException("Tên đăng nhập đã được sử dụng");
        }

        // Set default role if not set
        if (user.getRole() == null) {
            Role customerRole = roleService.getOrCreateRole("customer");
            user.setRole(customerRole);
        }

        return userRepository.save(user);
    }

    // Helper method for backward compatibility
    public User register(String username, String email, String password, String fullName, String roleString) {
        Role role = roleService.getOrCreateRole(roleString != null ? roleString : "customer");

        User user = User.builder()
                .username(username)
                .email(email)
                .passwordHash(password)
                .fullName(fullName)
                .role(role)
                .build();

        return register(user);
    }

    public List<User> findAll() {
        return userRepository.findAll();
    }

    public Optional<User> findById(Integer userId) {
        return userRepository.findById(userId);
    }

    public User save(User user) {
        return userRepository.save(user);
    }

    @Transactional
    public void deleteUserById(Integer id) {
        // If user has orders, do not allow deletion to avoid breaking order history
        long orderCount = ordersRepository.countByUserId(id);
        if (orderCount > 0) {
            throw new IllegalStateException("Người dùng có đơn hàng, không thể xóa.");
        }

        // Remove wishlist entries referencing the user
        wishlistItemRepository.deleteByUserId(id);

        // Remove user addresses referencing the user
        List<com.example.bookstore.entity.UserAddress> addrs = userAddressRepository.findByUserUserId(id);
        if (addrs != null && !addrs.isEmpty()) {
            userAddressRepository.deleteAll(addrs);
        }

        // Finally delete the user
        userRepository.deleteById(id);
    }
}
