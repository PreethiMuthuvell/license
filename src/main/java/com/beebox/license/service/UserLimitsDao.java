package com.beebox.license.service;

import com.beebox.license.entity.UserLimits;

public interface UserLimitsDao {

    UserLimits register(UserLimits userLimits);

    UserLimits login(UserLimits userLimits);

}