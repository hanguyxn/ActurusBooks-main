package com.example.bookstore.service;

import com.example.bookstore.entity.Role;
import com.example.bookstore.repository.RoleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class RoleService {

    @Autowired
    private RoleRepository roleRepository;

    public List<Role> findAll() {
        return roleRepository.findAll();
    }

    public Optional<Role> findById(Integer roleId) {
        return roleRepository.findById(roleId);
    }

    public Optional<Role> findByRoleName(String roleName) {
        return roleRepository.findByRoleName(roleName);
    }

    public Role save(Role role) {
        return roleRepository.save(role);
    }

    public void deleteById(Integer roleId) {
        roleRepository.deleteById(roleId);
    }

    // Helper method to get or create default roles
    public Role getOrCreateRole(String roleName) {
        return roleRepository.findByRoleName(roleName)
                .orElseGet(() -> {
                    Role newRole = Role.builder()
                            .roleName(roleName)
                            .build();
                    return roleRepository.save(newRole);
                });
    }
}
