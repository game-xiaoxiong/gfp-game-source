package com.gfp.core.model
{
   import com.gfp.core.action.ActionManager;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.buff.BuffManager;
   import com.gfp.core.buff.IBuff;
   import com.gfp.core.effect.EffectManager;
   import org.taomee.utils.Tick;
   
   public interface IActionSprite extends ISprite
   {
      
      function get actionManager() : ActionManager;
      
      function get buffManager() : BuffManager;
      
      function get effectManager() : EffectManager;
      
      function set currentActionType(param1:int) : void;
      
      function get currentActionType() : int;
      
      function execAction(param1:BaseAction) : void;
      
      function execBuff(param1:IBuff) : void;
      
      function get speed() : Number;
      
      function get player() : IPlayer;
      
      function get tick() : Tick;
      
      function getTotalHP() : int;
      
      function getHP() : int;
      
      function setHP(param1:int, param2:uint = 0) : void;
      
      function initHP(param1:int) : void;
      
      function fallHP(param1:int, param2:uint = 0) : void;
      
      function getTotalMP() : int;
      
      function getMP() : int;
      
      function setMP(param1:int) : void;
      
      function initMP(param1:int) : void;
      
      function fallMP(param1:int) : void;
      
      function getTroop() : uint;
      
      function setTroop(param1:uint) : void;
      
      function initSmog(param1:String) : void;
      
      function showSmog() : void;
      
      function hideSmog() : void;
      
      function destroySmog() : void;
      
      function updateDirection() : void;
   }
}

