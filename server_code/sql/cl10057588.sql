-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl10057588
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
-- Current Database: `cl10057588`
--

/*!40000 DROP DATABASE IF EXISTS `cl10057588`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl10057588` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl10057588`;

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
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dianliangxinxi`
--

DROP TABLE IF EXISTS `dianliangxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dianliangxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianwangbianhao` varchar(200) NOT NULL COMMENT '电网编号',
  `dianwangmingcheng` varchar(200) DEFAULT NULL COMMENT '电网名称',
  `fengmian` longtext COMMENT '封面',
  `shurugonglv` int(11) DEFAULT NULL COMMENT '输入功率',
  `shuchugonglv` int(11) DEFAULT NULL COMMENT '输出功率',
  `dianliangjiage` double DEFAULT NULL COMMENT '多少元/度',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dianwangbianhao` (`dianwangbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='电量信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dianliangxinxi`
--

LOCK TABLES `dianliangxinxi` WRITE;
/*!40000 ALTER TABLE `dianliangxinxi` DISABLE KEYS */;
INSERT INTO `dianliangxinxi` VALUES (101,'2024-01-30 06:27:09','1111111111','电网名称1','file/dianliangxinxiFengmian1.jpg,file/dianliangxinxiFengmian2.jpg,file/dianliangxinxiFengmian3.jpg',1,1,1),(102,'2024-01-30 06:27:09','2222222222','电网名称2','file/dianliangxinxiFengmian2.jpg,file/dianliangxinxiFengmian3.jpg,file/dianliangxinxiFengmian4.jpg',2,2,2),(103,'2024-01-30 06:27:09','3333333333','电网名称3','file/dianliangxinxiFengmian3.jpg,file/dianliangxinxiFengmian4.jpg,file/dianliangxinxiFengmian5.jpg',3,3,3),(104,'2024-01-30 06:27:09','4444444444','电网名称4','file/dianliangxinxiFengmian4.jpg,file/dianliangxinxiFengmian5.jpg,file/dianliangxinxiFengmian6.jpg',4,4,4),(105,'2024-01-30 06:27:09','5555555555','电网名称5','file/dianliangxinxiFengmian5.jpg,file/dianliangxinxiFengmian6.jpg,file/dianliangxinxiFengmian7.jpg',5,5,5),(106,'2024-01-30 06:27:09','6666666666','电网名称6','file/dianliangxinxiFengmian6.jpg,file/dianliangxinxiFengmian7.jpg,file/dianliangxinxiFengmian8.jpg',6,6,6);
/*!40000 ALTER TABLE `dianliangxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guzhangweixiu`
--

DROP TABLE IF EXISTS `guzhangweixiu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guzhangweixiu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `dianya` varchar(200) DEFAULT NULL COMMENT '电压',
  `dianliu` varchar(200) DEFAULT NULL COMMENT '电流',
  `gonglv` varchar(200) DEFAULT NULL COMMENT '功率',
  `pinlv` varchar(200) DEFAULT NULL COMMENT '频率',
  `jienengjianpai` varchar(200) DEFAULT NULL COMMENT '节能减排',
  `dianlixiaohao` varchar(200) DEFAULT NULL COMMENT '电力消耗',
  `caijileixing` varchar(200) DEFAULT NULL COMMENT '采集类型',
  `yunxingzhuangtai` varchar(200) DEFAULT NULL COMMENT '运行状态',
  `wendu` varchar(200) DEFAULT NULL COMMENT '温度',
  `shidu` varchar(200) DEFAULT NULL COMMENT '湿度',
  `zhenduanjieguo` longtext COMMENT '诊断结果',
  `yujingwenti` longtext COMMENT '预警问题',
  `renyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '人员账号',
  `renyuanxingming` varchar(200) DEFAULT NULL COMMENT '人员姓名',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  `weixiuneirong` longtext COMMENT '维修内容',
  `weixiujieguo` varchar(200) DEFAULT NULL COMMENT '维修结果',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='故障维修';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guzhangweixiu`
--

LOCK TABLES `guzhangweixiu` WRITE;
/*!40000 ALTER TABLE `guzhangweixiu` DISABLE KEYS */;
INSERT INTO `guzhangweixiu` VALUES (91,'2024-01-30 06:27:09','设备名称1','设备位置1','电压1','电流1','功率1','频率1','节能减排1','电力消耗1','采集类型1','运行状态1','温度1','湿度1','诊断结果1','预警问题1','人员账号1','人员姓名1','2024-01-30 14:27:09','维修内容1','已解决'),(92,'2024-01-30 06:27:09','设备名称2','设备位置2','电压2','电流2','功率2','频率2','节能减排2','电力消耗2','采集类型2','运行状态2','温度2','湿度2','诊断结果2','预警问题2','人员账号2','人员姓名2','2024-01-30 14:27:09','维修内容2','已解决'),(93,'2024-01-30 06:27:09','设备名称3','设备位置3','电压3','电流3','功率3','频率3','节能减排3','电力消耗3','采集类型3','运行状态3','温度3','湿度3','诊断结果3','预警问题3','人员账号3','人员姓名3','2024-01-30 14:27:09','维修内容3','已解决'),(94,'2024-01-30 06:27:09','设备名称4','设备位置4','电压4','电流4','功率4','频率4','节能减排4','电力消耗4','采集类型4','运行状态4','温度4','湿度4','诊断结果4','预警问题4','人员账号4','人员姓名4','2024-01-30 14:27:09','维修内容4','已解决'),(95,'2024-01-30 06:27:09','设备名称5','设备位置5','电压5','电流5','功率5','频率5','节能减排5','电力消耗5','采集类型5','运行状态5','温度5','湿度5','诊断结果5','预警问题5','人员账号5','人员姓名5','2024-01-30 14:27:09','维修内容5','已解决'),(96,'2024-01-30 06:27:09','设备名称6','设备位置6','电压6','电流6','功率6','频率6','节能减排6','电力消耗6','采集类型6','运行状态6','温度6','湿度6','诊断结果6','预警问题6','人员账号6','人员姓名6','2024-01-30 14:27:09','维修内容6','已解决');
/*!40000 ALTER TABLE `guzhangweixiu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guzhangyujing`
--

DROP TABLE IF EXISTS `guzhangyujing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guzhangyujing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `dianya` varchar(200) DEFAULT NULL COMMENT '电压',
  `dianliu` varchar(200) DEFAULT NULL COMMENT '电流',
  `gonglv` varchar(200) DEFAULT NULL COMMENT '功率',
  `pinlv` varchar(200) DEFAULT NULL COMMENT '频率',
  `jienengjianpai` varchar(200) DEFAULT NULL COMMENT '节能减排',
  `dianlixiaohao` varchar(200) DEFAULT NULL COMMENT '电力消耗',
  `caijileixing` varchar(200) DEFAULT NULL COMMENT '采集类型',
  `wendu` varchar(200) DEFAULT NULL COMMENT '温度',
  `shidu` varchar(200) DEFAULT NULL COMMENT '湿度',
  `zhenduanjieguo` longtext COMMENT '诊断结果',
  `yujingwenti` longtext COMMENT '预警问题',
  `renyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '人员账号',
  `renyuanxingming` varchar(200) DEFAULT NULL COMMENT '人员姓名',
  `yujingshijian` datetime DEFAULT NULL COMMENT '预警时间',
  `yunxingzhuangtai` varchar(200) DEFAULT NULL COMMENT '运行状态',
  `luxianzhuangtai` varchar(200) DEFAULT NULL COMMENT '路线状态',
  `dianlifuhe` varchar(200) DEFAULT NULL COMMENT '电力负荷',
  `biandianzhanzhuangtai` varchar(200) DEFAULT NULL COMMENT '变电站状态',
  `fadianjiyunxing` varchar(200) DEFAULT NULL COMMENT '发电机运行',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='故障预警';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guzhangyujing`
--

LOCK TABLES `guzhangyujing` WRITE;
/*!40000 ALTER TABLE `guzhangyujing` DISABLE KEYS */;
INSERT INTO `guzhangyujing` VALUES (81,'2024-01-30 06:27:09','设备名称1','设备位置1','电压1','电流1','功率1','频率1','节能减排1','电力消耗1','采集类型1','温度1','湿度1','诊断结果1','预警问题1','人员账号1','人员姓名1','2024-01-30 14:27:09','运行状态1','路线状态1','电力负荷1','变电站状态1','发电机运行1'),(82,'2024-01-30 06:27:09','设备名称2','设备位置2','电压2','电流2','功率2','频率2','节能减排2','电力消耗2','采集类型2','温度2','湿度2','诊断结果2','预警问题2','人员账号2','人员姓名2','2024-01-30 14:27:09','运行状态2','路线状态2','电力负荷2','变电站状态2','发电机运行2'),(83,'2024-01-30 06:27:09','设备名称3','设备位置3','电压3','电流3','功率3','频率3','节能减排3','电力消耗3','采集类型3','温度3','湿度3','诊断结果3','预警问题3','人员账号3','人员姓名3','2024-01-30 14:27:09','运行状态3','路线状态3','电力负荷3','变电站状态3','发电机运行3'),(84,'2024-01-30 06:27:09','设备名称4','设备位置4','电压4','电流4','功率4','频率4','节能减排4','电力消耗4','采集类型4','温度4','湿度4','诊断结果4','预警问题4','人员账号4','人员姓名4','2024-01-30 14:27:09','运行状态4','路线状态4','电力负荷4','变电站状态4','发电机运行4'),(85,'2024-01-30 06:27:09','设备名称5','设备位置5','电压5','电流5','功率5','频率5','节能减排5','电力消耗5','采集类型5','温度5','湿度5','诊断结果5','预警问题5','人员账号5','人员姓名5','2024-01-30 14:27:09','运行状态5','路线状态5','电力负荷5','变电站状态5','发电机运行5'),(86,'2024-01-30 06:27:09','设备名称6','设备位置6','电压6','电流6','功率6','频率6','节能减排6','电力消耗6','采集类型6','温度6','湿度6','诊断结果6','预警问题6','人员账号6','人员姓名6','2024-01-30 14:27:09','运行状态6','路线状态6','电力负荷6','变电站状态6','发电机运行6');
/*!40000 ALTER TABLE `guzhangyujing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guzhangzhenduan`
--

DROP TABLE IF EXISTS `guzhangzhenduan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guzhangzhenduan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `dianya` double DEFAULT NULL COMMENT '电压',
  `dianliu` double DEFAULT NULL COMMENT '电流',
  `gonglv` double DEFAULT NULL COMMENT '功率',
  `pinlv` varchar(200) DEFAULT NULL COMMENT '频率',
  `jienengjianpai` varchar(200) DEFAULT NULL COMMENT '节能减排',
  `dianlixiaohao` varchar(200) DEFAULT NULL COMMENT '电力消耗',
  `caijileixing` varchar(200) DEFAULT NULL COMMENT '采集类型',
  `yunxingzhuangtai` varchar(200) DEFAULT NULL COMMENT '运行状态',
  `wendu` varchar(200) DEFAULT NULL COMMENT '温度',
  `shidu` varchar(200) DEFAULT NULL COMMENT '湿度',
  `zhenduanjieguo` longtext COMMENT '诊断结果',
  `luxianzhuangtai` varchar(200) DEFAULT NULL COMMENT '路线状态',
  `dianlifuhe` varchar(200) DEFAULT NULL COMMENT '电力负荷',
  `biandianzhanzhuangtai` varchar(200) DEFAULT NULL COMMENT '变电站状态',
  `fadianjiyunxing` varchar(200) DEFAULT NULL COMMENT '发电机运行',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='故障诊断';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guzhangzhenduan`
--

LOCK TABLES `guzhangzhenduan` WRITE;
/*!40000 ALTER TABLE `guzhangzhenduan` DISABLE KEYS */;
INSERT INTO `guzhangzhenduan` VALUES (71,'2024-01-30 06:27:09','设备名称1','设备位置1',1,1,1,'频率1','节能减排1','电力消耗1','采集类型1','正常','温度1','湿度1','诊断结果1','正常','正常','正常','正常'),(72,'2024-01-30 06:27:09','设备名称2','设备位置2',2,2,2,'频率2','节能减排2','电力消耗2','采集类型2','正常','温度2','湿度2','诊断结果2','正常','正常','正常','正常'),(73,'2024-01-30 06:27:09','设备名称3','设备位置3',3,3,3,'频率3','节能减排3','电力消耗3','采集类型3','正常','温度3','湿度3','诊断结果3','正常','正常','正常','正常'),(74,'2024-01-30 06:27:09','设备名称4','设备位置4',4,4,4,'频率4','节能减排4','电力消耗4','采集类型4','正常','温度4','湿度4','诊断结果4','正常','正常','正常','正常'),(75,'2024-01-30 06:27:09','设备名称5','设备位置5',5,5,5,'频率5','节能减排5','电力消耗5','采集类型5','正常','温度5','湿度5','诊断结果5','正常','正常','正常','正常'),(76,'2024-01-30 06:27:09','设备名称6','设备位置6',6,6,6,'频率6','节能减排6','电力消耗6','采集类型6','正常','温度6','湿度6','诊断结果6','正常','正常','正常','正常');
/*!40000 ALTER TABLE `guzhangzhenduan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-01-30 06:27:09','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"诊断\"],\"menu\":\"数据监测\",\"menuJump\":\"列表\",\"tableName\":\"shujujiance\"},{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"电压统计\",\"电流统计\",\"功率统计\",\"预警\"],\"menu\":\"故障诊断\",\"menuJump\":\"列表\",\"tableName\":\"guzhangzhenduan\"},{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"故障预警\",\"menuJump\":\"列表\",\"tableName\":\"guzhangyujing\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"数据采集\",\"menuJump\":\"列表\",\"tableName\":\"shujucaiji\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"删除\",\"查看\"],\"menu\":\"故障维修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangweixiu\"}],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"电量信息\",\"menuJump\":\"列表\",\"tableName\":\"dianliangxinxi\"},{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\",\"用户购电分析统计\"],\"menu\":\"用电购买\",\"menuJump\":\"列表\",\"tableName\":\"yongdiangoumai\"}],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"运维人员\",\"menuJump\":\"列表\",\"tableName\":\"yunweirenyuan\"}],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common49\",\"menu\":\"管理员管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"分区用电统计\",\"工地用电统计\",\"设备用电统计\",\"高峰用电统计\",\"用电总量统计\",\"首页总数\",\"首页统计\"],\"menu\":\"用电统计\",\"menuJump\":\"列表\",\"tableName\":\"yongdiantongji\"}],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计管理\",\"unicode\":\"&#xee09;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"诊断\"],\"fontClass\":\"icon-common14\",\"menu\":\"数据监测\",\"menuJump\":\"列表\",\"tableName\":\"shujujiance\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"电压统计\",\"电流统计\",\"功率统计\",\"预警\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障诊断\",\"menuJump\":\"列表\",\"tableName\":\"guzhangzhenduan\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障预警\",\"menuJump\":\"列表\",\"tableName\":\"guzhangyujing\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集\",\"menuJump\":\"列表\",\"tableName\":\"shujucaiji\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"删除\",\"查看\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障维修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangweixiu\",\"unicode\":\"&#xedfb;\"}],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-user4\",\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\",\"unicode\":\"&#xef9a;\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息\",\"menuJump\":\"列表\",\"tableName\":\"dianliangxinxi\",\"unicode\":\"&#xee07;\"},{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\",\"用户购电分析统计\"],\"fontClass\":\"icon-common24\",\"menu\":\"用电购买\",\"menuJump\":\"列表\",\"tableName\":\"yongdiangoumai\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员\",\"menuJump\":\"列表\",\"tableName\":\"yunweirenyuan\",\"unicode\":\"&#xef98;\"}],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common49\",\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\",\"unicode\":\"&#xef79;\"},{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common49\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xef79;\"}],\"fontClass\":\"icon-common49\",\"menu\":\"管理员管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"分区用电统计\",\"工地用电统计\",\"设备用电统计\",\"高峰用电统计\",\"用电总量统计\",\"首页总数\",\"首页统计\"],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计\",\"menuJump\":\"列表\",\"tableName\":\"yongdiantongji\",\"unicode\":\"&#xee09;\"}],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计管理\",\"unicode\":\"&#xee09;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"查看\",\"支付\"],\"menu\":\"用电购买\",\"menuJump\":\"列表\",\"tableName\":\"yongdiangoumai\"}],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息管理\",\"unicode\":\"&#xee07;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"诊断\"],\"fontClass\":\"icon-common14\",\"menu\":\"数据监测\",\"menuJump\":\"列表\",\"tableName\":\"shujujiance\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"电压统计\",\"电流统计\",\"功率统计\",\"预警\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障诊断\",\"menuJump\":\"列表\",\"tableName\":\"guzhangzhenduan\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障预警\",\"menuJump\":\"列表\",\"tableName\":\"guzhangyujing\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集\",\"menuJump\":\"列表\",\"tableName\":\"shujucaiji\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"删除\",\"查看\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障维修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangweixiu\",\"unicode\":\"&#xedfb;\"}],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-user4\",\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\",\"unicode\":\"&#xef9a;\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息\",\"menuJump\":\"列表\",\"tableName\":\"dianliangxinxi\",\"unicode\":\"&#xee07;\"},{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\",\"用户购电分析统计\"],\"fontClass\":\"icon-common24\",\"menu\":\"用电购买\",\"menuJump\":\"列表\",\"tableName\":\"yongdiangoumai\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员\",\"menuJump\":\"列表\",\"tableName\":\"yunweirenyuan\",\"unicode\":\"&#xef98;\"}],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common49\",\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\",\"unicode\":\"&#xef79;\"},{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common49\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xef79;\"}],\"fontClass\":\"icon-common49\",\"menu\":\"管理员管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"分区用电统计\",\"工地用电统计\",\"设备用电统计\",\"高峰用电统计\",\"用电总量统计\",\"首页总数\",\"首页统计\"],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计\",\"menuJump\":\"列表\",\"tableName\":\"yongdiantongji\",\"unicode\":\"&#xee09;\"}],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计管理\",\"unicode\":\"&#xee09;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"查看\",\"维修\"],\"menu\":\"故障预警\",\"menuJump\":\"列表\",\"tableName\":\"guzhangyujing\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"故障维修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangweixiu\"}],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集管理\",\"unicode\":\"&#xedfb;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"诊断\"],\"fontClass\":\"icon-common14\",\"menu\":\"数据监测\",\"menuJump\":\"列表\",\"tableName\":\"shujujiance\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"电压统计\",\"电流统计\",\"功率统计\",\"预警\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障诊断\",\"menuJump\":\"列表\",\"tableName\":\"guzhangzhenduan\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障预警\",\"menuJump\":\"列表\",\"tableName\":\"guzhangyujing\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集\",\"menuJump\":\"列表\",\"tableName\":\"shujucaiji\",\"unicode\":\"&#xedfb;\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"删除\",\"查看\"],\"fontClass\":\"icon-common14\",\"menu\":\"故障维修\",\"menuJump\":\"列表\",\"tableName\":\"guzhangweixiu\",\"unicode\":\"&#xedfb;\"}],\"fontClass\":\"icon-common14\",\"menu\":\"数据采集管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-user4\",\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\",\"unicode\":\"&#xef9a;\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息\",\"menuJump\":\"列表\",\"tableName\":\"dianliangxinxi\",\"unicode\":\"&#xee07;\"},{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\",\"用户购电分析统计\"],\"fontClass\":\"icon-common24\",\"menu\":\"用电购买\",\"menuJump\":\"列表\",\"tableName\":\"yongdiangoumai\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"电量信息管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员\",\"menuJump\":\"列表\",\"tableName\":\"yunweirenyuan\",\"unicode\":\"&#xef98;\"}],\"fontClass\":\"icon-user2\",\"menu\":\"运维人员管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common49\",\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\",\"unicode\":\"&#xef79;\"},{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common49\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xef79;\"}],\"fontClass\":\"icon-common49\",\"menu\":\"管理员管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"分区用电统计\",\"工地用电统计\",\"设备用电统计\",\"高峰用电统计\",\"用电总量统计\",\"首页总数\",\"首页统计\"],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计\",\"menuJump\":\"列表\",\"tableName\":\"yongdiantongji\",\"unicode\":\"&#xee09;\"}],\"fontClass\":\"icon-common25\",\"menu\":\"用电统计管理\",\"unicode\":\"&#xee09;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"运维人员\",\"tableName\":\"yunweirenyuan\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (121,'2024-01-30 06:27:09','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(122,'2024-01-30 06:27:09','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(123,'2024-01-30 06:27:09','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(124,'2024-01-30 06:27:09','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(125,'2024-01-30 06:27:09','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(126,'2024-01-30 06:27:09','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shujucaiji`
--

DROP TABLE IF EXISTS `shujucaiji`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shujucaiji` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `tupian` longtext COMMENT '图片',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `dianya` varchar(200) DEFAULT NULL COMMENT '电压',
  `dianliu` varchar(200) DEFAULT NULL COMMENT '电流',
  `gonglv` varchar(200) DEFAULT NULL COMMENT '功率',
  `pinlv` varchar(200) DEFAULT NULL COMMENT '频率',
  `jienengjianpai` varchar(200) DEFAULT NULL COMMENT '节能减排',
  `dianlixiaohao` varchar(200) DEFAULT NULL COMMENT '电力消耗',
  `caijileixing` varchar(200) DEFAULT NULL COMMENT '采集类型',
  `yunxingzhuangtai` varchar(200) DEFAULT NULL COMMENT '运行状态',
  `wendu` varchar(200) DEFAULT NULL COMMENT '温度',
  `shidu` varchar(200) DEFAULT NULL COMMENT '湿度',
  `caijishijian` datetime DEFAULT NULL COMMENT '采集时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='数据采集';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shujucaiji`
--

LOCK TABLES `shujucaiji` WRITE;
/*!40000 ALTER TABLE `shujucaiji` DISABLE KEYS */;
INSERT INTO `shujucaiji` VALUES (51,'2024-01-30 06:27:09','设备名称1','file/shujucaijiTupian1.jpg,file/shujucaijiTupian2.jpg,file/shujucaijiTupian3.jpg','设备位置1','电压1','电流1','功率1','频率1','节能减排1','电力消耗1','智能采集','运行状态1','温度1','湿度1','2024-01-30 14:27:09'),(52,'2024-01-30 06:27:09','设备名称2','file/shujucaijiTupian2.jpg,file/shujucaijiTupian3.jpg,file/shujucaijiTupian4.jpg','设备位置2','电压2','电流2','功率2','频率2','节能减排2','电力消耗2','智能采集','运行状态2','温度2','湿度2','2024-01-30 14:27:09'),(53,'2024-01-30 06:27:09','设备名称3','file/shujucaijiTupian3.jpg,file/shujucaijiTupian4.jpg,file/shujucaijiTupian5.jpg','设备位置3','电压3','电流3','功率3','频率3','节能减排3','电力消耗3','智能采集','运行状态3','温度3','湿度3','2024-01-30 14:27:09'),(54,'2024-01-30 06:27:09','设备名称4','file/shujucaijiTupian4.jpg,file/shujucaijiTupian5.jpg,file/shujucaijiTupian6.jpg','设备位置4','电压4','电流4','功率4','频率4','节能减排4','电力消耗4','智能采集','运行状态4','温度4','湿度4','2024-01-30 14:27:09'),(55,'2024-01-30 06:27:09','设备名称5','file/shujucaijiTupian5.jpg,file/shujucaijiTupian6.jpg,file/shujucaijiTupian7.jpg','设备位置5','电压5','电流5','功率5','频率5','节能减排5','电力消耗5','智能采集','运行状态5','温度5','湿度5','2024-01-30 14:27:09'),(56,'2024-01-30 06:27:09','设备名称6','file/shujucaijiTupian6.jpg,file/shujucaijiTupian7.jpg,file/shujucaijiTupian8.jpg','设备位置6','电压6','电流6','功率6','频率6','节能减排6','电力消耗6','智能采集','运行状态6','温度6','湿度6','2024-01-30 14:27:09');
/*!40000 ALTER TABLE `shujucaiji` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shujujiance`
--

DROP TABLE IF EXISTS `shujujiance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shujujiance` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shebeimingcheng` varchar(200) DEFAULT NULL COMMENT '设备名称',
  `tupian` longtext COMMENT '图片',
  `shebeiweizhi` varchar(200) DEFAULT NULL COMMENT '设备位置',
  `dianya` double DEFAULT NULL COMMENT '电压',
  `dianliu` double DEFAULT NULL COMMENT '电流',
  `gonglv` double DEFAULT NULL COMMENT '功率',
  `pinlv` varchar(200) DEFAULT NULL COMMENT '频率',
  `jienengjianpai` varchar(200) DEFAULT NULL COMMENT '节能减排',
  `dianlixiaohao` varchar(200) DEFAULT NULL COMMENT '电力消耗',
  `caijileixing` varchar(200) DEFAULT NULL COMMENT '采集类型',
  `wendu` varchar(200) DEFAULT NULL COMMENT '温度',
  `shidu` varchar(200) DEFAULT NULL COMMENT '湿度',
  `jiankongshijian` datetime DEFAULT NULL COMMENT '监控时间',
  `zhenduanzhuangtai` varchar(200) DEFAULT NULL COMMENT '诊断状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='数据监测';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shujujiance`
--

LOCK TABLES `shujujiance` WRITE;
/*!40000 ALTER TABLE `shujujiance` DISABLE KEYS */;
INSERT INTO `shujujiance` VALUES (61,'2024-01-30 06:27:09','设备名称1','file/shujujianceTupian1.jpg,file/shujujianceTupian2.jpg,file/shujujianceTupian3.jpg','设备位置1',1,1,1,'频率1','节能减排1','电力消耗1','智能采集','温度1','湿度1','2024-01-30 14:27:09','已诊断'),(62,'2024-01-30 06:27:09','设备名称2','file/shujujianceTupian2.jpg,file/shujujianceTupian3.jpg,file/shujujianceTupian4.jpg','设备位置2',2,2,2,'频率2','节能减排2','电力消耗2','智能采集','温度2','湿度2','2024-01-30 14:27:09','已诊断'),(63,'2024-01-30 06:27:09','设备名称3','file/shujujianceTupian3.jpg,file/shujujianceTupian4.jpg,file/shujujianceTupian5.jpg','设备位置3',3,3,3,'频率3','节能减排3','电力消耗3','智能采集','温度3','湿度3','2024-01-30 14:27:09','已诊断'),(64,'2024-01-30 06:27:09','设备名称4','file/shujujianceTupian4.jpg,file/shujujianceTupian5.jpg,file/shujujianceTupian6.jpg','设备位置4',4,4,4,'频率4','节能减排4','电力消耗4','智能采集','温度4','湿度4','2024-01-30 14:27:09','已诊断'),(65,'2024-01-30 06:27:09','设备名称5','file/shujujianceTupian5.jpg,file/shujujianceTupian6.jpg,file/shujujianceTupian7.jpg','设备位置5',5,5,5,'频率5','节能减排5','电力消耗5','智能采集','温度5','湿度5','2024-01-30 14:27:09','已诊断'),(66,'2024-01-30 06:27:09','设备名称6','file/shujujianceTupian6.jpg,file/shujujianceTupian7.jpg,file/shujujianceTupian8.jpg','设备位置6',6,6,6,'频率6','节能减排6','电力消耗6','智能采集','温度6','湿度6','2024-01-30 14:27:09','已诊断');
/*!40000 ALTER TABLE `shujujiance` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','nvfq9x5fileuw8njso07tht3psxioscr','2024-01-30 06:32:20','2024-01-30 07:32:20');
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
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-01-30 06:27:09','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yongdiangoumai`
--

DROP TABLE IF EXISTS `yongdiangoumai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yongdiangoumai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianwangbianhao` varchar(200) NOT NULL COMMENT '电网编号',
  `dianwangmingcheng` varchar(200) DEFAULT NULL COMMENT '电网名称',
  `shurugonglv` varchar(200) DEFAULT NULL COMMENT '输入功率',
  `shuchugonglv` varchar(200) DEFAULT NULL COMMENT '输出功率',
  `dianliangjiage` double DEFAULT NULL COMMENT '多少元/度',
  `dianliangshuliang` int(11) DEFAULT NULL COMMENT '电量数量',
  `zongjia` double DEFAULT NULL COMMENT '总价',
  `goumaishijian` varchar(200) DEFAULT NULL COMMENT '购买时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dianwangbianhao` (`dianwangbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='用电购买';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yongdiangoumai`
--

LOCK TABLES `yongdiangoumai` WRITE;
/*!40000 ALTER TABLE `yongdiangoumai` DISABLE KEYS */;
INSERT INTO `yongdiangoumai` VALUES (111,'2024-01-30 06:27:09','1111111111','电网名称1','输入功率1','输出功率1',1,1,1,'购买时间1','用户账号1','用户姓名1','是','','未支付'),(112,'2024-01-30 06:27:09','2222222222','电网名称2','输入功率2','输出功率2',2,2,2,'购买时间2','用户账号2','用户姓名2','是','','未支付'),(113,'2024-01-30 06:27:09','3333333333','电网名称3','输入功率3','输出功率3',3,3,3,'购买时间3','用户账号3','用户姓名3','是','','未支付'),(114,'2024-01-30 06:27:09','4444444444','电网名称4','输入功率4','输出功率4',4,4,4,'购买时间4','用户账号4','用户姓名4','是','','未支付'),(115,'2024-01-30 06:27:09','5555555555','电网名称5','输入功率5','输出功率5',5,5,5,'购买时间5','用户账号5','用户姓名5','是','','未支付'),(116,'2024-01-30 06:27:09','6666666666','电网名称6','输入功率6','输出功率6',6,6,6,'购买时间6','用户账号6','用户姓名6','是','','未支付');
/*!40000 ALTER TABLE `yongdiangoumai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yongdiantongji`
--

DROP TABLE IF EXISTS `yongdiantongji`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yongdiantongji` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `riqi` datetime DEFAULT NULL COMMENT '日期',
  `fenquyongdianliang` double DEFAULT NULL COMMENT '分区用电量',
  `gongdiyongdianliang` double DEFAULT NULL COMMENT '工地用电量',
  `shebeiyongdianliang` double DEFAULT NULL COMMENT '设备用电量',
  `gaofengyongdianliang` double DEFAULT NULL COMMENT '高峰用电量',
  `yongdianzongliang` double DEFAULT NULL COMMENT '用电总量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='用电统计';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yongdiantongji`
--

LOCK TABLES `yongdiantongji` WRITE;
/*!40000 ALTER TABLE `yongdiantongji` DISABLE KEYS */;
INSERT INTO `yongdiantongji` VALUES (131,'2024-01-30 06:27:09','2024-01-30 14:27:09',1,1,1,1,1),(132,'2024-01-30 06:27:09','2024-01-25 14:27:09',2,2,2,2,2),(133,'2024-01-30 06:27:09','2024-01-30 14:27:09',3,3,3,3,3),(134,'2024-01-30 06:27:09','2024-01-30 14:27:09',4,4,4,4,4),(135,'2024-01-30 06:27:09','2024-01-26 14:27:09',5,5,5,5,5),(136,'2024-01-30 06:27:09','2024-01-30 14:27:09',6,6,6,6,6);
/*!40000 ALTER TABLE `yongdiantongji` ENABLE KEYS */;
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
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-01-30 06:27:09','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-01-30 06:27:09','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-01-30 06:27:09','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-01-30 06:27:09','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-01-30 06:27:09','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-01-30 06:27:09','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yunweirenyuan`
--

DROP TABLE IF EXISTS `yunweirenyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yunweirenyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `renyuanzhanghao` varchar(200) NOT NULL COMMENT '人员账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `renyuanxingming` varchar(200) NOT NULL COMMENT '人员姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `renyuanzhanghao` (`renyuanzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='运维人员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yunweirenyuan`
--

LOCK TABLES `yunweirenyuan` WRITE;
/*!40000 ALTER TABLE `yunweirenyuan` DISABLE KEYS */;
INSERT INTO `yunweirenyuan` VALUES (41,'2024-01-30 06:27:09','人员账号1','123456','人员姓名1','file/yunweirenyuanTouxiang1.jpg','男','19819881111'),(42,'2024-01-30 06:27:09','人员账号2','123456','人员姓名2','file/yunweirenyuanTouxiang2.jpg','男','19819881112'),(43,'2024-01-30 06:27:09','人员账号3','123456','人员姓名3','file/yunweirenyuanTouxiang3.jpg','男','19819881113'),(44,'2024-01-30 06:27:09','人员账号4','123456','人员姓名4','file/yunweirenyuanTouxiang4.jpg','男','19819881114'),(45,'2024-01-30 06:27:09','人员账号5','123456','人员姓名5','file/yunweirenyuanTouxiang5.jpg','男','19819881115'),(46,'2024-01-30 06:27:09','人员账号6','123456','人员姓名6','file/yunweirenyuanTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yunweirenyuan` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-01-31 18:50:16
