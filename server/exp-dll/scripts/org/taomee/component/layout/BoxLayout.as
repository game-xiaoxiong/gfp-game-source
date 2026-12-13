package org.taomee.component.layout
{
   import org.taomee.component.UIComponent;
   
   public class BoxLayout extends EmptyLayout implements ILayoutManager
   {
      
      private static var TYPE:String = "boxLayout";
      
      public static const X_AXIS:uint = 0;
      
      public static const Y_AXIS:uint = 1;
      
      private var _axis:uint;
      
      private var _gap:int;
      
      public function BoxLayout(param1:int = 0, param2:int = 5)
      {
         super();
         this._axis = param1;
         this._gap = param2;
      }
      
      override public function doLayout() : void
      {
         if(this._axis == Y_AXIS)
         {
            this.layoutY();
         }
         else
         {
            this.layoutX();
         }
      }
      
      public function set axis(param1:uint) : void
      {
         if(this._axis == param1)
         {
            return;
         }
         this._axis = param1;
         broadcast();
      }
      
      public function set gap(param1:int) : void
      {
         if(this._gap == param1)
         {
            return;
         }
         this._gap = param1;
         broadcast();
      }
      
      public function get axis() : uint
      {
         return this._axis;
      }
      
      public function get gap() : int
      {
         return this._gap;
      }
      
      override public function getType() : String
      {
         return TYPE + this._axis.toString() + this._gap.toString();
      }
      
      private function layoutX() : void
      {
         var _loc4_:UIComponent = null;
         var _loc1_:uint = container.compList.length;
         var _loc2_:Number = (container.width - (_loc1_ - 1) * this._gap) / _loc1_;
         var _loc3_:uint = 0;
         for each(_loc4_ in container.compList)
         {
            if(_loc3_ == 0)
            {
               _loc4_.x = _loc2_ * _loc3_;
            }
            else
            {
               _loc4_.x = _loc2_ * _loc3_ + this._gap;
            }
            _loc4_.y = 0;
            _loc4_.width = _loc2_;
            _loc4_.height = container.height;
            _loc3_++;
         }
      }
      
      private function layoutY() : void
      {
         var _loc4_:UIComponent = null;
         var _loc1_:uint = container.compList.length;
         var _loc2_:Number = (container.height - (_loc1_ - 1) * this._gap) / _loc1_;
         var _loc3_:uint = 0;
         for each(_loc4_ in container.compList)
         {
            if(_loc3_ == 0)
            {
               _loc4_.y = _loc2_ * _loc3_;
            }
            else
            {
               _loc4_.y = _loc2_ * _loc3_ + this._gap;
            }
            _loc4_.x = 0;
            _loc4_.height = _loc2_;
            _loc4_.width = container.width;
            _loc3_++;
         }
      }
   }
}

