package cmodule.find
{
   public function log(param1:int, param2:String) : void
   {
      if(param1 < cmodule.find.glogLvl)
      {
         trace(param2);
      }
   }
}

