package com.gfp.core.manager
{
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.model.SpriteModel;
   import com.gfp.core.ui.UINumber;
   import flash.geom.Point;
   
   public class NumberManager
   {
      
      public function NumberManager()
      {
         super();
      }
      
      public static function showCritByPoint(param1:uint, param2:Point) : void
      {
         var _loc3_:UINumber = new UINumber();
         _loc3_.setCritNum(param1);
         LayerManager.topLevel.addChild(_loc3_);
         _loc3_.startNormalHit(param2.x,param2.y);
      }
      
      public static function showMissByPoint(param1:Point) : void
      {
         var _loc2_:UINumber = new UINumber();
         _loc2_.setMiss();
         LayerManager.topLevel.addChild(_loc2_);
         _loc2_.startNormalHit(param1.x,param1.y);
      }
      
      public static function showMiss(param1:SpriteModel) : void
      {
         var _loc3_:UINumber = null;
         var _loc2_:MapModel = MapManager.currentMap;
         if(_loc2_)
         {
            _loc3_ = new UINumber();
            _loc3_.setMiss();
            show(_loc3_,param1,_loc2_);
         }
      }
      
      public static function showHitByPoint(param1:uint, param2:Point, param3:String = "Red") : void
      {
         var _loc4_:UINumber = new UINumber();
         _loc4_.setSubNum(param1,param3);
         LayerManager.topLevel.addChild(_loc4_);
         _loc4_.startNormalHit(param2.x,param2.y);
      }
      
      public static function showSub(param1:SpriteModel, param2:uint, param3:String) : void
      {
         var _loc5_:UINumber = null;
         var _loc4_:MapModel = MapManager.currentMap;
         if(_loc4_)
         {
            _loc5_ = new UINumber();
            _loc5_.setSubNum(param2,param3);
            showHit(_loc5_,param1,_loc4_);
         }
      }
      
      public static function showAdd(param1:SpriteModel, param2:uint, param3:String, param4:Number = 2) : void
      {
         var _loc6_:UINumber = null;
         var _loc5_:MapModel = MapManager.currentMap;
         if(_loc5_)
         {
            _loc6_ = new UINumber();
            _loc6_.setAddNum(param2,param3);
            show(_loc6_,param1,_loc5_,param4);
         }
      }
      
      public static function showCrit(param1:SpriteModel, param2:uint, param3:int = 2) : void
      {
         var _loc5_:UINumber = null;
         var _loc4_:MapModel = MapManager.currentMap;
         if(_loc4_)
         {
            _loc5_ = new UINumber();
            _loc5_.setCritNum(param2,UINumber.CRIT,param3);
            showHit(_loc5_,param1,_loc4_);
         }
      }
      
      public static function showSkillBreak(param1:SpriteModel) : void
      {
         var _loc3_:UINumber = null;
         var _loc2_:MapModel = MapManager.currentMap;
         if(_loc2_)
         {
            _loc3_ = new UINumber();
            _loc3_.setSkillBreak();
            show(_loc3_,param1,_loc2_);
         }
      }
      
      public static function showExp(param1:SpriteModel, param2:uint, param3:Number = 1) : void
      {
         var _loc5_:UINumber = null;
         var _loc4_:MapModel = MapManager.currentMap;
         if(_loc4_)
         {
            _loc5_ = new UINumber();
            _loc5_.setExpNum(param2,param3);
            show(_loc5_,param1,_loc4_,1.5);
         }
      }
      
      public static function showSp(param1:SpriteModel, param2:uint) : void
      {
         var _loc4_:UINumber = null;
         var _loc3_:MapModel = MapManager.currentMap;
         if(_loc3_)
         {
            _loc4_ = new UINumber();
            _loc4_.setSpNum(param2);
            show(_loc4_,param1,_loc3_,1.1);
         }
      }
      
      public static function showCoin(param1:SpriteModel, param2:uint) : void
      {
         var _loc4_:UINumber = null;
         var _loc5_:Point = null;
         var _loc3_:MapModel = MapManager.currentMap;
         if(_loc3_)
         {
            _loc4_ = new UINumber();
            _loc4_.setCoinNum(param2);
            _loc5_ = _loc3_.camera.totalToView(param1.pos);
            LayerManager.topLevel.addChild(_loc4_);
            _loc4_.start(885,505);
         }
      }
      
      public static function showHonghuangAtk(param1:SpriteModel, param2:uint) : void
      {
         var _loc4_:UINumber = null;
         var _loc3_:MapModel = MapManager.currentMap;
         if(_loc3_)
         {
            _loc4_ = new UINumber();
            _loc4_.setHonghuangAtkNum(param2);
            showHit(_loc4_,param1,_loc3_);
         }
      }
      
      public static function showHonghuangDef(param1:SpriteModel, param2:uint) : void
      {
         var _loc4_:UINumber = null;
         var _loc3_:MapModel = MapManager.currentMap;
         if(_loc3_)
         {
            _loc4_ = new UINumber();
            _loc4_.setHonghuangDefNum(param2);
            showHit(_loc4_,param1,_loc3_);
         }
      }
      
      public static function showAbsorb(param1:SpriteModel) : void
      {
         var _loc3_:UINumber = null;
         var _loc2_:MapModel = MapManager.currentMap;
         if(_loc2_)
         {
            _loc3_ = new UINumber();
            _loc3_.setAbsorb();
            show(_loc3_,param1,_loc2_);
         }
      }
      
      private static function show(param1:UINumber, param2:SpriteModel, param3:MapModel, param4:Number = 2) : void
      {
         if(MapManager.currentMap.info.mapType == MapType.STAND)
         {
            LayerManager.topLevel.addChild(param1);
         }
         else
         {
            LayerManager.mapLevel.addChild(param1);
         }
         var _loc5_:Point = param3.camera.totalToView(param2.pos);
         param1.start(_loc5_.x,_loc5_.y - param2.height / param4 - 100);
      }
      
      private static function showHit(param1:UINumber, param2:SpriteModel, param3:MapModel, param4:Number = 1.2) : void
      {
         LayerManager.mapLevel.addChild(param1);
         var _loc5_:Point = param3.camera.totalToView(param2.pos);
         param1.startNormalHit(_loc5_.x,_loc5_.y - param2.height / param4 - 100);
      }
      
      private static function showJump(param1:UINumber, param2:SpriteModel, param3:MapModel, param4:Number = 1.2) : void
      {
         LayerManager.mapLevel.addChild(param1);
         var _loc5_:Point = param3.camera.totalToView(param2.pos);
         param1.startJump(_loc5_.x,_loc5_.y - param2.height / param4 - 100);
      }
   }
}

