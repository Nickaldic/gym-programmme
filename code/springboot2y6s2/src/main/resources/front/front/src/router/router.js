import VueRouter from 'vue-router'

//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Messages from '../pages/messages/list'
import Storeup from '../pages/storeup/list'
import AddrList from '../pages/shop-address/list'
import AddrAdd from '../pages/shop-address/addOrUpdate'
import Order from '../pages/shop-order/list'
import OrderConfirm from '../pages/shop-order/confirm'
import Cart from '../pages/shop-cart/list'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import yonghuList from '../pages/yonghu/list'
import yonghuDetail from '../pages/yonghu/detail'
import yonghuAdd from '../pages/yonghu/add'
import jiaolianList from '../pages/jiaolian/list'
import jiaolianDetail from '../pages/jiaolian/detail'
import jiaolianAdd from '../pages/jiaolian/add'
import jianshenjiaolianList from '../pages/jianshenjiaolian/list'
import jianshenjiaolianDetail from '../pages/jianshenjiaolian/detail'
import jianshenjiaolianAdd from '../pages/jianshenjiaolian/add'
import jianshenkechengList from '../pages/jianshenkecheng/list'
import jianshenkechengDetail from '../pages/jianshenkecheng/detail'
import jianshenkechengAdd from '../pages/jianshenkecheng/add'
import kechengleixingList from '../pages/kechengleixing/list'
import kechengleixingDetail from '../pages/kechengleixing/detail'
import kechengleixingAdd from '../pages/kechengleixing/add'
import jianshenqicaiList from '../pages/jianshenqicai/list'
import jianshenqicaiDetail from '../pages/jianshenqicai/detail'
import jianshenqicaiAdd from '../pages/jianshenqicai/add'
import qicaileixingList from '../pages/qicaileixing/list'
import qicaileixingDetail from '../pages/qicaileixing/detail'
import qicaileixingAdd from '../pages/qicaileixing/add'
import jianshenshangpinList from '../pages/jianshenshangpin/list'
import jianshenshangpinDetail from '../pages/jianshenshangpin/detail'
import jianshenshangpinAdd from '../pages/jianshenshangpin/add'
import shangpinzhongleiList from '../pages/shangpinzhonglei/list'
import shangpinzhongleiDetail from '../pages/shangpinzhonglei/detail'
import shangpinzhongleiAdd from '../pages/shangpinzhonglei/add'
import jianshenchangdiList from '../pages/jianshenchangdi/list'
import jianshenchangdiDetail from '../pages/jianshenchangdi/detail'
import jianshenchangdiAdd from '../pages/jianshenchangdi/add'
import jianshenyuyueList from '../pages/jianshenyuyue/list'
import jianshenyuyueDetail from '../pages/jianshenyuyue/detail'
import jianshenyuyueAdd from '../pages/jianshenyuyue/add'
import kechengyuyueList from '../pages/kechengyuyue/list'
import kechengyuyueDetail from '../pages/kechengyuyue/detail'
import kechengyuyueAdd from '../pages/kechengyuyue/add'
import qicaizujieList from '../pages/qicaizujie/list'
import qicaizujieDetail from '../pages/qicaizujie/detail'
import qicaizujieAdd from '../pages/qicaizujie/add'
import qicaiguihaiList from '../pages/qicaiguihai/list'
import qicaiguihaiDetail from '../pages/qicaiguihai/detail'
import qicaiguihaiAdd from '../pages/qicaiguihai/add'
import yuyuequxiaoList from '../pages/yuyuequxiao/list'
import yuyuequxiaoDetail from '../pages/yuyuequxiao/detail'
import yuyuequxiaoAdd from '../pages/yuyuequxiao/add'
import diaokeshenqingList from '../pages/diaokeshenqing/list'
import diaokeshenqingDetail from '../pages/diaokeshenqing/detail'
import diaokeshenqingAdd from '../pages/diaokeshenqing/add'
import jiaolianpingfenList from '../pages/jiaolianpingfen/list'
import jiaolianpingfenDetail from '../pages/jiaolianpingfen/detail'
import jiaolianpingfenAdd from '../pages/jiaolianpingfen/add'
import qicaipingfenList from '../pages/qicaipingfen/list'
import qicaipingfenDetail from '../pages/qicaipingfen/detail'
import qicaipingfenAdd from '../pages/qicaipingfen/add'
import dakaxinxiList from '../pages/dakaxinxi/list'
import dakaxinxiDetail from '../pages/dakaxinxi/detail'
import dakaxinxiAdd from '../pages/dakaxinxi/add'
import aboutusList from '../pages/aboutus/list'
import aboutusDetail from '../pages/aboutus/detail'
import aboutusAdd from '../pages/aboutus/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'messages',
					component: Messages
				},
				{
					path: 'storeup',
					component: Storeup
				},
                {
                    path: 'shop-address/list',
                    component: AddrList
                },
                {
                    path: 'shop-address/addOrUpdate',
                    component: AddrAdd
                },
				{
					path: 'shop-order/order',
					component: Order
				},
				{
					path: 'cart',
					component: Cart
				},
				{
					path: 'shop-order/orderConfirm',
					component: OrderConfirm
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'yonghu',
					component: yonghuList
				},
				{
					path: 'yonghuDetail',
					component: yonghuDetail
				},
				{
					path: 'yonghuAdd',
					component: yonghuAdd
				},
				{
					path: 'jiaolian',
					component: jiaolianList
				},
				{
					path: 'jiaolianDetail',
					component: jiaolianDetail
				},
				{
					path: 'jiaolianAdd',
					component: jiaolianAdd
				},
				{
					path: 'jianshenjiaolian',
					component: jianshenjiaolianList
				},
				{
					path: 'jianshenjiaolianDetail',
					component: jianshenjiaolianDetail
				},
				{
					path: 'jianshenjiaolianAdd',
					component: jianshenjiaolianAdd
				},
				{
					path: 'jianshenkecheng',
					component: jianshenkechengList
				},
				{
					path: 'jianshenkechengDetail',
					component: jianshenkechengDetail
				},
				{
					path: 'jianshenkechengAdd',
					component: jianshenkechengAdd
				},
				{
					path: 'kechengleixing',
					component: kechengleixingList
				},
				{
					path: 'kechengleixingDetail',
					component: kechengleixingDetail
				},
				{
					path: 'kechengleixingAdd',
					component: kechengleixingAdd
				},
				{
					path: 'jianshenqicai',
					component: jianshenqicaiList
				},
				{
					path: 'jianshenqicaiDetail',
					component: jianshenqicaiDetail
				},
				{
					path: 'jianshenqicaiAdd',
					component: jianshenqicaiAdd
				},
				{
					path: 'qicaileixing',
					component: qicaileixingList
				},
				{
					path: 'qicaileixingDetail',
					component: qicaileixingDetail
				},
				{
					path: 'qicaileixingAdd',
					component: qicaileixingAdd
				},
				{
					path: 'jianshenshangpin',
					component: jianshenshangpinList
				},
				{
					path: 'jianshenshangpinDetail',
					component: jianshenshangpinDetail
				},
				{
					path: 'jianshenshangpinAdd',
					component: jianshenshangpinAdd
				},
				{
					path: 'shangpinzhonglei',
					component: shangpinzhongleiList
				},
				{
					path: 'shangpinzhongleiDetail',
					component: shangpinzhongleiDetail
				},
				{
					path: 'shangpinzhongleiAdd',
					component: shangpinzhongleiAdd
				},
				{
					path: 'jianshenchangdi',
					component: jianshenchangdiList
				},
				{
					path: 'jianshenchangdiDetail',
					component: jianshenchangdiDetail
				},
				{
					path: 'jianshenchangdiAdd',
					component: jianshenchangdiAdd
				},
				{
					path: 'jianshenyuyue',
					component: jianshenyuyueList
				},
				{
					path: 'jianshenyuyueDetail',
					component: jianshenyuyueDetail
				},
				{
					path: 'jianshenyuyueAdd',
					component: jianshenyuyueAdd
				},
				{
					path: 'kechengyuyue',
					component: kechengyuyueList
				},
				{
					path: 'kechengyuyueDetail',
					component: kechengyuyueDetail
				},
				{
					path: 'kechengyuyueAdd',
					component: kechengyuyueAdd
				},
				{
					path: 'qicaizujie',
					component: qicaizujieList
				},
				{
					path: 'qicaizujieDetail',
					component: qicaizujieDetail
				},
				{
					path: 'qicaizujieAdd',
					component: qicaizujieAdd
				},
				{
					path: 'qicaiguihai',
					component: qicaiguihaiList
				},
				{
					path: 'qicaiguihaiDetail',
					component: qicaiguihaiDetail
				},
				{
					path: 'qicaiguihaiAdd',
					component: qicaiguihaiAdd
				},
				{
					path: 'yuyuequxiao',
					component: yuyuequxiaoList
				},
				{
					path: 'yuyuequxiaoDetail',
					component: yuyuequxiaoDetail
				},
				{
					path: 'yuyuequxiaoAdd',
					component: yuyuequxiaoAdd
				},
				{
					path: 'diaokeshenqing',
					component: diaokeshenqingList
				},
				{
					path: 'diaokeshenqingDetail',
					component: diaokeshenqingDetail
				},
				{
					path: 'diaokeshenqingAdd',
					component: diaokeshenqingAdd
				},
				{
					path: 'jiaolianpingfen',
					component: jiaolianpingfenList
				},
				{
					path: 'jiaolianpingfenDetail',
					component: jiaolianpingfenDetail
				},
				{
					path: 'jiaolianpingfenAdd',
					component: jiaolianpingfenAdd
				},
				{
					path: 'qicaipingfen',
					component: qicaipingfenList
				},
				{
					path: 'qicaipingfenDetail',
					component: qicaipingfenDetail
				},
				{
					path: 'qicaipingfenAdd',
					component: qicaipingfenAdd
				},
				{
					path: 'dakaxinxi',
					component: dakaxinxiList
				},
				{
					path: 'dakaxinxiDetail',
					component: dakaxinxiDetail
				},
				{
					path: 'dakaxinxiAdd',
					component: dakaxinxiAdd
				},
				{
					path: 'aboutus',
					component: aboutusList
				},
				{
					path: 'aboutusDetail',
					component: aboutusDetail
				},
				{
					path: 'aboutusAdd',
					component: aboutusAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
