package com.gfp.core.info
{
   import com.gfp.core.manager.LayerManager;
   import flash.geom.Rectangle;
   
   public class RectInfo
   {
      
      public var top:int = -2147483648;
      
      public var left:int = -2147483648;
      
      public var bottom:int = -2147483648;
      
      public var right:int = -2147483648;
      
      public var width:int;
      
      public var height:int;
      
      public var isVeCenter:Boolean;
      
      public var isHoCenter:Boolean;
      
      public var veValue:int;
      
      public var hoValue:int;
      
      public function RectInfo()
      {
         super();
      }
      
      public static function parseInfo(param1:XML) : RectInfo
      {
         var _loc2_:RectInfo = new RectInfo();
         if(param1.hasOwnProperty("@bottom"))
         {
            _loc2_.bottom = parseInt(param1.@bottom);
         }
         if(param1.hasOwnProperty("@left"))
         {
            _loc2_.left = parseInt(param1.@left);
         }
         if(param1.hasOwnProperty("@top"))
         {
            _loc2_.top = parseInt(param1.@top);
         }
         if(param1.hasOwnProperty("@right"))
         {
            _loc2_.right = parseInt(param1.@right);
         }
         _loc2_.height = parseInt(param1.@h);
         _loc2_.width = parseInt(param1.@w);
         _loc2_.isVeCenter = param1.@ve.toString() == "1";
         _loc2_.isHoCenter = param1.@ho.toString() == "1";
         _loc2_.veValue = parseInt(param1.@offsetV);
         _loc2_.hoValue = parseInt(param1.@offsetH);
         return _loc2_;
      }
      
      public function get x() : int
      {
         var _loc1_:int = 0;
         if(this.isHoCenter)
         {
            _loc1_ = LayerManager.stageWidth / 2 + this.hoValue;
         }
         else if(this.left != int.MIN_VALUE)
         {
            _loc1_ = this.left;
         }
         else if(this.right != int.MIN_VALUE)
         {
            _loc1_ = LayerManager.stageWidth - this.right - this.width;
         }
         return _loc1_;
      }
      
      public function get y() : int
      {
         var _loc1_:int = 0;
         if(this.isVeCenter)
         {
            _loc1_ = LayerManager.stageHeight / 2 + this.veValue;
         }
         else if(this.top != int.MIN_VALUE)
         {
            _loc1_ = this.top;
         }
         else if(this.bottom != int.MIN_VALUE)
         {
            _loc1_ = LayerManager.stageHeight - this.bottom - this.height;
         }
         return _loc1_;
      }
      
      public function exchange() : Rectangle
      {
         var _loc1_:Rectangle = new Rectangle();
         _loc1_.width = this.width;
         _loc1_.height = this.height;
         _loc1_.x = this.x;
         _loc1_.y = this.y;
         return _loc1_;
      }
   }
}

