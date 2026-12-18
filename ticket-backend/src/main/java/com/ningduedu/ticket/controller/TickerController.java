package com.ningduedu.ticket.controller;


import com.ningduedu.ticket.common.PageData;
import com.ningduedu.ticket.common.Result;
import com.ningduedu.ticket.dto.TicketSubmitRequest;
import com.ningduedu.ticket.dto.TicketUpdateRequest;
import com.ningduedu.ticket.entity.Ticket;
import com.ningduedu.ticket.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/*
 * @Author Kevin
 * @Description
 **/
@RestController
@RequestMapping("/ticket")
public class TickerController {

    @Autowired
    private TicketService ticketService;

    @GetMapping
    public Result<PageData<Ticket>> getTicket(Integer page, Integer size, String status, String dateFrom, String dateTo) {
        return Result.success(ticketService.getPageData(page, size, status, dateFrom, dateTo));
    }

    @GetMapping("/{id}")
    public Result<Ticket> getTicketDetail(@PathVariable Long id) {
        Ticket ticket = ticketService.getTicketDetail(id);
        return Result.success(ticket);
    }

    @PostMapping
    public Result<Ticket> submit(@RequestBody TicketSubmitRequest request) {
        return Result.success(ticketService.submit(request));
    }

    @PutMapping("/{id}")
    public Result<Ticket> update(@PathVariable Long id, @RequestBody TicketUpdateRequest request) {
        return ticketService.updateTicket(id, request);
    }
}
