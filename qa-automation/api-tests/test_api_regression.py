import os
import time
import unittest
from typing import Dict, List

import requests


BASE_URL = os.environ.get("GYM_BASE_URL", "http://127.0.0.1:8080/springboot2y6s2")
USER_USERNAME = os.environ.get("GYM_USER_USERNAME", "user1")
USER_PASSWORD = os.environ.get("GYM_USER_PASSWORD", "user1")
USER_ID = int(os.environ.get("GYM_USER_ID", "11"))
PRODUCT_ID = int(os.environ.get("GYM_PRODUCT_ID", "81"))


class GymApiRegressionTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.session = requests.Session()
        cls.session.headers.update({"Accept": "application/json"})
        token = cls._login()
        cls.session.headers.update({"Token": token})
        cls.created_booking_ids: List[int] = []
        cls.created_cart_ids: List[int] = []
        cls.created_order_ids: List[int] = []

    def setUp(self):
        self.session.headers.update({"Token": self._login()})

    @classmethod
    def tearDownClass(cls):
        for cart_id in cls.created_cart_ids:
            cls.session.post(f"{BASE_URL}/cart/delete", json=[cart_id], timeout=15)
        for booking_id in cls.created_booking_ids:
            cls.session.post(f"{BASE_URL}/kechengyuyue/delete", json=[booking_id], timeout=15)
        for order_id in cls.created_order_ids:
            cls.session.post(f"{BASE_URL}/orders/delete", json=[order_id], timeout=15)
        cls.session.close()

    @classmethod
    def _login(cls) -> str:
        response = requests.post(
            f"{BASE_URL}/yonghu/login",
            params={"username": USER_USERNAME, "password": USER_PASSWORD},
            timeout=15,
        )
        response.raise_for_status()
        payload = response.json()
        assert payload["code"] == 0, payload
        return payload["token"]

    def test_login_success(self):
        response = requests.post(
            f"{BASE_URL}/yonghu/login",
            params={"username": USER_USERNAME, "password": USER_PASSWORD},
            timeout=15,
        )
        payload = response.json()
        self.assertEqual(0, payload["code"])
        self.assertTrue(payload["token"])

    def test_course_booking_regression(self):
        booking_no = f"API-BOOK-{int(time.time() * 1000)}"
        payload = {
            "yuyuebianhao": booking_no,
            "kechengmingcheng": "课程名称1",
            "kechengleixing": "课程类型1",
            "changdimingcheng": "场地名称1",
            "shangkeshijian": "自动化时间段",
            "yuyuerenshu": 1,
            "jiaolianzhanghao": "教练账号1",
            "jiaolianxingming": "教练姓名1",
            "baomingbeizhu": "API 回归预约",
            "zhanghao": USER_USERNAME,
            "xingming": "用户1",
            "shoujihaoma": "13800000001",
            "sfsh": "否",
            "shhf": "",
        }
        create_response = self.session.post(f"{BASE_URL}/kechengyuyue/add", json=payload, timeout=15)
        self.assertEqual(0, create_response.json()["code"])

        page_response = self.session.get(
            f"{BASE_URL}/kechengyuyue/page",
            params={"page": 1, "limit": 10, "yuyuebianhao": booking_no},
            timeout=15,
        )
        page_payload = page_response.json()
        self.assertEqual(0, page_payload["code"])
        record = page_payload["data"]["list"][0]
        self.created_booking_ids.append(record["id"])
        self.assertEqual(booking_no, record["yuyuebianhao"])
        self.assertEqual(USER_USERNAME, record["zhanghao"])

    def test_add_to_cart_regression(self):
        self._delete_existing_cart_items(PRODUCT_ID)
        product = self._get_product(PRODUCT_ID)
        payload = {
            "tablename": "jianshenshangpin",
            "userid": USER_ID,
            "goodid": PRODUCT_ID,
            "goodname": product["shangpinmingcheng"],
            "picture": product["shangpintupian"].split(",")[0],
            "buynumber": 1,
            "price": product["price"],
            "discountprice": product["price"],
            "goodtype": product["shangpinzhonglei"],
        }
        create_response = self.session.post(f"{BASE_URL}/cart/save", json=payload, timeout=15)
        self.assertEqual(0, create_response.json()["code"])

        list_response = self.session.get(
            f"{BASE_URL}/cart/list",
            params={"page": 1, "limit": 10, "userid": USER_ID, "goodid": PRODUCT_ID},
            timeout=15,
        )
        list_payload = list_response.json()
        self.assertEqual(0, list_payload["code"])
        record = list_payload["data"]["list"][0]
        self.created_cart_ids.append(record["id"])
        self.assertEqual(PRODUCT_ID, record["goodid"])
        self.assertEqual(1, record["buynumber"])

    def test_submit_order_regression(self):
        order_no = f"API-ORDER-{int(time.time() * 1000)}"
        payload = {
            "orderid": order_no,
            "tablename": "jianshenshangpin",
            "userid": USER_ID,
            "goodid": PRODUCT_ID,
            "goodname": "商品名称1",
            "picture": "upload/jianshenshangpin_shangpintupian1.jpg",
            "buynumber": 1,
            "price": 99.9,
            "discountprice": 99.9,
            "total": 99.9,
            "discounttotal": 99.9,
            "type": 1,
            "status": "已支付",
            "address": "宇宙银河系金星1号",
            "tel": "13823888881",
            "consignee": "金某",
            "remark": "API 下单回归",
            "logistics": "",
            "goodtype": "商品种类1",
        }
        create_response = self.session.post(f"{BASE_URL}/orders/add", json=payload, timeout=15)
        self.assertEqual(0, create_response.json()["code"])

        page_response = self.session.get(
            f"{BASE_URL}/orders/page",
            params={"page": 1, "limit": 10, "orderid": order_no},
            timeout=15,
        )
        page_payload = page_response.json()
        self.assertEqual(0, page_payload["code"])
        record = page_payload["data"]["list"][0]
        self.created_order_ids.append(record["id"])
        self.assertEqual(order_no, record["orderid"])
        self.assertEqual("已支付", record["status"])

    def _delete_existing_cart_items(self, product_id: int):
        response = self.session.get(
            f"{BASE_URL}/cart/list",
            params={"page": 1, "limit": 20, "userid": USER_ID, "goodid": product_id},
            timeout=15,
        )
        payload = response.json()
        for item in payload["data"]["list"]:
            self.session.post(f"{BASE_URL}/cart/delete", json=[item["id"]], timeout=15)

    def _get_product(self, product_id: int) -> Dict:
        response = self.session.get(f"{BASE_URL}/jianshenshangpin/detail/{product_id}", timeout=15)
        payload = response.json()
        self.assertEqual(0, payload["code"])
        return payload["data"]


if __name__ == "__main__":
    unittest.main(verbosity=2)
