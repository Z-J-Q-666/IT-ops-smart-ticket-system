package com.ningduedu.ticket.controller;


import com.ningduedu.ticket.common.Result;
import com.ningduedu.ticket.dto.ChatRequest;
import com.ningduedu.ticket.dto.ChatResponse;
import com.ningduedu.ticket.service.ChatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/*
 * @Author Kevin
 * @Description
 **/
@RestController
@RequestMapping("/chat")
public class ChatController {

    @Autowired
    private ChatService chatService;

    @PostMapping
    public Result<ChatResponse> chat(@RequestBody ChatRequest chatRequest) {
        return chatService.chat(chatRequest);
    }

}
