package com.winestore.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.winestore.entity.Favorite;
import org.apache.ibatis.annotations.Mapper;

/**
 * 收藏Mapper
 */
@Mapper
public interface FavoriteMapper extends BaseMapper<Favorite> {
}

