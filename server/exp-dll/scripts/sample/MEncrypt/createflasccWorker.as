package sample.MEncrypt
{
   public function createflasccWorker() : *
   {
      if(!sample.MEncrypt.workerSWFBytes)
      {
         sample.MEncrypt.workerSWFBytes = retargetSWF();
      }
      return workerDomainClass["current"].createWorker(sample.MEncrypt.workerSWFBytes);
   }
}

