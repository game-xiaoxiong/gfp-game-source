package cmodule.find
{
   internal interface ICAllocator
   {
      
      function free(param1:int) : void;
      
      function alloc(param1:int) : int;
   }
}

