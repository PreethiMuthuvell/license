package com.beebox.license.service;

import java.sql.ResultSet;
import java.sql.SQLException;

import javax.sql.DataSource;

import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.ResultSetExtractor;
import org.springframework.stereotype.Repository;

import com.beebox.license.entity.User;

@Repository
public class UserDaoImpl implements UserDao {

    private JdbcTemplate jdbcTemplate;

    public UserDaoImpl(DataSource dataSoruce) {
        jdbcTemplate = new JdbcTemplate(dataSoruce);
    }

    @Override
    public boolean login(User user) {
        try {
            String sql = "select * from user where username= '" + user.getUserName() + "'";
            return jdbcTemplate.query(sql, new ResultSetExtractor<Boolean>() {
                public Boolean extractData(ResultSet rs) throws SQLException, DataAccessException {
                    while (rs.next()) {
                        if (BCrypt.checkpw(user.getPassword(), rs.getString("password"))) {
                            return true;
                        }
                    }
                    return false;
                }
            });
        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

}
