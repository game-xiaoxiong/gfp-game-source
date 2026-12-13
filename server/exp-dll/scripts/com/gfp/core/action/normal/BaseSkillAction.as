package com.gfp.core.action.normal
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.action.data.RemoteInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.player.RemotePlayer;
   import com.gfp.core.sound.SoundManager;
   
   public class BaseSkillAction extends BaseAction
   {
      
      protected var _remotes:Vector.<RemoteInfo>;
      
      protected var _troop:uint;
      
      protected var _skillInfo:SkillLevelInfo;
      
      public function BaseSkillAction(param1:ActionInfo, param2:SkillLevelInfo = null, param3:uint = 0, param4:Boolean = true)
      {
         var _loc5_:RemoteInfo = null;
         super(param1,param4);
         this._skillInfo = param2;
         if(Boolean(this._skillInfo) && Boolean(this._skillInfo.remoteInfos))
         {
            this._remotes = new Vector.<RemoteInfo>();
            for each(_loc5_ in this._skillInfo.remoteInfos)
            {
               this._remotes.push(_loc5_);
            }
         }
         this._troop = param3;
      }
      
      override protected function initNodeLater() : void
      {
         if(_info.skillID)
         {
            SoundManager.skillPlayer.play(_info.skillID);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._remotes = null;
      }
      
      override public function render(param1:int) : void
      {
         if(childAction)
         {
            if(_nodeInfo.isRigidity)
            {
               isFinished = true;
            }
            else
            {
               this.removeRigidityNode();
            }
         }
         super.render(param1);
      }
      
      override protected function renderExecute(param1:int) : void
      {
         this.execRemotePlayer();
      }
      
      protected function removeRigidityNode() : void
      {
         var _loc2_:NodeInfo = null;
         var _loc1_:int = 0;
         while(_loc1_ < _nodeLength)
         {
            _loc2_ = _info.nodes[_loc1_];
            if(_loc2_.isRigidity)
            {
               _info.nodes.splice(_loc1_,1);
               --_nodeLength;
            }
            _loc1_++;
         }
      }
      
      protected function execRemotePlayer() : void
      {
         if(Boolean(this._remotes) && this._remotes.length > 0)
         {
            if(this._remotes[0].startTime < _runTime)
            {
               RemotePlayer.play(_target,this._remotes.shift().clone(),this._troop);
               if(this._remotes.length == 0)
               {
                  this._remotes = null;
               }
            }
         }
      }
   }
}

