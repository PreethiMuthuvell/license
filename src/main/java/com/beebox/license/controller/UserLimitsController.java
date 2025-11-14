package com.beebox.license.controller;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.beebox.license.entity.Response;
import com.beebox.license.entity.UserLimits;
import com.beebox.license.service.UserLimitsDao;

@RestController
@RequestMapping("/userLimits")
public class UserLimitsController {

    @Autowired
    UserLimitsDao userLimitsDao;

    @PostMapping("/signup")
    public ResponseEntity<?> signup(@Valid @RequestBody UserLimits userLimits) {
        UserLimits userLimit = userLimitsDao.register(userLimits);
        return ResponseEntity.ok(new Response(userLimit.getCode(), userLimit, userLimit.getMessage()));
    }

    @PostMapping("/signin")
    public ResponseEntity<?> signin(@Valid @RequestBody UserLimits userLimits) {
        UserLimits userLimit = userLimitsDao.login(userLimits);
        return ResponseEntity.ok(new Response(userLimit.getCode(), userLimit, userLimit.getMessage()));
    }

    @PostMapping("/getExpiryDate")
    public ResponseEntity<?> getExpiryDate(@Valid @RequestBody UserLimits userLimits) {
        String date = userLimitsDao.expiryDate(userLimits);
        Response response = new Response(200, date, "Expiry date retrieved successfully");
        return ResponseEntity.ok(response);
    }
}
