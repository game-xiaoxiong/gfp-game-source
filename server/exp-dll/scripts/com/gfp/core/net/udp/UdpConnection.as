package com.gfp.core.net.udp
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.UdpEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import flash.events.EventDispatcher;
   import flash.events.NetStatusEvent;
   import flash.net.GroupSpecifier;
   import flash.net.NetConnection;
   import flash.net.NetGroup;
   
   public class UdpConnection
   {
      
      private static var _instance:UdpConnection;
      
      private var _netCon:NetConnection;
      
      private var _netConSuccess:Boolean;
      
      private var _netGroup:NetGroup;
      
      private var _netGroupSuccess:Boolean;
      
      private var _ed:EventDispatcher;
      
      public function UdpConnection()
      {
         super();
         this._netCon = new NetConnection();
         this._netCon.maxPeerConnections = 16;
         this._netCon.addEventListener(NetStatusEvent.NET_STATUS,this.onNetStatus);
         this._netCon.connect("rtmfp://10.1.1.5");
         this._ed = new EventDispatcher();
      }
      
      public static function get instance() : UdpConnection
      {
         if(_instance == null)
         {
            _instance = new UdpConnection();
         }
         return _instance;
      }
      
      public static function send(param1:UdpItemInfo) : void
      {
         if(!ClientConfig.isRelease())
         {
            instance.send(param1);
         }
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         if(!ClientConfig.isRelease())
         {
            instance.addEventListener(param1,param2);
         }
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         if(!ClientConfig.isRelease())
         {
            instance.removeEventListener(param1,param2);
         }
      }
      
      private function onNetStatus(param1:NetStatusEvent) : void
      {
         switch(param1.info.code)
         {
            case "NetConnection.Connect.Success":
               this._netConSuccess = true;
               break;
            case "NetGroup.Connect.Success":
               this._netGroupSuccess = true;
               break;
            case "NetGroup.Neighbor.Connect":
            case "NetGroup.Neighbor.Disconnect":
               break;
            case "NetGroup.Posting.Notify":
               this.receiveMessage(param1.info.message);
         }
      }
      
      public function setupGroup() : void
      {
         if(ClientConfig.isRelease())
         {
            return;
         }
         if(!this._netConSuccess)
         {
            return;
         }
         this.closeGroup();
         var _loc1_:uint = MapManager.mapInfo.id;
         var _loc2_:GroupSpecifier = new GroupSpecifier(_loc1_.toString());
         _loc2_.serverChannelEnabled = true;
         _loc2_.postingEnabled = true;
         this._netGroup = new NetGroup(this._netCon,_loc2_.groupspecWithAuthorizations());
         this._netGroup.addEventListener(NetStatusEvent.NET_STATUS,this.onNetStatus);
      }
      
      public function closeGroup() : void
      {
         if(this._netGroup)
         {
            this._netGroup.close();
            this._netGroup = null;
         }
      }
      
      private function receiveMessage(param1:Object) : void
      {
         var _loc3_:UdpItemInfo = null;
         var _loc2_:uint = uint(param1.userID);
         if(_loc2_ != MainManager.actorID && UserManager.contains(_loc2_))
         {
            _loc3_ = new UdpItemInfo();
            _loc3_.cloneFromObj(param1.data);
            this._ed.dispatchEvent(new UdpEvent(UdpEvent.POSTION_SYN,_loc2_,_loc3_));
         }
      }
      
      public function send(param1:UdpItemInfo) : void
      {
         if(ClientConfig.isRelease())
         {
            return;
         }
         if(this._netGroup == null)
         {
            return;
         }
         if(!this._netConSuccess || !this._netGroupSuccess)
         {
            return;
         }
         var _loc2_:Object = new Object();
         _loc2_.userID = MainManager.actorID;
         _loc2_.data = param1;
         this._netGroup.post(_loc2_);
      }
      
      public function addEventListener(param1:String, param2:Function) : void
      {
         this._ed.addEventListener(param1,param2);
      }
      
      public function removeEventListener(param1:String, param2:Function) : void
      {
         this._ed.removeEventListener(param1,param2);
      }
   }
}

