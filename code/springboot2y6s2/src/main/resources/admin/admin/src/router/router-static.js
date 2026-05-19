import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
    import dakaxinxi from '@/views/modules/dakaxinxi/list'
    import jianshenkecheng from '@/views/modules/jianshenkecheng/list'
    import discussjianshenqicai from '@/views/modules/discussjianshenqicai/list'
    import qicaileixing from '@/views/modules/qicaileixing/list'
    import qicaiguihai from '@/views/modules/qicaiguihai/list'
    import qicaipingfen from '@/views/modules/qicaipingfen/list'
    import jianshenqicai from '@/views/modules/jianshenqicai/list'
    import diaokeshenqing from '@/views/modules/diaokeshenqing/list'
    import jiaolianpingfen from '@/views/modules/jiaolianpingfen/list'
    import yuyuequxiao from '@/views/modules/yuyuequxiao/list'
    import jianshenjiaolian from '@/views/modules/jianshenjiaolian/list'
    import systemintro from '@/views/modules/systemintro/list'
    import yonghu from '@/views/modules/yonghu/list'
    import jianshenchangdi from '@/views/modules/jianshenchangdi/list'
    import discussjianshenshangpin from '@/views/modules/discussjianshenshangpin/list'
    import kechengyuyue from '@/views/modules/kechengyuyue/list'
    import discussjianshenkecheng from '@/views/modules/discussjianshenkecheng/list'
    import news from '@/views/modules/news/list'
    import aboutus from '@/views/modules/aboutus/list'
    import jiaolian from '@/views/modules/jiaolian/list'
    import shangpinzhonglei from '@/views/modules/shangpinzhonglei/list'
    import discussjianshenjiaolian from '@/views/modules/discussjianshenjiaolian/list'
    import discussjianshenchangdi from '@/views/modules/discussjianshenchangdi/list'
    import kechengleixing from '@/views/modules/kechengleixing/list'
    import qicaizujie from '@/views/modules/qicaizujie/list'
    import jianshenyuyue from '@/views/modules/jianshenyuyue/list'
    import messages from '@/views/modules/messages/list'
    import orders from '@/views/modules/orders/list'
    import config from '@/views/modules/config/list'
    import jianshenshangpin from '@/views/modules/jianshenshangpin/list'


//2.配置路由   注意：名字
const routes = [{
    path: '/index',
    name: '首页',
    component: Index,
    children: [{
      // 这里不设置值，是把main作为默认页面
      path: '/',
      name: '首页',
      component: Home,
      meta: {icon:'', title:'center'}
    }, {
      path: '/updatePassword',
      name: '修改密码',
      component: UpdatePassword,
      meta: {icon:'', title:'updatePassword'}
    }, {
      path: '/pay',
      name: '支付',
      component: pay,
      meta: {icon:'', title:'pay'}
    }, {
      path: '/center',
      name: '个人信息',
      component: center,
      meta: {icon:'', title:'center'}
    }
      ,{
	path: '/dakaxinxi',
        name: '打卡信息',
        component: dakaxinxi
      }
      ,{
	path: '/jianshenkecheng',
        name: '健身课程',
        component: jianshenkecheng
      }
      ,{
	path: '/discussjianshenqicai',
        name: '健身器材评论',
        component: discussjianshenqicai
      }
      ,{
	path: '/qicaileixing',
        name: '器材类型',
        component: qicaileixing
      }
      ,{
	path: '/qicaiguihai',
        name: '器材归还',
        component: qicaiguihai
      }
      ,{
	path: '/qicaipingfen',
        name: '器材评分',
        component: qicaipingfen
      }
      ,{
	path: '/jianshenqicai',
        name: '健身器材',
        component: jianshenqicai
      }
      ,{
	path: '/diaokeshenqing',
        name: '调课申请',
        component: diaokeshenqing
      }
      ,{
	path: '/jiaolianpingfen',
        name: '教练评分',
        component: jiaolianpingfen
      }
      ,{
	path: '/yuyuequxiao',
        name: '预约取消',
        component: yuyuequxiao
      }
      ,{
	path: '/jianshenjiaolian',
        name: '健身教练',
        component: jianshenjiaolian
      }
      ,{
	path: '/systemintro',
        name: '系统简介',
        component: systemintro
      }
      ,{
	path: '/yonghu',
        name: '用户',
        component: yonghu
      }
      ,{
	path: '/jianshenchangdi',
        name: '健身场地',
        component: jianshenchangdi
      }
      ,{
	path: '/discussjianshenshangpin',
        name: '健身商品评论',
        component: discussjianshenshangpin
      }
      ,{
	path: '/kechengyuyue',
        name: '课程预约',
        component: kechengyuyue
      }
      ,{
	path: '/discussjianshenkecheng',
        name: '健身课程评论',
        component: discussjianshenkecheng
      }
      ,{
	path: '/news',
        name: '新闻活动',
        component: news
      }
      ,{
	path: '/aboutus',
        name: '关于我们',
        component: aboutus
      }
      ,{
	path: '/jiaolian',
        name: '教练',
        component: jiaolian
      }
      ,{
	path: '/shangpinzhonglei',
        name: '商品种类',
        component: shangpinzhonglei
      }
      ,{
	path: '/discussjianshenjiaolian',
        name: '健身教练评论',
        component: discussjianshenjiaolian
      }
      ,{
	path: '/discussjianshenchangdi',
        name: '健身场地评论',
        component: discussjianshenchangdi
      }
      ,{
	path: '/kechengleixing',
        name: '课程类型',
        component: kechengleixing
      }
      ,{
	path: '/qicaizujie',
        name: '器材租借',
        component: qicaizujie
      }
      ,{
	path: '/jianshenyuyue',
        name: '健身预约',
        component: jianshenyuyue
      }
      ,{
	path: '/messages',
        name: '留言板管理',
        component: messages
      }
      ,{
        path: '/orders/:status',
        name: '订单管理',
        component: orders
      }
      ,{
	path: '/config',
        name: '轮播图管理',
        component: config
      }
      ,{
	path: '/jianshenshangpin',
        name: '健身商品',
        component: jianshenshangpin
      }
    ]
  },
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: {icon:'', title:'login'}
  },
  {
    path: '/register',
    name: 'register',
    component: register,
    meta: {icon:'', title:'register'}
  },
  {
    path: '/',
    name: '首页',
    redirect: '/index'
  }, /*默认跳转路由*/
  {
    path: '*',
    component: NotFound
  }
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
  mode: 'hash',
  /*hash模式改为history*/
  routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}
export default router;
