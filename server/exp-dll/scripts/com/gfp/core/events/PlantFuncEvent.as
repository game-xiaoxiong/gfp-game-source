package com.gfp.core.events
{
   import com.gfp.core.model.PlantsModel;
   import flash.events.Event;
   
   public class PlantFuncEvent extends Event
   {
      
      public static const PLANT_CLICK:String = "PLANT_CLICK";
      
      private var _func:String;
      
      private var _plants:PlantsModel;
      
      public function PlantFuncEvent(param1:String, param2:PlantsModel, param3:String)
      {
         super(param1);
         this._plants = param2;
         this._func = param3;
      }
      
      public function get func() : String
      {
         return this._func;
      }
      
      public function get plants() : PlantsModel
      {
         return this._plants;
      }
   }
}

