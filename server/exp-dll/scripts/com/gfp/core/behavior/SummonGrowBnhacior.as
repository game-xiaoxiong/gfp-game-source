package com.gfp.core.behavior
{
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.buff.movie.MovieBuff;
   import com.gfp.core.info.SummonGrowInfo;
   import com.gfp.core.manager.NumberManager;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.model.UserModel;
   
   public class SummonGrowBnhacior extends BaseBehavior
   {
      
      private var _growInfo:SummonGrowInfo;
      
      public function SummonGrowBnhacior(param1:SummonGrowInfo, param2:Boolean = true)
      {
         super(param2);
      }
      
      override public function execute(param1:UserModel) : void
      {
         var _loc4_:BuffInfo = null;
         var _loc2_:uint = this._growInfo.lv;
         if(_loc2_ > param1.info.lv)
         {
            _loc4_ = new BuffInfo();
            _loc4_.id = 9005;
            _loc4_.duration = 1600;
            _loc4_.layer = 999;
            param1.execBuff(new MovieBuff(_loc4_,false));
            param1.info.lv = _loc2_;
            param1.upDateNickText();
         }
         var _loc3_:uint = param1.info.exp;
         param1.info.exp = this._growInfo.exp;
         param1.info.mp = this._growInfo.mp;
         SummonModel(param1).infoChanged();
         if(param1.info.exp - _loc3_ > 0)
         {
            NumberManager.showExp(param1,uint(param1.info.exp - _loc3_));
         }
      }
   }
}

