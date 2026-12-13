package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.action.normal.BaseBruiseAction;
   import com.gfp.core.utils.Shock;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   
   public class NetBruiseAction extends BaseBruiseAction
   {
      
      private var _shock:Shock;
      
      private var _isShock:Boolean;
      
      public function NetBruiseAction(param1:ActionInfo, param2:HitEffInfo, param3:uint, param4:uint, param5:Point = null, param6:Boolean = true)
      {
         super(param1,param2,param3,param4,param5);
         this._isShock = param6;
      }
      
      override public function destroy() : void
      {
         if(this._shock)
         {
            this._shock.destroy();
            this._shock = null;
         }
         super.destroy();
      }
      
      override protected function initNodeLater() : void
      {
         if(this._isShock)
         {
            if(this._shock == null)
            {
               this._shock = new Shock(Shock.SPRITE);
            }
            this._shock.target = _target.player as DisplayObject;
            this._shock.start();
         }
      }
   }
}

