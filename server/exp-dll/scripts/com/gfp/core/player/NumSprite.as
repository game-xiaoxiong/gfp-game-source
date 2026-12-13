package com.gfp.core.player
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class NumSprite
   {
      
      private var _value:Number = 0;
      
      private var _content:Sprite;
      
      private var maxNum:Number = -1;
      
      private var _showHeadZero:Boolean;
      
      private var _baseX:Number;
      
      private var _alignToLeft:Boolean;
      
      private var _align:Boolean;
      
      private var posx:Vector.<Number> = new Vector.<Number>();
      
      public var max_live:uint = 20;
      
      public function NumSprite(param1:*, param2:Number = 0, param3:Boolean = true, param4:Boolean = false, param5:Boolean = false)
      {
         super();
         this._alignToLeft = param4;
         this._showHeadZero = param3;
         this._content = param1 as Sprite;
         this._baseX = this._content.x;
         this._align = param5;
         var _loc6_:int = 0;
         while(_loc6_ < this.max_live)
         {
            if(!this._content.getChildByName("num" + _loc6_))
            {
               this.max_live = _loc6_;
               break;
            }
            this.posx.push(this._content.getChildByName("num" + _loc6_).x);
            _loc6_++;
         }
         this.value = param2;
      }
      
      public function get content() : Sprite
      {
         return this._content;
      }
      
      private function get MAXNUM() : Number
      {
         if(this.maxNum != -1)
         {
            return this.maxNum;
         }
         var _loc1_:Number = 1;
         var _loc2_:int = 0;
         while(_loc2_ < this.max_live)
         {
            _loc1_ *= 10;
            _loc2_++;
         }
         return _loc1_ - 1;
      }
      
      public function set value(param1:Number) : void
      {
         var _loc7_:MovieClip = null;
         var _loc8_:MovieClip = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:MovieClip = null;
         var _loc12_:MovieClip = null;
         var _loc13_:int = 0;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         this.maxNum = this.MAXNUM;
         this._value = Math.min(param1,this.maxNum);
         this._value = Math.max(this._value,0);
         var _loc2_:String = this._value.toString();
         var _loc3_:Number = this.maxNum;
         var _loc4_:* = _loc3_.toString().length;
         while(this._value.toString().length < _loc4_)
         {
            _loc2_ = "0" + _loc2_;
            _loc4_--;
         }
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         while(_loc6_ < this.max_live)
         {
            _loc7_ = this._content.getChildByName("num" + _loc6_) as MovieClip;
            _loc7_.gotoAndStop(int(_loc2_.charAt(_loc6_)) + 1);
            _loc7_.visible = true;
            if(_loc7_.baseX == null)
            {
               _loc7_.baseX = _loc7_.x;
            }
            else
            {
               _loc7_.x = _loc7_.baseX;
            }
            if(int(_loc2_.charAt(_loc6_)) == 0)
            {
               if(!this._showHeadZero && !_loc5_)
               {
                  _loc7_.visible = false;
               }
            }
            else
            {
               _loc5_ = true;
            }
            _loc6_++;
         }
         if(int(_loc2_) == 0)
         {
            _loc8_ = this._content.getChildByName("num" + (this.max_live - 1)) as MovieClip;
            _loc8_.visible = true;
         }
         if(!this._showHeadZero)
         {
            if(this._alignToLeft)
            {
               _loc9_ = 0;
               _loc10_ = 0;
               while(_loc10_ < this.max_live)
               {
                  _loc11_ = this._content.getChildByName("num" + _loc10_) as MovieClip;
                  if(_loc11_.visible == true)
                  {
                     _loc12_ = this._content.getChildByName("num" + _loc9_) as MovieClip;
                     _loc11_.x = _loc12_.baseX;
                     _loc9_++;
                  }
                  _loc10_++;
               }
            }
            else if(this._align)
            {
               _loc13_ = this.getWei();
               _loc14_ = this.posx[1] - this.posx[0];
               _loc15_ = (this.max_live * _loc14_ - _loc13_ * _loc14_) / 2;
               _loc10_ = 0;
               while(_loc10_ < this.max_live)
               {
                  _loc11_ = this._content.getChildByName("num" + _loc10_) as MovieClip;
                  if(_loc11_.visible == true)
                  {
                     _loc11_.x = this.posx[_loc10_] - _loc15_;
                  }
                  _loc10_++;
               }
            }
         }
      }
      
      public function get value() : Number
      {
         return this._value;
      }
      
      public function getWei() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = this.value;
         do
         {
            _loc2_ /= 10;
            _loc1_++;
         }
         while(_loc2_ != 0);
         return _loc1_;
      }
   }
}

