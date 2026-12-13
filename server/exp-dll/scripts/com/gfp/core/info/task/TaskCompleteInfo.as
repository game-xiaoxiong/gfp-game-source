package com.gfp.core.info.task
{
   import flash.utils.IDataInput;
   
   public class TaskCompleteInfo
   {
      
      private var _taskID:uint;
      
      private var _skillRewards:Array;
      
      private var _itemRewards:Array;
      
      private var _equipRewards:Array;
      
      private var _coin:uint;
      
      private var _exp:uint;
      
      private var _sp:uint;
      
      private var _expeditionGlory:uint;
      
      private var _courageMedallion:uint;
      
      public function TaskCompleteInfo(param1:IDataInput)
      {
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         super();
         this._taskID = param1.readUnsignedInt();
         this._skillRewards = new Array();
         this._itemRewards = new Array();
         this._equipRewards = new Array();
         var _loc2_:uint = param1.readUnsignedInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._skillRewards.push(param1.readUnsignedInt());
            _loc3_++;
         }
         _loc2_ = param1.readUnsignedInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readUnsignedInt();
            _loc5_ = param1.readUnsignedInt();
            if(_loc4_ == 1)
            {
               this._coin = _loc5_;
            }
            else if(_loc4_ == 2)
            {
               this._exp = _loc5_;
            }
            else if(_loc4_ == 3)
            {
               this._sp = _loc5_;
            }
            else if(_loc4_ == 101)
            {
               this._expeditionGlory = _loc5_;
            }
            else if(_loc4_ == 102)
            {
               this._courageMedallion = _loc5_;
            }
            else
            {
               this._itemRewards.push({
                  "itemID":_loc4_,
                  "itemCount":_loc5_
               });
            }
            _loc3_++;
         }
         _loc2_ = param1.readUnsignedInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._equipRewards.push({
               "equipID":param1.readUnsignedInt(),
               "onlyID":param1.readUnsignedInt()
            });
            _loc3_++;
         }
      }
      
      public function get taskID() : uint
      {
         return this._taskID;
      }
      
      public function get skillList() : Array
      {
         return this._skillRewards;
      }
      
      public function get itemList() : Array
      {
         return this._itemRewards;
      }
      
      public function get equipList() : Array
      {
         return this._equipRewards;
      }
      
      public function get coin() : uint
      {
         return this._coin;
      }
      
      public function get exp() : uint
      {
         return this._exp;
      }
      
      public function get sp() : uint
      {
         return this._sp;
      }
      
      public function get expeditionGlory() : uint
      {
         return this._expeditionGlory;
      }
      
      public function get courageMedallion() : uint
      {
         return this._courageMedallion;
      }
   }
}

