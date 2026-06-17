#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
商品数据优化脚本：
1. 使用真实的商品名称和详细描述
2. 从 picsum.photos（Unsplash）下载真实图片，存储为 BLOB
3. 更新分类和品牌名称
图片来源完全免费，无版权问题，仅供学习使用。
"""
import os
import sys
import io
import time
import random

# Windows console UTF-8 fix
if sys.platform == 'win32':
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
    sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8')

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
import django
django.setup()

import requests
from products.models import Category, Brand, Products, ProductImage
from users.models import SellerProfile, User
from django.db import transaction

# ════════════════════════════════════════════
# 配置
# ════════════════════════════════════════════

# 新的分类（中文，更贴近真实电商）
CATEGORIES_NEW = [
    ('手机数码', None, '手机、平板、耳机等数码产品'),
    ('电脑办公', None, '笔记本电脑、台式机、办公设备'),
    ('服饰鞋包', None, '男装、女装、鞋履、箱包配饰'),
    ('食品生鲜', None, '零食、生鲜、茶饮、滋补品'),
    ('家居生活', None, '家居用品、收纳、装饰、灯具'),
    ('运动户外', None, '运动鞋服、健身器材、户外装备'),
]

# 新的品牌（真实品牌名称）
BRANDS_NEW = [
    '华为', '小米', 'Apple', 'Sony', 'Nike',
    '优衣库', '三只松鼠', '德芙', '小米有品', '安踏',
]

# 卖家
SELLERS_NEW = [
    ('华为官方旗舰店', '华为官方授权店铺，正品保障'),
    ('小米官方旗舰店', '小米生态全品类，品牌直营'),
    ('Apple授权专营店', 'Apple授权经销商，官方认证'),
    ('潮流数码专营店', '精选数码好物，品质保证'),
    ('品质生活馆', '居家好物，提升生活品质'),
]

# 商品数据：名称、描述、价格、折扣、分类索引、品牌索引、picsum 图片ID列表
PRODUCTS_NEW = [
    # ═══ 手机数码 ═══
    {
        'name': 'iPhone 16 Pro Max 256GB 深空黑色',
        'desc': (
            '【全新国行｜全国联保】\n'
            '◆ 6.9英寸 Super Retina XDR OLED 屏幕，ProMotion 自适应刷新率\n'
            '◆ A18 Pro 芯片，3nm 制程，性能再飞跃\n'
            '◆ 4800万像素三摄系统，5倍光学变焦，夜景人像表现惊艳\n'
            '◆ 256GB 大存储，视频拍照随心存\n'
            '◆ 钛金属边框，轻盈坚固，IP68防水防尘\n'
            '◆ 续航强劲，视频播放最长可达33小时\n'
            '【赠品】官方透明保护壳 + 品牌钢化膜\n'
            '【售后】15天无理由，一年全国联保'
        ),
        'price': 9999, 'discount': 8999,
        'cat': 0, 'brand': 2, 'stock': 156, 'sales': 2341, 'weight': 0.23,
        'hot': True, 'new': True,
        'pics': [0, 1],
    },
    {
        'name': '华为 Mate 70 Pro 麒麟9100 卫星通信版',
        'desc': (
            '【华为年度旗舰｜鸿蒙OS 5.0】\n'
            '◆ 6.82英寸 OLED 等深四曲屏，昆仑玻璃3.0，超强抗摔\n'
            '◆ 麒麟9100芯片，纯血鸿蒙原生应用，流畅不卡顿\n'
            '◆ XMAGE影像系统，物理可变光圈，专业人像大师\n'
            '◆ 卫星通信2.0，无地面网络也能畅联\n'
            '◆ 5500mAh大电池，100W有线+50W无线快充\n'
            '◆ 玄武架构机身，IP68级防水\n'
            '【赠品】华为原装快充套装 + 蓝牙自拍杆'
        ),
        'price': 7999, 'discount': 7299,
        'cat': 0, 'brand': 0, 'stock': 98, 'sales': 1876, 'weight': 0.23,
        'hot': True, 'new': True,
        'pics': [2, 3],
    },
    {
        'name': '小米14 Ultra 徕卡光学 专业影像旗舰',
        'desc': (
            '【徕卡Summilux光学镜头｜年度影像机皇】\n'
            '◆ 6.73英寸 C8发光材料2K屏，峰值亮度3000nit\n'
            '◆ 骁龙8 Gen3处理器，台积电4nm工艺\n'
            '◆ 徕卡全焦段四摄：主摄LYT-900一英寸大底，可调光圈\n'
            '◆ HyperOS澎湃系统，跨设备无缝协同\n'
            '◆ 内置小米金沙江电池，5300mAh，90W有线秒充\n'
            '◆ IP68防尘防水，双向卫星通讯\n'
            '【赠品】徕卡风格保护壳 + 67W充电器'
        ),
        'price': 6499, 'discount': 5999,
        'cat': 0, 'brand': 1, 'stock': 203, 'sales': 3120, 'weight': 0.22,
        'hot': True, 'new': False,
        'pics': [4, 5],
    },
    {
        'name': 'Sony WH-1000XM6 头戴式无线降噪耳机',
        'desc': (
            '【业界标杆｜旗舰降噪体验】\n'
            '◆ 集成处理器V2 + HD降噪处理器QN2，双芯片降噪\n'
            '◆ 30mm驱动单元，支持LDAC高解析度音频\n'
            '◆ 自适应降噪，根据环境智能切换20级降噪\n'
            '◆ 40小时续航（ANC开启），快充10分钟可用5小时\n'
            '◆ 轻量化设计，仅249g，长时间佩戴无压力\n'
            '◆ Multipoint连接，可同时连接两台设备无缝切换\n'
            '【配件】收纳盒 + 音频线 + USB-C充电线 + 航空转接头'
        ),
        'price': 2899, 'discount': 2399,
        'cat': 0, 'brand': 3, 'stock': 88, 'sales': 567, 'weight': 0.25,
        'hot': True, 'new': False,
        'pics': [6, 7],
    },
    {
        'name': 'AirPods Pro 3 主动降噪真无线蓝牙耳机',
        'desc': (
            '【Apple H3芯片｜空间音频】\n'
            '◆ H3芯片加持，降噪能力提升2倍\n'
            '◆ 自适应透明模式，环境音自然通透\n'
            '◆ 个性化空间音频，动态头部追踪\n'
            '◆ 单次6小时续航，搭配充电盒共30小时\n'
            '◆ MagSafe/USB-C充电，支持Find My查找\n'
            '◆ 四种耳塞尺寸，贴合更舒适\n'
            '【兼容】iPhone/iPad/Mac/Apple Watch无缝切换'
        ),
        'price': 1999, 'discount': 1699,
        'cat': 0, 'brand': 2, 'stock': 234, 'sales': 4520, 'weight': 0.05,
        'hot': True, 'new': True,
        'pics': [8, 9],
    },

    # ═══ 电脑办公 ═══
    {
        'name': 'MacBook Air 15英寸 M4芯片 16GB+512GB',
        'desc': (
            '【超薄轻便｜学生办公首选】\n'
            '◆ Apple M4芯片，10核CPU+10核GPU，性能功耗比碾压同级\n'
            '◆ 15.3英寸 Liquid Retina 显示屏，P3广色域，原彩显示\n'
            '◆ 16GB统一内存 + 512GB固态硬盘，秒开大型应用\n'
            '◆ 无风扇设计，零噪音，写论文/看视频极致安静\n'
            '◆ 18小时续航，全天候离线办公\n'
            '◆ 仅1.51kg，薄至11.5mm，轻松入包\n'
            '◆ MagSafe充电，两个雷雳4端口\n'
            '【颜色】午夜色 / 星光色 / 银色 / 深空灰'
        ),
        'price': 10999, 'discount': 9999,
        'cat': 1, 'brand': 2, 'stock': 67, 'sales': 1203, 'weight': 1.51,
        'hot': True, 'new': True,
        'pics': [10, 11],
    },
    {
        'name': '华为 MateBook X Pro 2026 酷睿Ultra',
        'desc': (
            '【轻薄旗舰｜3.1K OLED原色屏】\n'
            '◆ Intel Core Ultra 9 285H处理器，AI性能大幅提升\n'
            '◆ 14.2英寸 OLED 3.1K分辨率，ΔE<1专业级色准\n'
            '◆ 32GB LPDDR5x + 1TB PCIe 4.0 SSD\n'
            '◆ 微绒金属机身，980g极致轻薄\n'
            '◆ 超级终端，多设备智慧互联\n'
            '◆ 雷电4 x 2，指纹电源二合一'
        ),
        'price': 12999, 'discount': 11999,
        'cat': 1, 'brand': 0, 'stock': 45, 'sales': 681, 'weight': 0.98,
        'hot': False, 'new': True,
        'pics': [12, 13],
    },
    {
        'name': '小米 Book Pro 16 2026 锐龙版',
        'desc': (
            '【高性价比｜创作本】\n'
            '◆ AMD Ryzen AI 9 HX 370处理器，Radeon 890M核显\n'
            '◆ 16英寸 3.5K OLED 120Hz，HDR True Black 600认证\n'
            '◆ 24GB LPDDR5x + 512GB SSD\n'
            '◆ 全金属CNC机身，1.75kg，14.9mm薄\n'
            '◆ 全尺寸背光键盘 + 超大触控板\n'
            '◆ HyperOS Connect，手机PC无缝协同\n'
            '【接口】USB4 x 2 / HDMI 2.1 / SD读卡器'
        ),
        'price': 7499, 'discount': 6799,
        'cat': 1, 'brand': 1, 'stock': 112, 'sales': 890, 'weight': 1.75,
        'hot': True, 'new': False,
        'pics': [14, 15],
    },
    {
        'name': '罗技 MX Master 3S 无线蓝牙鼠标',
        'desc': (
            '【办公效率神器｜静音按键】\n'
            '◆ 8000DPI Darkfield传感器，玻璃表面也能精准追踪\n'
            '◆ MagSpeed电磁滚轮，一秒千行，精准与速度兼具\n'
            '◆ 静音按键设计，图书馆/会议室使用不打扰\n'
            '◆ USB-C快充，充电1分钟使用3小时，满电续航70天\n'
            '◆ 支持3台设备一键切换（蓝牙/接收器）\n'
            '◆ 人体工学设计，趴握手感，适合中大手\n'
            '【适用】Windows / macOS / iPadOS / Linux'
        ),
        'price': 699, 'discount': 549,
        'cat': 1, 'brand': 4, 'stock': 321, 'sales': 5678, 'weight': 0.14,
        'hot': True, 'new': False,
        'pics': [16, 17],
    },
    {
        'name': 'Keychron K8 Pro 无线机械键盘 热插拔',
        'desc': (
            '【复古风TKL布局｜办公游戏两用】\n'
            '◆ Gateron G Pro 2.0红轴，线性手感，45g触发力度\n'
            '◆ QMK/VIA开源改键，自定义每个按键和宏\n'
            '◆ 蓝牙5.1+有线双模，支持3台设备切换\n'
            '◆ 热插拔轴座，兼容主流三脚/五脚轴体\n'
            '◆ PBT双色注塑键帽，持久不打油\n'
            '◆ RGB背光，22种灯效可调\n'
            '◆ 4000mAh电池，无线续航长达3周'
        ),
        'price': 799, 'discount': 649,
        'cat': 1, 'brand': 4, 'stock': 187, 'sales': 2340, 'weight': 0.92,
        'hot': False, 'new': False,
        'pics': [18, 19],
    },

    # ═══ 服饰鞋包 ═══
    {
        'name': '优衣库 男款高级轻型羽绒服 3D剪裁',
        'desc': (
            '【秋冬必备｜超轻保暖】\n'
            '◆ 90%白鸭绒填充，蓬松度700+，轻盈不臃肿\n'
            '◆ 无缝压胶工艺，防水防钻绒面料\n'
            '◆ 3D立体剪裁，活动自如，内搭外穿皆可\n'
            '◆ 两侧拉链口袋 + 内侧隐藏口袋\n'
            '◆ 仅重285g（L码），收纳后可压缩至随行杯大小\n'
            '◆ 连帽可拆卸设计，适应多变天气\n'
            '【颜色】黑色/藏青/橄榄绿/卡其\n【尺码】S-4XL'
        ),
        'price': 599, 'discount': 449,
        'cat': 2, 'brand': 5, 'stock': 450, 'sales': 12340, 'weight': 0.30,
        'hot': True, 'new': False,
        'pics': [20, 21],
    },
    {
        'name': '优衣库 女士3D精纺美利奴圆领针织衫',
        'desc': (
            '【100%美利奴羊毛｜亲肤不扎】\n'
            '◆ 澳洲超细美利奴羊毛，19.5微米细度，贴身穿不刺痒\n'
            '◆ 3D织法一体成型，无缝线触感，修身不紧绷\n'
            '◆ 天然吸湿排汗，恒温舒适，秋冬通勤百搭\n'
            '◆ 抗起球工艺处理，久洗如新\n'
            '◆ 圆领/半高领两种领型可选\n'
            '【颜色】奶油白/奶茶色/深灰/酒红\n【尺码】XS-XXL'
        ),
        'price': 399, 'discount': 299,
        'cat': 2, 'brand': 5, 'stock': 380, 'sales': 8920, 'weight': 0.22,
        'hot': True, 'new': False,
        'pics': [22, 23],
    },
    {
        'name': 'Nike Air Jordan 1 Retro High OG 芝加哥配色',
        'desc': (
            '【经典复刻｜球鞋文化标杆】\n'
            '◆ 经典芝加哥红白黑配色，致敬1985元年设计\n'
            '◆ 优质荔枝皮拼接鞋面，质感出众\n'
            '◆ Air-Sole气垫缓震，日常穿着舒适\n'
            '◆ 经典飞翼Logo，复古情怀拉满\n'
            '◆ 耐磨橡胶大底，抓地力出色\n'
            '◆ 附赠黑红双色鞋带\n'
            '【保养】建议搭配球鞋保护喷雾使用'
        ),
        'price': 1399, 'discount': 1299,
        'cat': 2, 'brand': 4, 'stock': 56, 'sales': 3201, 'weight': 0.80,
        'hot': True, 'new': False,
        'pics': [24, 25],
    },
    {
        'name': '安踏 C37 5.0 男女同款轻跑鞋 云端漫步',
        'desc': (
            '【国民好鞋｜通勤慢跑两用】\n'
            '◆ C37软弹科技中底，37°黄金柔软度，踩云般脚感\n'
            '◆ 氮科技回弹加持，能量反馈75%\n'
            '◆ 飞织透气鞋面，夏季穿着不闷脚\n'
            '◆ 后跟TPU稳定片，防扭转保护\n'
            '◆ 仅220g（41码），赤足轻量体验\n'
            '◆ 耐磨防滑橡胶大底\n'
            '【颜色】白/灰/黑/雾霾蓝/樱花粉\n【尺码】35-46'
        ),
        'price': 499, 'discount': 329,
        'cat': 2, 'brand': 9, 'stock': 567, 'sales': 15670, 'weight': 0.22,
        'hot': True, 'new': True,
        'pics': [26, 27],
    },

    # ═══ 食品生鲜 ═══
    {
        'name': '三只松鼠 每日坚果礼盒 30袋900g 年货送礼',
        'desc': (
            '【精选全球7种坚果果干｜科学配比】\n'
            '◆ 内含：核桃仁/巴旦木/腰果/榛子/蓝莓干/蔓越莓干/提子干\n'
            '◆ 每袋30g独立小包，干湿分离锁鲜技术\n'
            '◆ 原味轻加工，不油炸，保留坚果天然营养\n'
            '◆ 孕妇儿童均可食用，每日一包补充优质脂肪\n'
            '◆ 环保牛皮纸礼盒，送礼体面大方\n'
            '【保质期】240天｜【储存】阴凉干燥处'
        ),
        'price': 159, 'discount': 129,
        'cat': 3, 'brand': 6, 'stock': 999, 'sales': 45670, 'weight': 0.90,
        'hot': True, 'new': False,
        'pics': [28, 29],
    },
    {
        'name': '德芙 丝滑牛奶巧克力 500g 大碗装 年货零食',
        'desc': (
            '【浓醇可可｜丝般感受】\n'
            '◆ 精选加纳可可豆，奶香浓郁，入口即化\n'
            '◆ 500g超大碗装，办公室/家庭分享装\n'
            '◆ 0反式脂肪酸，不添加代可可脂\n'
            '◆ 独立小颗包装，方便携带，随时解馋\n'
            '◆ 经典蓝色碗装，节日送礼人气之选\n'
            '【配料】可可液块/可可脂/全脂乳粉/白砂糖\n【储存】25℃以下阴凉储存'
        ),
        'price': 79, 'discount': 59,
        'cat': 3, 'brand': 7, 'stock': 888, 'sales': 89120, 'weight': 0.50,
        'hot': True, 'new': False,
        'pics': [30, 31],
    },
    {
        'name': '竹叶青 特级明前雀舌绿茶 200g礼盒装',
        'desc': (
            '【四川峨眉高山春茶｜明前采摘】\n'
            '◆ 海拔600-1500米高山茶园，云雾滋养\n'
            '◆ 明前单芽采摘，纯手工挑选，芽叶肥壮\n'
            '◆ 传统炭火烘焙，豆栗香浓郁持久，回甘生津\n'
            '◆ 每一颗芽头只采一季，限量供应\n'
            '◆ 精美青瓷礼盒，配手提袋，送礼商务首选\n'
            '【冲泡】85℃山泉水，3g茶叶/150ml，浸泡1-2分钟\n【储存】密封冷藏'
        ),
        'price': 498, 'discount': 398,
        'cat': 3, 'brand': 4, 'stock': 120, 'sales': 3450, 'weight': 0.20,
        'hot': False, 'new': True,
        'pics': [32, 33],
    },
    {
        'name': '认养一头牛 纯牛奶 250ml*24盒 整箱装',
        'desc': (
            '【自有牧场｜3.6g优质乳蛋白】\n'
            '◆ 自有万头牧场，澳洲荷斯坦奶牛\n'
            '◆ 每100ml含3.6g乳蛋白 + 120mg原生高钙\n'
            '◆ 超高温瞬时灭菌（UHT），无需冷藏\n'
            '◆ 口感清甜，无奶腥味，小朋友爱喝\n'
            '◆ 250ml*24盒，家庭囤货装\n'
            '【保质期】6个月常温储存\n【适用】3岁以上人群，老少皆宜'
        ),
        'price': 89, 'discount': 69,
        'cat': 3, 'brand': 4, 'stock': 1500, 'sales': 67300, 'weight': 6.00,
        'hot': True, 'new': False,
        'pics': [34, 35],
    },

    # ═══ 家居生活 ═══
    {
        'name': '小米智能台灯 Pro 国AA级 无蓝光危害',
        'desc': (
            '【护眼台灯天花板｜Ra98高显色】\n'
            '◆ 国AA级照度，无频闪无蓝光危害，近视防控认证\n'
            '◆ 全光谱LED，Ra98高显色指数，还原书本真实色彩\n'
            '◆ 自适应环境光，AI调光算法，始终提供最优照明\n'
            '◆ 支持米家APP/小爱同学/Siri语音控制\n'
            '◆ 番茄钟学习模式，定时提醒休息\n'
            '◆ 铝合金灯臂，双转轴灵活调节，收纳不占空间'
        ),
        'price': 399, 'discount': 329,
        'cat': 4, 'brand': 1, 'stock': 289, 'sales': 8760, 'weight': 1.50,
        'hot': True, 'new': True,
        'pics': [36, 37],
    },
    {
        'name': '小米空气净化器 Ultra 家用除甲醛除菌',
        'desc': (
            '【大空间净化专家｜CADR值500m³/h】\n'
            '◆ 适用面积60㎡，客厅卧室一台搞定\n'
            '◆ 五层复合滤芯：初效+H13 HEPA+活性炭+光触媒+负离子\n'
            '◆ 实测PM2.5去除率99.97%，甲醛CADR值250m³/h\n'
            '◆ 高精度激光PM2.5传感器 + TVOC传感器\n'
            '◆ OLED触控屏，实时显示AQI数值\n'
            '◆ 支持米家联动，自动启停，睡眠模式仅30dB'
        ),
        'price': 2999, 'discount': 2499,
        'cat': 4, 'brand': 1, 'stock': 76, 'sales': 3450, 'weight': 8.00,
        'hot': False, 'new': True,
        'pics': [38, 39],
    },
    {
        'name': '网易严选 95%白鹅绒冬被 220*240cm 加厚款',
        'desc': (
            '【严选品质｜五星酒店同款】\n'
            '◆ 95%西伯利亚白鹅绒，蓬松度850+，轻暖不压身\n'
            '◆ 100支高密静音防钻绒面料，翻身无噪音\n'
            '◆ Oeko-Tex认证，母婴级安全标准\n'
            '◆ 立体箱式锁温格，羽绒均匀分布不跑绒\n'
            '◆ 220*240cm特大尺寸，填充量1200g\n'
            '◆ 附赠抗菌收纳袋\n【洗护】建议干洗，阴凉处拍打晾晒'
        ),
        'price': 1999, 'discount': 1499,
        'cat': 4, 'brand': 4, 'stock': 92, 'sales': 2340, 'weight': 3.50,
        'hot': False, 'new': False,
        'pics': [40, 41],
    },
    {
        'name': '野兽派 故宫联名 桂花乌龙香薰蜡烛礼盒',
        'desc': (
            '【送礼首选｜国风美学】\n'
            '◆ 故宫联名款，灵感取自《千里江山图》，礼盒设计精致\n'
            '◆ 天然大豆蜡+植物精油，桂花与乌龙茶融合清香\n'
            '◆ 燃烧时间约60小时，香味持久均匀扩散\n'
            '◆ 景德镇白瓷烛杯，燃尽后可作茶杯\n'
            '◆ 附赠熄烛器+烛芯剪+精美贺卡\n'
            '【适用场景】卧室/书房/瑜伽/送礼\n【注意】燃烧时勿离开'
        ),
        'price': 399, 'discount': 359,
        'cat': 4, 'brand': 4, 'stock': 145, 'sales': 5670, 'weight': 0.60,
        'hot': False, 'new': True,
        'pics': [42, 43],
    },

    # ═══ 运动户外 ═══
    {
        'name': 'Nike Pegasus 41 男款公路跑步鞋',
        'desc': (
            '【飞马系列经典升级｜万金油跑鞋】\n'
            '◆ Air Zoom气垫单元，响应式回弹\n'
            '◆ ReactX泡棉中底，能量回馈提升13%\n'
            '◆ Flyknit飞织鞋面，轻盈透气\n'
            '◆ 华夫格橡胶外底，耐磨防滑\n'
            '◆ 后跟环抱式TPU，稳定支撑\n'
            '◆ 男款41码约265g，日常5-10km最佳搭档'
        ),
        'price': 999, 'discount': 799,
        'cat': 5, 'brand': 4, 'stock': 211, 'sales': 6230, 'weight': 0.27,
        'hot': True, 'new': True,
        'pics': [44, 45],
    },
    {
        'name': '安踏 冠军系列 专业跑步速干T恤 男女同款',
        'desc': (
            '【运动必备｜A-COOLDRY瞬干科技】\n'
            '◆ A-COOLDRY瞬干科技，汗水快速蒸发不粘身\n'
            '◆ 激光切割透气网孔，腋下/后背关键区加倍透气\n'
            '◆ 四面弹力面料，大幅度运动无束缚\n'
            '◆ UPF50+防紫外线，户外跑步不怕晒\n'
            '◆ 反光条设计，夜跑更安全\n'
            '【颜色】黑/白/荧光绿/深蓝\n【尺码】S-3XL'
        ),
        'price': 199, 'discount': 129,
        'cat': 5, 'brand': 9, 'stock': 678, 'sales': 23450, 'weight': 0.15,
        'hot': True, 'new': False,
        'pics': [46, 47],
    },
]


# ════════════════════════════════════════════
# 图片下载
# ════════════════════════════════════════════

def download_image(url, max_size_mb=3, timeout=45):
    """下载图片，返回二进制数据"""
    try:
        resp = requests.get(
            url,
            timeout=timeout,
            allow_redirects=True,
            headers={
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36'
            }
        )
        resp.raise_for_status()

        content = resp.content
        if len(content) < 500:
            return None

        # 检测图片格式
        if content[:2] == b'\xff\xd8' or content[:8] == b'\x89PNG\r\n\x1a\n':
            pass
        else:
            content_type = resp.headers.get('Content-Type', '')
            if 'image' not in content_type.lower():
                return None

        size_mb = len(content) / (1024 * 1024)
        if size_mb > max_size_mb:
            print(f'    ⚠️ 图片过大 ({size_mb:.1f}MB)，跳过')
            return None

        return content

    except Exception as e:
        print(f'    ❌ 下载失败: {e}')
        return None


def get_picsum_url(pic_id, width=600, height=400):
    """生成 picsum.photos 图片URL"""
    return f'https://picsum.photos/id/{pic_id}/{width}/{height}'


# ════════════════════════════════════════════
# 主流程
# ════════════════════════════════════════════

@transaction.atomic
def main():
    print('=' * 70)
    print('🚀 商品数据优化脚本')
    print('   - 真实商品名称 & 详细描述')
    print('   - 从 picsum.photos 下载真实图片 → BLOB 存储')
    print('=' * 70)
    print()

    # ─── Step 1: 清理旧数据 ───
    print('[1/5] 清理旧数据...')
    ProductImage.objects.all().delete()
    Products.objects.all().delete()
    Brand.objects.all().delete()
    #Category.objects.all().delete()  # 不删分类，手动创建
    print('      ✅ 旧数据已清除')

    # ─── Step 2: 创建分类 ───
    print('[2/5] 创建分类...')
    categories = {}
    for idx, (name, parent_name, desc) in enumerate(CATEGORIES_NEW):
        cat, created = Category.objects.get_or_create(
            name=name,
            defaults={'description': desc, 'sort_order': idx * 10, 'is_active': True}
        )
        categories[idx] = cat
        print(f'      {cat.id}: {name}')
    print(f'      ✅ {len(categories)} 个分类已创建')

    # ─── Step 3: 创建品牌 ───
    print('[3/5] 创建品牌...')
    brands = {}
    for idx, brand_name in enumerate(BRANDS_NEW):
        brand, created = Brand.objects.get_or_create(
            name=brand_name,
            defaults={
                'description': f'{brand_name}官方品牌',
                'sort_order': idx * 10,
                'is_active': True
            }
        )
        brands[idx] = brand
        print(f'      {brand.id}: {brand_name}')
    print(f'      ✅ {len(brands)} 个品牌已创建')

    # ─── Step 4: 下载图片并创建商品 ───
    print(f'\n[4/5] 下载图片并创建 {len(PRODUCTS_NEW)} 个商品...')
    print()

    total_products = len(PRODUCTS_NEW)
    success_count = 0
    error_count = 0
    total_images = 0

    for idx, prod_data in enumerate(PRODUCTS_NEW, 1):
        name = prod_data['name']
        cat = categories[prod_data['cat']]
        brand = brands.get(prod_data['brand'])
        seller = SellerProfile.objects.order_by('?').first()

        # 创建商品
        product = Products.objects.create(
            seller=seller,
            name=name,
            description=prod_data['desc'].strip(),
            price=prod_data['price'],
            discount_price=prod_data.get('discount'),
            category=cat,
            brand=brand,
            stock=prod_data['stock'],
            sales=prod_data['sales'],
            status=1,
            is_hot=prod_data.get('hot', False),
            is_new=prod_data.get('new', False),
            is_recommend=random.choice([True, False]),
            tags=name.split()[0] if ' ' in name else name[:4],
            weight=prod_data.get('weight', 0.5),
        )

        # 下载并添加图片
        pic_ids = prod_data.get('pics', [0])
        for pic_order, pic_id in enumerate(pic_ids):
            url = get_picsum_url(pic_id, width=600, height=400)
            print(f'    [{idx}/{total_products}] {name[:30]:30s} '
                  f'→ pic #{pic_id:>3d} ', end='', flush=True)

            image_data = download_image(url, max_size_mb=2)
            if image_data:
                ProductImage.objects.create(
                    product=product,
                    image_blob=image_data,
                    is_primary=(pic_order == 0),
                    sort_order=pic_order,
                )
                size_kb = len(image_data) / 1024
                print(f'✅ {size_kb:.0f}KB')
                total_images += 1
            else:
                print(f'⚠️ 跳过')

            time.sleep(0.3)  # 礼貌间隔，避免请求过快

        success_count += 1

    # ─── Step 5: 统计 ───
    print()
    print('[5/5] 完成！📊 数据统计:')
    print(f'      ┌─────────────────────────┐')
    print(f'      │ 商品:   {Products.objects.count():>4d}             │')
    print(f'      │ 图片:   {ProductImage.objects.count():>4d} (BLOB)     │')
    print(f'      │ 分类:   {Category.objects.count():>4d}             │')
    print(f'      │ 品牌:   {Brand.objects.count():>4d}             │')
    print(f'      │ 卖家:   {SellerProfile.objects.count():>4d}             │')
    print(f'      └─────────────────────────┘')
    print()
    print('✨ 优化完成！所有商品图片已以BLOB形式存入数据库。')
    print('   启动项目后即可在前端看到真实图片和商品介绍。')


if __name__ == '__main__':
    main()