package com.gfp.core.formula
{
   public class Formula
   {
      
      private var _cacheParam:String;
      
      private var _allowMinus:Boolean;
      
      private var operators:Array = [];
      
      private var operands:Array = [];
      
      private var _registeredOperators:Vector.<String>;
      
      public function Formula(param1:String)
      {
         super();
         this._registeredOperators = OperatorManager.registeredKeys;
         this.exec(param1.replace(/\s/g,""));
      }
      
      public static function exec(param1:String, param2:Object) : Number
      {
         return new Formula(param1).calc(param2);
      }
      
      public function calc(param1:Object) : Number
      {
         var _loc2_:* = this.operands[length - 1];
         if(_loc2_ is IOperator)
         {
            _loc2_ = this.calcOperator(_loc2_,param1);
         }
         else if(_loc2_ is String)
         {
            _loc2_ = param1[_loc2_];
         }
         return _loc2_;
      }
      
      private function calcOperator(param1:IOperator, param2:Object) : Number
      {
         var _loc3_:Array = param1.params.concat();
         var _loc4_:int = 0;
         while(_loc4_ < param1.params.length)
         {
            if(param1.params[_loc4_] is IOperator)
            {
               param1.params[_loc4_] = this.calcOperator(param1.params[_loc4_],param2);
            }
            else if(param1.params[_loc4_] is String)
            {
               param1.params[_loc4_] = param2[param1.params[_loc4_]];
            }
            _loc4_++;
         }
         var _loc5_:Number = param1.calc();
         param1.params = _loc3_;
         return _loc5_;
      }
      
      private function isNumber(param1:String, param2:int) : Boolean
      {
         if(param2 >= param1.length || param2 < 0)
         {
            return false;
         }
         var _loc3_:String = param1.charAt(param2);
         return _loc3_ >= "0" && _loc3_ <= "9" || _loc3_ == ".";
      }
      
      private function getOperator(param1:String, param2:int) : String
      {
         var _loc4_:String = null;
         if(this._allowMinus && param1.charAt(param2) == "-")
         {
            return null;
         }
         var _loc3_:int = param1.length;
         for each(_loc4_ in this._registeredOperators)
         {
            if(param2 + _loc4_.length < _loc3_)
            {
               if(param1.substr(param2,_loc4_.length) == _loc4_)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      private function getPriority(param1:String) : int
      {
         switch(param1)
         {
            case ")":
               return uint.MAX_VALUE;
            case "round":
            case "floor":
            case "ceil":
            case "sqrt":
            case "sin":
            case "cos":
            case "tan":
            case "cot":
            case "max":
            case "min":
            case "random":
               return 13;
            case "pow":
               return 12;
            case "!":
               return 11;
            case "*":
            case "/":
            case "%":
               return 10;
            case "+":
            case "-":
               return 9;
            case "<<":
            case ">>":
               return 8;
            case ">":
            case "<":
            case ">=":
            case "<=":
               return 7;
            case "=":
            case "==":
            case "!=":
               return 6;
            case "&":
               return 5;
            case "^":
               return 4;
            case "|":
               return 3;
            case "&&":
               return 2;
            case "||":
               return 1;
            case "(":
               return -1;
            default:
               return 13;
         }
      }
      
      private function execOperator() : void
      {
         var _loc1_:IOperator = new (OperatorManager.getOperatorClass(this.operators.pop()) as Class)();
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_.paramsCount)
         {
            _loc2_.unshift(this.operands.pop());
            _loc3_++;
         }
         _loc1_.params = _loc2_;
         this.operands.push(_loc1_);
      }
      
      private function exec(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:int = 0;
         this._cacheParam = "";
         this._allowMinus = true;
         while(_loc2_ < param1.length)
         {
            _loc3_ = param1.charAt(_loc2_);
            _loc4_ = this.getOperator(param1,_loc2_);
            if(_loc4_)
            {
               this.handleCacheParams();
               while(this.getPriority(_loc4_) <= this.getPriority(this.operators[this.operators.length - 1]) && Boolean(this.operators.length))
               {
                  this.execOperator();
               }
               this.operators.push(_loc4_);
               _loc2_ += _loc4_.length;
               this._allowMinus = true;
            }
            else if(_loc3_ == "(")
            {
               this.handleCacheParams();
               this.operators.push(_loc3_);
               _loc2_++;
               this._allowMinus = true;
            }
            else if(_loc3_ == ")")
            {
               this.handleCacheParams();
               while(this.operators[this.operators.length - 1] != "(" && Boolean(this.operators.length))
               {
                  this.execOperator();
               }
               this.operators.pop();
               _loc2_++;
               this._allowMinus = false;
            }
            else if(this._cacheParam.length == 0 && this.isNumber(param1,_loc2_) || _loc3_ == "-")
            {
               this.handleCacheParams();
               _loc5_ = "";
               do
               {
                  _loc5_ += param1.charAt(_loc2_);
                  _loc2_++;
               }
               while(this.isNumber(param1,_loc2_) && _loc2_ < param1.length);
               this.operands.push(Number(_loc5_));
               this._allowMinus = false;
            }
            else if(_loc3_ == ",")
            {
               this.handleCacheParams();
               while(this.operators[this.operators.length - 1] != "(" && Boolean(this.operators.length))
               {
                  this.execOperator();
               }
               _loc2_++;
               this._allowMinus = true;
            }
            else
            {
               this._cacheParam += _loc3_;
               _loc2_++;
               this._allowMinus = false;
            }
         }
         this.handleCacheParams();
         while(this.operators.length)
         {
            this.execOperator();
         }
      }
      
      private function handleCacheParams() : void
      {
         if(this._cacheParam.length)
         {
            this.operands.push(this._cacheParam);
            this._cacheParam = "";
         }
      }
   }
}

