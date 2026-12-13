package com.gfp.core.ui.component
{
   import com.gfp.core.map.MapManager;
   import com.gfp.core.ui.UINumber;
   import com.greensock.TweenLite;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class ResourceAddTip extends Sprite
   {
      
      private var _back:MovieClip;
      
      private var _numContainer:MovieClip;
      
      private var _value:int;
      
      public function ResourceAddTip(param1:int)
      {
         mouseChildren = false;
         mouseEnabled = false;
         this._value = param1;
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._back = MapManager.currentMap.libManager.getMovieClip("StageBoxDispearTip");
         addChild(this._back);
         this._numContainer = this._back["numContainer"];
         this.setNum(this._value);
      }
      
      public function setNum(param1:int) : void
      {
         var _loc2_:UINumber = null;
         this._value = param1;
         DisplayUtil.removeAllChild(this._numContainer);
         _loc2_ = new UINumber();
         _loc2_.setAddNum(param1,UINumber.GET);
         _loc2_.y = 0;
         _loc2_.x = 0;
         this._numContainer.addChild(_loc2_);
      }
      
      public function show(param1:DisplayObjectContainer) : void
      {
         TweenLite.killTweensOf(this);
         param1.addChild(this);
         this.visible = true;
         this.alpha = 1;
         TweenLite.to(this,3,{
            "alpha":0,
            "onComplete":this.onFinish
         });
      }
      
      public function onFinish() : void
      {
         DisplayUtil.removeForParent(this,false);
      }
      
      public function destory() : void
      {
         TweenLite.killTweensOf(this);
         DisplayUtil.removeForParent(this);
      }
   }
}

