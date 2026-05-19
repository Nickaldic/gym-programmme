<template>
<div class="content">
	<div class="text" :style='{"margin":"50px auto","fontSize":"24px","color":"rgb(51, 51, 51)","textAlign":"center","fontWeight":"bold"}'>欢迎使用 {{this.$project.projectName}}</div>
    <div class="cardView">
        <div class="cards" :style='{"margin":"0 0 20px 0","alignItems":"center","flexDirection":"column","justifyContent":"center","display":"flex"}'>
			<div :style='{"boxShadow":"0 1px 6px rgba(0,0,0,.3)","margin":"5px 10px","borderRadius":"4px","display":"flex"}' v-if="isAuth('jianshenqicai','首页总数')">
				<div :style='{"width":"80px","background":"#b8de4a","height":"80px"}'></div>
				<div :style='{"width":"160px","alignItems":"center","flexDirection":"column","justifyContent":"center","display":"flex"}'>
					<div :style='{"margin":"5px 0","lineHeight":"24px","fontSize":"20px","color":"#333","fontWeight":"bold","height":"24px"}'>{{jianshenqicaiCount}}</div>
					<div :style='{"margin":"5px 0","lineHeight":"24px","fontSize":"16px","color":"#666","height":"24px"}'>健身器材总数</div>
				</div>
			</div>
			<div :style='{"boxShadow":"0 1px 6px rgba(0,0,0,.3)","margin":"5px 10px","borderRadius":"4px","display":"flex"}' v-if="isAuth('jianshenyuyue','首页总数')">
				<div :style='{"width":"80px","background":"#b8de4a","height":"80px"}'></div>
				<div :style='{"width":"160px","alignItems":"center","flexDirection":"column","justifyContent":"center","display":"flex"}'>
					<div :style='{"margin":"5px 0","lineHeight":"24px","fontSize":"20px","color":"#333","fontWeight":"bold","height":"24px"}'>{{jianshenyuyueCount}}</div>
					<div :style='{"margin":"5px 0","lineHeight":"24px","fontSize":"16px","color":"#666","height":"24px"}'>健身预约总数</div>
				</div>
			</div>
			<div :style='{"boxShadow":"0 1px 6px rgba(0,0,0,.3)","margin":"5px 10px","borderRadius":"4px","display":"flex"}' v-if="isAuth('kechengyuyue','首页总数')">
				<div :style='{"width":"80px","background":"#b8de4a","height":"80px"}'></div>
				<div :style='{"width":"160px","alignItems":"center","flexDirection":"column","justifyContent":"center","display":"flex"}'>
					<div :style='{"margin":"5px 0","lineHeight":"24px","fontSize":"20px","color":"#333","fontWeight":"bold","height":"24px"}'>{{kechengyuyueCount}}</div>
					<div :style='{"margin":"5px 0","lineHeight":"24px","fontSize":"16px","color":"#666","height":"24px"}'>课程预约总数</div>
				</div>
			</div>
        </div>
        <div style="display: flex;align-items: center;width: 100%;margin-bottom: 10px;">
            <el-card style="width: 33.3%;margin: 0 10px;" v-if="isAuth('jianshenqicai','首页统计')">
                <div id="jianshenqicaiChart1" style="width:100%;height:400px;"></div>
            </el-card>
            <el-card style="width: 33.3%;margin: 0 10px;" v-if="isAuth('jianshenyuyue','首页统计')">
                <div id="jianshenyuyueChart1" style="width:100%;height:400px;"></div>
            </el-card>
            <el-card style="width: 33.3%;margin: 0 10px;" v-if="isAuth('kechengyuyue','首页统计')">
                <div id="kechengyuyueChart1" style="width:100%;height:400px;"></div>
            </el-card>
        </div>
    </div>
