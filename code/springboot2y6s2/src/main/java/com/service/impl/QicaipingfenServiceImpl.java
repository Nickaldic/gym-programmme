package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.QicaipingfenDao;
import com.entity.QicaipingfenEntity;
import com.service.QicaipingfenService;
import com.entity.vo.QicaipingfenVO;
import com.entity.view.QicaipingfenView;

@Service("qicaipingfenService")
public class QicaipingfenServiceImpl extends ServiceImpl<QicaipingfenDao, QicaipingfenEntity> implements QicaipingfenService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<QicaipingfenEntity> page = this.selectPage(
                new Query<QicaipingfenEntity>(params).getPage(),
                new EntityWrapper<QicaipingfenEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<QicaipingfenEntity> wrapper) {
		  Page<QicaipingfenView> page =new Query<QicaipingfenView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<QicaipingfenVO> selectListVO(Wrapper<QicaipingfenEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public QicaipingfenVO selectVO(Wrapper<QicaipingfenEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<QicaipingfenView> selectListView(Wrapper<QicaipingfenEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public QicaipingfenView selectView(Wrapper<QicaipingfenEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
