package com.gfp.core.buff
{
   import com.gfp.core.info.fight.BuffConfigInfo;
   import com.gfp.core.manager.MainManager;
   import org.taomee.ds.HashMap;
   
   public class ActorOperateBuffManager
   {
      
      private static var _instance:ActorOperateBuffManager;
      
      public static const FAINT:String = "faint";
      
      public var operaterDisable:Boolean;
      
      private var _list:HashMap = new HashMap();
      
      private var _changeViewMap:HashMap = new HashMap();
      
      public function ActorOperateBuffManager()
      {
         super();
      }
      
      public static function get instance() : ActorOperateBuffManager
      {
         if(_instance == null)
         {
            _instance = new ActorOperateBuffManager();
         }
         return _instance;
      }
      
      public function execute(param1:uint, param2:String) : void
      {
         this._list.add(param1,param2);
      }
      
      public function end(param1:uint) : void
      {
         var _loc2_:String = this._list.remove(param1);
      }
      
      public function clear() : void
      {
         this._list.clear();
      }
      
      public function checkOperationBuff(param1:uint) : Boolean
      {
         if(this._list.getKey(FAINT) != null)
         {
            return false;
         }
         return true;
      }
      
      public function checkFaint() : Boolean
      {
         return this._list.getKey(FAINT) != null;
      }
      
      public function addChangeViewBuff(param1:BuffConfigInfo) : void
      {
         this._changeViewMap.add(param1.id,param1);
      }
      
      public function removeChangeViewBuff(param1:BuffConfigInfo) : void
      {
         this._changeViewMap.remove(param1.id);
      }
      
      public function removeAllChangeViewBuff() : void
      {
         var _loc1_:Array = this._changeViewMap.getValues();
         this._changeViewMap.clear();
         while(_loc1_.length)
         {
            this.changeRoleView(_loc1_.pop() as BuffConfigInfo);
         }
      }
      
      private function changeRoleView(param1:BuffConfigInfo) : void
      {
         if(Boolean(param1) && param1.isChangeViewBuff)
         {
            if(Boolean(MainManager.actorModel) && MainManager.actorModel.roleChangeStatus == 1)
            {
               MainManager.actorModel.changeRoleView(0);
            }
         }
      }
   }
}

