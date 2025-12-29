<?php
namespace app\index\controller;

use app\BaseController;
use think\facade\Db;
use think\facade\Request;

class Cont extends BaseController
{
    public function tdPsjb()
    {
        $this->thirdDay('psjb');
    }

    public function tdZdgz()
    {
        $this->thirdDay('zdgz');
    }

    protected function thirdDay($table)
    {
        $time = strtotime('-1 day');
        $psjb = Db::name($table)->field('id,lsdw,jh')->where(['status' => 1,'dxtx' => 0])->where('create_time','<',$time)->whereNull('delete_time')->select()->toArray();
        if($psjb){
            if($table == 'psjb'){
                $lx = 1;
                $str = '批示';
            }else{
                $lx = 2;
                $str = '交办';
            }
            foreach($psjb as $v){
                $id = $v['id'];
                $jh = $v['jh'];
                $lsdw = explode(',',$v['lsdw']);
                if(count($lsdw) == 1){
                    $fsIds = $v['lsdw'];
                }else{
                    $yIds = Db::name('op_log')->where(['mid' => $id,'type' => $lx,'op' => '签收'])->column('udeptid');
                    $newIds = array_diff($lsdw,$yIds);
                    $fsIds = implode(',',$newIds);
                }
                checkHm(['lsdw' => $fsIds,'mid' => $id,'lx' => $lx,'type' => 1],'区长下发的【'.$str.'（'.$jh.'）】未签收，注意签收');
            }
        }
    }

    public function sdPsjb()
    {
        $this->sevenDay('psjb');
    }

    public function sdZdgz()
    {
        $this->sevenDay('zdgz');
    }

    protected function sevenDay($table)
    {
        $where = [];
        $where[] = ['status','<=',2];
        if($table == 'zdgz'){
            $where[] = ['ctgz','=',2];
        }
        $day = time();
        $time = strtotime('-7 day',$day);
        $where[] = ['create_time','<',$time];
        if($table == 'psjb'){
            $lx = 1;
            $str = '批示';
            $field = 'id,lsdw,jh,sy';
        }else{
            $lx = 2;
            $str = '交办';
            $field = 'id,lsdw,jh,psnr';
        }
        $record = Db::name($table)->field($field)->where($where)->whereNull('delete_time')->select()->toArray();
        if($record){
            foreach($record as $v){
                $id = $v['id'];
                $jh = $v['jh'];
                $lsdw = explode(',',$v['lsdw']);
                if(count($lsdw) == 1){
                    $flag = $this->checkTime($id,$lx,$day);
                    if($flag){
                        $fsIds = $v['lsdw'];
                    }else{
                        continue;
                    }
                }else{
                    $yIds = Db::name($table.'_feedback')->where('mid',$id)->column('udeptid');
                    $newIds = array_diff($lsdw,$yIds);
                    $flag = $this->checkTime($id,$lx,$day);
                    if($flag){
                        $fsIds = implode(',',$newIds);
                    }else{
                        continue;
                    }
                }
                $nr = isset($record['sy']) ? $record['sy'] : $record['psnr'];
                checkHm(['lsdw' => $fsIds,'mid' => $id,'lx' => $lx,'flag' => 1,'str' => $str,'jh' => $jh,'nr' => $nr],'区长下发的【'.$str.'（'.$jh.'）】未反馈，请及时反馈');
            }
        }
    }

    protected function checkTime($id,$lx,$day)
    {
        $createTime = Db::name('send_record')->where(['mid' => $id,'lx' => $lx,'type' => 1])->order('id','desc')->value('create_time');
        if(!$createTime || ($createTime && (($createTime + 604800) < $day))){
            return true;
        }
        return false;
    }

    public function index()
    {
        $date = date('Y-m-d');
        $psjb = Db::name('psjb')->field('dfqx,lsdw')->whereNotNull('dfqx')->where('dfqx','<',$date)->where('status','<>',5)->whereNull('delete_time')->select()->toArray();
        echo '<pre>';
        if($psjb){
            //$this->check($psjb,$date);
        }
        $zdgz = Db::name('zdgz')->field('dfqx,lsdw')->whereNotNull('dfqx')->where('dfqx','<',$date)->where('status','<>',5)->whereNull('delete_time')->select()->toArray();
        if($zdgz){
            //$this->check($zdgz,$date);
        }
    }

    protected function check($psjb,$date)
    {
        $psjbTmp = [];
        foreach($psjb as $v){
            $day = $this->daysBetweenDates($v['dfqx'],$date);
            if($day == 1){
                $psjbTmp[] = $v['lsdw'];
            }
        }
        if($psjbTmp){
            $psjbRes = [];
            foreach($psjbTmp as $val){
                $psjbRes = array_merge($psjbRes,explode(',',$val));
            }
            checkHm($psjbRes,1);
        }
    }

    public function  daysBetweenDates($date1,  $date2)  {
        //  将日期字符串转换为时间戳
        $timestamp1  =  strtotime($date1);
        $timestamp2  =  strtotime($date2);

        //  计算两个时间戳之间的差值
        $time_difference  =  abs($timestamp2  -  $timestamp1);

        //  将差值转换为天数
        $days  =  $time_difference  /  (3600  *  24);

        return  $days;
    }
}
