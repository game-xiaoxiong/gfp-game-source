package com.gfp.core.events
{
   import com.gfp.core.model.UserModel;
   import flash.events.Event;
   
   public class SkillEvent extends Event
   {
      
      public static const SKILL_ACTION:String = "skill_action";
      
      private var _skillID:uint;
      
      private var _model:UserModel;
      
      public function SkillEvent(param1:String, param2:uint = 0, param3:UserModel = null)
      {
         super(param1);
         this._skillID = param2;
         this._model = param3;
      }
      
      public function get skillID() : uint
      {
         return this._skillID;
      }
      
      public function get model() : UserModel
      {
         return this._model;
      }
   }
}