</div>
</template>
<script>
//3
import router from '@/router/router-static'
import * as echarts from 'echarts'
export default {
	data() {
		return {
            jianshenqicaiCount: 0,
            jianshenyuyueCount: 0,
            kechengyuyueCount: 0,
		};
	},
  mounted(){
    this.init();
    this.getjianshenqicaiCount();
    this.jianshenqicaiChat1();
    this.getjianshenyuyueCount();
    this.jianshenyuyueChat1();
    this.getkechengyuyueCount();
    this.kechengyuyueChat1();
  },
  methods:{
    init(){
        if(this.$storage.get('Token')){
        this.$http({
            url: `${this.$storage.get('sessionTable')}/session`,
            method: "get"
        }).then(({ data }) => {
            if (data && data.code != 0) {
            router.push({ name: 'login' })
            }
        });
        }else{
            router.push({ name: 'login' })
        }
    },
    getjianshenqicaiCount() {
        this.$http({
            url: `jianshenqicai/count`,
            method: "get"
        }).then(({
            data
        }) => {
            if (data && data.code == 0) {
                this.jianshenqicaiCount = data.data
            }
        })
    },

    jianshenqicaiChat1() {
      this.$nextTick(()=>{
        // qicaimingcheng qicaimingcheng
        //  shuliang

        var jianshenqicaiChart1 = echarts.init(document.getElementById("jianshenqicaiChart1"),'fresh-cut');
        this.$http({
            url: `jianshenqicai/value/qicaimingcheng/shuliang`,
            method: "get",
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].qicaimingcheng);
                    yAxis.push(parseFloat((res[i].total)));
                    pArray.push({
                        value: parseFloat((res[i].total)),
                        name: res[i].qicaimingcheng
                    })
                }
                var option = {};
                option = {
                    title: {
                        text: '器材库存统计',
                        left: 'center'
                    },
                    tooltip: {
                      trigger: 'item',
                      formatter: '{b} : {c}'
                    },
                    xAxis: {
                        type: 'category',
                        data: xAxis
                    },
                    yAxis: {
                        type: 'value'
                    },
                    series: [{
                        data: yAxis,
                        type: 'bar'
                    }]
                };
                // 使用刚指定的配置项和数据显示图表。
                jianshenqicaiChart1.setOption(option);
                  //根据窗口的大小变动图表
                window.onresize = function() {
                    jianshenqicaiChart1.resize();
                };
            }
        });
      })
    },






    getjianshenyuyueCount() {
        this.$http({
            url: `jianshenyuyue/count`,
            method: "get"
        }).then(({
            data
        }) => {
            if (data && data.code == 0) {
                this.jianshenyuyueCount = data.data
            }
        })
    },

    jianshenyuyueChat1() {
      this.$nextTick(()=>{

        var jianshenyuyueChart1 = echarts.init(document.getElementById("jianshenyuyueChart1"),'fresh-cut');
        this.$http({
            url: "jianshenyuyue/group/yuyueshijian",
            method: "get",
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].yuyueshijian);
                    yAxis.push(parseFloat((res[i].total)));
                    pArray.push({
                        value: parseFloat((res[i].total)),
                        name: res[i].yuyueshijian
                    })
                }
                var option = {};
                option = {
                    title: {
                        text: '预约时间统计',
                        left: 'center'
                    },
                    tooltip: {
                      trigger: 'item',
                      formatter: '{b} : {c}'
                    },
                    xAxis: {
                        type: 'category',
                        boundaryGap: false,
                        data: xAxis
                    },
                    yAxis: {
                        type: 'value'
                    },
                    series: [{
                        data: yAxis,
                        type: 'line',
                        smooth: true
                    }]
                };
                // 使用刚指定的配置项和数据显示图表。
                jianshenyuyueChart1.setOption(option);
                  //根据窗口的大小变动图表
                window.onresize = function() {
                    jianshenyuyueChart1.resize();
                };
            }
        });
      })
    },






    getkechengyuyueCount() {
        this.$http({
            url: `kechengyuyue/count`,
            method: "get"
        }).then(({
            data
        }) => {
            if (data && data.code == 0) {
                this.kechengyuyueCount = data.data
            }
        })
    },

    kechengyuyueChat1() {
      this.$nextTick(()=>{

        var kechengyuyueChart1 = echarts.init(document.getElementById("kechengyuyueChart1"),'fresh-cut');
        this.$http({
            url: "kechengyuyue/group/jiaolianxingming",
            method: "get",
        }).then(({ data }) => {
            if (data && data.code === 0) {
                let res = data.data;
                let xAxis = [];
                let yAxis = [];
                let pArray = []
                for(let i=0;i<res.length;i++){
                    xAxis.push(res[i].jiaolianxingming);
                    yAxis.push(parseFloat((res[i].total)));
                    pArray.push({
                        value: parseFloat((res[i].total)),
                        name: res[i].jiaolianxingming
                    })
                }
                var option = {};
                option = {
                        title: {
                            text: '课程预约统计',
                            left: 'center'
                        },
                        tooltip: {
                          trigger: 'item',
                          formatter: '{b} : {c} ({d}%)'
                        },
                        series: [
                            {
                                type: 'pie',
                                radius: ['25%', '55%'],
                                center: ['50%', '60%'],
                                data: pArray,
                                emphasis: {
                                    itemStyle: {
                                        shadowBlur: 10,
                                        shadowOffsetX: 0,
                                        shadowColor: 'rgba(0, 0, 0, 0.5)'
                                    }
                                }
                            }
                        ]
                };
                // 使用刚指定的配置项和数据显示图表。
                kechengyuyueChart1.setOption(option);
                  //根据窗口的大小变动图表
                window.onresize = function() {
                    kechengyuyueChart1.resize();
                };
            }
        });
      })
    },






  }
};
</script>
<style lang="scss" scoped>
    .cardView {
        display: flex;
        flex-wrap: wrap;
        width: 100%;

        .cards {
            display: flex;
            align-items: center;
            width: 100%;
            margin-bottom: 10px;
            justify-content: center;
            .card {
                width: calc(25% - 20px);
                margin: 0 10px;
                /deep/.el-card__body{
                    padding: 0;
                }
            }
        }
    }
</style>
