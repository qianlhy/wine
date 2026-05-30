-- 创建数据库
CREATE DATABASE IF NOT EXISTS `wine_store` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `wine_store`;
-- MySQL dump 10.13  Distrib 8.0.17, for Win64 (x86_64)
--
-- Host: localhost    Database: wine_store
-- ------------------------------------------------------
-- Server version	8.0.17

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `t_address`
--

DROP TABLE IF EXISTS `t_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `name` varchar(50) NOT NULL COMMENT '收货人姓名',
  `phone` varchar(20) NOT NULL COMMENT '收货人手机号',
  `province` varchar(50) NOT NULL COMMENT '省',
  `city` varchar(50) NOT NULL COMMENT '市',
  `district` varchar(50) NOT NULL COMMENT '区',
  `address` varchar(255) NOT NULL COMMENT '详细地址',
  `is_default` tinyint(1) DEFAULT '0' COMMENT '是否默认地址：0-否，1-是',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='收货地址表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_address`
--

LOCK TABLES `t_address` WRITE;
/*!40000 ALTER TABLE `t_address` DISABLE KEYS */;
INSERT INTO `t_address` VALUES (1,1,'张三','15888888888','北京市','北京市','朝阳区','XX小区10号楼1单元101',1,'2025-12-22 17:33:07','2025-12-22 17:33:07',0);
/*!40000 ALTER TABLE `t_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_admin`
--

DROP TABLE IF EXISTS `t_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_admin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `nickname` varchar(50) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `role` tinyint(1) DEFAULT '2' COMMENT '角色：1-超级管理员，2-普通管理员',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-禁用，1-正常',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除：0-未删除，1-已删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_admin`
--

LOCK TABLES `t_admin` WRITE;
/*!40000 ALTER TABLE `t_admin` DISABLE KEYS */;
INSERT INTO `t_admin` VALUES (1,'admin','e10adc3949ba59abbe56e057f20f883e','超级管理员',NULL,NULL,1,1,'2025-12-22 17:14:38','2025-12-22 17:14:38',0);
/*!40000 ALTER TABLE `t_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_cart`
--

DROP TABLE IF EXISTS `t_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `product_id` bigint(20) NOT NULL COMMENT '商品ID',
  `count` int(11) NOT NULL DEFAULT '1' COMMENT '数量',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_product` (`user_id`,`product_id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_cart`
--

LOCK TABLES `t_cart` WRITE;
/*!40000 ALTER TABLE `t_cart` DISABLE KEYS */;
INSERT INTO `t_cart` VALUES (1,1,12,1,'2025-12-22 17:32:44','2025-12-22 17:32:44');
/*!40000 ALTER TABLE `t_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_category`
--

DROP TABLE IF EXISTS `t_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_category` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(50) NOT NULL COMMENT '分类名称',
  `icon` varchar(255) DEFAULT NULL COMMENT '分类图标',
  `sort` int(11) DEFAULT '0' COMMENT '排序',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品分类表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_category`
--

LOCK TABLES `t_category` WRITE;
/*!40000 ALTER TABLE `t_category` DISABLE KEYS */;
INSERT INTO `t_category` VALUES (1,'白酒','https://images.unsplash.com/photo-1569529465841-df9870e75832?w=200',1,1,'2025-12-22 17:14:38','2025-12-22 17:20:26',0),(2,'红酒','https://images.unsplash.com/photo-1506377247377-8944852735a8?w=200',2,1,'2025-12-22 17:14:38','2025-12-22 17:21:05',0),(3,'啤酒','https://images.unsplash.com/photo-1608270586620-248524c67de9?w=200',3,1,'2025-12-22 17:14:38','2025-12-22 17:21:16',0),(4,'洋酒','https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=200',4,1,'2025-12-22 17:14:38','2025-12-22 17:21:22',0),(5,'黄酒','https://images.unsplash.com/photo-1546173159-315724a63696?w=200',5,1,'2025-12-22 17:14:38','2025-12-22 17:21:29',0),(6,'果酒','https://images.unsplash.com/photo-1516594918970-556839947724?w=200',6,1,'2025-12-22 17:14:38','2025-12-22 17:21:34',0),(7,'礼盒装','https://images.unsplash.com/photo-1510812431401-41e2bd2724f3?w=200',7,1,'2025-12-22 17:14:38','2025-12-22 17:21:38',0);
/*!40000 ALTER TABLE `t_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_favorite`
--

DROP TABLE IF EXISTS `t_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_favorite` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `product_id` bigint(20) NOT NULL COMMENT '商品ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_product` (`user_id`,`product_id`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_favorite`
--

LOCK TABLES `t_favorite` WRITE;
/*!40000 ALTER TABLE `t_favorite` DISABLE KEYS */;
/*!40000 ALTER TABLE `t_favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_order`
--

DROP TABLE IF EXISTS `t_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(50) NOT NULL COMMENT '订单号',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `receiver_name` varchar(50) NOT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(20) NOT NULL COMMENT '收货人手机号',
  `province` varchar(50) DEFAULT NULL COMMENT '收货地址-省',
  `city` varchar(50) DEFAULT NULL COMMENT '收货地址-市',
  `district` varchar(50) DEFAULT NULL COMMENT '收货地址-区',
  `address` varchar(255) NOT NULL COMMENT '详细地址',
  `total_price` decimal(10,2) NOT NULL COMMENT '商品总价',
  `freight` decimal(10,2) DEFAULT '0.00' COMMENT '运费',
  `actual_payment` decimal(10,2) NOT NULL COMMENT '实付金额',
  `payment_method` varchar(20) DEFAULT 'online' COMMENT '支付方式：online-在线支付，delivery-货到付款',
  `remark` varchar(500) DEFAULT NULL COMMENT '订单备注',
  `status` tinyint(1) DEFAULT '1' COMMENT '订单状态：1-待付款，2-待发货，3-已发货，4-已完成，5-已取消',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `delivery_time` datetime DEFAULT NULL COMMENT '发货时间',
  `finish_time` datetime DEFAULT NULL COMMENT '完成时间',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_order`
--

LOCK TABLES `t_order` WRITE;
/*!40000 ALTER TABLE `t_order` DISABLE KEYS */;
INSERT INTO `t_order` VALUES (1,'ORDER202512221733118289',1,'张三','15888888888','北京市','北京市','朝阳区','XX小区10号楼1单元101',68.00,0.00,68.00,'online','请尽快发货',4,NULL,NULL,NULL,'2025-12-22 17:33:11','2025-12-22 17:45:03',0);
/*!40000 ALTER TABLE `t_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_order_item`
--

DROP TABLE IF EXISTS `t_order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_order_item` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` bigint(20) NOT NULL COMMENT '订单ID',
  `product_id` bigint(20) NOT NULL COMMENT '商品ID',
  `product_name` varchar(100) NOT NULL COMMENT '商品名称',
  `product_image` varchar(255) DEFAULT NULL COMMENT '商品图片',
  `price` decimal(10,2) NOT NULL COMMENT '商品价格',
  `count` int(11) NOT NULL COMMENT '购买数量',
  `subtotal` decimal(10,2) NOT NULL COMMENT '小计',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='订单明细表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_order_item`
--

LOCK TABLES `t_order_item` WRITE;
/*!40000 ALTER TABLE `t_order_item` DISABLE KEYS */;
INSERT INTO `t_order_item` VALUES (1,1,12,'梅见青梅酒 330ml','https://images.unsplash.com/photo-1516594918970-556839947724?w=500',68.00,1,68.00,'2025-12-22 17:33:11','2025-12-22 17:33:11');
/*!40000 ALTER TABLE `t_order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_product`
--

DROP TABLE IF EXISTS `t_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_product` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '商品名称',
  `category_id` bigint(20) NOT NULL COMMENT '分类ID',
  `price` decimal(10,2) NOT NULL COMMENT '商品价格',
  `original_price` decimal(10,2) DEFAULT NULL COMMENT '原价',
  `inventory` int(11) DEFAULT '0' COMMENT '库存',
  `sales` int(11) DEFAULT '0' COMMENT '销量',
  `rating` decimal(2,1) DEFAULT '5.0' COMMENT '评分',
  `image` varchar(4096) DEFAULT NULL COMMENT '主图',
  `images` text COMMENT '轮播图（多张，逗号分隔）',
  `description` varchar(500) DEFAULT NULL COMMENT '商品描述',
  `detail` text COMMENT '商品详情',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-下架，1-上架',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`),
  KEY `idx_category_id` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_product`
--

LOCK TABLES `t_product` WRITE;
/*!40000 ALTER TABLE `t_product` DISABLE KEYS */;
INSERT INTO `t_product` VALUES (1,'茅台飞天 53度 500ml',1,2999.00,3299.00,200,500,4.9,'https://images.unsplash.com/photo-1569529465841-df9870e75832?w=500','https://images.unsplash.com/photo-1569529465841-df9870e75832?w=500','国酒茅台，酱香典范，宴请送礼首选','贵州茅台酒股份有限公司出品，53度酱香型白酒，酒体醇厚，回味悠长',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(2,'五粮液普五 52度 500ml',1,1299.00,1499.00,300,800,4.8,'https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=500','https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=500','浓香型白酒代表，品质卓越','五粮液集团出品，52度浓香型白酒，香气浓郁，入口绵柔',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(3,'泸州老窖特曲 52度 500ml',1,298.00,368.00,500,1200,4.7,'https://images.unsplash.com/photo-1569529465841-df9870e75832?w=500','https://images.unsplash.com/photo-1569529465841-df9870e75832?w=500','经典浓香，性价比之选','泸州老窖特曲，52度浓香型白酒，适合日常饮用及家宴',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(4,'拉菲传奇波尔多红葡萄酒 750ml',2,388.00,488.00,400,900,4.8,'https://images.unsplash.com/photo-1506377247377-8944852735a8?w=500','https://images.unsplash.com/photo-1506377247377-8944852735a8?w=500','法国进口红酒，果香浓郁','拉菲罗斯柴尔德集团出品，波尔多产区干红葡萄酒，适合配餐饮用',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(5,'奔富407赤霞珠干红 750ml',2,698.00,798.00,250,600,4.9,'https://images.unsplash.com/photo-1510812431401-41e2bd2724f3?w=500','https://images.unsplash.com/photo-1510812431401-41e2bd2724f3?w=500','澳洲名庄，口感饱满','奔富407赤霞珠，澳大利亚进口干红葡萄酒，单宁细腻',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(6,'张裕解百纳干红葡萄酒 750ml',2,128.00,168.00,600,2000,4.6,'https://images.unsplash.com/photo-1506377247377-8944852735a8?w=500','https://images.unsplash.com/photo-1506377247377-8944852735a8?w=500','国产优质红酒，日常佐餐','张裕解百纳干红，国产经典红酒，果香清新，入口顺滑',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(7,'青岛啤酒经典1903 500ml*12',3,89.00,108.00,800,3000,4.7,'https://images.unsplash.com/photo-1608270586620-248524c67de9?w=500','https://images.unsplash.com/photo-1608270586620-248524c67de9?w=500','经典国产啤酒，清爽畅饮','青岛啤酒经典1903，麦香浓郁，泡沫细腻，聚会必备',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(8,'百威啤酒 330ml*24听',3,118.00,138.00,500,1500,4.6,'https://images.unsplash.com/photo-1608270586620-248524c67de9?w=500','https://images.unsplash.com/photo-1608270586620-248524c67de9?w=500','美式经典啤酒，整箱特惠','百威啤酒整箱装，口感清爽，适合派对、烧烤聚会',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(9,'芝华士12年苏格兰威士忌 700ml',4,268.00,328.00,350,800,4.8,'https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=500','https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=500','苏格兰威士忌，醇厚顺滑','芝华士12年调和威士忌，苏格兰进口，适合纯饮或调酒',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(10,'马爹利蓝带干邑白兰地 700ml',4,1588.00,1888.00,100,300,4.9,'https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=500','https://images.unsplash.com/photo-1553361371-9b22f78e8d1e?w=500','法国干邑，高端洋酒','马爹利蓝带XO级干邑白兰地，法国进口，送礼宴请佳品',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(11,'古越龙山花雕酒 500ml',5,98.00,128.00,400,1000,4.7,'https://images.unsplash.com/photo-1546173159-315724a63696?w=500','https://images.unsplash.com/photo-1546173159-315724a63696?w=500','绍兴黄酒，温润醇厚','古越龙山花雕酒，绍兴传统黄酒，适合温饮及烹饪',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(12,'梅见青梅酒 330ml',6,68.00,88.00,600,2500,4.8,'https://images.unsplash.com/photo-1516594918970-556839947724?w=500','https://images.unsplash.com/photo-1516594918970-556839947724?w=500','微醺果酒，女生最爱','梅见青梅酒，12度微醺果酒，酸甜清爽，佐餐小酌皆宜',1,'2025-12-22 17:14:38','2025-12-22 17:33:11',0),(13,'茅台+五粮液双瓶礼盒',7,4599.00,4999.00,80,200,5.0,'https://images.unsplash.com/photo-1510812431401-41e2bd2724f3?w=500','https://images.unsplash.com/photo-1510812431401-41e2bd2724f3?w=500','名酒组合礼盒，高端送礼','茅台飞天+五粮液普五双瓶礼盒装，商务宴请、节日送礼首选',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0),(14,'进口红酒双支礼盒 750ml*2',7,588.00,688.00,150,400,4.9,'https://images.unsplash.com/photo-1506377247377-8944852735a8?w=500','https://images.unsplash.com/photo-1506377247377-8944852735a8?w=500','双支红酒礼盒，精致体面','精选进口干红双支装，配精美礼盒，适合亲友馈赠',1,'2025-12-22 17:14:38','2025-12-22 17:32:33',0);
/*!40000 ALTER TABLE `t_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_user`
--

DROP TABLE IF EXISTS `t_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(100) DEFAULT NULL COMMENT '微信OpenID',
  `nickname` varchar(50) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `password` varchar(100) DEFAULT NULL COMMENT '密码（MD5加密）',
  `gender` tinyint(1) DEFAULT '0' COMMENT '性别：0-未知，1-男，2-女',
  `user_type` tinyint(1) DEFAULT '1' COMMENT '用户类型：1-普通用户，2-管理员',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-禁用，1-正常',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除：0-未删除，1-已删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_openid` (`openid`),
  KEY `idx_phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_user`
--

LOCK TABLES `t_user` WRITE;
/*!40000 ALTER TABLE `t_user` DISABLE KEYS */;
INSERT INTO `t_user` VALUES (1,'ol8nk6J5xCFComcE0TLbkkAxhmec','liu','http://localhost:8080/api/uploads/2025/12/22/1766397025827_0rka2b69q14.jpeg',NULL,NULL,NULL,1,1,'2025-12-22 17:31:26','2025-12-22 17:50:27',0);
/*!40000 ALTER TABLE `t_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'wine_store'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-22 17:52:18
