package com.gfp.core.effect
{
   import com.gfp.core.model.IActionSprite;
   
   public class EffectManager
   {
      
      protected var _target:IActionSprite;
      
      protected var _map:Vector.<IEffect>;
      
      public function EffectManager(param1:IActionSprite)
      {
         super();
         this._target = param1;
         this._map = new Vector.<IEffect>();
      }
      
      public function addEffect(param1:IEffect) : void
      {
         this.removeEffect(param1,false);
         this._map.push(param1);
      }
      
      public function removeEffect(param1:IEffect, param2:Boolean = true) : void
      {
         var _loc3_:int = this._map.indexOf(param1);
         if(_loc3_ != -1)
         {
            this._map.splice(_loc3_,1);
            if(param2)
            {
               param1.destroy();
            }
         }
      }
      
      public function getEffect(param1:String) : IEffect
      {
         var _loc2_:IEffect = null;
         for each(_loc2_ in this._map)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function removeAll() : void
      {
         while(this._map.length)
         {
            this._map.pop().destroy();
         }
      }
      
      public function hasEffect(param1:String) : Boolean
      {
         return this.getEffect(param1) != null;
      }
      
      public function destroy() : void
      {
         this.removeAll();
         this._map = null;
      }
   }
}

