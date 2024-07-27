package com.beebox.license.entity;

import lombok.Data;

@Data
public class License {
    
    private String id;
    private String key;
    private String companyId;
    private String productCode;
    private String sellerCode;
    private String userLimit;
    private int validDays;
    private String activateFrom;
    private String licenseStatus;
    private String entBy;
    private String entDate;
    private String modBy;
    private String modDate;
    private String balanceUserLimit;
    private String balanceDays;
    private String expirydate;
}
