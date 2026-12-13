package com.gfp.core.controller
{
   import com.gfp.core.CommandID;
   import com.gfp.core.manager.FunctionManager;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   
   public class SocketSendController
   {
      
      public function SocketSendController()
      {
         super();
      }
      
      public static function sendPvpInviteCMD(param1:Boolean, param2:int, param3:int, param4:int, param5:Array = null) : void
      {
         var _loc7_:int = 0;
         if(FunctionManager.disabledPvp)
         {
            FunctionManager.dispatchDisabledEvt();
            return;
         }
         var _loc6_:ByteArray = new ByteArray();
         _loc6_.writeUnsignedInt(int(param1));
         _loc6_.writeUnsignedInt(param2);
         _loc6_.writeByte(param3);
         _loc6_.writeUnsignedInt(param4);
         if(param5)
         {
            _loc7_ = 0;
            while(_loc7_ < param5.length)
            {
               _loc6_.writeUnsignedInt(param5[_loc7_]);
               _loc7_++;
            }
         }
         else
         {
            _loc6_.writeUnsignedInt(0);
         }
         SocketConnection.send(CommandID.FIGHT_ENTER,_loc6_);
      }
      
      public static function sendSummAIChangeCMD(param1:uint) : void
      {
         SocketConnection.send(CommandID.SUMMON_AI_CHANGE,param1);
      }
   }
}

