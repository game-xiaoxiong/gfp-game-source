package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import org.taomee.motion.TTween;
   import org.taomee.motion.TweenEvent;
   import org.taomee.motion.easing.Elastic;
   import org.taomee.motion.easing.Quad;
   import org.taomee.utils.DisplayUtil;
   
   public class UINumber extends Sprite
   {
      
      public static const CRIT:String = "Crit";
      
      public static const RED:String = "Red";
      
      public static const GREEN:String = "Green";
      
      public static const GET:String = "Get";
      
      public static const PURPLE:String = "Purple";
      
      public static const BLUE:String = "Blue";
      
      private var _tween:TTween;
      
      private var _container:Sprite;
      
      public function UINumber()
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         cacheAsBitmap = true;
         this._container = new Sprite();
         addChild(this._container);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
      }
      
      public function setAddNum(param1:uint, param2:String = "Red") : void
      {
         var _loc3_:DisplayObject = UIManager.getBitmapDirect("NumberEX_" + param2 + "_add");
         this.setNumWithSymbol(_loc3_,param1,param2);
      }
      
      public function setSubNum(param1:uint, param2:String = "Red") : void
      {
         var _loc3_:DisplayObject = UIManager.getBitmapDirect("NumberEX_" + param2 + "_sub");
         this.setNumWithSymbol(_loc3_,param1,param2);
      }
      
      public function setCritNum(param1:uint, param2:String = "Crit", param3:int = 2) : void
      {
         var _loc4_:DisplayObject = null;
         if(param3 > 2)
         {
            _loc4_ = UIManager.getBitmapDirect("UI_ExMultipleCritBG");
            _loc4_.x = -193;
            _loc4_.y = -92;
         }
         else
         {
            _loc4_ = UIManager.getBitmapDirect("UI_ExCritBG");
            _loc4_.x = -77;
            _loc4_.y = -60;
         }
         this.setNumWithBG(_loc4_,param1,param2,false);
      }
      
      public function setHonghuangAtkNum(param1:uint, param2:String = "atk") : void
      {
         var _loc3_:DisplayObject = new UI_Honghuang_Atk();
         _loc3_.x = 0;
         _loc3_.y = 4;
         this._container.addChild(_loc3_);
      }
      
      public function setHonghuangDefNum(param1:uint, param2:String = "def") : void
      {
         var _loc3_:DisplayObject = new UI_Honghuang_Def();
         _loc3_.x = 0;
         _loc3_.y = 4;
         this._container.addChild(_loc3_);
      }
      
      public function setMiss() : void
      {
         var _loc1_:DisplayObject = UIManager.getBitmapDirect("NumberEX_Miss");
         this._container.addChild(_loc1_);
         this._container.x = -this._container.width / 2;
      }
      
      public function setSkillBreak() : void
      {
         var _loc1_:DisplayObject = UIManager.getBitmapDirect("UI_ExSkillBreak");
         this._container.addChild(_loc1_);
         this._container.y = -60;
      }
      
      public function setAbsorb() : void
      {
         var _loc1_:DisplayObject = UIManager.getBitmapDirect("UI_ExAbsorb");
         this._container.addChild(_loc1_);
         this._container.x = -this._container.width / 2;
      }
      
      public function setExpNum(param1:uint, param2:Number = 1) : void
      {
         var _loc3_:DisplayObject = UIManager.getBitmapDirect("ExpEX_Get");
         this.setNumWithSymbol(_loc3_,param1,GET);
      }
      
      public function setSpNum(param1:uint) : void
      {
         var _loc2_:DisplayObject = UIManager.getBitmapDirect("SpEX_Get");
         this.setNumWithSymbol(_loc2_,param1,GET);
      }
      
      public function setCoinNum(param1:uint) : void
      {
         var _loc2_:DisplayObject = UIManager.getBitmapDirect("coinEX_Get");
         this.setNumWithSymbol(_loc2_,param1,GET);
      }
      
      public function start(param1:int, param2:int) : void
      {
         this.x = param1 - width / 2;
         this.y = param2;
         this._tween = new TTween(this);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
         this._tween.init({"y":this.y - 80},{"y":Quad.easeOut},1000);
         this._tween.start();
      }
      
      public function startNormalHit(param1:int, param2:int) : void
      {
         this.x = param1 - width / 2;
         this.y = param2;
         this._tween = new TTween(this);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
         this._tween.init({"y":this.y - 40},{"y":Quad.easeOut},1000);
         this._tween.start();
      }
      
      private function onNormalHitTransfer(param1:TweenEvent) : void
      {
         this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onNormalHitTransfer);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
         this._tween.init({
            "y":this.y - 40,
            "scaleX":1,
            "scaleY":1,
            "alpha":0
         },{
            "y":Quad.easeIn,
            "scaleX":Quad.easeIn,
            "scaleY":Quad.easeIn,
            "alpha":Quad.easeIn
         },500);
         this._tween.start();
      }
      
      public function startJump(param1:int, param2:int) : void
      {
         this.x = param1;
         this.y = param2;
         this._tween = new TTween(this);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onJumpTransfer);
         this._tween.init({
            "scaleX":1.5,
            "scaleY":1.5
         },{
            "scaleX":Elastic.easeOut,
            "scaleY":Elastic.easeOut
         },300);
         this._tween.start();
      }
      
      private function onJumpTransfer(param1:TweenEvent) : void
      {
         this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onJumpTransfer);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
         this._tween.init({
            "scaleX":0.5,
            "scaleY":0.5,
            "alpha":0
         },{
            "scaleX":Quad.easeIn,
            "scaleY":Quad.easeIn,
            "alpha":Quad.easeIn
         },300);
         this._tween.start();
      }
      
      public function destroy() : void
      {
         cacheAsBitmap = false;
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemove);
         while(this._container.numChildren > 0)
         {
            this._container.removeChildAt(0);
         }
         DisplayUtil.removeForParent(this._container);
         this._container = null;
         if(this._tween)
         {
            this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onNormalHitTransfer);
            this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onJumpTransfer);
            this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
            this._tween.destroy();
            this._tween = null;
         }
      }
      
      private function setNumWithSymbol(param1:DisplayObject, param2:uint, param3:String) : void
      {
         var _loc5_:DisplayObject = null;
         var _loc9_:String = null;
         this._container.addChild(param1);
         var _loc4_:Number = param1.width;
         var _loc6_:String = param2.toString();
         var _loc7_:int = _loc6_.length;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = _loc6_.charAt(_loc8_);
            _loc5_ = UIManager.getBitmapDirect("NumberEX_" + param3 + "_" + _loc9_);
            if(_loc5_)
            {
               _loc5_.x = param1.x + _loc4_;
               this._container.addChild(_loc5_);
               _loc4_ += _loc5_.width - 20;
            }
            _loc8_++;
         }
         this._container.x = -this._container.width / 2;
      }
      
      public function setNum(param1:uint, param2:String = "Get", param3:Boolean = false) : void
      {
         var _loc5_:DisplayObject = null;
         var _loc9_:String = null;
         var _loc4_:int = 0;
         var _loc6_:String = param1.toString();
         var _loc7_:int = _loc6_.length;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = _loc6_.charAt(_loc8_);
            if(param3)
            {
               _loc5_ = UIManager.getSprite("Number_" + param2 + "_" + _loc9_);
            }
            else
            {
               _loc5_ = UIManager.getBitmapDirect("NumberEX_" + param2 + "_" + _loc9_);
            }
            if(_loc5_)
            {
               _loc5_.x = _loc4_;
               this._container.addChild(_loc5_);
               _loc4_ += _loc5_.width + (param3 ? 0 : -20);
            }
            _loc8_++;
         }
         this._container.x = -this._container.width / 2;
      }
      
      private function setNumWithBG(param1:DisplayObject, param2:uint, param3:String, param4:Boolean = true) : void
      {
         var _loc6_:DisplayObject = null;
         var _loc11_:String = null;
         this._container.addChild(param1);
         var _loc5_:Number = 0;
         var _loc7_:Sprite = new Sprite();
         var _loc8_:String = param2.toString();
         var _loc9_:int = _loc8_.length;
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_)
         {
            _loc11_ = _loc8_.charAt(_loc10_);
            _loc6_ = UIManager.getBitmapDirect("NumberEX_" + param3 + "_" + _loc11_);
            if(_loc6_)
            {
               _loc6_.x = _loc5_;
               _loc7_.addChild(_loc6_);
               _loc5_ += _loc6_.width - 20;
            }
            _loc10_++;
         }
         if(param4)
         {
            _loc7_.x = -_loc7_.width / 2;
         }
         _loc7_.y = -_loc7_.height / 2;
         this._container.addChild(_loc7_);
      }
      
      private function onRemove(param1:Event) : void
      {
         this.destroy();
      }
      
      private function onFinish(param1:TweenEvent) : void
      {
         this.destroy();
         DisplayUtil.removeForParent(this);
      }
   }
}

