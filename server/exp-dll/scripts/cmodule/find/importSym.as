package cmodule.find
{
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.utils.*;
   
   public function importSym(param1:String) : int
   {
      var s:String = param1;
      var res:int = int(cmodule.find.gstate.syms[s]);
      if(!res)
      {
         cmodule.find.log(3,"Undefined sym: " + s);
         return cmodule.find.exportSym(s,cmodule.find.regFunc(function():*
         {
            throw "Undefined sym: " + s;
         }));
      }
      return res;
   }
}

