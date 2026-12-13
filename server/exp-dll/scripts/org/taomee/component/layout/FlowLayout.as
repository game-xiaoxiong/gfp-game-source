package org.taomee.component.layout
{
   import org.taomee.component.UIComponent;
   
   public class FlowLayout extends EmptyLayout implements ILayoutManager
   {
      
      private static const TYPE:String = "flowLayout";
      
      public static const CENTER:int = 0;
      
      public static const LEFT:int = 1;
      
      public static const RIGHT:int = 2;
      
      public static const TOP:uint = 1;
      
      public static const MIDLLE:uint = 0;
      
      public static const BOTTOM:uint = 2;
      
      public static const X_AXIS:uint = 0;
      
      public static const Y_AXIS:uint = 1;
      
      private var _gap:int;
      
      private var _axis:uint;
      
      private var _halign:uint;
      
      private var _valign:uint;
      
      public function FlowLayout(param1:uint = 1, param2:uint = 1, param3:uint = 1, param4:int = 5)
      {
         super();
         this._axis = param1;
         this._gap = param4;
         this._halign = param2;
         this._valign = param3;
      }
      
      override public function doLayout() : void
      {
         if(this.axis == Y_AXIS)
         {
            this.layoutY();
         }
         else
         {
            this.layoutX();
         }
      }
      
      private function layoutX() : void
      {
         var _loc3_:UIComponent = null;
         var _loc4_:UIComponent = null;
         var _loc5_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:uint = container.compList.length;
         for each(_loc4_ in container.compList)
         {
            _loc4_.x = _loc4_.y = 0;
            _loc1_ += _loc4_.width;
            if(_loc3_)
            {
               _loc4_.x = _loc3_.x + _loc3_.width + this.gap;
            }
            _loc3_ = _loc4_;
         }
         _loc1_ += this.gap * (_loc2_ - 1);
         switch(this.halign)
         {
            case RIGHT:
               _loc5_ = container.width - _loc1_;
               break;
            case CENTER:
               _loc5_ = (container.width - _loc1_) / 2;
               break;
            default:
               _loc5_ = 0;
         }
         for each(_loc4_ in container.compList)
         {
            _loc4_.x += _loc5_;
            switch(this.valign)
            {
               case BOTTOM:
                  _loc4_.y = container.height - _loc4_.height;
                  break;
               case MIDLLE:
                  _loc4_.y = (container.height - _loc4_.height) / 2;
            }
         }
      }
      
      private function layoutY() : void
      {
         var _loc3_:UIComponent = null;
         var _loc4_:UIComponent = null;
         var _loc5_:Number = NaN;
         var _loc1_:Number = 0;
         var _loc2_:uint = container.compList.length;
         for each(_loc4_ in container.compList)
         {
            _loc4_.x = _loc4_.y = 0;
            _loc1_ += _loc4_.height;
            if(_loc3_)
            {
               _loc4_.y = _loc3_.y + _loc3_.height + this.gap;
            }
            _loc3_ = _loc4_;
         }
         _loc1_ += this.gap * (_loc2_ - 1);
         switch(this.valign)
         {
            case BOTTOM:
               _loc5_ = container.height - _loc1_;
               break;
            case MIDLLE:
               _loc5_ = (container.height - _loc1_) / 2;
               break;
            default:
               _loc5_ = 0;
         }
         for each(_loc4_ in container.compList)
         {
            _loc4_.y += _loc5_;
            switch(this.halign)
            {
               case RIGHT:
                  _loc4_.x = container.width - _loc4_.width;
                  break;
               case CENTER:
                  _loc4_.x = (container.width - _loc4_.width) / 2;
            }
         }
      }
      
      public function set halign(param1:uint) : void
      {
         if(param1 == this._halign)
         {
            return;
         }
         this._halign = param1;
         broadcast();
      }
      
      public function get halign() : uint
      {
         return this._halign;
      }
      
      public function set valign(param1:uint) : void
      {
         if(param1 == this._valign)
         {
            return;
         }
         this._valign = param1;
         broadcast();
      }
      
      public function get valign() : uint
      {
         return this._valign;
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
      
      override public function getType() : String
      {
         return TYPE + this.axis.toString() + this.gap.toString();
      }
   }
}

