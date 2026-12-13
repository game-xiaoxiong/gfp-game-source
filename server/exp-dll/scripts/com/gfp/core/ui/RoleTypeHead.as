package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class RoleTypeHead extends Sprite
   {
      
      private var _userID:uint;
      
      private var _creatTime:uint;
      
      private var _roleType:uint;
      
      private var _roleTypeHeadMC:MovieClip;
      
      public function RoleTypeHead()
      {
         super();
      }
      
      public function setRoleType(param1:uint, param2:Boolean = false, param3:uint = 0, param4:uint = 0) : void
      {
         this._roleType = param1;
         this._userID = param3;
         this._creatTime = param4;
         if(this._roleTypeHeadMC == null)
         {
            this.initRoleTypeHead();
         }
         this._roleTypeHeadMC.mouseEnabled = param2;
         this._roleTypeHeadMC.mouseChildren = param2;
         this._roleTypeHeadMC.gotoAndStop(param1);
         this._roleTypeHeadMC.cacheAsBitmap = true;
      }
      
      private function initRoleTypeHead() : void
      {
         this._roleTypeHeadMC = UIManager.getMovieClip("UI_RoleTypeBtnMC");
         addChild(this._roleTypeHeadMC);
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get creatTime() : uint
      {
         return this._creatTime;
      }
      
      public function get roleType() : uint
      {
         return this._roleType;
      }
   }
}

