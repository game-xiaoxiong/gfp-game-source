package com.gfp.core.action.net
{
   import com.gfp.core.Constant;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.Direction;
   import flash.geom.Point;
   import org.taomee.motion.ActionTween;
   import org.taomee.motion.Tweenables;
   
   public class NetStandAction extends BaseAction
   {
      
      public function NetStandAction(param1:Boolean, param2:Point, param3:uint)
      {
         var _loc4_:ActionInfo = null;
         var _loc5_:int = 0;
         if(MapManager.isFightMap)
         {
            _loc4_ = ActionXMLInfo.getInfo(10001);
         }
         else
         {
            _loc5_ = 10001;
            if(UserManager.getCurMapPlayerNum() > Constant.CITY_MAP_MAX_ANIMAT_PEOPLE_NUM || !param1)
            {
               _loc5_ = 10014;
            }
            _loc4_ = ActionXMLInfo.getInfo(_loc5_);
         }
         super(_loc4_,false);
         _pos = param2;
         _direction = param3;
         childAction = null;
      }
      
      override protected function nextNodeInfo() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:ActionTween = null;
         _nodeTime = 0;
         _nodeDuration = 0;
         _nodeInfo = _info.nodes[_nodeIndex];
         initView(_nodeInfo.viewInfo);
         clearTween();
         var _loc1_:Number = Point.distance(_target.pos,_pos);
         if(_loc1_ > 20)
         {
            if(_loc1_ > 50)
            {
               _target.pos = _pos;
            }
            else
            {
               _loc2_ = _loc1_ / 10 * MainManager.timeRate;
               _loc3_ = new ActionTween(_target);
               _loc3_.init(Tweenables.X,_pos.x,_nodeInfo.funcs[Tweenables.X],_loc2_);
               _loc3_.start();
               addTween(Tweenables.X,_loc3_);
               _loc3_ = new ActionTween(_target);
               _loc3_.init(Tweenables.Y,_pos.y,_nodeInfo.funcs[Tweenables.Y],_loc2_);
               _loc3_.start();
               addTween(Tweenables.Y,_loc3_);
            }
         }
      }
      
      override protected function initNodeLater() : void
      {
         _target.direction = Direction.indexToStr2(_direction);
      }
   }
}

