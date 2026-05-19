-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springboot2y6s2
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springboot2y6s2`
--

/*!40000 DROP DATABASE IF EXISTS `springboot2y6s2`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springboot2y6s2` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springboot2y6s2`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `subtitle` varchar(200) DEFAULT NULL COMMENT '副标题',
  `content` longtext NOT NULL COMMENT '内容',
  `picture1` longtext COMMENT '图片1',
  `picture2` longtext COMMENT '图片2',
  `picture3` longtext COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='关于我们';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2023-01-17 06:57:50','关于我们','ABOUT US','不管你想要怎样的生活，你都要去努力争取，不多尝试一些事情怎么知道自己适合什么、不适合什么呢?\n你说你喜欢读书，让我给你列书单，你还问我哪里有那么多时间看书;你说自己梦想的职业是广告文案，问我如何成为一个文案，应该具备哪些素质;你说你计划晨跑，但总是因为学习、工作辛苦或者身体不舒服第二天起不了床;你说你一直梦想一个人去长途旅行，但是没钱，父母觉得危险。其实，我已经厌倦了你这样说说而已的把戏，我觉得就算我告诉你如何去做，你也不会照做，因为你根本什么都不做。','upload/aboutus_picture1.jpg','upload/aboutus_picture2.jpg','upload/aboutus_picture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `address` varchar(200) NOT NULL COMMENT '地址',
  `name` varchar(200) NOT NULL COMMENT '收货人',
  `phone` varchar(200) NOT NULL COMMENT '电话',
  `isdefault` varchar(200) NOT NULL COMMENT '是否默认地址[是/否]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COMMENT='地址';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,'2023-01-17 06:57:50',11,'宇宙银河系金星1号','金某','13823888881','是'),(2,'2023-01-17 06:57:50',12,'宇宙银河系木星1号','木某','13823888882','是'),(3,'2023-01-17 06:57:50',13,'宇宙银河系水星1号','水某','13823888883','是'),(4,'2023-01-17 06:57:50',14,'宇宙银河系火星1号','火某','13823888884','是'),(5,'2023-01-17 06:57:50',15,'宇宙银河系土星1号','土某','13823888885','是'),(6,'2023-01-17 06:57:50',16,'宇宙银河系月球1号','月某','13823888886','是'),(7,'2023-01-17 06:57:50',17,'宇宙银河系黑洞1号','黑某','13823888887','是'),(8,'2023-01-17 06:57:50',18,'宇宙银河系地球1号','地某','13823888888','是');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) DEFAULT 'jianshenshangpin' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `picture` longtext COMMENT '图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` float DEFAULT NULL COMMENT '单价',
  `discountprice` float DEFAULT NULL COMMENT '会员价',
  `goodtype` varchar(200) DEFAULT NULL COMMENT '商品类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg'),(2,'picture2','upload/picture2.jpg'),(3,'picture3','upload/picture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dakaxinxi`
--

DROP TABLE IF EXISTS `dakaxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dakaxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dakabianhao` varchar(200) DEFAULT NULL COMMENT '打卡编号',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `dakaleixing` varchar(200) NOT NULL COMMENT '打卡类型',
  `dakashijian` datetime DEFAULT NULL COMMENT '打卡时间',
  `dakabeizhu` varchar(200) DEFAULT NULL COMMENT '打卡备注',
  `longitude` float DEFAULT NULL COMMENT '经度',
  `latitude` float DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dakabianhao` (`dakabianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=199 DEFAULT CHARSET=utf8 COMMENT='打卡信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dakaxinxi`
--

LOCK TABLES `dakaxinxi` WRITE;
/*!40000 ALTER TABLE `dakaxinxi` DISABLE KEYS */;
INSERT INTO `dakaxinxi` VALUES (191,'2023-01-17 06:57:50','1111111111','课程名称1','账号1','姓名1','开始锻炼','2023-01-17 14:57:50','打卡备注1',1,1,'宇宙银河系地球1号'),(192,'2023-01-17 06:57:50','2222222222','课程名称2','账号2','姓名2','开始锻炼','2023-01-17 14:57:50','打卡备注2',2,2,'宇宙银河系地球2号'),(193,'2023-01-17 06:57:50','3333333333','课程名称3','账号3','姓名3','开始锻炼','2023-01-17 14:57:50','打卡备注3',3,3,'宇宙银河系地球3号'),(194,'2023-01-17 06:57:50','4444444444','课程名称4','账号4','姓名4','开始锻炼','2023-01-17 14:57:50','打卡备注4',4,4,'宇宙银河系地球4号'),(195,'2023-01-17 06:57:50','5555555555','课程名称5','账号5','姓名5','开始锻炼','2023-01-17 14:57:50','打卡备注5',5,5,'宇宙银河系地球5号'),(196,'2023-01-17 06:57:50','6666666666','课程名称6','账号6','姓名6','开始锻炼','2023-01-17 14:57:50','打卡备注6',6,6,'宇宙银河系地球6号'),(197,'2023-01-17 06:57:50','7777777777','课程名称7','账号7','姓名7','开始锻炼','2023-01-17 14:57:50','打卡备注7',7,7,'宇宙银河系地球7号'),(198,'2023-01-17 06:57:50','8888888888','课程名称8','账号8','姓名8','开始锻炼','2023-01-17 14:57:50','打卡备注8',8,8,'宇宙银河系地球8号');
/*!40000 ALTER TABLE `dakaxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diaokeshenqing`
--

DROP TABLE IF EXISTS `diaokeshenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `diaokeshenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shenqingbianhao` varchar(200) DEFAULT NULL COMMENT '申请编号',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `kechengleixing` varchar(200) DEFAULT NULL COMMENT '课程类型',
  `changdimingcheng` varchar(200) DEFAULT NULL COMMENT '场地名称',
  `shangkeshijian` varchar(200) DEFAULT NULL COMMENT '上课时间',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `genggaishijian` datetime NOT NULL COMMENT '更改时间',
  `yuanyin` longtext COMMENT '原因',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `sfsh` varchar(200) DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `shenqingbianhao` (`shenqingbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=169 DEFAULT CHARSET=utf8 COMMENT='调课申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diaokeshenqing`
--

LOCK TABLES `diaokeshenqing` WRITE;
/*!40000 ALTER TABLE `diaokeshenqing` DISABLE KEYS */;
INSERT INTO `diaokeshenqing` VALUES (161,'2023-01-17 06:57:50','1111111111','课程名称1','课程类型1','场地名称1','上课时间1','教练账号1','教练姓名1','2023-01-17 14:57:50','原因1','2023-01-17 14:57:50','是',''),(162,'2023-01-17 06:57:50','2222222222','课程名称2','课程类型2','场地名称2','上课时间2','教练账号2','教练姓名2','2023-01-17 14:57:50','原因2','2023-01-17 14:57:50','是',''),(163,'2023-01-17 06:57:50','3333333333','课程名称3','课程类型3','场地名称3','上课时间3','教练账号3','教练姓名3','2023-01-17 14:57:50','原因3','2023-01-17 14:57:50','是',''),(164,'2023-01-17 06:57:50','4444444444','课程名称4','课程类型4','场地名称4','上课时间4','教练账号4','教练姓名4','2023-01-17 14:57:50','原因4','2023-01-17 14:57:50','是',''),(165,'2023-01-17 06:57:50','5555555555','课程名称5','课程类型5','场地名称5','上课时间5','教练账号5','教练姓名5','2023-01-17 14:57:50','原因5','2023-01-17 14:57:50','是',''),(166,'2023-01-17 06:57:50','6666666666','课程名称6','课程类型6','场地名称6','上课时间6','教练账号6','教练姓名6','2023-01-17 14:57:50','原因6','2023-01-17 14:57:50','是',''),(167,'2023-01-17 06:57:50','7777777777','课程名称7','课程类型7','场地名称7','上课时间7','教练账号7','教练姓名7','2023-01-17 14:57:50','原因7','2023-01-17 14:57:50','是',''),(168,'2023-01-17 06:57:50','8888888888','课程名称8','课程类型8','场地名称8','上课时间8','教练账号8','教练姓名8','2023-01-17 14:57:50','原因8','2023-01-17 14:57:50','是','');
/*!40000 ALTER TABLE `diaokeshenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjianshenchangdi`
--

DROP TABLE IF EXISTS `discussjianshenchangdi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjianshenchangdi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='健身场地评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjianshenchangdi`
--

LOCK TABLES `discussjianshenchangdi` WRITE;
/*!40000 ALTER TABLE `discussjianshenchangdi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjianshenchangdi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjianshenjiaolian`
--

DROP TABLE IF EXISTS `discussjianshenjiaolian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjianshenjiaolian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='健身教练评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjianshenjiaolian`
--

LOCK TABLES `discussjianshenjiaolian` WRITE;
/*!40000 ALTER TABLE `discussjianshenjiaolian` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjianshenjiaolian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjianshenkecheng`
--

DROP TABLE IF EXISTS `discussjianshenkecheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjianshenkecheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='健身课程评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjianshenkecheng`
--

LOCK TABLES `discussjianshenkecheng` WRITE;
/*!40000 ALTER TABLE `discussjianshenkecheng` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjianshenkecheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjianshenqicai`
--

DROP TABLE IF EXISTS `discussjianshenqicai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjianshenqicai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='健身器材评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjianshenqicai`
--

LOCK TABLES `discussjianshenqicai` WRITE;
/*!40000 ALTER TABLE `discussjianshenqicai` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjianshenqicai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjianshenshangpin`
--

DROP TABLE IF EXISTS `discussjianshenshangpin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjianshenshangpin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='健身商品评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjianshenshangpin`
--

LOCK TABLES `discussjianshenshangpin` WRITE;
/*!40000 ALTER TABLE `discussjianshenshangpin` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjianshenshangpin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jianshenchangdi`
--

DROP TABLE IF EXISTS `jianshenchangdi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jianshenchangdi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changdimingcheng` varchar(200) NOT NULL COMMENT '场地名称',
  `changdileixing` varchar(200) NOT NULL COMMENT '场地类型',
  `changdidizhi` varchar(200) DEFAULT NULL COMMENT '场地地址',
  `changditupian` longtext COMMENT '场地图片',
  `changdiquyu` varchar(200) NOT NULL COMMENT '场地区域',
  `rongnarenshu` int(11) NOT NULL COMMENT '容纳人数',
  `yingyeshijian` varchar(200) DEFAULT NULL COMMENT '营业时间',
  `lianxidianhua` varchar(200) NOT NULL COMMENT '联系电话',
  `changdixiangqing` longtext COMMENT '场地详情',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8 COMMENT='健身场地';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jianshenchangdi`
--

LOCK TABLES `jianshenchangdi` WRITE;
/*!40000 ALTER TABLE `jianshenchangdi` DISABLE KEYS */;
INSERT INTO `jianshenchangdi` VALUES (101,'2023-01-17 06:57:50','场地名称1','小型','场地地址1','upload/jianshenchangdi_changditupian1.jpg,upload/jianshenchangdi_changditupian2.jpg,upload/jianshenchangdi_changditupian3.jpg','场地区域1',1,'营业时间1','13823888881','场地详情1'),(102,'2023-01-17 06:57:50','场地名称2','小型','场地地址2','upload/jianshenchangdi_changditupian2.jpg,upload/jianshenchangdi_changditupian3.jpg,upload/jianshenchangdi_changditupian4.jpg','场地区域2',2,'营业时间2','13823888882','场地详情2'),(103,'2023-01-17 06:57:50','场地名称3','小型','场地地址3','upload/jianshenchangdi_changditupian3.jpg,upload/jianshenchangdi_changditupian4.jpg,upload/jianshenchangdi_changditupian5.jpg','场地区域3',3,'营业时间3','13823888883','场地详情3'),(104,'2023-01-17 06:57:50','场地名称4','小型','场地地址4','upload/jianshenchangdi_changditupian4.jpg,upload/jianshenchangdi_changditupian5.jpg,upload/jianshenchangdi_changditupian6.jpg','场地区域4',4,'营业时间4','13823888884','场地详情4'),(105,'2023-01-17 06:57:50','场地名称5','小型','场地地址5','upload/jianshenchangdi_changditupian5.jpg,upload/jianshenchangdi_changditupian6.jpg,upload/jianshenchangdi_changditupian7.jpg','场地区域5',5,'营业时间5','13823888885','场地详情5'),(106,'2023-01-17 06:57:50','场地名称6','小型','场地地址6','upload/jianshenchangdi_changditupian6.jpg,upload/jianshenchangdi_changditupian7.jpg,upload/jianshenchangdi_changditupian8.jpg','场地区域6',6,'营业时间6','13823888886','场地详情6'),(107,'2023-01-17 06:57:50','场地名称7','小型','场地地址7','upload/jianshenchangdi_changditupian7.jpg,upload/jianshenchangdi_changditupian8.jpg,upload/jianshenchangdi_changditupian9.jpg','场地区域7',7,'营业时间7','13823888887','场地详情7'),(108,'2023-01-17 06:57:50','场地名称8','小型','场地地址8','upload/jianshenchangdi_changditupian8.jpg,upload/jianshenchangdi_changditupian9.jpg,upload/jianshenchangdi_changditupian10.jpg','场地区域8',8,'营业时间8','13823888888','场地详情8');
/*!40000 ALTER TABLE `jianshenchangdi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jianshenjiaolian`
--

DROP TABLE IF EXISTS `jianshenjiaolian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jianshenjiaolian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COMMENT '头像',
  `zhijiaonianshu` int(11) NOT NULL COMMENT '执教年数',
  `shengao` float NOT NULL COMMENT '身高cm',
  `tizhong` float NOT NULL COMMENT '体重kg',
  `shanzhanglingyu` varchar(200) DEFAULT NULL COMMENT '擅长领域',
  `zhiyelvli` longtext COMMENT '职业履历',
  `gerenjieshao` longtext COMMENT '个人介绍',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8 COMMENT='健身教练';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jianshenjiaolian`
--

LOCK TABLES `jianshenjiaolian` WRITE;
/*!40000 ALTER TABLE `jianshenjiaolian` DISABLE KEYS */;
INSERT INTO `jianshenjiaolian` VALUES (31,'2023-01-17 06:57:50','教练账号1','教练姓名1','性别1','upload/jianshenjiaolian_touxiang1.jpg,upload/jianshenjiaolian_touxiang2.jpg,upload/jianshenjiaolian_touxiang3.jpg',1,1,1,'擅长领域1','职业履历1','个人介绍1',1,1),(32,'2023-01-17 06:57:50','教练账号2','教练姓名2','性别2','upload/jianshenjiaolian_touxiang2.jpg,upload/jianshenjiaolian_touxiang3.jpg,upload/jianshenjiaolian_touxiang4.jpg',2,2,2,'擅长领域2','职业履历2','个人介绍2',2,2),(33,'2023-01-17 06:57:50','教练账号3','教练姓名3','性别3','upload/jianshenjiaolian_touxiang3.jpg,upload/jianshenjiaolian_touxiang4.jpg,upload/jianshenjiaolian_touxiang5.jpg',3,3,3,'擅长领域3','职业履历3','个人介绍3',3,3),(34,'2023-01-17 06:57:50','教练账号4','教练姓名4','性别4','upload/jianshenjiaolian_touxiang4.jpg,upload/jianshenjiaolian_touxiang5.jpg,upload/jianshenjiaolian_touxiang6.jpg',4,4,4,'擅长领域4','职业履历4','个人介绍4',4,4),(35,'2023-01-17 06:57:50','教练账号5','教练姓名5','性别5','upload/jianshenjiaolian_touxiang5.jpg,upload/jianshenjiaolian_touxiang6.jpg,upload/jianshenjiaolian_touxiang7.jpg',5,5,5,'擅长领域5','职业履历5','个人介绍5',5,5),(36,'2023-01-17 06:57:50','教练账号6','教练姓名6','性别6','upload/jianshenjiaolian_touxiang6.jpg,upload/jianshenjiaolian_touxiang7.jpg,upload/jianshenjiaolian_touxiang8.jpg',6,6,6,'擅长领域6','职业履历6','个人介绍6',6,6),(37,'2023-01-17 06:57:50','教练账号7','教练姓名7','性别7','upload/jianshenjiaolian_touxiang7.jpg,upload/jianshenjiaolian_touxiang8.jpg,upload/jianshenjiaolian_touxiang9.jpg',7,7,7,'擅长领域7','职业履历7','个人介绍7',7,7),(38,'2023-01-17 06:57:50','教练账号8','教练姓名8','性别8','upload/jianshenjiaolian_touxiang8.jpg,upload/jianshenjiaolian_touxiang9.jpg,upload/jianshenjiaolian_touxiang10.jpg',8,8,8,'擅长领域8','职业履历8','个人介绍8',8,8);
/*!40000 ALTER TABLE `jianshenjiaolian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jianshenkecheng`
--

DROP TABLE IF EXISTS `jianshenkecheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jianshenkecheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengmingcheng` varchar(200) NOT NULL COMMENT '课程名称',
  `fengmian` longtext COMMENT '封面',
  `kechengleixing` varchar(200) NOT NULL COMMENT '课程类型',
  `mubiao` varchar(200) DEFAULT NULL COMMENT '目标',
  `buwei` varchar(200) DEFAULT NULL COMMENT '部位',
  `qiangdu` varchar(200) DEFAULT NULL COMMENT '强度',
  `changdimingcheng` varchar(200) NOT NULL COMMENT '场地名称',
  `shangkeshijian` datetime NOT NULL COMMENT '上课时间',
  `yuyuerenshu` int(11) NOT NULL COMMENT '预约人数',
  `jiaolianzhanghao` varchar(200) NOT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8 COMMENT='健身课程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jianshenkecheng`
--

LOCK TABLES `jianshenkecheng` WRITE;
/*!40000 ALTER TABLE `jianshenkecheng` DISABLE KEYS */;
INSERT INTO `jianshenkecheng` VALUES (41,'2023-01-17 06:57:50','课程名称1','upload/jianshenkecheng_fengmian1.jpg,upload/jianshenkecheng_fengmian2.jpg,upload/jianshenkecheng_fengmian3.jpg','课程类型1','目标1','部位1','低级','场地名称1','2023-01-17 14:57:50',1,'教练账号1','教练姓名1'),(42,'2023-01-17 06:57:50','课程名称2','upload/jianshenkecheng_fengmian2.jpg,upload/jianshenkecheng_fengmian3.jpg,upload/jianshenkecheng_fengmian4.jpg','课程类型2','目标2','部位2','低级','场地名称2','2023-01-17 14:57:50',2,'教练账号2','教练姓名2'),(43,'2023-01-17 06:57:50','课程名称3','upload/jianshenkecheng_fengmian3.jpg,upload/jianshenkecheng_fengmian4.jpg,upload/jianshenkecheng_fengmian5.jpg','课程类型3','目标3','部位3','低级','场地名称3','2023-01-17 14:57:50',3,'教练账号3','教练姓名3'),(44,'2023-01-17 06:57:50','课程名称4','upload/jianshenkecheng_fengmian4.jpg,upload/jianshenkecheng_fengmian5.jpg,upload/jianshenkecheng_fengmian6.jpg','课程类型4','目标4','部位4','低级','场地名称4','2023-01-17 14:57:50',4,'教练账号4','教练姓名4'),(45,'2023-01-17 06:57:50','课程名称5','upload/jianshenkecheng_fengmian5.jpg,upload/jianshenkecheng_fengmian6.jpg,upload/jianshenkecheng_fengmian7.jpg','课程类型5','目标5','部位5','低级','场地名称5','2023-01-17 14:57:50',5,'教练账号5','教练姓名5'),(46,'2023-01-17 06:57:50','课程名称6','upload/jianshenkecheng_fengmian6.jpg,upload/jianshenkecheng_fengmian7.jpg,upload/jianshenkecheng_fengmian8.jpg','课程类型6','目标6','部位6','低级','场地名称6','2023-01-17 14:57:50',6,'教练账号6','教练姓名6'),(47,'2023-01-17 06:57:50','课程名称7','upload/jianshenkecheng_fengmian7.jpg,upload/jianshenkecheng_fengmian8.jpg,upload/jianshenkecheng_fengmian9.jpg','课程类型7','目标7','部位7','低级','场地名称7','2023-01-17 14:57:50',7,'教练账号7','教练姓名7'),(48,'2023-01-17 06:57:50','课程名称8','upload/jianshenkecheng_fengmian8.jpg,upload/jianshenkecheng_fengmian9.jpg,upload/jianshenkecheng_fengmian10.jpg','课程类型8','目标8','部位8','低级','场地名称8','2023-01-17 14:57:50',8,'教练账号8','教练姓名8');
/*!40000 ALTER TABLE `jianshenkecheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jianshenqicai`
--

DROP TABLE IF EXISTS `jianshenqicai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jianshenqicai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qicaibianhao` varchar(200) NOT NULL COMMENT '器材编号',
  `qicaimingcheng` varchar(200) NOT NULL COMMENT '器材名称',
  `qicaitupian` longtext COMMENT '器材图片',
  `qicaileixing` varchar(200) NOT NULL COMMENT '器材类型',
  `shuliang` int(11) NOT NULL COMMENT '数量',
  `pinpai` varchar(200) NOT NULL COMMENT '品牌',
  `shiyongfangfa` longtext COMMENT '使用方法',
  `shoushenxiaoguo` longtext COMMENT '瘦身效果',
  `qicaijieshao` longtext COMMENT '器材介绍',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qicaibianhao` (`qicaibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8 COMMENT='健身器材';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jianshenqicai`
--

LOCK TABLES `jianshenqicai` WRITE;
/*!40000 ALTER TABLE `jianshenqicai` DISABLE KEYS */;
INSERT INTO `jianshenqicai` VALUES (61,'2023-01-17 06:57:50','器材编号1','器材名称1','upload/jianshenqicai_qicaitupian1.jpg,upload/jianshenqicai_qicaitupian2.jpg,upload/jianshenqicai_qicaitupian3.jpg','器材类型1',1,'品牌1','使用方法1','瘦身效果1','器材介绍1'),(62,'2023-01-17 06:57:50','器材编号2','器材名称2','upload/jianshenqicai_qicaitupian2.jpg,upload/jianshenqicai_qicaitupian3.jpg,upload/jianshenqicai_qicaitupian4.jpg','器材类型2',2,'品牌2','使用方法2','瘦身效果2','器材介绍2'),(63,'2023-01-17 06:57:50','器材编号3','器材名称3','upload/jianshenqicai_qicaitupian3.jpg,upload/jianshenqicai_qicaitupian4.jpg,upload/jianshenqicai_qicaitupian5.jpg','器材类型3',3,'品牌3','使用方法3','瘦身效果3','器材介绍3'),(64,'2023-01-17 06:57:50','器材编号4','器材名称4','upload/jianshenqicai_qicaitupian4.jpg,upload/jianshenqicai_qicaitupian5.jpg,upload/jianshenqicai_qicaitupian6.jpg','器材类型4',4,'品牌4','使用方法4','瘦身效果4','器材介绍4'),(65,'2023-01-17 06:57:50','器材编号5','器材名称5','upload/jianshenqicai_qicaitupian5.jpg,upload/jianshenqicai_qicaitupian6.jpg,upload/jianshenqicai_qicaitupian7.jpg','器材类型5',5,'品牌5','使用方法5','瘦身效果5','器材介绍5'),(66,'2023-01-17 06:57:50','器材编号6','器材名称6','upload/jianshenqicai_qicaitupian6.jpg,upload/jianshenqicai_qicaitupian7.jpg,upload/jianshenqicai_qicaitupian8.jpg','器材类型6',6,'品牌6','使用方法6','瘦身效果6','器材介绍6'),(67,'2023-01-17 06:57:50','器材编号7','器材名称7','upload/jianshenqicai_qicaitupian7.jpg,upload/jianshenqicai_qicaitupian8.jpg,upload/jianshenqicai_qicaitupian9.jpg','器材类型7',7,'品牌7','使用方法7','瘦身效果7','器材介绍7'),(68,'2023-01-17 06:57:50','器材编号8','器材名称8','upload/jianshenqicai_qicaitupian8.jpg,upload/jianshenqicai_qicaitupian9.jpg,upload/jianshenqicai_qicaitupian10.jpg','器材类型8',8,'品牌8','使用方法8','瘦身效果8','器材介绍8');
/*!40000 ALTER TABLE `jianshenqicai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jianshenshangpin`
--

DROP TABLE IF EXISTS `jianshenshangpin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jianshenshangpin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinmingcheng` varchar(200) NOT NULL COMMENT '商品名称',
  `shangpinzhonglei` varchar(200) NOT NULL COMMENT '商品种类',
  `shangpintupian` longtext NOT NULL COMMENT '商品图片',
  `pinpai` varchar(200) NOT NULL COMMENT '品牌',
  `chengfen` varchar(200) DEFAULT NULL COMMENT '成分',
  `shengchanshang` varchar(200) NOT NULL COMMENT '生产商',
  `zuoyong` longtext COMMENT '作用',
  `shangpinxiangqing` longtext COMMENT '商品详情',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `price` float NOT NULL COMMENT '价格',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8 COMMENT='健身商品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jianshenshangpin`
--

LOCK TABLES `jianshenshangpin` WRITE;
/*!40000 ALTER TABLE `jianshenshangpin` DISABLE KEYS */;
INSERT INTO `jianshenshangpin` VALUES (81,'2023-01-17 06:57:50','商品名称1','商品种类1','upload/jianshenshangpin_shangpintupian1.jpg,upload/jianshenshangpin_shangpintupian2.jpg,upload/jianshenshangpin_shangpintupian3.jpg','品牌1','成分1','生产商1','作用1','商品详情1','2023-01-17 14:57:50',99.9),(82,'2023-01-17 06:57:50','商品名称2','商品种类2','upload/jianshenshangpin_shangpintupian2.jpg,upload/jianshenshangpin_shangpintupian3.jpg,upload/jianshenshangpin_shangpintupian4.jpg','品牌2','成分2','生产商2','作用2','商品详情2','2023-01-17 14:57:50',99.9),(83,'2023-01-17 06:57:50','商品名称3','商品种类3','upload/jianshenshangpin_shangpintupian3.jpg,upload/jianshenshangpin_shangpintupian4.jpg,upload/jianshenshangpin_shangpintupian5.jpg','品牌3','成分3','生产商3','作用3','商品详情3','2023-01-17 14:57:50',99.9),(84,'2023-01-17 06:57:50','商品名称4','商品种类4','upload/jianshenshangpin_shangpintupian4.jpg,upload/jianshenshangpin_shangpintupian5.jpg,upload/jianshenshangpin_shangpintupian6.jpg','品牌4','成分4','生产商4','作用4','商品详情4','2023-01-17 14:57:50',99.9),(85,'2023-01-17 06:57:50','商品名称5','商品种类5','upload/jianshenshangpin_shangpintupian5.jpg,upload/jianshenshangpin_shangpintupian6.jpg,upload/jianshenshangpin_shangpintupian7.jpg','品牌5','成分5','生产商5','作用5','商品详情5','2023-01-17 14:57:50',99.9),(86,'2023-01-17 06:57:50','商品名称6','商品种类6','upload/jianshenshangpin_shangpintupian6.jpg,upload/jianshenshangpin_shangpintupian7.jpg,upload/jianshenshangpin_shangpintupian8.jpg','品牌6','成分6','生产商6','作用6','商品详情6','2023-01-17 14:57:50',99.9),(87,'2023-01-17 06:57:50','商品名称7','商品种类7','upload/jianshenshangpin_shangpintupian7.jpg,upload/jianshenshangpin_shangpintupian8.jpg,upload/jianshenshangpin_shangpintupian9.jpg','品牌7','成分7','生产商7','作用7','商品详情7','2023-01-17 14:57:50',99.9),(88,'2023-01-17 06:57:50','商品名称8','商品种类8','upload/jianshenshangpin_shangpintupian8.jpg,upload/jianshenshangpin_shangpintupian9.jpg,upload/jianshenshangpin_shangpintupian10.jpg','品牌8','成分8','生产商8','作用8','商品详情8','2023-01-17 14:57:50',99.9);
/*!40000 ALTER TABLE `jianshenshangpin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jianshenyuyue`
--

DROP TABLE IF EXISTS `jianshenyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jianshenyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) DEFAULT NULL COMMENT '预约编号',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `changdimingcheng` varchar(200) NOT NULL COMMENT '场地名称',
  `changdidizhi` varchar(200) DEFAULT NULL COMMENT '场地地址',
  `yuyueshijian` datetime NOT NULL COMMENT '预约时间',
  `yuyuebeizhu` varchar(200) DEFAULT NULL COMMENT '预约备注',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `sfsh` varchar(200) DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yuyuebianhao` (`yuyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=119 DEFAULT CHARSET=utf8 COMMENT='健身预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jianshenyuyue`
--

LOCK TABLES `jianshenyuyue` WRITE;
/*!40000 ALTER TABLE `jianshenyuyue` DISABLE KEYS */;
INSERT INTO `jianshenyuyue` VALUES (111,'2023-01-17 06:57:50','1111111111','教练账号1','教练姓名1','场地名称1','场地地址1','2023-01-17 14:57:50','预约备注1','账号1','姓名1','手机号码1','是',''),(112,'2023-01-17 06:57:50','2222222222','教练账号2','教练姓名2','场地名称2','场地地址2','2023-01-17 14:57:50','预约备注2','账号2','姓名2','手机号码2','是',''),(113,'2023-01-17 06:57:50','3333333333','教练账号3','教练姓名3','场地名称3','场地地址3','2023-01-17 14:57:50','预约备注3','账号3','姓名3','手机号码3','是',''),(114,'2023-01-17 06:57:50','4444444444','教练账号4','教练姓名4','场地名称4','场地地址4','2023-01-17 14:57:50','预约备注4','账号4','姓名4','手机号码4','是',''),(115,'2023-01-17 06:57:50','5555555555','教练账号5','教练姓名5','场地名称5','场地地址5','2023-01-17 14:57:50','预约备注5','账号5','姓名5','手机号码5','是',''),(116,'2023-01-17 06:57:50','6666666666','教练账号6','教练姓名6','场地名称6','场地地址6','2023-01-17 14:57:50','预约备注6','账号6','姓名6','手机号码6','是',''),(117,'2023-01-17 06:57:50','7777777777','教练账号7','教练姓名7','场地名称7','场地地址7','2023-01-17 14:57:50','预约备注7','账号7','姓名7','手机号码7','是',''),(118,'2023-01-17 06:57:50','8888888888','教练账号8','教练姓名8','场地名称8','场地地址8','2023-01-17 14:57:50','预约备注8','账号8','姓名8','手机号码8','是','');
/*!40000 ALTER TABLE `jianshenyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaolian`
--

DROP TABLE IF EXISTS `jiaolian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaolian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaolianzhanghao` varchar(200) NOT NULL COMMENT '教练账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `jiaolianxingming` varchar(200) NOT NULL COMMENT '教练姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `youxiang` varchar(200) DEFAULT NULL COMMENT '邮箱',
  `lianxishouji` varchar(200) DEFAULT NULL COMMENT '联系手机',
  `touxiang` longtext COMMENT '头像',
  `money` float DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaolianzhanghao` (`jiaolianzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='教练';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaolian`
--

LOCK TABLES `jiaolian` WRITE;
/*!40000 ALTER TABLE `jiaolian` DISABLE KEYS */;
INSERT INTO `jiaolian` VALUES (21,'2023-01-17 06:57:50','教练账号1','123456','教练姓名1','男','773890001@qq.com','13823888881','upload/jiaolian_touxiang1.jpg',200),(22,'2023-01-17 06:57:50','教练账号2','123456','教练姓名2','男','773890002@qq.com','13823888882','upload/jiaolian_touxiang2.jpg',200),(23,'2023-01-17 06:57:50','教练账号3','123456','教练姓名3','男','773890003@qq.com','13823888883','upload/jiaolian_touxiang3.jpg',200),(24,'2023-01-17 06:57:50','教练账号4','123456','教练姓名4','男','773890004@qq.com','13823888884','upload/jiaolian_touxiang4.jpg',200),(25,'2023-01-17 06:57:50','教练账号5','123456','教练姓名5','男','773890005@qq.com','13823888885','upload/jiaolian_touxiang5.jpg',200),(26,'2023-01-17 06:57:50','教练账号6','123456','教练姓名6','男','773890006@qq.com','13823888886','upload/jiaolian_touxiang6.jpg',200),(27,'2023-01-17 06:57:50','教练账号7','123456','教练姓名7','男','773890007@qq.com','13823888887','upload/jiaolian_touxiang7.jpg',200),(28,'2023-01-17 06:57:50','教练账号8','123456','教练姓名8','男','773890008@qq.com','13823888888','upload/jiaolian_touxiang8.jpg',200);
/*!40000 ALTER TABLE `jiaolian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaolianpingfen`
--

DROP TABLE IF EXISTS `jiaolianpingfen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaolianpingfen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pingfenbianhao` varchar(200) DEFAULT NULL COMMENT '评分编号',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `pingfen` varchar(200) NOT NULL COMMENT '评分',
  `jianyifankui` longtext COMMENT '建议反馈',
  `pingfenshijian` datetime DEFAULT NULL COMMENT '评分时间',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `pingfenbianhao` (`pingfenbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=179 DEFAULT CHARSET=utf8 COMMENT='教练评分';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaolianpingfen`
--

LOCK TABLES `jiaolianpingfen` WRITE;
/*!40000 ALTER TABLE `jiaolianpingfen` DISABLE KEYS */;
INSERT INTO `jiaolianpingfen` VALUES (171,'2023-01-17 06:57:50','1111111111','教练账号1','教练姓名1','1','建议反馈1','2023-01-17 14:57:50','账号1','姓名1'),(172,'2023-01-17 06:57:50','2222222222','教练账号2','教练姓名2','1','建议反馈2','2023-01-17 14:57:50','账号2','姓名2'),(173,'2023-01-17 06:57:50','3333333333','教练账号3','教练姓名3','1','建议反馈3','2023-01-17 14:57:50','账号3','姓名3'),(174,'2023-01-17 06:57:50','4444444444','教练账号4','教练姓名4','1','建议反馈4','2023-01-17 14:57:50','账号4','姓名4'),(175,'2023-01-17 06:57:50','5555555555','教练账号5','教练姓名5','1','建议反馈5','2023-01-17 14:57:50','账号5','姓名5'),(176,'2023-01-17 06:57:50','6666666666','教练账号6','教练姓名6','1','建议反馈6','2023-01-17 14:57:50','账号6','姓名6'),(177,'2023-01-17 06:57:50','7777777777','教练账号7','教练姓名7','1','建议反馈7','2023-01-17 14:57:50','账号7','姓名7'),(178,'2023-01-17 06:57:50','8888888888','教练账号8','教练姓名8','1','建议反馈8','2023-01-17 14:57:50','账号8','姓名8');
/*!40000 ALTER TABLE `jiaolianpingfen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kechengleixing`
--

DROP TABLE IF EXISTS `kechengleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kechengleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengleixing` varchar(200) NOT NULL COMMENT '课程类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8 COMMENT='课程类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kechengleixing`
--

LOCK TABLES `kechengleixing` WRITE;
/*!40000 ALTER TABLE `kechengleixing` DISABLE KEYS */;
INSERT INTO `kechengleixing` VALUES (51,'2023-01-17 06:57:50','课程类型1'),(52,'2023-01-17 06:57:50','课程类型2'),(53,'2023-01-17 06:57:50','课程类型3'),(54,'2023-01-17 06:57:50','课程类型4'),(55,'2023-01-17 06:57:50','课程类型5'),(56,'2023-01-17 06:57:50','课程类型6'),(57,'2023-01-17 06:57:50','课程类型7'),(58,'2023-01-17 06:57:50','课程类型8');
/*!40000 ALTER TABLE `kechengleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kechengyuyue`
--

DROP TABLE IF EXISTS `kechengyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kechengyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) DEFAULT NULL COMMENT '预约编号',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `kechengleixing` varchar(200) DEFAULT NULL COMMENT '课程类型',
  `changdimingcheng` varchar(200) DEFAULT NULL COMMENT '场地名称',
  `shangkeshijian` varchar(200) DEFAULT NULL COMMENT '上课时间',
  `yuyuerenshu` int(11) NOT NULL COMMENT '预约人数',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `baomingshijian` datetime DEFAULT NULL COMMENT '报名时间',
  `baomingbeizhu` varchar(200) DEFAULT NULL COMMENT '报名备注',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `sfsh` varchar(200) DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yuyuebianhao` (`yuyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8 COMMENT='课程预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kechengyuyue`
--

LOCK TABLES `kechengyuyue` WRITE;
/*!40000 ALTER TABLE `kechengyuyue` DISABLE KEYS */;
INSERT INTO `kechengyuyue` VALUES (121,'2023-01-17 06:57:50','1111111111','课程名称1','课程类型1','场地名称1','上课时间1',1,'教练账号1','教练姓名1','2023-01-17 14:57:50','报名备注1','账号1','姓名1','手机号码1','是',''),(122,'2023-01-17 06:57:50','2222222222','课程名称2','课程类型2','场地名称2','上课时间2',1,'教练账号2','教练姓名2','2023-01-17 14:57:50','报名备注2','账号2','姓名2','手机号码2','是',''),(123,'2023-01-17 06:57:50','3333333333','课程名称3','课程类型3','场地名称3','上课时间3',1,'教练账号3','教练姓名3','2023-01-17 14:57:50','报名备注3','账号3','姓名3','手机号码3','是',''),(124,'2023-01-17 06:57:50','4444444444','课程名称4','课程类型4','场地名称4','上课时间4',1,'教练账号4','教练姓名4','2023-01-17 14:57:50','报名备注4','账号4','姓名4','手机号码4','是',''),(125,'2023-01-17 06:57:50','5555555555','课程名称5','课程类型5','场地名称5','上课时间5',1,'教练账号5','教练姓名5','2023-01-17 14:57:50','报名备注5','账号5','姓名5','手机号码5','是',''),(126,'2023-01-17 06:57:50','6666666666','课程名称6','课程类型6','场地名称6','上课时间6',1,'教练账号6','教练姓名6','2023-01-17 14:57:50','报名备注6','账号6','姓名6','手机号码6','是',''),(127,'2023-01-17 06:57:50','7777777777','课程名称7','课程类型7','场地名称7','上课时间7',1,'教练账号7','教练姓名7','2023-01-17 14:57:50','报名备注7','账号7','姓名7','手机号码7','是',''),(128,'2023-01-17 06:57:50','8888888888','课程名称8','课程类型8','场地名称8','上课时间8',1,'教练账号8','教练姓名8','2023-01-17 14:57:50','报名备注8','账号8','姓名8','手机号码8','是','');
/*!40000 ALTER TABLE `kechengyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `messages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '留言人id',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COMMENT '头像',
  `content` longtext NOT NULL COMMENT '留言内容',
  `cpicture` longtext COMMENT '留言图片',
  `reply` longtext COMMENT '回复内容',
  `rpicture` longtext COMMENT '回复图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=279 DEFAULT CHARSET=utf8 COMMENT='留言板';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (271,'2023-01-17 06:57:50',1,'用户名1','upload/messages_avatarurl1.jpg','留言内容1','upload/messages_cpicture1.jpg','回复内容1','upload/messages_rpicture1.jpg'),(272,'2023-01-17 06:57:50',2,'用户名2','upload/messages_avatarurl2.jpg','留言内容2','upload/messages_cpicture2.jpg','回复内容2','upload/messages_rpicture2.jpg'),(273,'2023-01-17 06:57:50',3,'用户名3','upload/messages_avatarurl3.jpg','留言内容3','upload/messages_cpicture3.jpg','回复内容3','upload/messages_rpicture3.jpg'),(274,'2023-01-17 06:57:50',4,'用户名4','upload/messages_avatarurl4.jpg','留言内容4','upload/messages_cpicture4.jpg','回复内容4','upload/messages_rpicture4.jpg'),(275,'2023-01-17 06:57:50',5,'用户名5','upload/messages_avatarurl5.jpg','留言内容5','upload/messages_cpicture5.jpg','回复内容5','upload/messages_rpicture5.jpg'),(276,'2023-01-17 06:57:50',6,'用户名6','upload/messages_avatarurl6.jpg','留言内容6','upload/messages_cpicture6.jpg','回复内容6','upload/messages_rpicture6.jpg'),(277,'2023-01-17 06:57:50',7,'用户名7','upload/messages_avatarurl7.jpg','留言内容7','upload/messages_cpicture7.jpg','回复内容7','upload/messages_rpicture7.jpg'),(278,'2023-01-17 06:57:50',8,'用户名8','upload/messages_avatarurl8.jpg','留言内容8','upload/messages_cpicture8.jpg','回复内容8','upload/messages_rpicture8.jpg');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=249 DEFAULT CHARSET=utf8 COMMENT='新闻活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (241,'2023-01-17 06:57:50','有梦想，就要努力去实现','不管你想要怎样的生活，你都要去努力争取，不多尝试一些事情怎么知道自己适合什么、不适合什么呢?你说你喜欢读书，让我给你列书单，你还问我哪里有那么多时间看书;你说自己梦想的职业是广告文案，问我如何成为一个文案，应该具备哪些素质;你说你计划晨跑，但总是因为学习、工作辛苦或者身体不舒服第二天起不了床;你说你一直梦想一个人去长途旅行，但是没钱，父母觉得危险。','upload/news_picture1.jpg','<p>不管你想要怎样的生活，你都要去努力争取，不多尝试一些事情怎么知道自己适合什么、不适合什么呢?</p><p>你说你喜欢读书，让我给你列书单，你还问我哪里有那么多时间看书;你说自己梦想的职业是广告文案，问我如何成为一个文案，应该具备哪些素质;你说你计划晨跑，但总是因为学习、工作辛苦或者身体不舒服第二天起不了床;你说你一直梦想一个人去长途旅行，但是没钱，父母觉得危险。其实，我已经厌倦了你这样说说而已的把戏，我觉得就算我告诉你如何去做，你也不会照做，因为你根本什么都不做。</p><p>真正有行动力的人不需要别人告诉他如何做，因为他已经在做了。就算碰到问题，他也会自己想办法，自己动手去解决或者主动寻求可以帮助他的人，而不是等着别人为自己解决问题。</p><p>首先要学习独立思考。花一点时间想一下自己喜欢什么，梦想是什么，不要别人说想环游世界，你就说你的梦想是环游世界。</p><p>很多人说现实束缚了自己，其实在这个世界上，我们一直都可以有很多选择，生活的决定权也—直都在自己手上，只是我们缺乏行动力而已。</p><p>如果你觉得安于现状是你想要的，那选择安于现状就会让你幸福和满足;如果你不甘平庸，选择一条改变、进取和奋斗的道路，在这个追求的过程中，你也一样会感到快乐。所谓的成功，即是按照自己想要的生活方式生活。最糟糕的状态，莫过于当你想要选择一条不甘平庸、改变、进取和奋斗的道路时，却以一种安于现状的方式生活，最后抱怨自己没有得到想要的人生。</p><p>因为喜欢，你不是在苦苦坚持，也因为喜欢，你愿意投入时间、精力，长久以往，获得成功就是自然而然的事情。</p>'),(242,'2023-01-17 06:57:50','又是一年毕业季','又是一年毕业季，感慨万千，还记的自己刚进学校那时候的情景，我拖着沉重的行李箱站在偌大的教学楼前面，感叹自己未来的日子即将在这个陌生的校园里度过，而如今斗转星移，浮光掠影，弹指之间，那些青葱岁月如同白驹过隙般悄然从指缝溜走。过去的种种在胸口交集纠结，像打翻的五味瓶，甜蜜，酸楚，苦涩，一并涌上心头。','upload/news_picture2.jpg','<p>又是一年毕业季，感慨万千，还记的自己刚进学校那时候的情景，我拖着沉重的行李箱站在偌大的教学楼前面，感叹自己未来的日子即将在这个陌生的校园里度过，而如今斗转星移，浮光掠影，弹指之间，那些青葱岁月如同白驹过隙般悄然从指缝溜走。</p><p>过去的种种在胸口交集纠结，像打翻的五味瓶，甜蜜，酸楚，苦涩，一并涌上心头。一直都是晚会的忠实参与者，无论是台前还是幕后，忽然间，角色转变，那种感觉确实难以用语言表达。</p><p>	过去的三年，总是默默地期盼着这个好雨时节，因为这时候，会有灿烂的阳光，会有满目的百花争艳，会有香甜的冰激凌，这是个毕业的季节，当时不经世事的我们会殷切地期待学校那一大堆的活动，期待穿上绚丽的演出服或者礼仪服，站在大礼堂镁光灯下尽情挥洒我们的澎拜的激情。</p><p>百感交集，隔岸观火与身临其境的感觉竟是如此不同。从来没想过一场晚会送走的是我们自己的时候会是怎样的感情，毕业就真的意味着结束吗?倔强的我们不愿意承认，谢谢学弟学妹们慷慨的将这次的主题定为“我们在这里”。我知道，这可能是他们对我们这些过来人的尊敬和施舍。</p><p>没有为这场晚会排练、奔波，没有为班级、学生会、文学院出点力，还真有点不习惯，百般无奈中，用“工作忙”个万能的借口来搪塞自己，欺骗别人。其实自己心里明白，那只是在逃避，只是不愿面对繁华落幕后的萧条和落寞。大四了，大家各奔东西，想凑齐班上的人真的是难上加难，敏燕从越南回来，刚落地就匆匆回了学校，那么恋家的人也启程回来了，睿睿学姐也是从家赶来跟我们团圆。大家—如既往的寒暄、打趣、调侃对方，似乎一切又回到了当初的单纯美好。</p><p>看着舞台上活泼可爱的学弟学妹们，如同一群机灵的小精灵，清澈的眼神，稚嫩的肢体，轻快地步伐，用他们那热情洋溢的舞姿渲染着在场的每一个人，我知道，我不应该羡慕嫉妒他们，不应该顾自怜惜逝去的青春，不应该感叹夕阳无限好，曾经，我们也拥有过，曾经，我们也年轻过，曾经，我们也灿烂过。我深深地告诉自己，人生的每个阶段都是美的，年轻有年轻的活力，成熟也有成熟的魅力。多—份稳重、淡然、优雅，也是漫漫时光掠影遗留下的.珍贵赏赐。</p>'),(243,'2023-01-17 06:57:50','挫折路上，坚持常在心间','回头看看，你会不会发现，曾经的你在这里摔倒过;回头看看，你是否发现，一次次地重复着，却从没爬起过。而如今，让我们把视线转向前方，那一道道金色的弧线，是流星飞逝的痕迹，或是成功运行的轨道。今天的你，是否要扬帆起航，让幸福来敲门?清晨的太阳撒向大地，神奇的宇宙赋予它神奇的色彩，大自然沐浴着春光，世界因太阳的照射而精彩，林中百鸟啾啾，河水轻轻流淌，汇成清宁的山间小调。','upload/news_picture3.jpg','<p>回头看看，你会不会发现，曾经的你在这里摔倒过;回头看看，你是否发现，一次次地重复着，却从没爬起过。而如今，让我们把视线转向前方，那一道道金色的弧线，是流星飞逝的痕迹，或是成功运行的轨道。今天的你，是否要扬帆起航，让幸福来敲门?</p><p>清晨的太阳撒向大地，神奇的宇宙赋予它神奇的色彩，大自然沐浴着春光，世界因太阳的照射而精彩，林中百鸟啾啾，河水轻轻流淌，汇成清宁的山间小调。</p><p>是的，面对道途上那无情的嘲讽，面对步伐中那重复的摔跤，面对激流与硬石之间猛烈的碰撞，我们必须选择那富于阴雨，却最终见到彩虹的荆棘路。也许，经历了那暴风雨的洗礼，我们便会变得自信，幸福也随之而来。</p><p>司马迁屡遭羞辱，却依然在狱中撰写《史记》，作为一名史学家，不因王权而极度赞赏，也不因卑微而极度批判，然而他在坚持自己操守的同时，却依然要受统治阶级的阻碍，他似乎无权选择自己的本职。但是，他不顾于此，只是在面对道途的阻隔之时，他依然选择了走下去的信念。终于一部开山巨作《史记》诞生，为后人留下一份馈赠，也许在他完成毕生的杰作之时，他微微地笑了，没有什么比梦想实现更快乐的了......</p><p>	或许正如“长风破浪会有时，直挂云帆济沧海”一般，欣欣然地走向看似深渊的崎岖路，而在一番耕耘之后，便会发现这里另有一番天地。也许这就是困难与快乐的交融。</p><p>也许在形形色色的社会中，我们常能看到一份坚持，一份自信，但这里却还有一类人。这类人在暴风雨来临之际，只会闪躲，从未懂得这也是一种历炼，这何尝不是一份快乐。在阴暗的角落里，总是独自在哭，带着伤愁，看不到一点希望。</p><p>我们不能堕落于此，而要像海燕那般，在苍茫的大海上，高傲地飞翔，任何事物都无法阻挡，任何事都是幸福快乐的。</p>'),(244,'2023-01-17 06:57:50','挫折是另一个生命的开端','当遇到挫折或失败，你是看见失败还是看见机会?挫折是我们每个人成长的必经之路，它不是你想有就有，想没有就没有的。有句名言说的好，如果你想一生摆脱苦难，你就得是神或者是死尸。这句话形象地说明了挫折是伴随着人生的，是谁都逃不掉的。','upload/news_picture4.jpg','<p>当遇到挫折或失败，你是看见失败还是看见机会?</p><p>挫折是我们每个人成长的必经之路，它不是你想有就有，想没有就没有的。有句名言说的好，如果你想一生摆脱苦难，你就得是神或者是死尸。这句话形象地说明了挫折是伴随着人生的，是谁都逃不掉的。</p><p>人生在世，从古到今，不分天子平民，机遇虽有不同，但总不免有身陷困境或遭遇难题之处，这时候唯有通权达变，才能使人转危为安，甚至反败为胜。</p><p>大部分的人，一生当中，最痛苦的经验是失去所爱的人，其次是丢掉一份工作。其实，经得起考验的人，就算是被开除也不会惊慌，要学会面对。</p><p>	“塞翁失马，焉知非福。”人生的道路，并不是每一步都迈向成功，这就是追求的意义。我们还要认识到一点，挫折作为一种情绪状态和一种个人体验，各人的耐受性是大不相同的，有的人经历了一次次挫折，就能够坚忍不拔，百折不挠;有的人稍遇挫折便意志消沉，一蹶不振。所以，挫折感是一种主观感受，因为人的目的和需要不同，成功标准不同，所以同一种活动对于不同的人可能会造成不同的挫折感受。</p><p>凡事皆以平常心来看待，对于生命顺逆不要太执著。能够“破我执”是很高层的人生境界。</p><p>人事的艰难就是一种考验。就像—支剑要有磨刀来磨，剑才会利:一块璞玉要有粗石来磨，才会发出耀眼的光芒。我们能够做到的，只是如何减少、避免那些由于自身的原因所造成的挫折，而在遇到痛苦和挫折之后，则力求化解痛苦，争取幸福。我们要知道，痛苦和挫折是双重性的，它既是我们人生中难以完全避免的，也是我们在争取成功时，不可缺少的一种动力。因为我认为，推动我们奋斗的力量，不仅仅是对成功的渴望，还有为摆脱痛苦和挫折而进行的奋斗。</p>'),(245,'2023-01-17 06:57:50','你要去相信，没有到不了的明天','有梦想就去努力，因为在这一辈子里面，现在不去勇敢的努力，也许就再也没有机会了。你要去相信，一定要相信，没有到不了的明天。不要被命运打败，让自己变得更强大。不管你现在是一个人走在异乡的街道上始终没有找到一丝归属感，还是你在跟朋友们一起吃饭开心址笑着的时候闪过一丝落寞。','upload/news_picture5.jpg','<p>有梦想就去努力，因为在这一辈子里面，现在不去勇敢的努力，也许就再也没有机会了。你要去相信，一定要相信，没有到不了的明天。不要被命运打败，让自己变得更强大。</p><p>不管你现在是一个人走在异乡的街道上始终没有找到一丝归属感，还是你在跟朋友们一起吃饭开心址笑着的时候闪过一丝落寞。</p><p>	不管你现在是在图书馆里背着怎么也看不进去的英语单词，还是你现在迷茫地看不清未来的方向不知道要往哪走。</p><p>不管你现在是在努力着去实现梦想却没能拉近与梦想的距离，还是你已经慢慢地找不到自己的梦想了。</p><p>你都要去相信，没有到不了的明天。</p><p>	有的时候你的梦想太大，别人说你的梦想根本不可能实现;有的时候你的梦想又太小，又有人说你胸无大志;有的时候你对死党说着将来要去环游世界的梦想，却换来他的不屑一顾，于是你再也不提自己的梦想;有的时候你突然说起将来要开个小店的愿望，却发现你讲述的那个人，并没有听到你在说什么。</p><p>不过又能怎么样呢，未来始终是自己的，梦想始终是自己的，没有人会来帮你实现它。</p><p>也许很多时候我们只是需要朋友的一句鼓励，一句安慰，却也得不到。但是相信我，世界上还有很多人，只是想要和你说说话。</p><p>因为我们都一样。一样的被人说成固执，一样的在追逐他们眼里根本不在意的东西。</p><p>所以，又有什么关系呢，别人始终不是你、不能懂你的心情，你又何必多去解释呢。这个世界会来阻止你，困难也会接踵而至，其实真正关键的只有自己，有没有那个倔强。</p><p>这个世界上没有不带伤的人，真正能治愈自己的，只有自己。</p>'),(246,'2023-01-17 06:57:50','离开是一种痛苦，是一种勇气，但同样也是一个考验，是一个新的开端','无穷无尽是离愁，天涯海角遍寻思。当离别在即之时，当面对着相濡以沫兄弟般的朋友时，当面对着经历了四年的磨合而形成的真挚友谊之时，我内心激动无语，说一声再见，道一声珍重都很难出口。回想自己四年大学的风风雨雨，回想我们曾经共同经历的岁月流年，我感谢大家的相扶相依，感谢朋友们的莫大支持与帮助。虽然舍不得，但离别的脚步却不因我们的挚情而停滞。','upload/news_picture6.jpg','<p>无穷无尽是离愁，天涯海角遍寻思。当离别在即之时，当面对着相濡以沫兄弟般的朋友时，当面对着经历了四年的磨合而形成的真挚友谊之时，我内心激动无语，说一声再见，道一声珍重都很难出口。回想自己四年大学的风风雨雨，回想我们曾经共同经历的岁月流年，我感谢大家的相扶相依，感谢朋友们的莫大支持与帮助。虽然舍不得，但离别的脚步却不因我们的挚情而停滞。离别的确是一种痛苦，但同样也是我们走入社会，走向新环境、新领域的一个开端，希望大家在以后新的工作岗位上能够确定自己的新起点，坚持不懈，向着更新、更高的目标前进，因为人生最美好的东西永远都在最前方!</p><p>忆往昔峥嵘岁月，看今朝潮起潮落，望未来任重而道远。作为新时代的我们，就应在失败时，能拼搏奋起，去谱写人生的辉煌。在成功时，亦能居安思危，不沉湎于一时的荣耀、鲜花和掌声中，时时刻刻怀着一颗积极寻找自己新的奶酪的心，处变不惊、成败不渝，始终踏着自己坚实的步伐，从零开始，不断向前迈进，这样才能在这风起云涌、变幻莫测的社会大潮中成为真正的弄潮儿!</p>'),(247,'2023-01-17 06:57:50','Leave未必是一种痛苦','无穷无尽是离愁，天涯海角遍寻思。当离别在即之时，当面对着相濡以沫兄弟般的朋友时，当面对着经历了四年的磨合而形成的真挚友谊之时，我内心激动无语，说一声再见，道一声珍重都很难出口。回想自己四年大学的风风雨雨，回想我们曾经共同经历的岁月流年，我感谢大家的相扶相依，感谢朋友们的莫大支持与帮助。虽然舍不得，但离别的脚步却不因我们的挚情而停滞。','upload/news_picture7.jpg','<p>无穷无尽是离愁，天涯海角遍寻思。当离别在即之时，当面对着相濡以沫兄弟般的朋友时，当面对着经历了四年的磨合而形成的真挚友谊之时，我内心激动无语，说一声再见，道一声珍重都很难出口。回想自己四年大学的风风雨雨，回想我们曾经共同经历的岁月流年，我感谢大家的相扶相依，感谢朋友们的莫大支持与帮助。虽然舍不得，但离别的脚步却不因我们的挚情而停滞。离别的确是一种痛苦，但同样也是我们走入社会，走向新环境、新领域的一个开端，希望大家在以后新的工作岗位上能够确定自己的新起点，坚持不懈，向着更新、更高的目标前进，因为人生最美好的东西永远都在最前方!</p><p>忆往昔峥嵘岁月，看今朝潮起潮落，望未来任重而道远。作为新时代的我们，就应在失败时，能拼搏奋起，去谱写人生的辉煌。在成功时，亦能居安思危，不沉湎于一时的荣耀、鲜花和掌声中，时时刻刻怀着一颗积极寻找自己新的奶酪的心，处变不惊、成败不渝，始终踏着自己坚实的步伐，从零开始，不断向前迈进，这样才能在这风起云涌、变幻莫测的社会大潮中成为真正的弄潮儿!</p>'),(248,'2023-01-17 06:57:50','坚持才会成功','回头看看，你会不会发现，曾经的你在这里摔倒过;回头看看，你是否发现，一次次地重复着，却从没爬起过。而如今，让我们把视线转向前方，那一道道金色的弧线，是流星飞逝的痕迹，或是成功运行的轨道。今天的你，是否要扬帆起航，让幸福来敲门?清晨的太阳撒向大地，神奇的宇宙赋予它神奇的色彩，大自然沐浴着春光，世界因太阳的照射而精彩，林中百鸟啾啾，河水轻轻流淌，汇成清宁的山间小调。','upload/news_picture8.jpg','<p>回头看看，你会不会发现，曾经的你在这里摔倒过;回头看看，你是否发现，一次次地重复着，却从没爬起过。而如今，让我们把视线转向前方，那一道道金色的弧线，是流星飞逝的痕迹，或是成功运行的轨道。今天的你，是否要扬帆起航，让幸福来敲门?</p><p>清晨的太阳撒向大地，神奇的宇宙赋予它神奇的色彩，大自然沐浴着春光，世界因太阳的照射而精彩，林中百鸟啾啾，河水轻轻流淌，汇成清宁的山间小调。</p><p>是的，面对道途上那无情的嘲讽，面对步伐中那重复的摔跤，面对激流与硬石之间猛烈的碰撞，我们必须选择那富于阴雨，却最终见到彩虹的荆棘路。也许，经历了那暴风雨的洗礼，我们便会变得自信，幸福也随之而来。</p><p>司马迁屡遭羞辱，却依然在狱中撰写《史记》，作为一名史学家，不因王权而极度赞赏，也不因卑微而极度批判，然而他在坚持自己操守的同时，却依然要受统治阶级的阻碍，他似乎无权选择自己的本职。但是，他不顾于此，只是在面对道途的阻隔之时，他依然选择了走下去的信念。终于一部开山巨作《史记》诞生，为后人留下一份馈赠，也许在他完成毕生的杰作之时，他微微地笑了，没有什么比梦想实现更快乐的了......</p><p>	或许正如“长风破浪会有时，直挂云帆济沧海”一般，欣欣然地走向看似深渊的崎岖路，而在一番耕耘之后，便会发现这里另有一番天地。也许这就是困难与快乐的交融。</p><p>也许在形形色色的社会中，我们常能看到一份坚持，一份自信，但这里却还有一类人。这类人在暴风雨来临之际，只会闪躲，从未懂得这也是一种历炼，这何尝不是一份快乐。在阴暗的角落里，总是独自在哭，带着伤愁，看不到一点希望。</p><p>我们不能堕落于此，而要像海燕那般，在苍茫的大海上，高傲地飞翔，任何事物都无法阻挡，任何事都是幸福快乐的。</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) NOT NULL COMMENT '订单编号',
  `tablename` varchar(200) DEFAULT 'jianshenshangpin' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `picture` longtext COMMENT '商品图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` float NOT NULL DEFAULT '0' COMMENT '价格',
  `discountprice` float DEFAULT '0' COMMENT '折扣价格',
  `total` float NOT NULL DEFAULT '0' COMMENT '总价格',
  `discounttotal` float DEFAULT '0' COMMENT '折扣总价格',
  `type` int(11) DEFAULT '1' COMMENT '支付类型',
  `status` varchar(200) DEFAULT NULL COMMENT '状态',
  `address` varchar(200) DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) DEFAULT NULL COMMENT '收货人',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `logistics` longtext COMMENT '物流',
  `goodtype` varchar(200) DEFAULT NULL COMMENT '商品类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qicaiguihai`
--

DROP TABLE IF EXISTS `qicaiguihai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qicaiguihai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) DEFAULT NULL COMMENT '预约编号',
  `qicaibianhao` varchar(200) DEFAULT NULL COMMENT '器材编号',
  `qicaimingcheng` varchar(200) DEFAULT NULL COMMENT '器材名称',
  `qicaileixing` varchar(200) DEFAULT NULL COMMENT '器材类型',
  `shuliang` int(11) NOT NULL COMMENT '租借数量',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `zujiebeizhu` varchar(200) DEFAULT NULL COMMENT '租借备注',
  `zujieshijian` varchar(200) DEFAULT NULL COMMENT '租借时间',
  `guihaishijian` datetime DEFAULT NULL COMMENT '归还时间',
  `guihaibeizhu` varchar(200) DEFAULT NULL COMMENT '归还备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8 COMMENT='器材归还';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qicaiguihai`
--

LOCK TABLES `qicaiguihai` WRITE;
/*!40000 ALTER TABLE `qicaiguihai` DISABLE KEYS */;
INSERT INTO `qicaiguihai` VALUES (141,'2023-01-17 06:57:50','预约编号1','器材编号1','器材名称1','器材类型1',1,'账号1','姓名1','手机号码1','租借备注1','租借时间1','2023-01-17 14:57:50','归还备注1'),(142,'2023-01-17 06:57:50','预约编号2','器材编号2','器材名称2','器材类型2',2,'账号2','姓名2','手机号码2','租借备注2','租借时间2','2023-01-17 14:57:50','归还备注2'),(143,'2023-01-17 06:57:50','预约编号3','器材编号3','器材名称3','器材类型3',3,'账号3','姓名3','手机号码3','租借备注3','租借时间3','2023-01-17 14:57:50','归还备注3'),(144,'2023-01-17 06:57:50','预约编号4','器材编号4','器材名称4','器材类型4',4,'账号4','姓名4','手机号码4','租借备注4','租借时间4','2023-01-17 14:57:50','归还备注4'),(145,'2023-01-17 06:57:50','预约编号5','器材编号5','器材名称5','器材类型5',5,'账号5','姓名5','手机号码5','租借备注5','租借时间5','2023-01-17 14:57:50','归还备注5'),(146,'2023-01-17 06:57:50','预约编号6','器材编号6','器材名称6','器材类型6',6,'账号6','姓名6','手机号码6','租借备注6','租借时间6','2023-01-17 14:57:50','归还备注6'),(147,'2023-01-17 06:57:50','预约编号7','器材编号7','器材名称7','器材类型7',7,'账号7','姓名7','手机号码7','租借备注7','租借时间7','2023-01-17 14:57:50','归还备注7'),(148,'2023-01-17 06:57:50','预约编号8','器材编号8','器材名称8','器材类型8',8,'账号8','姓名8','手机号码8','租借备注8','租借时间8','2023-01-17 14:57:50','归还备注8');
/*!40000 ALTER TABLE `qicaiguihai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qicaileixing`
--

DROP TABLE IF EXISTS `qicaileixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qicaileixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qicaileixing` varchar(200) NOT NULL COMMENT '器材类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8 COMMENT='器材类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qicaileixing`
--

LOCK TABLES `qicaileixing` WRITE;
/*!40000 ALTER TABLE `qicaileixing` DISABLE KEYS */;
INSERT INTO `qicaileixing` VALUES (71,'2023-01-17 06:57:50','器材类型1'),(72,'2023-01-17 06:57:50','器材类型2'),(73,'2023-01-17 06:57:50','器材类型3'),(74,'2023-01-17 06:57:50','器材类型4'),(75,'2023-01-17 06:57:50','器材类型5'),(76,'2023-01-17 06:57:50','器材类型6'),(77,'2023-01-17 06:57:50','器材类型7'),(78,'2023-01-17 06:57:50','器材类型8');
/*!40000 ALTER TABLE `qicaileixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qicaipingfen`
--

DROP TABLE IF EXISTS `qicaipingfen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qicaipingfen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pingfenbianhao` varchar(200) DEFAULT NULL COMMENT '评分编号',
  `qicaimingcheng` varchar(200) DEFAULT NULL COMMENT '器材名称',
  `qicaileixing` varchar(200) DEFAULT NULL COMMENT '器材类型',
  `pingfen` varchar(200) NOT NULL COMMENT '评分',
  `jianyifankui` longtext COMMENT '建议反馈',
  `pingfenshijian` datetime DEFAULT NULL COMMENT '评分时间',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `pingfenbianhao` (`pingfenbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=189 DEFAULT CHARSET=utf8 COMMENT='器材评分';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qicaipingfen`
--

LOCK TABLES `qicaipingfen` WRITE;
/*!40000 ALTER TABLE `qicaipingfen` DISABLE KEYS */;
INSERT INTO `qicaipingfen` VALUES (181,'2023-01-17 06:57:50','1111111111','器材名称1','器材类型1','1','建议反馈1','2023-01-17 14:57:50','账号1','姓名1'),(182,'2023-01-17 06:57:50','2222222222','器材名称2','器材类型2','1','建议反馈2','2023-01-17 14:57:50','账号2','姓名2'),(183,'2023-01-17 06:57:50','3333333333','器材名称3','器材类型3','1','建议反馈3','2023-01-17 14:57:50','账号3','姓名3'),(184,'2023-01-17 06:57:50','4444444444','器材名称4','器材类型4','1','建议反馈4','2023-01-17 14:57:50','账号4','姓名4'),(185,'2023-01-17 06:57:50','5555555555','器材名称5','器材类型5','1','建议反馈5','2023-01-17 14:57:50','账号5','姓名5'),(186,'2023-01-17 06:57:50','6666666666','器材名称6','器材类型6','1','建议反馈6','2023-01-17 14:57:50','账号6','姓名6'),(187,'2023-01-17 06:57:50','7777777777','器材名称7','器材类型7','1','建议反馈7','2023-01-17 14:57:50','账号7','姓名7'),(188,'2023-01-17 06:57:50','8888888888','器材名称8','器材类型8','1','建议反馈8','2023-01-17 14:57:50','账号8','姓名8');
/*!40000 ALTER TABLE `qicaipingfen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qicaizujie`
--

DROP TABLE IF EXISTS `qicaizujie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qicaizujie` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) DEFAULT NULL COMMENT '预约编号',
  `qicaibianhao` varchar(200) DEFAULT NULL COMMENT '器材编号',
  `qicaimingcheng` varchar(200) DEFAULT NULL COMMENT '器材名称',
  `qicaileixing` varchar(200) DEFAULT NULL COMMENT '器材类型',
  `shuliang` int(11) NOT NULL COMMENT '租借数量',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `zujiebeizhu` varchar(200) DEFAULT NULL COMMENT '租借备注',
  `zujieshijian` datetime DEFAULT NULL COMMENT '租借时间',
  `sfsh` varchar(200) DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yuyuebianhao` (`yuyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=139 DEFAULT CHARSET=utf8 COMMENT='器材租借';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qicaizujie`
--

LOCK TABLES `qicaizujie` WRITE;
/*!40000 ALTER TABLE `qicaizujie` DISABLE KEYS */;
INSERT INTO `qicaizujie` VALUES (131,'2023-01-17 06:57:50','1111111111','器材编号1','器材名称1','器材类型1',1,'账号1','姓名1','手机号码1','租借备注1','2023-01-17 14:57:50','是',''),(132,'2023-01-17 06:57:50','2222222222','器材编号2','器材名称2','器材类型2',2,'账号2','姓名2','手机号码2','租借备注2','2023-01-17 14:57:50','是',''),(133,'2023-01-17 06:57:50','3333333333','器材编号3','器材名称3','器材类型3',3,'账号3','姓名3','手机号码3','租借备注3','2023-01-17 14:57:50','是',''),(134,'2023-01-17 06:57:50','4444444444','器材编号4','器材名称4','器材类型4',4,'账号4','姓名4','手机号码4','租借备注4','2023-01-17 14:57:50','是',''),(135,'2023-01-17 06:57:50','5555555555','器材编号5','器材名称5','器材类型5',5,'账号5','姓名5','手机号码5','租借备注5','2023-01-17 14:57:50','是',''),(136,'2023-01-17 06:57:50','6666666666','器材编号6','器材名称6','器材类型6',6,'账号6','姓名6','手机号码6','租借备注6','2023-01-17 14:57:50','是',''),(137,'2023-01-17 06:57:50','7777777777','器材编号7','器材名称7','器材类型7',7,'账号7','姓名7','手机号码7','租借备注7','2023-01-17 14:57:50','是',''),(138,'2023-01-17 06:57:50','8888888888','器材编号8','器材名称8','器材类型8',8,'账号8','姓名8','手机号码8','租借备注8','2023-01-17 14:57:50','是','');
/*!40000 ALTER TABLE `qicaizujie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangpinzhonglei`
--

DROP TABLE IF EXISTS `shangpinzhonglei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangpinzhonglei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinzhonglei` varchar(200) NOT NULL COMMENT '商品种类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8 COMMENT='商品种类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangpinzhonglei`
--

LOCK TABLES `shangpinzhonglei` WRITE;
/*!40000 ALTER TABLE `shangpinzhonglei` DISABLE KEYS */;
INSERT INTO `shangpinzhonglei` VALUES (91,'2023-01-17 06:57:50','商品种类1'),(92,'2023-01-17 06:57:50','商品种类2'),(93,'2023-01-17 06:57:50','商品种类3'),(94,'2023-01-17 06:57:50','商品种类4'),(95,'2023-01-17 06:57:50','商品种类5'),(96,'2023-01-17 06:57:50','商品种类6'),(97,'2023-01-17 06:57:50','商品种类7'),(98,'2023-01-17 06:57:50','商品种类8');
/*!40000 ALTER TABLE `shangpinzhonglei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT '1' COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemintro`
--

DROP TABLE IF EXISTS `systemintro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `subtitle` varchar(200) DEFAULT NULL COMMENT '副标题',
  `content` longtext NOT NULL COMMENT '内容',
  `picture1` longtext COMMENT '图片1',
  `picture2` longtext COMMENT '图片2',
  `picture3` longtext COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='关于我们';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemintro`
--

LOCK TABLES `systemintro` WRITE;
/*!40000 ALTER TABLE `systemintro` DISABLE KEYS */;
INSERT INTO `systemintro` VALUES (1,'2023-01-17 06:57:50','系统简介','SYSTEM INTRODUCTION','当遇到挫折或失败，你是看见失败还是看见机会?挫折是我们每个人成长的必经之路，它不是你想有就有，想没有就没有的。有句名言说的好，如果你想一生摆脱苦难，你就得是神或者是死尸。这句话形象地说明了挫折是伴随着人生的，是谁都逃不掉的。人生在世，从古到今，不分天子平民，机遇虽有不同，但总不免有身陷困境或遭遇难题之处，这时候唯有通权达变，才能使人转危为安，甚至反败为胜。大部分的人，一生当中，最痛苦的经验是失去所爱的人，其次是丢掉一份工作。其实，经得起考验的人，就算是被开除也不会惊慌，要学会面对。','upload/systemintro_picture1.jpg','upload/systemintro_picture2.jpg','upload/systemintro_picture3.jpg');
/*!40000 ALTER TABLE `systemintro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','管理员','2023-01-17 06:57:50');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) NOT NULL COMMENT '账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xingming` varchar(200) NOT NULL COMMENT '姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `youxiang` varchar(200) DEFAULT NULL COMMENT '邮箱',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `touxiang` longtext COMMENT '头像',
  `money` float DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2023-01-17 06:57:50','账号1','123456','姓名1','男','773890001@qq.com','13823888881','upload/yonghu_touxiang1.jpg',200),(12,'2023-01-17 06:57:50','账号2','123456','姓名2','男','773890002@qq.com','13823888882','upload/yonghu_touxiang2.jpg',200),(13,'2023-01-17 06:57:50','账号3','123456','姓名3','男','773890003@qq.com','13823888883','upload/yonghu_touxiang3.jpg',200),(14,'2023-01-17 06:57:50','账号4','123456','姓名4','男','773890004@qq.com','13823888884','upload/yonghu_touxiang4.jpg',200),(15,'2023-01-17 06:57:50','账号5','123456','姓名5','男','773890005@qq.com','13823888885','upload/yonghu_touxiang5.jpg',200),(16,'2023-01-17 06:57:50','账号6','123456','姓名6','男','773890006@qq.com','13823888886','upload/yonghu_touxiang6.jpg',200),(17,'2023-01-17 06:57:50','账号7','123456','姓名7','男','773890007@qq.com','13823888887','upload/yonghu_touxiang7.jpg',200),(18,'2023-01-17 06:57:50','账号8','123456','姓名8','男','773890008@qq.com','13823888888','upload/yonghu_touxiang8.jpg',200);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuyuequxiao`
--

DROP TABLE IF EXISTS `yuyuequxiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuyuequxiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) DEFAULT NULL COMMENT '预约编号',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `changdimingcheng` varchar(200) NOT NULL COMMENT '场地名称',
  `changdidizhi` varchar(200) DEFAULT NULL COMMENT '场地地址',
  `yuyueshijian` varchar(200) NOT NULL COMMENT '预约时间',
  `yuyuebeizhu` varchar(200) DEFAULT NULL COMMENT '预约备注',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `quxiaoyuanyin` longtext COMMENT '取消原因',
  `quxiaoshijian` datetime DEFAULT NULL COMMENT '取消时间',
  `sfsh` varchar(200) DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COMMENT '审核回复',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8 COMMENT='预约取消';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuyuequxiao`
--

LOCK TABLES `yuyuequxiao` WRITE;
/*!40000 ALTER TABLE `yuyuequxiao` DISABLE KEYS */;
INSERT INTO `yuyuequxiao` VALUES (151,'2023-01-17 06:57:50','预约编号1','教练账号1','教练姓名1','场地名称1','场地地址1','预约时间1','预约备注1','账号1','姓名1','手机号码1','取消原因1','2023-01-17 14:57:50','是',''),(152,'2023-01-17 06:57:50','预约编号2','教练账号2','教练姓名2','场地名称2','场地地址2','预约时间2','预约备注2','账号2','姓名2','手机号码2','取消原因2','2023-01-17 14:57:50','是',''),(153,'2023-01-17 06:57:50','预约编号3','教练账号3','教练姓名3','场地名称3','场地地址3','预约时间3','预约备注3','账号3','姓名3','手机号码3','取消原因3','2023-01-17 14:57:50','是',''),(154,'2023-01-17 06:57:50','预约编号4','教练账号4','教练姓名4','场地名称4','场地地址4','预约时间4','预约备注4','账号4','姓名4','手机号码4','取消原因4','2023-01-17 14:57:50','是',''),(155,'2023-01-17 06:57:50','预约编号5','教练账号5','教练姓名5','场地名称5','场地地址5','预约时间5','预约备注5','账号5','姓名5','手机号码5','取消原因5','2023-01-17 14:57:50','是',''),(156,'2023-01-17 06:57:50','预约编号6','教练账号6','教练姓名6','场地名称6','场地地址6','预约时间6','预约备注6','账号6','姓名6','手机号码6','取消原因6','2023-01-17 14:57:50','是',''),(157,'2023-01-17 06:57:50','预约编号7','教练账号7','教练姓名7','场地名称7','场地地址7','预约时间7','预约备注7','账号7','姓名7','手机号码7','取消原因7','2023-01-17 14:57:50','是',''),(158,'2023-01-17 06:57:50','预约编号8','教练账号8','教练姓名8','场地名称8','场地地址8','预约时间8','预约备注8','账号8','姓名8','手机号码8','取消原因8','2023-01-17 14:57:50','是','');
/*!40000 ALTER TABLE `yuyuequxiao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-01-18  0:19:48
