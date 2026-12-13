package com.gfp.core.info.task
{
   import com.gfp.core.Constant;
   import org.taomee.ds.HashMap;
   
   public class TaskTreeInfo
   {
      
      public var id:uint;
      
      public var treeName:String;
      
      public var treeRoot:uint;
      
      public var roleRootMap:HashMap;
      
      public var treeBranch:Array;
      
      public var lockMsg:String;
      
      public var roleRootObj:Object;
      
      public function TaskTreeInfo(param1:XML = null)
      {
         super();
         if(!param1)
         {
            return;
         }
         this.id = uint(param1.@id);
         this.treeName = String(param1.@name);
         this.treeRoot = uint(param1.@root);
         this.initRooleRootMap(String(param1.@roleRoot));
         this.treeBranch = String(param1.@branch).split(",");
         this.lockMsg = String(param1.@lockMsg);
      }
      
      private function initRooleRootMap(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         this.roleRootMap = new HashMap();
         this.roleRootObj = {};
         if(param1)
         {
            _loc2_ = param1.split(Constant.CHAR_COMMA);
            _loc3_ = int(_loc2_.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = _loc2_[_loc4_].toString().split(Constant.CHAR_UNDERLINE);
               this.roleRootMap.add(_loc5_[0],_loc5_[1]);
               this.roleRootObj[_loc5_[0]] = _loc5_[1];
               _loc4_++;
            }
         }
      }
      
      public function initMap() : void
      {
         var _loc1_:Object = null;
         for(_loc1_ in this.roleRootObj)
         {
            this.roleRootMap.add(_loc1_,this.roleRootObj[_loc1_]);
         }
      }
   }
}

