package com.beebox.license.service;

import org.springframework.stereotype.Service;

import com.beebox.license.entity.User;

@Service
public interface UserDao {

	boolean login(User user);

}
