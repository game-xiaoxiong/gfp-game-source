package com.gfp.core.info
{
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.manager.MainManager;
   import flash.utils.IDataInput;
   import org.taomee.ds.HashMap;
   
   public class StageRecordInfo
   {
      
      private var _passedStageNum:int;
      
      private var _passedStageMap:HashMap = new HashMap();
      
      private var _currentDifficulty:int;
      
      private var noFightArr:Array = [910,914,916,918,921,801];
      
      public function StageRecordInfo(param1:IDataInput)
      {
         var _loc3_:int = 0;
         var _loc4_:StagePassGradeInfo = null;
         super();
         this._passedStageNum = param1.readUnsignedInt();
         var _loc2_:int = 0;
         while(_loc2_ < this._passedStageNum)
         {
            _loc3_ = int(param1.readUnsignedShort());
            _loc4_ = new StagePassGradeInfo(param1);
            this._passedStageMap.add(_loc3_,_loc4_);
            _loc2_++;
         }
      }
      
      public function getPassedStageMap() : HashMap
      {
         return this._passedStageMap;
      }
      
      public function isStagePass(param1:uint, param2:int = 0) : Boolean
      {
         var _loc3_:StagePassGradeInfo = this._passedStageMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.valueArr[param2] > 0;
         }
         return false;
      }
      
      public function setStagePass(param1:uint, param2:int) : void
      {
         if(this._passedStageMap.containsKey(param1))
         {
            this.updateStagePassInfo(param1,param2);
         }
         else
         {
            this.addNewStagePassInfo(param1,param2);
         }
      }
      
      private function updateStagePassInfo(param1:int, param2:int) : void
      {
         var _loc3_:StagePassGradeInfo = this._passedStageMap.getValue(param1);
         var _loc4_:int = int(_loc3_.valueArr[this._currentDifficulty]);
         if(param2 == 0)
         {
            _loc3_.valueArr[this._currentDifficulty] = StagePassGradeInfo.GRADE_SSS;
            return;
         }
         if(_loc4_ != StagePassGradeInfo.GRADE_SSS)
         {
            if(_loc4_ > 0)
            {
               if(param2 < _loc4_)
               {
                  _loc3_.valueArr[this._currentDifficulty] = param2;
               }
            }
            else
            {
               _loc3_.valueArr[this._currentDifficulty] = param2;
            }
         }
      }
      
      private function addNewStagePassInfo(param1:int, param2:int) : void
      {
         var _loc3_:StagePassGradeInfo = new StagePassGradeInfo(null);
         if(param2 == 0)
         {
            _loc3_.valueArr[this._currentDifficulty] = StagePassGradeInfo.GRADE_SSS;
         }
         else
         {
            _loc3_.valueArr[this._currentDifficulty] = param2;
         }
         this._passedStageMap.add(param1,_loc3_);
      }
      
      public function setCurrentDifficulty(param1:int) : void
      {
         this._currentDifficulty = param1 - 1;
      }
      
      public function get currentDifficulty() : uint
      {
         return this._currentDifficulty;
      }
      
      public function isAllTollgatePass(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:StagePassGradeInfo = null;
         var _loc2_:Array = TollgateXMLInfo.getMainMapAllTollgate(param1);
         for each(_loc3_ in _loc2_)
         {
            if(!(_loc3_ == 927 || _loc3_ == 928 || _loc3_ == 929 || _loc3_ == 930 || _loc3_ == 932))
            {
               _loc4_ = this._passedStageMap.getValue(_loc3_);
               if(_loc4_ == null || _loc4_.valueArr[0] == 0)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public function getTollgateDifficulty(param1:uint) : int
      {
         var _loc5_:Boolean = false;
         var _loc6_:uint = 0;
         var _loc2_:int = int(TollgateXMLInfo.getUserLv(param1));
         if(MainManager.actorInfo.isTurnBack == TollgateXMLInfo.isTurnBackTollgate(param1))
         {
            _loc5_ = _loc2_ > MainManager.actorInfo.lv;
         }
         else
         {
            _loc5_ = !MainManager.actorInfo.isTurnBack;
         }
         if(_loc5_)
         {
            return 0;
         }
         var _loc3_:uint = TollgateXMLInfo.getMaxDifficultStep(param1);
         var _loc4_:StagePassGradeInfo = this._passedStageMap.getValue(param1);
         if((Boolean(_loc4_)) && (_loc4_.valueArr[0] > 0 || this.noFightArr.indexOf(param1) != -1))
         {
            _loc6_ = _loc4_.getTopLevel();
            if(!TollgateXMLInfo.isTurnBackTollgate(param1))
            {
               if(_loc6_ > 3)
               {
                  _loc6_ = 5;
               }
               else if(_loc6_ > 0)
               {
                  _loc6_ = 3;
               }
            }
            return Math.min(_loc6_,_loc3_) + 1;
         }
         return TollgateXMLInfo.getMinDifficultStep(param1) + 1;
      }
      
      private function isTowerPassed() : void
      {
      }
   }
}

