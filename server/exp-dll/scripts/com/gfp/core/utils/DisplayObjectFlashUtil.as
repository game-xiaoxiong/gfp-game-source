package com.gfp.core.utils
{
   import com.gfp.core.info.ConvertMovieInfo;
   import com.gfp.core.manager.ConvertMovieClipManager;
   import com.gfp.core.manager.LayerManager;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.GlowFilter;
   import flash.filters.GradientGlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import org.taomee.ds.HashMap;
   import org.taomee.player.data.FrameInfo;
   import org.taomee.utils.Tick;
   
   public class DisplayObjectFlashUtil
   {
      
      private static var _back:Function;
      
      private static var _instace:DisplayObjectFlashUtil;
      
      public static const EFFECT_SCALE:Number = 0.5;
      
      private static const FLASH_TIME:int = 300;
      
      private static var _map:HashMap = new HashMap();
      
      private var _time:int;
      
      public function DisplayObjectFlashUtil()
      {
         super();
      }
      
      public static function get instance() : DisplayObjectFlashUtil
      {
         if(_instace == null)
         {
            _instace = new DisplayObjectFlashUtil();
         }
         return _instace;
      }
      
      public static function add(param1:DisplayObject) : void
      {
         instance.add(param1);
      }
      
      public static function remove(param1:DisplayObject) : void
      {
         instance.remove(param1);
      }
      
      public static function generalConvertMovieInfo(param1:MovieClip, param2:String, param3:Number = 1, param4:Number = 1) : ConvertMovieInfo
      {
         var _loc5_:ConvertMovieInfo = null;
         var _loc9_:Rectangle = null;
         var _loc10_:BitmapData = null;
         var _loc11_:FrameInfo = null;
         if(ConvertMovieClipManager.getInstance().isIdExsit(param2))
         {
            return ConvertMovieClipManager.getInstance().getPlayerDataById(param2,null);
         }
         _loc5_ = new ConvertMovieInfo();
         var _loc6_:Vector.<FrameInfo> = new Vector.<FrameInfo>();
         var _loc7_:int = param1.totalFrames;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            param1.gotoAndStop(_loc8_ + 1);
            _loc9_ = getReviseRect(param1,param3,param4);
            _loc10_ = phasorToBitmapData(param1,_loc9_,param3,param4);
            _loc11_ = new FrameInfo();
            _loc11_.x = _loc9_.x;
            _loc11_.y = _loc9_.y;
            _loc11_.data = _loc10_;
            _loc6_.push(_loc11_);
            _loc8_++;
         }
         checkCompareBitmapData(_loc6_);
         _loc5_.id = param2;
         _loc5_.data = _loc6_;
         _loc5_.isComplete = true;
         _loc5_.totalFrame = param1.totalFrames;
         ConvertMovieClipManager.getInstance().pushInfo(_loc5_);
         return _loc5_;
      }
      
      public static function generalFrameInfo(param1:MovieClip, param2:Number = 1, param3:Number = 1) : Vector.<FrameInfo>
      {
         var _loc7_:Rectangle = null;
         var _loc8_:BitmapData = null;
         var _loc9_:FrameInfo = null;
         var _loc4_:Vector.<FrameInfo> = new Vector.<FrameInfo>();
         var _loc5_:int = param1.totalFrames;
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            param1.gotoAndStop(_loc6_ + 1);
            _loc7_ = getReviseRect(param1,param2,param3);
            _loc8_ = phasorToBitmapData(param1,_loc7_,param2,param3);
            _loc9_ = new FrameInfo();
            _loc9_.x = _loc7_.x;
            _loc9_.y = _loc7_.y;
            _loc9_.data = _loc8_;
            _loc4_.push(_loc9_);
            _loc6_++;
         }
         checkCompareBitmapData(_loc4_);
         return _loc4_;
      }
      
      private static function checkCompareBitmapData(param1:Vector.<FrameInfo>) : void
      {
         var _loc3_:FrameInfo = null;
         var _loc5_:int = 0;
         var _loc6_:FrameInfo = null;
         var _loc2_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1[_loc4_];
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = param1[_loc5_];
               if(_loc3_.data.width == _loc6_.data.width && _loc3_.data.height == _loc6_.data.height)
               {
                  if(_loc3_.data.compare(_loc6_.data) == 0)
                  {
                     _loc3_.data.dispose();
                     _loc3_.data = _loc6_.data;
                     break;
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      public static function generalBitmaps(param1:MovieClip, param2:Number = 1, param3:Number = 1) : Vector.<BitmapData>
      {
         var _loc8_:BitmapData = null;
         var _loc4_:Vector.<BitmapData> = new Vector.<BitmapData>();
         var _loc5_:int = param1.totalFrames;
         var _loc6_:Rectangle = getMaxRect(param1,param2,param3);
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            param1.gotoAndStop(_loc7_ + 1);
            _loc8_ = phasorToBitmapData(param1,_loc6_,param2,param3);
            _loc4_.push(_loc8_);
            _loc7_++;
         }
         return _loc4_;
      }
      
      public static function getMaxRect(param1:MovieClip, param2:Number = 1, param3:Number = 1) : Rectangle
      {
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Rectangle = null;
         var _loc4_:int = param1.totalFrames;
         var _loc5_:Rectangle = new Rectangle();
         var _loc8_:int = 0;
         while(_loc8_ < _loc4_)
         {
            param1.gotoAndStop(_loc8_ + 1);
            _loc9_ = param1.getBounds(param1);
            _loc6_ = _loc9_.width * param2;
            _loc7_ = _loc9_.height * param3;
            _loc9_.x = Math.round(_loc9_.x * param2);
            _loc9_.y = Math.round(_loc9_.y * param3);
            _loc9_.width = Math.round(_loc6_) + 2;
            _loc9_.height = Math.round(_loc7_) + 1;
            _loc5_ = _loc5_.union(_loc9_);
            _loc8_++;
         }
         return _loc5_;
      }
      
      public static function phasorToBitmapData(param1:MovieClip, param2:Rectangle, param3:Number = 1, param4:Number = 1) : BitmapData
      {
         var _loc5_:Matrix = new Matrix();
         _loc5_.tx = -param2.x;
         _loc5_.ty = -param2.y;
         _loc5_.a = param3;
         _loc5_.d = param4;
         var _loc6_:BitmapData = new BitmapData(param2.width,param2.height,true,0);
         _loc6_.draw(param1,_loc5_,null,null,new Rectangle(0,0,param2.width,param2.height),false);
         return _loc6_;
      }
      
      private static function setGlowFilterScale(param1:DisplayObjectContainer, param2:Number = 1, param3:Number = 1) : void
      {
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc10_:DisplayObject = null;
         if(param1.filters)
         {
            _loc6_ = param1.filters.concat();
            _loc7_ = int(_loc6_.length);
            if(_loc7_ > 0)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc7_)
               {
                  _loc9_ = _loc6_[_loc8_];
                  if(_loc9_ is GlowFilter || _loc9_ is GradientGlowFilter)
                  {
                     _loc9_.blurX *= param2;
                     _loc9_.blurY *= param3;
                     _loc9_.strength *= param2;
                     _loc9_.quality = BitmapFilterQuality.LOW;
                  }
                  _loc8_++;
               }
               param1.filters = _loc6_;
            }
         }
         var _loc4_:int = param1.numChildren;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc10_ = param1.getChildAt(_loc5_);
            if(_loc10_ is DisplayObjectContainer)
            {
               setGlowFilterScale(_loc10_ as DisplayObjectContainer,param2,param3);
            }
            _loc5_++;
         }
      }
      
      public static function getReviseRect(param1:MovieClip, param2:Number = 1, param3:Number = 1) : Rectangle
      {
         var _loc4_:Rectangle = param1.getBounds(param1);
         _loc4_.x = Math.round(_loc4_.x * param2);
         _loc4_.y = Math.round(_loc4_.y * param3);
         _loc4_.width = Math.round(_loc4_.width * param2) + 1;
         _loc4_.height = Math.round(_loc4_.height * param3) + 1;
         return _loc4_;
      }
      
      public static function nextFrameCall(param1:Function) : void
      {
         _back = param1;
         LayerManager.stage.addEventListener(Event.ENTER_FRAME,onNextFrame);
      }
      
      private static function onNextFrame(param1:Event) : void
      {
         LayerManager.stage.removeEventListener(Event.ENTER_FRAME,onNextFrame);
         if(_back != null)
         {
            _back();
         }
         _back = null;
      }
      
      public static function getVisibleBounds(param1:DisplayObject, param2:DisplayObject) : Rectangle
      {
         var _loc3_:Rectangle = param1.getBounds(null);
         if(_loc3_.isEmpty())
         {
            return _loc3_;
         }
         var _loc4_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,true,0);
         _loc4_.draw(param1,new Matrix(1,0,0,1,-_loc3_.x,-_loc3_.y));
         var _loc5_:Rectangle = _loc4_.getColorBoundsRect(4278190080,0,false);
         _loc4_.dispose();
         _loc5_.x += _loc3_.x;
         _loc5_.y += _loc3_.y;
         if(!param2 || param1 == param2)
         {
            return _loc5_;
         }
         var _loc6_:Matrix = param1.transform.concatenatedMatrix.clone();
         var _loc7_:Matrix = param2.transform.concatenatedMatrix.clone();
         _loc7_.invert();
         _loc6_.concat(_loc7_);
         _loc5_.topLeft = _loc6_.transformPoint(_loc5_.topLeft);
         _loc5_.bottomRight = _loc6_.transformPoint(_loc5_.bottomRight);
         return _loc5_;
      }
      
      public function add(param1:DisplayObject) : void
      {
         if(_map.getKeys().length == 0)
         {
            Tick.instance.addCallback(this.onTick);
         }
         _map.add(param1,"");
      }
      
      public function remove(param1:DisplayObject) : void
      {
         param1.filters = null;
         _map.remove(param1);
      }
      
      private function onTick(param1:int) : void
      {
         this._time += param1;
         if(this._time > FLASH_TIME)
         {
            this.gotoFlash();
            this._time = 0;
         }
      }
      
      private function gotoFlash() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:Array = null;
         var _loc1_:Array = _map.getKeys();
         if(_loc1_ == null || _loc1_.length == 0)
         {
            Tick.instance.removeCallback(this.onTick);
            return;
         }
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = _loc2_.filters;
            if(_loc3_ == null || _loc3_.length == 0)
            {
               _loc2_.filters = FilterUtil.DISPLAYOBJECT_FLASH_FILTER;
            }
            else
            {
               _loc2_.filters = null;
            }
         }
      }
   }
}

