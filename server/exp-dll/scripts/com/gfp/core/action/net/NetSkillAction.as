package com.gfp.core.action.net
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.action.normal.BaseSkillAction;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.manager.Bridge;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.UserModel;
   import flash.geom.Point;
   
   public class NetSkillAction extends BaseSkillAction
   {
      
      private var VIEWS:Array = [50101,60101,70101,80101,100101,110101];
      
      public function NetSkillAction(param1:ActionInfo, param2:SkillLevelInfo, param3:Point, param4:uint, param5:int = 0, param6:int = 0)
      {
         var _loc7_:UserModel = null;
         var _loc8_:int = 0;
         var _loc9_:NodeInfo = null;
         if(param6 != 0)
         {
            _loc7_ = UserManager.getModel(param6);
            if((Boolean(_loc7_)) && Boolean(_loc7_ is PeopleModel) && _loc7_.roleChangeStatus == 1)
            {
               param1 = param1.clone();
               _loc8_ = this.getViewID();
               for each(_loc9_ in param1.nodes)
               {
                  if(_loc9_.viewInfo)
                  {
                     _loc9_.viewInfo.viewID = _loc8_;
                  }
               }
            }
         }
         super(param1,param2,param5,false);
         _pos = param3;
         this.h = param4;
      }
      
      private function getViewID() : int
      {
         var _loc1_:int = int(Bridge.TransfigurationXMLInfo.getResID(MainManager.actorInfo.monsterID));
         if(_loc1_ != 0)
         {
            return this.VIEWS[_loc1_ - 1];
         }
         return 2001;
      }
      
      override protected function initNodeLater() : void
      {
         _target.pos = pos;
         super.initNodeLater();
      }
      
      override public function destroy() : void
      {
         var _loc1_:NodeInfo = null;
         if(info.nodes.length > 0)
         {
            _loc1_ = info.nodes[0];
            _loc1_.duration = _loc1_.fixDuration;
         }
         super.destroy();
      }
   }
}

