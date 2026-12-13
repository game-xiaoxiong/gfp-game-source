package com.gfp.core.buff
{
   import com.gfp.core.buff.movie.FlashBuff;
   import com.gfp.core.buff.movie.IconBuff;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.events.BuffEvent;
   import com.gfp.core.info.fight.BuffConfigInfo;
   import com.gfp.core.model.IActionSprite;
   import org.taomee.ds.HashMap;
   
   public class BuffManager
   {
      
      public static const BUFF_MAX_DISPLAY_TIME:uint = 10000;
      
      private var SPEED_UP_BUFF:uint = 10;
      
      private var SPEED_DOWN_BUFF:uint = 11;
      
      private var SPEED_DOWN_BUFF_33:uint = 33;
      
      private var STAND_BUFF:uint = 34;
      
      private var SKILL_UNABLE_BUFF:uint = 83;
      
      private var _list:HashMap = new HashMap();
      
      private var _target:IActionSprite;
      
      private var _currDisplayGainBuff:IBuff;
      
      private var _currDisplayDeBuff:IBuff;
      
      private var _displayBuffTime:int;
      
      private var _displayDebuffTime:int;
      
      private var _currentGainBuffIndex:int;
      
      private var _currentDeBuffIndex:int;
      
      private var _gainBuffArr:Array = new Array();
      
      private var _deBuffArr:Array = new Array();
      
      public function BuffManager(param1:IActionSprite)
      {
         super();
         this._target = param1;
         this._target.tick.addCallback(this.onTick);
      }
      
      public function execute(param1:IBuff) : void
      {
         this.addBuff(param1);
      }
      
      public function end(param1:uint) : void
      {
         this.destroyBuff(param1,true);
      }
      
      public function keyEnd(param1:uint) : void
      {
         var id:uint = param1;
         var keyIndex:int = -1;
         this._list.some(function(param1:uint, param2:IBuff):Boolean
         {
            if(param2.info.keyID == id)
            {
               keyIndex = param1;
               return true;
            }
            return false;
         });
         if(keyIndex != -1)
         {
            this.end(keyIndex);
         }
         else if(id > 0)
         {
            this.removeServerBuff(id);
         }
      }
      
      public function isSpeedUpBuff() : Boolean
      {
         return this._list.getValue(this.SPEED_UP_BUFF) != null;
      }
      
      public function isSpeedDownBuff() : Boolean
      {
         return this._list.getValue(this.SPEED_DOWN_BUFF) != null || this._list.getValue(this.SPEED_DOWN_BUFF_33) != null;
      }
      
      public function isStandBuff() : Boolean
      {
         return this._list.getValue(this.STAND_BUFF) != null;
      }
      
      public function isHaveSkillUnableBuff() : Boolean
      {
         return this._list.getValue(this.SKILL_UNABLE_BUFF) != null;
      }
      
      public function ishasBuff(param1:uint) : Boolean
      {
         return this._list.getValue(param1) != null;
      }
      
      public function clear() : void
      {
         this._list.eachValue(function(param1:IBuff):void
         {
            param1.destroy();
            param1 = null;
         });
         this._list.clear();
         this.clearDisPlayBuff();
         this._currDisplayGainBuff = null;
         this._displayBuffTime = 0;
         this._displayDebuffTime = 0;
         this._target.player.filters = [];
         this._target.dispatchEvent(new BuffEvent(BuffEvent.BUFFS_CLEAR));
      }
      
      public function destroy() : void
      {
         this._target.tick.removeCallback(this.onTick);
         this.clear();
         this._list = null;
         this._target = null;
         this._currDisplayGainBuff = null;
         this._displayBuffTime = 0;
         this._displayDebuffTime = 0;
      }
      
      private function onTick(param1:int) : void
      {
         if(this._list.isEmpty())
         {
            this.clearDisPlayBuff();
            return;
         }
         this.enumBuffMap(param1);
         this.clearDisPlayBuff();
         this._displayBuffTime += param1;
         this._displayDebuffTime += param1;
         this.tickUpdateDisplay();
      }
      
      private function tickUpdateDisplay() : void
      {
         if(this._displayBuffTime >= BUFF_MAX_DISPLAY_TIME)
         {
            this.refreshGainBuffDisplay();
         }
         if(this._displayDebuffTime >= BUFF_MAX_DISPLAY_TIME)
         {
            this.refreshDebuffDisplay();
         }
      }
      
      private function enumBuffMap(param1:int) : void
      {
         var interval:int = param1;
         this._list.forEach(function(param1:uint, param2:IBuff):void
         {
            if(param2.setInterval(interval))
            {
               _list.remove(param1);
               removeBuffArrById(param1);
               if(param2 == _currDisplayGainBuff)
               {
                  refreshGainBuffDisplay();
               }
               if(param2 == _currDisplayDeBuff)
               {
                  refreshDebuffDisplay();
               }
               param2.destroy();
               param2 = null;
            }
         });
      }
      
      private function refreshGainBuffDisplay() : void
      {
         if(!this._gainBuffArr || this._gainBuffArr.length <= 0)
         {
            return;
         }
         this._currentGainBuffIndex = this._currentGainBuffIndex >= this._gainBuffArr.length ? 0 : int(this._currentGainBuffIndex + 1);
         this._currentGainBuffIndex = this._currentGainBuffIndex >= this._gainBuffArr.length ? 0 : this._currentGainBuffIndex;
         var _loc1_:int = int(this._gainBuffArr[this._currentGainBuffIndex]);
         if(this._list.getValue(_loc1_))
         {
            if(this._currDisplayGainBuff)
            {
               this._currDisplayGainBuff.hide();
            }
            this._currDisplayGainBuff = this._list.getValue(_loc1_);
            this._currDisplayGainBuff.show();
            this._displayBuffTime = 0;
            if(this._currDisplayDeBuff)
            {
               if(this._currDisplayDeBuff is FlashBuff || this._currDisplayGainBuff is FlashBuff)
               {
                  return;
               }
               this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_LEFT);
               this.setBuffAlign(this._currDisplayDeBuff,IconBuff.ICON_BUFF_RIGHT);
            }
            else
            {
               if(this._currDisplayGainBuff is FlashBuff)
               {
                  return;
               }
               this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_CENTER);
            }
         }
      }
      
      private function refreshDebuffDisplay() : void
      {
         if(!this._deBuffArr || this._deBuffArr.length <= 0)
         {
            return;
         }
         this._currentDeBuffIndex = this._currentDeBuffIndex >= this._deBuffArr.length ? 0 : int(this._currentDeBuffIndex + 1);
         this._currentDeBuffIndex = this._currentDeBuffIndex >= this._deBuffArr.length ? 0 : this._currentDeBuffIndex;
         var _loc1_:int = int(this._deBuffArr[this._currentDeBuffIndex]);
         if(this._list.getValue(_loc1_))
         {
            if(this._currDisplayDeBuff)
            {
               this._currDisplayDeBuff.hide();
            }
            this._currDisplayDeBuff = this._list.getValue(_loc1_);
            this._currDisplayDeBuff.show();
            if(this._currDisplayGainBuff)
            {
               this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_LEFT);
               this.setBuffAlign(this._currDisplayDeBuff,IconBuff.ICON_BUFF_RIGHT);
            }
            else
            {
               this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_CENTER);
            }
            this._displayDebuffTime = 0;
         }
      }
      
      private function destroyBuff(param1:uint, param2:Boolean = false) : void
      {
         var _loc3_:IBuff = this._list.remove(param1);
         if(_loc3_)
         {
            this._target.dispatchEvent(new BuffEvent(BuffEvent.BUFF_END,_loc3_.info.keyID));
            _loc3_.destroy();
            _loc3_ = null;
            this.removeBuffArrById(param1);
         }
         this.clearDisPlayBuff();
         var _loc4_:BuffConfigInfo = this.getBuffConfigInfo(param1);
         if(_loc4_)
         {
            if(_loc4_.buffType == 1)
            {
               this.refreshDebuffDisplay();
            }
            else
            {
               this.refreshGainBuffDisplay();
            }
         }
      }
      
      private function clearDisPlayBuff() : void
      {
         if(Boolean(this._currDisplayGainBuff) && this._currDisplayGainBuff.info == null)
         {
            this._currDisplayGainBuff = null;
         }
         if(Boolean(this._currDisplayDeBuff) && this._currDisplayDeBuff.info == null)
         {
            this._currDisplayDeBuff = null;
         }
      }
      
      private function removeBuffArrById(param1:uint) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:BuffConfigInfo = this.getBuffConfigInfo(param1);
         if(_loc2_)
         {
            _loc3_ = _loc2_.buffType == 1 ? this._deBuffArr : this._gainBuffArr;
            _loc4_ = _loc3_.indexOf(param1);
            if(_loc4_ != -1)
            {
               _loc3_.splice(_loc4_,1);
               this.refreshIndex(_loc2_.buffType,_loc4_);
            }
         }
      }
      
      private function refreshIndex(param1:int, param2:int) : void
      {
         if(param1 == 1)
         {
            if(param2 <= this._currentDeBuffIndex)
            {
               --this._currentDeBuffIndex;
               this._currentDeBuffIndex = this._currentDeBuffIndex < 0 ? 0 : this._currentDeBuffIndex;
            }
         }
         else if(param2 <= this._currentGainBuffIndex)
         {
            --this._currentGainBuffIndex;
            this._currentGainBuffIndex = this._currentGainBuffIndex < 0 ? 0 : this._currentGainBuffIndex;
         }
      }
      
      private function addBuff(param1:IBuff) : void
      {
         this.destroyBuff(param1.id);
         this._list.add(param1.id,param1);
         var _loc2_:BuffConfigInfo = this.getBuffConfigInfo(param1.id);
         param1.execute(this._target);
         this._target.dispatchEvent(new BuffEvent(BuffEvent.BUFF_START,param1.info.keyID));
         if(_loc2_)
         {
            if(_loc2_.buffType == 1)
            {
               this.addDebuff(param1);
            }
            else
            {
               this.addGainBuff(param1);
            }
         }
      }
      
      private function addDebuff(param1:IBuff) : void
      {
         if(this._currDisplayDeBuff)
         {
            this._currDisplayDeBuff.hide();
         }
         this._deBuffArr.push(param1.id);
         this._currDisplayDeBuff = param1;
         if(this._currDisplayGainBuff)
         {
            this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_LEFT);
            this.setBuffAlign(this._currDisplayDeBuff,IconBuff.ICON_BUFF_RIGHT);
         }
         else
         {
            this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_CENTER);
         }
         this._displayDebuffTime = 0;
      }
      
      private function addGainBuff(param1:IBuff) : void
      {
         if(this._currDisplayGainBuff)
         {
            this._currDisplayGainBuff.hide();
         }
         this._gainBuffArr.push(param1.id);
         this._currDisplayGainBuff = param1;
         if(this._currDisplayDeBuff)
         {
            this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_LEFT);
            this.setBuffAlign(this._currDisplayDeBuff,IconBuff.ICON_BUFF_RIGHT);
         }
         else
         {
            this.setBuffAlign(this._currDisplayGainBuff,IconBuff.ICON_BUFF_CENTER);
         }
         this._displayBuffTime = 0;
      }
      
      private function setBuffAlign(param1:IBuff, param2:int) : void
      {
         var _loc3_:IconBuff = null;
         if(param1 is IconBuff)
         {
            _loc3_ = IconBuff(param1);
            switch(param2)
            {
               case 1:
                  _loc3_.alignCenter();
                  break;
               case 2:
                  _loc3_.alignRight();
                  break;
               case 3:
                  _loc3_.alignLeft();
            }
         }
      }
      
      private function getBuffConfigInfo(param1:uint) : BuffConfigInfo
      {
         return SkillXMLInfo.getBuffConfigInfo(param1);
      }
      
      public function execServerBuff(param1:BuffInfo) : void
      {
         if(Boolean(param1) && param1.keyID > 0)
         {
            this._target.dispatchEvent(new BuffEvent(BuffEvent.BUFF_START_ON_SERVER,param1.keyID));
         }
      }
      
      public function removeServerBuff(param1:uint) : void
      {
         if(param1 > 0)
         {
            this._target.dispatchEvent(new BuffEvent(BuffEvent.BUFF_END_ON_SERVER,param1));
         }
      }
   }
}

