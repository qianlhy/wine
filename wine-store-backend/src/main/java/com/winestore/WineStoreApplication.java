package com.winestore;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 卡歌酒水商城应用启动类
 */
@SpringBootApplication
@MapperScan("com.winestore.mapper")
public class WineStoreApplication {

    public static void main(String[] args) {
        SpringApplication.run(WineStoreApplication.class, args);
        System.out.println("卡歌酒水商城后端系统启动成功！");
    }
}

