package com.gfp.core.action.data
{
   import org.taomee.utils.Utils;
   
   public class NodeInfo
   {
      
      public var duration:uint;
      
      public var values:Object = {};
      
      public var funcs:Object = {};
      
      public var fixDuration:uint;
      
      public var isRigidity:Boolean;
      
      public var viewInfo:ViewInfo;
      
      public function NodeInfo()
      {
         super();
      }
      
      public function clone() : NodeInfo
      {
         var _loc1_:NodeInfo = new NodeInfo();
         _loc1_.duration = this.duration;
         _loc1_.fixDuration = this.fixDuration;
         Utils.copyObjectValue(this.values,_loc1_.values);
         Utils.copyObjectValue(this.funcs,_loc1_.funcs);
         if(this.viewInfo)
         {
            _loc1_.viewInfo = this.viewInfo.clone();
         }
         return _loc1_;
      }
   }
}

