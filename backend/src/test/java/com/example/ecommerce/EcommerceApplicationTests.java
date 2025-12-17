package com.example.ecommerce;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest
class EcommerceApplicationTests {
    @Test
    void contextLoads() {
        // 简单的上下文加载测试，证明应用能启动
        assertThat(true).isTrue(); 
    }
}