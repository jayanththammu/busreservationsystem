package com.demo.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.demo.model.Admin;
import java.util.List;
import java.util.Optional;


public interface AdminRepository extends JpaRepository<Admin, Long>{
	Optional<Admin>  findByUserName(String userName);
}
