package org.taomee.component.layout
{
   import org.taomee.component.UIComponent;
   
   public class SoftBoxLayout extends EmptyLayout implements ILayoutManager
   {
      
      private static const TYPE:String = "softBoxLayout";
      
      public static const CENTER:uint = 0;
      
      public static const LEFT:uint = 1;
      
      public static const TOP:uint = 1;
      
      public static const RIGHT:uint = 2;
      
      public static const BOTTOM:uint = 2;
      
      public static const X_AXIS:uint = 0;
      
      public static const Y_AXIS:uint = 1;
      
      private var _axis:uint;
      
      private var _gap:int;
      
      private var _align:uint;
      
      public function SoftBoxLayout(param1:int = 0, param2:int = 5, param3:int = 0)
      {
         super();
         this._axis = param1;
         this._gap = param2;
         this._align = param3;
      }
      
      override public function doLayout() : void
      {
         if(this.axis == X_AXIS)
         {
            this.layoutX();
         }
         else
         {
            this.layoutY();
         }
      }
      
      private function layoutX() : void
      {
         var _loc1_:Number = NaN;
         var _loc5_:UIComponent = null;
         var _loc7_:UIComponent = null;
         var _loc8_:UIComponent = null;
         var _loc2_:Number = 0;
         var _loc3_:int = int(container.compList.length);
         var _loc4_:uint = 0;
         for each(_loc5_ in container.compList)
         {
            _loc5_.x = _loc5_.y = 0;
            _loc2_ += _loc5_.width;
            _loc5_.height = container.height;
            _loc4_++;
         }
         if(_loc3_ > 0)
         {
            _loc2_ += (_loc3_ - 1) * this.gap;
         }
         switch(this.align)
         {
            case RIGHT:
               _loc1_ = container.width - _loc2_;
               break;
            case CENTER:
               _loc1_ = (container.width - _loc2_) / 2;
               break;
            default:
               _loc1_ = 0;
         }
         var _loc6_:uint = 0;
         for each(_loc7_ in container.compList)
         {
            if(_loc6_ == 0)
            {
               _loc7_.x = _loc1_;
            }
            else
            {
               _loc8_ = container.compList[_loc6_ - 1];
               _loc7_.x = _loc8_.x + _loc8_.width + this.gap;
            }
            _loc6_++;
         }
      }
      
      private function layoutY() : void
      {
         var _loc1_:Number = NaN;
         var _loc5_:UIComponent = null;
         var _loc7_:UIComponent = null;
         var _loc8_:UIComponent = null;
         var _loc2_:Number = 0;
         var _loc3_:int = int(container.compList.length);
         var _loc4_:uint = 0;
         for each(_loc5_ in container.compList)
         {
            _loc5_.x = _loc5_.y = 0;
            _loc2_ += _loc5_.height;
            _loc5_.width = container.width;
            _loc4_++;
         }
         if(_loc3_ > 0)
         {
            _loc2_ += (_loc3_ - 1) * this.gap;
         }
         switch(this.align)
         {
            case RIGHT:
               _loc1_ = container.height - _loc2_;
               break;
            case CENTER:
               _loc1_ = (container.height - _loc2_) / 2;
               break;
            default:
               _loc1_ = 0;
         }
         var _loc6_:uint = 0;
         for each(_loc7_ in container.compList)
         {
            if(_loc6_ == 0)
            {
               _loc7_.y = _loc1_;
            }
            else
            {
               _loc8_ = container.compList[_loc6_ - 1];
               _loc7_.y = _loc8_.y + _loc8_.height + this.gap;
            }
            _loc6_++;
         }
      }
      
      public function set axis(param1:uint) : void
      {
         if(param1 == this._axis)
         {
            return;
         }
         this._axis = param1;
         broadcast();
      }
      
      public function get axis() : uint
      {
         return this._axis;
      }
      
      public function set gap(param1:int) : void
      {
         if(param1 == this._gap)
         {
            return;
         }
         this._gap = param1;
         broadcast();
      }
      
      public function get gap() : int
      {
         return this._gap;
      }
      
      public function set align(param1:uint) : void
      {
         if(param1 == this._align)
         {
            return;
         }
         this._align = param1;
         broadcast();
      }
      
      public function get align() : uint
      {
         return this._align;
      }
      
      override public function getType() : String
      {
         return TYPE + this.axis.toString() + this.gap.toString() + this.align.toString();
      }
   }
}

