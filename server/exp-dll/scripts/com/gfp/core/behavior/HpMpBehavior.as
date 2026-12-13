package com.gfp.core.behavior
{
   import com.gfp.core.action.normal.DieAction;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.info.HpMpInfo;
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.NumberManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.sound.SoundManager;
   import com.gfp.core.ui.UINumber;
   import com.gfp.core.utils.SpriteType;
   
   public class HpMpBehavior extends BaseBehavior
   {
      
      private var _hpmpInfo:HpMpInfo;
      
      private var _isTask:Boolean;
      
      public function HpMpBehavior(param1:HpMpInfo, param2:Boolean = true, param3:Boolean = true)
      {
         super(param2);
         this._hpmpInfo = param1;
         this._isTask = param3;
      }
      
      override public function execute(param1:UserModel) : void
      {
         var _loc3_:UserInfo = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:MapInfo = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(param1 == null || param1.info == null)
         {
            return;
         }
         var _loc2_:uint = param1.info.roleType;
         if(param1.getTotalHP() != this._hpmpInfo.hpMax || param1.getTotalMP() != this._hpmpInfo.mpMax)
         {
            param1.initHP(this._hpmpInfo.hpMax);
            param1.initMP(this._hpmpInfo.mpMax);
            param1.setHP(this._hpmpInfo.hp);
            param1.setMP(this._hpmpInfo.mp);
         }
         else
         {
            if(this._hpmpInfo.hp > 0)
            {
               _loc4_ = this._hpmpInfo.hp - param1.getHP();
               if(_loc4_ > 0)
               {
                  NumberManager.showAdd(param1,_loc4_,UINumber.GREEN);
               }
               else if(_loc4_ < 0)
               {
                  _loc3_ = param1.info;
                  if(_loc3_)
                  {
                     if(_loc3_.userID == MainManager.actorID)
                     {
                        NumberManager.showSub(param1,-_loc4_,UINumber.PURPLE);
                     }
                     else
                     {
                        NumberManager.showSub(param1,-_loc4_,UINumber.RED);
                     }
                  }
                  if(_loc2_ == 11309 || _loc2_ == 11310 || _loc2_ == 13087)
                  {
                     if(Math.random() < 0.3)
                     {
                        SoundManager.playSound(ClientConfig.getSoundBruise(param1.info.roleType),0.3,false,0.5);
                     }
                  }
               }
            }
            else if(this._hpmpInfo.hp <= 0)
            {
               _loc3_ = param1.info;
               _loc5_ = this._hpmpInfo.hp - param1.getHP();
               if(_loc3_)
               {
                  if(_loc3_.userID == MainManager.actorID)
                  {
                     NumberManager.showSub(param1,-_loc5_,UINumber.PURPLE);
                  }
                  else
                  {
                     NumberManager.showSub(param1,-_loc5_,UINumber.RED);
                  }
               }
               param1.execAction(new DieAction(ActionXMLInfo.getInfo(40004),null,param1.pos));
               if(_loc2_ == 11309 || _loc2_ == 11310 || _loc2_ == 13087)
               {
                  SoundManager.playSound(ClientConfig.getSoundDie(param1.info.roleType),0.3,false,0.5);
               }
               if(param1.spriteType != SpriteType.PEOPLE && param1.spriteType != SpriteType.SUMMON)
               {
                  UserManager.remove(_loc3_.userID);
                  param1.destroyBloodBar();
               }
               if(_loc3_.userID != MainManager.actorID && !UserManager.isTeammate(_loc3_.userID))
               {
                  _loc6_ = MapManager.mapInfo;
                  if(_loc6_.mapType != MapType.PVP)
                  {
                     param1.delayDestroy(3000);
                  }
                  else
                  {
                     _loc7_ = int(MapManager.getStageByMapId(MapManager.mapInfo.id));
                     if(!TollgateXMLInfo.isCanRevie(_loc7_))
                     {
                        param1.delayDestroy(3000);
                     }
                  }
               }
               if(this._isTask)
               {
                  TasksManager.dispatchActionEvent(TaskActionEvent.TASK_MONSTERWANTED,param1.info.roleType.toString());
               }
            }
            if(this._hpmpInfo.mp)
            {
               _loc8_ = this._hpmpInfo.mp - param1.getMP();
               if(_loc8_ > 0)
               {
                  NumberManager.showAdd(param1,_loc8_,UINumber.BLUE,1.5);
               }
               else if(this._hpmpInfo.mpChangeWay)
               {
                  NumberManager.showSub(param1,-_loc8_,UINumber.BLUE);
               }
            }
            param1.setHP(this._hpmpInfo.hp);
            param1.setMP(this._hpmpInfo.mp);
         }
         this._hpmpInfo = null;
      }
   }
}

