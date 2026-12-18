package com.ningduedu.ticket.controller;


import com.ningduedu.ticket.common.Result;
import com.ningduedu.ticket.dto.KnowledgeAddRequest;
import com.ningduedu.ticket.entity.Knowledge;
import com.ningduedu.ticket.service.KnowledgeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/*
 * @Author Kevin
 * @Description
 **/
@RestController
@RequestMapping("/knowledge")
public class KnowledgeController {

    @Autowired
    private KnowledgeService knowledgeService;

    @PostMapping
    public Result<Knowledge> addKnowledge(@RequestBody KnowledgeAddRequest request) {
        return knowledgeService.addKnowledge(request);
    }


    @GetMapping
    public Result<List<Knowledge>> getKnowledgeList() {
        return knowledgeService.getKnowledgeList();
    }

    @DeleteMapping("/{id}")
    public Result<Void> deleteKnowledge(@PathVariable long id) {
        return knowledgeService.deleteKnowledge(id);
    }

}
