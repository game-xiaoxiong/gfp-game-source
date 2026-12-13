package com.gfp.core.controller
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class MoveControl
   {
      
      private static var _instance:MoveControl;
      
      private var preSendTime:Number;
      
      private var preSendSkillTime:int = 0;
      
      public function MoveControl()
      {
         super();
      }
      
      public static function get instance() : MoveControl
      {
         if(_instance == null)
         {
            _instance = new MoveControl();
         }
         return _instance;
      }
      
      public function sendMove(param1:ByteArray) : Boolean
      {
         this.toSendPvpMove(param1);
         return true;
      }
      
      private function toSendPvpMove(param1:ByteArray) : void
      {
         SocketConnection.send(CommandID.PVP_MOVE,param1);
      }
      
      public function sendSkill(param1:ByteArray) : void
      {
         var _loc2_:int = getTimer();
         if(this.preSendSkillTime == 0)
         {
            this.toSendSkill(param1);
            this.preSendSkillTime = _loc2_;
         }
         else if(_loc2_ - this.preSendSkillTime > 200)
         {
            this.toSendSkill(param1);
            this.preSendSkillTime = _loc2_;
         }
      }
      
      private function toSendSkill(param1:ByteArray) : void
      {
         SocketConnection.send(CommandID.ACTION_SKILL,param1);
      }
   }
}

