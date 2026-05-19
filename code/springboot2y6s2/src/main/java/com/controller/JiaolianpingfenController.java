package com.controller;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.JiaolianpingfenEntity;
import com.entity.view.JiaolianpingfenView;

import com.service.JiaolianpingfenService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MD5Util;
import com.utils.MPUtil;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 教练评分
 * 后端接口
 * @author 
 * @email 
 * @date 2023-01-17 14:57:29
 */
@RestController
@RequestMapping("/jiaolianpingfen")
public class JiaolianpingfenController {
    @Autowired
    private JiaolianpingfenService jiaolianpingfenService;


    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,JiaolianpingfenEntity jiaolianpingfen,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("jiaolian")) {
			jiaolianpingfen.setJiaolianzhanghao((String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yonghu")) {
			jiaolianpingfen.setZhanghao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<JiaolianpingfenEntity> ew = new EntityWrapper<JiaolianpingfenEntity>();

		PageUtils page = jiaolianpingfenService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jiaolianpingfen), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,JiaolianpingfenEntity jiaolianpingfen, 
		HttpServletRequest request){
        EntityWrapper<JiaolianpingfenEntity> ew = new EntityWrapper<JiaolianpingfenEntity>();

		PageUtils page = jiaolianpingfenService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, jiaolianpingfen), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( JiaolianpingfenEntity jiaolianpingfen){
       	EntityWrapper<JiaolianpingfenEntity> ew = new EntityWrapper<JiaolianpingfenEntity>();
      	ew.allEq(MPUtil.allEQMapPre( jiaolianpingfen, "jiaolianpingfen")); 
        return R.ok().put("data", jiaolianpingfenService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(JiaolianpingfenEntity jiaolianpingfen){
        EntityWrapper< JiaolianpingfenEntity> ew = new EntityWrapper< JiaolianpingfenEntity>();
 		ew.allEq(MPUtil.allEQMapPre( jiaolianpingfen, "jiaolianpingfen")); 
		JiaolianpingfenView jiaolianpingfenView =  jiaolianpingfenService.selectView(ew);
		return R.ok("查询教练评分成功").put("data", jiaolianpingfenView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        JiaolianpingfenEntity jiaolianpingfen = jiaolianpingfenService.selectById(id);
        return R.ok().put("data", jiaolianpingfen);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        JiaolianpingfenEntity jiaolianpingfen = jiaolianpingfenService.selectById(id);
        return R.ok().put("data", jiaolianpingfen);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody JiaolianpingfenEntity jiaolianpingfen, HttpServletRequest request){
    	jiaolianpingfen.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(jiaolianpingfen);
        jiaolianpingfenService.insert(jiaolianpingfen);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody JiaolianpingfenEntity jiaolianpingfen, HttpServletRequest request){
    	jiaolianpingfen.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(jiaolianpingfen);
        jiaolianpingfenService.insert(jiaolianpingfen);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody JiaolianpingfenEntity jiaolianpingfen, HttpServletRequest request){
        //ValidatorUtils.validateEntity(jiaolianpingfen);
        jiaolianpingfenService.updateById(jiaolianpingfen);//全部更新
        return R.ok();
    }


    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        jiaolianpingfenService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
    /**
     * 提醒接口
     */
	@RequestMapping("/remind/{columnName}/{type}")
	public R remindCount(@PathVariable("columnName") String columnName, HttpServletRequest request, 
						 @PathVariable("type") String type,@RequestParam Map<String, Object> map) {
		map.put("column", columnName);
		map.put("type", type);
		
		if(type.equals("2")) {
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
			Calendar c = Calendar.getInstance();
			Date remindStartDate = null;
			Date remindEndDate = null;
			if(map.get("remindstart")!=null) {
				Integer remindStart = Integer.parseInt(map.get("remindstart").toString());
				c.setTime(new Date()); 
				c.add(Calendar.DAY_OF_MONTH,remindStart);
				remindStartDate = c.getTime();
				map.put("remindstart", sdf.format(remindStartDate));
			}
			if(map.get("remindend")!=null) {
				Integer remindEnd = Integer.parseInt(map.get("remindend").toString());
				c.setTime(new Date());
				c.add(Calendar.DAY_OF_MONTH,remindEnd);
				remindEndDate = c.getTime();
				map.put("remindend", sdf.format(remindEndDate));
			}
		}
		
		Wrapper<JiaolianpingfenEntity> wrapper = new EntityWrapper<JiaolianpingfenEntity>();
		if(map.get("remindstart")!=null) {
			wrapper.ge(columnName, map.get("remindstart"));
		}
		if(map.get("remindend")!=null) {
			wrapper.le(columnName, map.get("remindend"));
		}

		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("jiaolian")) {
			wrapper.eq("jiaolianzhanghao", (String)request.getSession().getAttribute("username"));
		}
		if(tableName.equals("yonghu")) {
			wrapper.eq("zhanghao", (String)request.getSession().getAttribute("username"));
		}

		int count = jiaolianpingfenService.selectCount(wrapper);
		return R.ok().put("count", count);
	}
	








}
