package com.gfp.core.info
{
   import com.gfp.core.utils.XMLUitl;
   import flash.geom.Point;
   
   public class NpcInstanceInfo
   {
      
      public var id:int;
      
      public var mapId:int;
      
      public var pos:Point;
      
      public var tranPos:Point;
      
      public var shadow:Boolean;
      
      public var dir:String;
      
      public var txtOff:Point;
      
      public var tip:String;
      
      public var xml:XML;
      
      public var transportPoint:TransportPoint;
      
      public function NpcInstanceInfo(param1:XML)
      {
         super();
         this.id = int(param1.@id);
         this.mapId = int(param1.@mapId);
         this.pos = XMLUitl.toPoint(param1.@pos);
         this.tranPos = XMLUitl.toPoint(param1.@tranPos);
         this.shadow = Boolean(int(param1.@shadow));
         this.dir = param1.@dir;
         this.txtOff = XMLUitl.toPoint(param1.@txtOff);
         this.tip = param1.@tip;
         var _loc2_:XML = <materialInfo type="2"/>;
         var _loc3_:XML = <playEvent>
							<playAuto>
								<MapXML_PlayAnimation/>
							</playAuto>
							<playOverAndEnter>
								<MapXML_NpcDialog>10017</MapXML_NpcDialog>
							</playOverAndEnter>
						</playEvent>;
         var _loc4_:XML = <mouseEvent>
						<mouseClick>
							<MapXML_NpcDialog>10017</MapXML_NpcDialog>
						</mouseClick>
					</mouseEvent>;
         _loc2_.@src = this.id;
         _loc3_.playOverAndEnter.MapXML_NpcDialog = this.id;
         _loc4_.mouseClick.MapXML_NpcDialog = this.id;
         param1.appendChild(_loc2_);
         param1.appendChild(_loc3_);
         param1.appendChild(_loc4_);
         this.xml = param1;
         this.transportPoint = new TransportPoint();
         this.transportPoint.mapId = this.mapId;
         this.transportPoint.pos = this.tranPos;
      }
   }
}

