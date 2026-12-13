package com.gfp.core.behavior
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.GrowInfo;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.NumberManager;
   import com.gfp.core.manager.SightManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.ui.SPCircle;
   import flash.geom.Point;
   
   public class GrowBehavior extends BaseBehavior
   {
      
      private var _growInfo:GrowInfo;
      
      public function GrowBehavior(param1:GrowInfo, param2:Boolean = true)
      {
         super(param2);
         this._growInfo = param1;
      }
      
      override public function execute(param1:UserModel) : void
      {
         var _loc7_:MapModel = null;
         var _loc8_:Point = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:SPCircle = null;
         var _loc2_:int = this._growInfo.exp - param1.info.exp;
         var _loc3_:int = this._growInfo.skillPoint - param1.info.skillPoint;
         var _loc4_:int = this._growInfo.lv - param1.info.lv;
         var _loc5_:int = this._growInfo.coin - param1.info.coins;
         var _loc6_:int = this._growInfo.silverCoin - param1.info.silverCoin;
         if(_loc2_ > 0)
         {
            param1.info.exp = this._growInfo.exp;
            NumberManager.showExp(param1,_loc2_,this._growInfo.expPlus);
         }
         else
         {
            param1.info.exp = this._growInfo.exp;
            param1.info.deExp = -_loc2_;
         }
         if(_loc3_ > 0)
         {
            param1.info.skillPoint = this._growInfo.skillPoint;
            param1.assetChanged();
            _loc7_ = MapManager.currentMap;
            if(_loc7_)
            {
               _loc8_ = _loc7_.camera.totalToView(param1.pos);
               _loc8_.y -= param1.height;
               if(MainManager.actorInfo.isTurnBack == false)
               {
                  _loc9_ = _loc3_ > 100 ? 100 : _loc3_;
                  _loc10_ = 0;
                  while(_loc10_ < _loc9_)
                  {
                     _loc11_ = new SPCircle(_loc10_,_loc8_);
                     _loc10_++;
                  }
               }
            }
         }
         param1.growChanged();
         if(_loc4_ > 0)
         {
            param1.info.lv = this._growInfo.lv;
            param1.upDateNickText();
            SightManager.refreshTaskSign();
         }
         param1.info.coins = this._growInfo.coin;
         if(_loc5_ > 0)
         {
            if(MapManager.currentMap.info.mapType == MapType.PVE || MapManager.currentMap.info.mapType == MapType.PVP)
            {
               NumberManager.showCoin(param1,_loc5_);
            }
         }
         if(_loc6_ > 0)
         {
            AlertManager.showSimpleItemAlarmFly("银锭",ClientConfig.getItemIcon(14),{"num":_loc6_});
         }
         MainManager.actorInfo.silverCoin += _loc6_;
         if(this._growInfo.bzdValue > 0)
         {
            MainManager.actorInfo.bzdPoint = this._growInfo.bzdValue;
         }
         this._growInfo = null;
      }
   }
}

