package com.gfp.core.info
{
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.TextUtil;
   import flash.utils.IDataInput;
   
   public class ChatInfo
   {
      
      private var _senderID:uint;
      
      public var senderCreateTime:uint;
      
      public var type:int;
      
      public var senderNickName:String;
      
      public var toID:uint;
      
      public var msg:String;
      
      public var isRead:Boolean = false;
      
      public function ChatInfo(param1:IDataInput)
      {
         var _loc2_:uint = 0;
         super();
         if(param1)
         {
            this.senderID = param1.readUnsignedInt();
            this.senderCreateTime = param1.readUnsignedInt();
            this.senderNickName = param1.readUTFBytes(16);
            this.toID = param1.readUnsignedInt();
            this.type = param1.readUnsignedInt();
            _loc2_ = param1.readUnsignedInt();
            this.msg = param1.readUTFBytes(_loc2_);
            this.msg = TextUtil.decode(this.msg);
         }
      }
      
      public function get talkID() : uint
      {
         if(this.senderID == MainManager.actorID)
         {
            return this.toID;
         }
         return this.senderID;
      }
      
      public function get senderID() : uint
      {
         return this._senderID;
      }
      
      public function set senderID(param1:uint) : void
      {
         this._senderID = param1;
      }
   }
}

