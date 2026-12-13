package com.gfp.core.model.sensemodels
{
   import com.gfp.core.action.ActionManager;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.normal.PosMoveAction;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.SightView;
   import com.gfp.core.utils.XMLUitl;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import org.taomee.utils.MathUtil;
   import org.taomee.utils.Tick;
   
   public class MoveSightModel extends InSightModel
   {
      
      protected var _autoRect:Rectangle = new Rectangle(0,0,LayerManager.stageWidth,LayerManager.stageHeight - 65);
      
      protected var _autoInvTimeID:uint;
      
      protected var _autoPaths:Array;
      
      protected var _autoPathLength:int;
      
      protected var _actionManager:ActionManager;
      
      private var _tick:Tick = new Tick();
      
      public function MoveSightModel(param1:XML)
      {
         super(param1);
      }
      
      override protected function initial() : void
      {
         var _loc1_:XML = null;
         super.initial();
         if(MapManager.currentMap)
         {
            this._autoPaths = MapManager.currentMap.allowData.concat();
            this._autoPathLength = this._autoPaths.length;
         }
         _loc1_ = _configXML.elements(MapConfigUtil.S_MOVEINFO)[0];
         _info.speed = Number(_loc1_.attribute("speed"));
         _info.autoInvTime = uint(_loc1_.attribute("autoInvTime"));
         _info.autoRect = XMLUitl.toRectangle(String(_loc1_.attribute("autoRect")));
         _speed = _info.speed;
         this.initAutoMove();
      }
      
      override public function initView() : void
      {
         if(_info.meterialType == MapConfigUtil.A_SEQCODE)
         {
            _view = new SightView();
            _view.setSource(uint(_info.meterialSrc),SightView.TYPE_NPC);
            addChild(_view);
            this.execStandAction(false);
            direction = _info.dir;
         }
         else
         {
            super.initView();
         }
      }
      
      public function get autoRect() : Rectangle
      {
         return this._autoRect;
      }
      
      public function set autoRect(param1:Rectangle) : void
      {
         var rect:Rectangle = param1;
         this._autoRect = rect;
         if(MapManager.currentMap == null)
         {
            return;
         }
         this._autoPaths = MapManager.currentMap.allowData.filter(function(param1:Point, param2:int, param3:Array):Boolean
         {
            if(param1.x > rect.x)
            {
               if(param1.x < rect.right)
               {
                  if(param1.y > rect.y)
                  {
                     if(param1.y < rect.bottom)
                     {
                        return true;
                     }
                  }
               }
            }
            return false;
         });
         this._autoPathLength = this._autoPaths.length;
      }
      
      override public function destroy() : void
      {
         clearInterval(this._autoInvTimeID);
         super.destroy();
         this._autoRect = null;
         this._autoPaths = null;
         _shadow = null;
      }
      
      public function starAutoWalk(param1:uint) : void
      {
         if(param1 > 0)
         {
            clearInterval(this._autoInvTimeID);
            this._autoInvTimeID = setInterval(this.onAutoWalk,MathUtil.randomHalfAdd(param1 * 1000));
         }
      }
      
      public function stopAutoWalk(param1:Boolean = true) : void
      {
         clearInterval(this._autoInvTimeID);
         if(param1)
         {
            this.execStandAction(false);
         }
      }
      
      public function execAction(param1:BaseAction) : void
      {
         this._actionManager.execute(param1);
      }
      
      public function execStandAction(param1:Boolean = true) : void
      {
         this.execAction(new StandAction(true,param1));
      }
      
      override protected function onAddedToStage(param1:Event) : void
      {
         super.onAddedToStage(param1);
         this.initAutoMove();
      }
      
      override protected function onRemoveToStage(param1:Event) : void
      {
         super.onRemoveToStage(param1);
         this.stopAutoWalk();
      }
      
      private function initAutoMove() : void
      {
         if(_info.speed == 0)
         {
            return;
         }
         if(_info.autoInvTime == 0)
         {
            return;
         }
         if(!_info.autoRect.isEmpty())
         {
            this.autoRect = _info.autoRect;
         }
         this.starAutoWalk(_info.autoInvTime);
      }
      
      protected function onAutoWalk() : void
      {
         if(!MapManager.isInMap)
         {
            return;
         }
         if(this._autoPaths == null)
         {
            return;
         }
         var _loc1_:BaseAction = new PosMoveAction(ActionXMLInfo.getInfo(9001),this._autoPaths[int(this._autoPathLength * Math.random())],false);
         this.execAction(_loc1_);
      }
      
      override protected function onMcResLoad(param1:SwfInfo) : void
      {
         super.onMcResLoad(param1);
         if(_shadow)
         {
            _shadow.scaleX = _shadow.scaleY = _view.width / 1.4 / _shadow.width;
         }
      }
      
      override protected function onBmpResLoad(param1:SwfInfo) : void
      {
         super.onBmpResLoad(param1);
         if(_shadow)
         {
            _shadow.scaleX = _shadow.scaleY = _view.width / 1.4 / _shadow.width;
         }
      }
   }
}

