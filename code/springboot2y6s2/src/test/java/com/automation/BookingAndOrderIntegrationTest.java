package com.automation;

import static org.springframework.http.MediaType.APPLICATION_JSON;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.KechengyuyueEntity;
import com.entity.OrdersEntity;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.service.KechengyuyueService;
import com.service.OrdersService;
import java.util.HashMap;
import java.util.Map;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
class BookingAndOrderIntegrationTest {
    private static final String ORIGIN = "http://localhost:8080";

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private KechengyuyueService kechengyuyueService;

    @Autowired
    private OrdersService ordersService;

    private String createdBookingNo;
    private String createdOrderNo;

    @AfterEach
    void cleanup() {
        if (createdBookingNo != null) {
            kechengyuyueService.delete(new EntityWrapper<KechengyuyueEntity>().eq("yuyuebianhao", createdBookingNo));
        }
        if (createdOrderNo != null) {
            ordersService.delete(new EntityWrapper<OrdersEntity>().eq("orderid", createdOrderNo));
        }
    }

    @Test
    void userCanCreateCourseBookingAndSeeItInOwnPage() throws Exception {
        String token = loginAsUser();
        createdBookingNo = "AUTO-BOOK-" + System.currentTimeMillis();

        Map<String, Object> payload = new HashMap<>();
        payload.put("yuyuebianhao", createdBookingNo);
        payload.put("kechengmingcheng", "课程名称1");
        payload.put("kechengleixing", "课程类型1");
        payload.put("changdimingcheng", "场地名称1");
        payload.put("shangkeshijian", "自动化测试时间段");
        payload.put("yuyuerenshu", 1);
        payload.put("jiaolianzhanghao", "教练账号1");
        payload.put("jiaolianxingming", "教练姓名1");
        payload.put("baomingbeizhu", "自动化课程预约");
        payload.put("zhanghao", "user1");
        payload.put("xingming", "用户1");
        payload.put("shoujihaoma", "13800000001");
        payload.put("sfsh", "否");
        payload.put("shhf", "");

        mockMvc.perform(post("/kechengyuyue/add")
                        .header("Origin", ORIGIN)
                        .header("Token", token)
                        .contentType(APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(payload)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0));

        mockMvc.perform(get("/kechengyuyue/page")
                        .header("Origin", ORIGIN)
                        .header("Token", token)
                        .param("page", "1")
                        .param("limit", "20")
                        .param("yuyuebianhao", createdBookingNo))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0))
                .andExpect(jsonPath("$.data.list[0].yuyuebianhao").value(createdBookingNo))
                .andExpect(jsonPath("$.data.list[0].zhanghao").value("user1"));
    }

    @Test
    void userCanCreateOrderAndUpdateStatus() throws Exception {
        String token = loginAsUser();
        createdOrderNo = "AUTO-ORDER-" + System.currentTimeMillis();

        Map<String, Object> order = new HashMap<>();
        order.put("orderid", createdOrderNo);
        order.put("tablename", "jianshenshangpin");
        order.put("userid", 11);
        order.put("goodid", 81);
        order.put("goodname", "商品名称1");
        order.put("picture", "upload/jianshenshangpin_shangpintupian1.jpg");
        order.put("buynumber", 1);
        order.put("price", 99.9);
        order.put("discountprice", 99.9);
        order.put("total", 99.9);
        order.put("discounttotal", 99.9);
        order.put("type", 1);
        order.put("status", "未支付");
        order.put("address", "宇宙银河系金星1号");
        order.put("tel", "13823888881");
        order.put("consignee", "金某");
        order.put("remark", "自动化下单");
        order.put("logistics", "");
        order.put("goodtype", "商品种类1");

        mockMvc.perform(post("/orders/add")
                        .header("Origin", ORIGIN)
                        .header("Token", token)
                        .contentType(APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(order)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0));

        MvcResult pageResult = mockMvc.perform(get("/orders/page")
                        .header("Origin", ORIGIN)
                        .header("Token", token)
                        .param("page", "1")
                        .param("limit", "20")
                        .param("orderid", createdOrderNo))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0))
                .andExpect(jsonPath("$.data.list[0].orderid").value(createdOrderNo))
                .andExpect(jsonPath("$.data.list[0].status").value("未支付"))
                .andReturn();

        JsonNode pageJson = objectMapper.readTree(pageResult.getResponse().getContentAsString());
        JsonNode createdOrder = pageJson.at("/data/list/0");
        ((com.fasterxml.jackson.databind.node.ObjectNode) createdOrder).put("status", "已支付");

        mockMvc.perform(post("/orders/update")
                        .header("Origin", ORIGIN)
                        .header("Token", token)
                        .contentType(APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(createdOrder)))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0));

        mockMvc.perform(get("/orders/info/" + createdOrder.get("id").asLong())
                        .header("Origin", ORIGIN)
                        .header("Token", token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0))
                .andExpect(jsonPath("$.data.orderid").value(createdOrderNo))
                .andExpect(jsonPath("$.data.status").value("已支付"));
    }

    private String loginAsUser() throws Exception {
        MvcResult loginResult = mockMvc.perform(post("/yonghu/login")
                        .header("Origin", ORIGIN)
                        .param("username", "user1")
                        .param("password", "user1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0))
                .andReturn();

        JsonNode json = objectMapper.readTree(loginResult.getResponse().getContentAsString());
        return json.get("token").asText();
    }
}
