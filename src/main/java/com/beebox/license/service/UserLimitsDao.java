package com.beebox.license.service;

import com.beebox.license.entity.UserLimits;

import java.util.List;

public interface UserLimitsDao {

    UserLimits register(UserLimits userLimits);

    UserLimits login(UserLimits userLimits);

    List<UserLimits> findAllUser(String licenseKey);

    String expiryDate(UserLimits userLimits);
}