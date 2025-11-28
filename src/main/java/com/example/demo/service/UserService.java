package com.example.demo.service;

import java.util.Optional;

import com.example.demo.entity.User;

public interface UserService {

	boolean existsById(String id);

	Optional<User> findById(String id);

	<S extends User> S save(S entity);

	Optional<User> findByEmail(String email);

	boolean existsByUsername(String username);

	boolean existsByEmail(String email);

	Optional<User> findByUsernameAndPassword(String username, String password);
	
	User login(String username, String password);

	Optional<User> findByUsername(String username);
	
	boolean Register(String email, String password, String username, String fullname, String phone);
	
	
	void updatePassword(String id, String newpass);
}
