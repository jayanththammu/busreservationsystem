package com.demo.service;

import java.util.Optional;

import com.demo.model.Users;

public interface UserService     {
	
	String saveUser(Users user);
	Optional<Users> findUser(String userName);

}
