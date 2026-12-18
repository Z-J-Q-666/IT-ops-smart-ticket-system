package com.ningduedu.ticket.service;


import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.ningduedu.ticket.dto.LoginRequest;
import com.ningduedu.ticket.dto.LoginResponse;
import com.ningduedu.ticket.entity.User;
import com.ningduedu.ticket.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

/*
 * @Author Kevin
 * @Description
 **/
@Service
public class UserService {

    @Autowired
    private UserMapper userMapper;

    public LoginResponse login(LoginRequest loginRequest) {
        User user = userMapper.selectOne(Wrappers.lambdaQuery(User.class).eq(User::getUsername, loginRequest.getUsername()));
        if (user == null) {
           return null;
        }
        if (!user.getPassword().equals(loginRequest.getPassword())) {
            return null;
        }
        StpUtil.login(user.getId());
        String token = StpUtil.getTokenValue();
        return LoginResponse.form(user, token);
    }
}
