package com.gfp.core.map
{
   import com.gfp.core.config.xml.NpcXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SightManager;
   import com.gfp.core.manager.ViewSpriteManager;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.model.TaskArrowModel;
   import com.gfp.core.model.sensemodels.BaseAnimationModel;
   import com.gfp.core.model.sensemodels.DoorModel;
   import com.gfp.core.model.sensemodels.InSightModel;
   import com.gfp.core.model.sensemodels.MoveSightModel;
   import com.gfp.core.model.sensemodels.OverAlphaSightModel;
   import com.gfp.core.model.sensemodels.SightModel;
   import com.gfp.core.model.sensemodels.StageTeleportModel;
   import com.gfp.core.model.sensemodels.TeleporterModel;
   import com.gfp.core.model.sensemodels.TollgateModel;
   import com.gfp.core.ui.ViewSprite;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   
   public class MapInfoConfig
   {
      
      private var _mapModel:MapModel;
      
      private var _mapInfo:MapInfo;
      
      private var _configXML:XML;
      
      public function MapInfoConfig()
      {
         super();
      }
      
      public function configMap(param1:MapModel) : void
      {
         this._mapModel = param1;
         this._mapInfo = param1.info;
         this._configXML = param1.configXML;
         this.configNpcSight(this._mapInfo.id);
         if(this._configXML == null)
         {
            return;
         }
         if(MapConfigUtil.DOORSIGHT in this._configXML)
         {
            this.configDoorSight(this._configXML.elements(MapConfigUtil.DOORSIGHT)[0]);
         }
         if(MapConfigUtil.ANIMATION in this._configXML)
         {
            this.configAnimationSight(this._configXML.elements(MapConfigUtil.ANIMATION)[0]);
         }
         if(MapConfigUtil.TELEPORT in this._configXML)
         {
            this.configTeleportSight(this._configXML.elements(MapConfigUtil.TELEPORT)[0]);
         }
         if(MapConfigUtil.STAGETELEPORT in this._configXML)
         {
            this.configStageTeleportSight(this._configXML.elements(MapConfigUtil.STAGETELEPORT)[0]);
         }
         if(MapConfigUtil.NPCSIGHT in this._configXML)
         {
         }
         if(MapConfigUtil.BASESIGHT in this._configXML)
         {
            this.configBaseSight(this._configXML.elements(MapConfigUtil.BASESIGHT)[0]);
         }
         if(MapConfigUtil.ALPHAMC in this._configXML)
         {
            this.configAlpha(this._configXML.elements(MapConfigUtil.ALPHAMC)[0]);
         }
         if(MapConfigUtil.TASK_ARROW in this._configXML)
         {
            this.configTaskArrow(this._configXML.elements(MapConfigUtil.TASK_ARROW)[0]);
         }
         this.configTollgateSight();
         SightManager.refreshTaskSign();
      }
      
      public function destroy() : void
      {
         SightManager.destroy();
         ViewSpriteManager.destroy();
         this._mapModel = null;
         this._mapInfo = null;
         this._configXML = null;
      }
      
      private function configDoorSight(param1:XML) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new DoorModel(_loc2_[_loc5_]);
            _loc4_.initView();
            _loc6_ = String(XML(_loc2_[_loc5_]).attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            SightManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function configAnimationSight(param1:XML) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new BaseAnimationModel(_loc2_[_loc5_]);
            _loc4_.initView();
            _loc6_ = String(XML(_loc2_[_loc5_]).attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            SightManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function configTaskArrow(param1:XML) : void
      {
         var _loc4_:TaskArrowModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new TaskArrowModel(_loc2_[_loc5_]);
            _loc6_ = String(XML(_loc2_[_loc5_]).attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            ViewSpriteManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function configTeleportSight(param1:XML) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new TeleporterModel(_loc2_[_loc5_]);
            _loc4_.initView();
            _loc6_ = String(XML(_loc2_[_loc5_]).attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            SightManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function configStageTeleportSight(param1:XML) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new StageTeleportModel(_loc2_[_loc5_]);
            _loc4_.initView();
            _loc6_ = String(XML(_loc2_[_loc5_]).attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            SightManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function configTollgateSight() : void
      {
         var _loc3_:SightModel = null;
         var _loc4_:int = 0;
         var _loc5_:Point = null;
         var _loc1_:Array = TollgateXMLInfo.getTollgatesInMap(MapManager.mapInfo.id);
         var _loc2_:int = int(_loc1_.length);
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = TollgateXMLInfo.getTollagtePointByTollgateID(_loc1_[_loc4_]);
            if(_loc5_.length != 0)
            {
               _loc3_ = new TollgateModel(_loc1_[_loc4_]);
               _loc3_.initView();
               this.addToMap(_loc3_);
               SightManager.add(_loc3_);
            }
            _loc4_++;
         }
      }
      
      public function changeTollgateModel() : void
      {
         var _loc3_:TollgateModel = null;
         var _loc1_:Array = SightManager.getSightModelList();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_] is TollgateModel)
            {
               _loc3_ = _loc1_[_loc2_] as TollgateModel;
               if(TollgateXMLInfo.getUserLv(int(_loc3_.tollgateTo)) <= MainManager.actorInfo.lv)
               {
                  _loc3_.transform.colorTransform = new ColorTransform();
               }
            }
            _loc2_++;
         }
      }
      
      private function configBaseSight(param1:XML) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this.createSightModel(_loc2_[_loc5_]);
            _loc4_.initView();
            _loc6_ = String(XML(_loc2_[_loc5_]).attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            SightManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function configNpcSight(param1:int) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:Array = NpcXMLInfo.getNpcListByMapId(param1);
         var _loc3_:int = int(_loc2_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this.createSightModel(_loc2_[_loc5_].xml);
            _loc4_.initView();
            _loc4_.sightType = MapConfigUtil.NPCSIGHT;
            _loc6_ = String(_loc2_[_loc5_].xml.attribute(MapConfigUtil.A_LEVEL));
            this.addToMap(_loc4_,_loc6_);
            SightManager.add(_loc4_);
            _loc5_++;
         }
      }
      
      private function addToMap(param1:ViewSprite, param2:String = "content") : void
      {
         if(param2 == "up")
         {
            if(param1 is SightModel)
            {
               (param1 as SightModel).depthEnabled = false;
            }
            this._mapModel.upLevel.addChild(param1);
         }
         else if(param2 == "down")
         {
            if(param1 is SightModel)
            {
               (param1 as SightModel).depthEnabled = false;
            }
            this._mapModel.downLevel.addChild(param1);
         }
         else
         {
            this._mapModel.contentLevel.addChild(param1);
         }
      }
      
      private function createSightModel(param1:XML) : SightModel
      {
         if(MapConfigUtil.S_MOVEINFO in param1)
         {
            return new MoveSightModel(param1);
         }
         if(MapConfigUtil.S_MOUSEEVENT in param1 || "@tip" in param1)
         {
            return new InSightModel(param1);
         }
         return new SightModel(param1);
      }
      
      private function configAlpha(param1:XML) : void
      {
         var _loc4_:SightModel = null;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:String = null;
         var _loc2_:XMLList = param1.elements(MapConfigUtil.NODE);
         var _loc3_:int = _loc2_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc5_];
            _loc7_ = _loc6_.@name;
            if(MapManager.currentMap.contentLevel[_loc7_])
            {
               _loc4_ = new OverAlphaSightModel(_loc2_[_loc5_]);
               SightManager.add(_loc4_);
            }
            _loc5_++;
         }
      }
   }
}

