package com.gfp.core.formula
{
   import com.gfp.core.formula.operators.Addition;
   import com.gfp.core.formula.operators.Division;
   import com.gfp.core.formula.operators.Floor;
   import com.gfp.core.formula.operators.Max;
   import com.gfp.core.formula.operators.Min;
   import com.gfp.core.formula.operators.Multiplication;
   import com.gfp.core.formula.operators.Random;
   import com.gfp.core.formula.operators.Subtraction;
   import flash.utils.Dictionary;
   
   public class OperatorManager
   {
      
      private static var _map:Dictionary = new Dictionary();
      
      setup();
      
      public function OperatorManager()
      {
         super();
      }
      
      public static function register(param1:String, param2:Class) : void
      {
         _map[param1] = param2;
      }
      
      public static function unregister(param1:String) : void
      {
         _map[param1] = null;
         delete _map[param1];
      }
      
      public static function hasRegister(param1:String) : Boolean
      {
         return getOperatorClass(param1) != null;
      }
      
      public static function getOperatorClass(param1:String) : Class
      {
         return _map[param1] as Class;
      }
      
      public static function get registeredKeys() : Vector.<String>
      {
         var _loc2_:String = null;
         var _loc1_:Vector.<String> = new Vector.<String>();
         for(_loc2_ in _map)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      private static function setup() : void
      {
         register("+",Addition);
         register("-",Subtraction);
         register("*",Multiplication);
         register("/",Division);
         register("random",Random);
         register("floor",Floor);
         register("min",Min);
         register("max",Max);
      }
      
      public static function substitute(param1:String, param2:Object) : String
      {
         if(param1 == null)
         {
            return "";
         }
         var _loc3_:RegExp = new RegExp(/\{.*?\}/);
         var _loc4_:RegExp = new RegExp(/(?<={).*?(?=(}|$))/g);
         var _loc5_:Array = param1.match(_loc4_);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_.length)
         {
            param1 = param1.replace(_loc3_,Formula.exec(_loc5_[_loc6_],param2));
            _loc6_++;
         }
         return param1;
      }
   }
}

