DROP ALL OBJECTS;

CREATE TABLE aboutus (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  title varchar(200) NOT NULL,
  subtitle varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  picture1 CLOB,
  picture2 CLOB,
  picture3 CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE address (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  userid BIGINT NOT NULL,
  address varchar(200) NOT NULL,
  name varchar(200) NOT NULL,
  phone varchar(200) NOT NULL,
  isdefault varchar(200) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE cart (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  tablename varchar(200) DEFAULT 'jianshenshangpin',
  userid BIGINT NOT NULL,
  goodid BIGINT NOT NULL,
  goodname varchar(200) DEFAULT NULL,
  picture CLOB,
  buynumber INT NOT NULL,
  price float DEFAULT NULL,
  discountprice float DEFAULT NULL,
  goodtype varchar(200) DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE config (
  id BIGINT NOT NULL AUTO_INCREMENT,
  name varchar(100) NOT NULL,
  value varchar(100) DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE dakaxinxi (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  dakabianhao varchar(200) DEFAULT NULL,
  kechengmingcheng varchar(200) DEFAULT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  dakaleixing varchar(200) NOT NULL,
  dakashijian TIMESTAMP DEFAULT NULL,
  dakabeizhu varchar(200) DEFAULT NULL,
  longitude float DEFAULT NULL,
  latitude float DEFAULT NULL,
  fulladdress varchar(200) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (dakabianhao)
);

CREATE TABLE diaokeshenqing (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  shenqingbianhao varchar(200) DEFAULT NULL,
  kechengmingcheng varchar(200) DEFAULT NULL,
  kechengleixing varchar(200) DEFAULT NULL,
  changdimingcheng varchar(200) DEFAULT NULL,
  shangkeshijian varchar(200) DEFAULT NULL,
  jiaolianzhanghao varchar(200) DEFAULT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  genggaishijian TIMESTAMP NOT NULL,
  yuanyin CLOB,
  shenqingshijian TIMESTAMP DEFAULT NULL,
  sfsh varchar(200) DEFAULT '待审核',
  shhf CLOB,
  PRIMARY KEY (id),
  UNIQUE (shenqingbianhao)
);

CREATE TABLE discussjianshenchangdi (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  refid BIGINT NOT NULL,
  userid BIGINT NOT NULL,
  avatarurl CLOB,
  nickname varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  reply CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE discussjianshenjiaolian (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  refid BIGINT NOT NULL,
  userid BIGINT NOT NULL,
  avatarurl CLOB,
  nickname varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  reply CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE discussjianshenkecheng (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  refid BIGINT NOT NULL,
  userid BIGINT NOT NULL,
  avatarurl CLOB,
  nickname varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  reply CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE discussjianshenqicai (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  refid BIGINT NOT NULL,
  userid BIGINT NOT NULL,
  avatarurl CLOB,
  nickname varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  reply CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE discussjianshenshangpin (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  refid BIGINT NOT NULL,
  userid BIGINT NOT NULL,
  avatarurl CLOB,
  nickname varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  reply CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE jianshenchangdi (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  changdimingcheng varchar(200) NOT NULL,
  changdileixing varchar(200) NOT NULL,
  changdidizhi varchar(200) DEFAULT NULL,
  changditupian CLOB,
  changdiquyu varchar(200) NOT NULL,
  rongnarenshu INT NOT NULL,
  yingyeshijian varchar(200) DEFAULT NULL,
  lianxidianhua varchar(200) NOT NULL,
  changdixiangqing CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE jianshenjiaolian (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  jiaolianzhanghao varchar(200) DEFAULT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  xingbie varchar(200) DEFAULT NULL,
  touxiang CLOB,
  zhijiaonianshu INT NOT NULL,
  shengao float NOT NULL,
  tizhong float NOT NULL,
  shanzhanglingyu varchar(200) DEFAULT NULL,
  zhiyelvli CLOB,
  gerenjieshao CLOB,
  thumbsupnum INT DEFAULT '0',
  crazilynum INT DEFAULT '0',
  PRIMARY KEY (id)
);

CREATE TABLE jianshenkecheng (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  kechengmingcheng varchar(200) NOT NULL,
  fengmian CLOB,
  kechengleixing varchar(200) NOT NULL,
  mubiao varchar(200) DEFAULT NULL,
  buwei varchar(200) DEFAULT NULL,
  qiangdu varchar(200) DEFAULT NULL,
  changdimingcheng varchar(200) NOT NULL,
  shangkeshijian TIMESTAMP NOT NULL,
  yuyuerenshu INT NOT NULL,
  jiaolianzhanghao varchar(200) NOT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE jianshenqicai (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  qicaibianhao varchar(200) NOT NULL,
  qicaimingcheng varchar(200) NOT NULL,
  qicaitupian CLOB,
  qicaileixing varchar(200) NOT NULL,
  shuliang INT NOT NULL,
  pinpai varchar(200) NOT NULL,
  shiyongfangfa CLOB,
  shoushenxiaoguo CLOB,
  qicaijieshao CLOB,
  PRIMARY KEY (id),
  UNIQUE (qicaibianhao)
);

CREATE TABLE jianshenshangpin (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  shangpinmingcheng varchar(200) NOT NULL,
  shangpinzhonglei varchar(200) NOT NULL,
  shangpintupian CLOB NOT NULL,
  pinpai varchar(200) NOT NULL,
  chengfen varchar(200) DEFAULT NULL,
  shengchanshang varchar(200) NOT NULL,
  zuoyong CLOB,
  shangpinxiangqing CLOB,
  clicktime TIMESTAMP DEFAULT NULL,
  price float NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE jianshenyuyue (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  yuyuebianhao varchar(200) DEFAULT NULL,
  jiaolianzhanghao varchar(200) DEFAULT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  changdimingcheng varchar(200) NOT NULL,
  changdidizhi varchar(200) DEFAULT NULL,
  yuyueshijian TIMESTAMP NOT NULL,
  yuyuebeizhu varchar(200) DEFAULT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  shoujihaoma varchar(200) DEFAULT NULL,
  sfsh varchar(200) DEFAULT '待审核',
  shhf CLOB,
  PRIMARY KEY (id),
  UNIQUE (yuyuebianhao)
);

CREATE TABLE jiaolian (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  jiaolianzhanghao varchar(200) NOT NULL,
  mima varchar(200) NOT NULL,
  jiaolianxingming varchar(200) NOT NULL,
  xingbie varchar(200) DEFAULT NULL,
  youxiang varchar(200) DEFAULT NULL,
  lianxishouji varchar(200) DEFAULT NULL,
  touxiang CLOB,
  money float DEFAULT '0',
  PRIMARY KEY (id),
  UNIQUE (jiaolianzhanghao)
);

CREATE TABLE jiaolianpingfen (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  pingfenbianhao varchar(200) DEFAULT NULL,
  jiaolianzhanghao varchar(200) DEFAULT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  pingfen varchar(200) NOT NULL,
  jianyifankui CLOB,
  pingfenshijian TIMESTAMP DEFAULT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (pingfenbianhao)
);

CREATE TABLE kechengleixing (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  kechengleixing varchar(200) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE kechengyuyue (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  yuyuebianhao varchar(200) DEFAULT NULL,
  kechengmingcheng varchar(200) DEFAULT NULL,
  kechengleixing varchar(200) DEFAULT NULL,
  changdimingcheng varchar(200) DEFAULT NULL,
  shangkeshijian varchar(200) DEFAULT NULL,
  yuyuerenshu INT NOT NULL,
  jiaolianzhanghao varchar(200) DEFAULT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  baomingshijian TIMESTAMP DEFAULT NULL,
  baomingbeizhu varchar(200) DEFAULT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  shoujihaoma varchar(200) DEFAULT NULL,
  sfsh varchar(200) DEFAULT '待审核',
  shhf CLOB,
  PRIMARY KEY (id),
  UNIQUE (yuyuebianhao)
);

CREATE TABLE messages (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  userid BIGINT NOT NULL,
  username varchar(200) DEFAULT NULL,
  avatarurl CLOB,
  content CLOB NOT NULL,
  cpicture CLOB,
  reply CLOB,
  rpicture CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE news (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  title varchar(200) NOT NULL,
  introduction CLOB,
  picture CLOB NOT NULL,
  content CLOB NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE orders (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  orderid varchar(200) NOT NULL,
  tablename varchar(200) DEFAULT 'jianshenshangpin',
  userid BIGINT NOT NULL,
  goodid BIGINT NOT NULL,
  goodname varchar(200) DEFAULT NULL,
  picture CLOB,
  buynumber INT NOT NULL,
  price float NOT NULL DEFAULT '0',
  discountprice float DEFAULT '0',
  total float NOT NULL DEFAULT '0',
  discounttotal float DEFAULT '0',
  type INT DEFAULT '1',
  status varchar(200) DEFAULT NULL,
  address varchar(200) DEFAULT NULL,
  tel varchar(200) DEFAULT NULL,
  consignee varchar(200) DEFAULT NULL,
  remark varchar(200) DEFAULT NULL,
  logistics CLOB,
  goodtype varchar(200) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (orderid)
);

CREATE TABLE qicaiguihai (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  yuyuebianhao varchar(200) DEFAULT NULL,
  qicaibianhao varchar(200) DEFAULT NULL,
  qicaimingcheng varchar(200) DEFAULT NULL,
  qicaileixing varchar(200) DEFAULT NULL,
  shuliang INT NOT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  shoujihaoma varchar(200) DEFAULT NULL,
  zujiebeizhu varchar(200) DEFAULT NULL,
  zujieshijian varchar(200) DEFAULT NULL,
  guihaishijian TIMESTAMP DEFAULT NULL,
  guihaibeizhu varchar(200) DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE qicaileixing (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  qicaileixing varchar(200) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE qicaipingfen (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  pingfenbianhao varchar(200) DEFAULT NULL,
  qicaimingcheng varchar(200) DEFAULT NULL,
  qicaileixing varchar(200) DEFAULT NULL,
  pingfen varchar(200) NOT NULL,
  jianyifankui CLOB,
  pingfenshijian TIMESTAMP DEFAULT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE (pingfenbianhao)
);

CREATE TABLE qicaizujie (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  yuyuebianhao varchar(200) DEFAULT NULL,
  qicaibianhao varchar(200) DEFAULT NULL,
  qicaimingcheng varchar(200) DEFAULT NULL,
  qicaileixing varchar(200) DEFAULT NULL,
  shuliang INT NOT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  shoujihaoma varchar(200) DEFAULT NULL,
  zujiebeizhu varchar(200) DEFAULT NULL,
  zujieshijian TIMESTAMP DEFAULT NULL,
  sfsh varchar(200) DEFAULT '待审核',
  shhf CLOB,
  PRIMARY KEY (id),
  UNIQUE (yuyuebianhao)
);

CREATE TABLE shangpinzhonglei (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  shangpinzhonglei varchar(200) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE storeup (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  userid BIGINT NOT NULL,
  refid BIGINT DEFAULT NULL,
  tablename varchar(200) DEFAULT NULL,
  name varchar(200) NOT NULL,
  picture CLOB NOT NULL,
  type varchar(200) DEFAULT '1',
  inteltype varchar(200) DEFAULT NULL,
  remark varchar(200) DEFAULT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE systemintro (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  title varchar(200) NOT NULL,
  subtitle varchar(200) DEFAULT NULL,
  content CLOB NOT NULL,
  picture1 CLOB,
  picture2 CLOB,
  picture3 CLOB,
  PRIMARY KEY (id)
);

CREATE TABLE token (
  id BIGINT NOT NULL AUTO_INCREMENT,
  userid BIGINT NOT NULL,
  username varchar(100) NOT NULL,
  tablename varchar(100) DEFAULT NULL,
  role varchar(100) DEFAULT NULL,
  token varchar(200) NOT NULL,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expiratedtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);

CREATE TABLE users (
  id BIGINT NOT NULL AUTO_INCREMENT,
  username varchar(100) NOT NULL,
  password varchar(100) NOT NULL,
  role varchar(100) DEFAULT '管理员',
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);

CREATE TABLE yonghu (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  zhanghao varchar(200) NOT NULL,
  mima varchar(200) NOT NULL,
  xingming varchar(200) NOT NULL,
  xingbie varchar(200) DEFAULT NULL,
  youxiang varchar(200) DEFAULT NULL,
  shoujihaoma varchar(200) DEFAULT NULL,
  touxiang CLOB,
  money float DEFAULT '0',
  PRIMARY KEY (id),
  UNIQUE (zhanghao)
);

CREATE TABLE yuyuequxiao (
  id BIGINT NOT NULL AUTO_INCREMENT,
  addtime timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  yuyuebianhao varchar(200) DEFAULT NULL,
  jiaolianzhanghao varchar(200) DEFAULT NULL,
  jiaolianxingming varchar(200) DEFAULT NULL,
  changdimingcheng varchar(200) NOT NULL,
  changdidizhi varchar(200) DEFAULT NULL,
  yuyueshijian varchar(200) NOT NULL,
  yuyuebeizhu varchar(200) DEFAULT NULL,
  zhanghao varchar(200) DEFAULT NULL,
  xingming varchar(200) DEFAULT NULL,
  shoujihaoma varchar(200) DEFAULT NULL,
  quxiaoyuanyin CLOB,
  quxiaoshijian TIMESTAMP DEFAULT NULL,
  sfsh varchar(200) DEFAULT '待审核',
  shhf CLOB,
  PRIMARY KEY (id)
);
