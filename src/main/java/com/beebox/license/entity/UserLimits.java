package com.beebox.license.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonInclude;

import lombok.Data;

@JsonInclude(JsonInclude.Include.NON_NULL)
@Data
public class UserLimits {

    private String id;

    private String companyId;

    private String productCode;

    private String sellerCode;

    private String licenseKey;

    private String expiryDate;

    private String motherbordId;

    private String harddriveId;

    private String networkId;

    private String machineName;

    private String macAddressId;

    private String status;

    private String entBy;

    private String entDate;

    private String modBy;

    private String modDate;

    @JsonIgnore
    private String KeyStatus;

    @JsonIgnore
    private int code;
    
    @JsonIgnore
    private String message;

}
