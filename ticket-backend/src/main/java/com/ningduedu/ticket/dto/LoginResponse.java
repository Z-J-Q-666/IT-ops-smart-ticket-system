package com.ningduedu.ticket.dto;


import com.ningduedu.ticket.entity.User;
import lombok.Data;

/*
 * @Author Kevin
 * @Description
 **/
@Data
public class LoginResponse {

    private Long id;
    private String username;
    private String realName;
    private String role;
    private String token;

    public static LoginResponse form(User user, String token) {
        LoginResponse loginResponse = new LoginResponse();
        loginResponse.id = user.getId();
        loginResponse.username = user.getUsername();
        loginResponse.realName = user.getRealName();
        loginResponse.role = user.getRole();
        loginResponse.token = token;
        return loginResponse;
    }

}
