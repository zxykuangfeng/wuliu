<?php

namespace app\common\util\szt\area;

use GuzzleHttp\Client;
use Smalot\PdfParser\Parser;

/**
 * 各地区的苏证通服务，不是省厅的总服务
 * Class AreaSzt
 * @package app\common\util\szt\area
 */
class AreaSzt
{
    public $errorMsg;
    public $appid;
    public $pubkey;
    public $prikey;
    public $app_tran;
    public $base_uri_card='http://222.188.107.232:26001';
    public $base_uri_info='http://222.188.107.232:26001';

    /************************************************** 初始化 **************************************************/
    public function __construct($config)
    {
        try{
            $this->appid=$config['appid'];
            $this->pubkey=$config['pubkey'];
            $this->prikey=$config['prikey'];
            if (isset($config['base_rui_card'])){
                $this->base_uri_card=$config['base_rui_card'];
            }
            if (isset($config['base_rui_info'])){
                $this->base_uri_info=$config['base_rui_info'];
            }
            if (isset($config['base_rui'])){
                $this->base_uri_card=$config['base_rui'];
                $this->base_uri_info=$config['base_rui'];
            }

        }catch (\Exception $e){
            throw new \Exception('Szt 初始化参数错误');
        }
    }

    /************************************************** function **************************************************/
    public function request($url, $data = [], $businessType = 'card')
    {

        try {
            switch ($businessType) {
                case 'card':
                    $base_uri = $this->base_uri_card;
                    break;
                case 'info':
                    $base_uri = $this->base_uri_info;
                    break;
                default:
                    throw new \Exception('Szt businessType error');
                    break;
            }

            $this->app_tran=$this->appid.date('YmdHis').$businessType.str_rand(6,2);
            $data['para']=sm2_encrypt($data['para'],$this->pubkey);
            if ($data['para']==false){
                throw new \Exception('Szt sm2_encrypt error');
            }

            $default_data=[
                'app_id'=>$this->appid,
                'app_tran'=>$this->app_tran
            ];

            $data=array_merge($default_data,$data);

            $http = new Client(['base_uri' => $base_uri]);
            $res = $http->request('POST', $url, ['form_params' => $data]);
            $contents = $res->getBody()->getContents();
            $ret = json_decode($contents, true);
            if (!is_array($ret)) {
                throw new \Exception('Szt 接口返回数据格式不对');
            }
            return $ret;
        } catch (\Exception $e) {
            $this->errorMsg = $e->getMessage();
            return false;
        }

    }


    /************************************************** api **************************************************/

    /**
     * 获取电子证照列表
     * @param $idnum
     */
    public function getCardList($idnum)
    {
        $data=[];
        $data['para']=[
            'card_id'=>$idnum
        ];
        $ret=$this->request('/police/card/query',$data,'card');
        if (!$ret){
            throw new \Exception($this->errorMsg);
        }
        if (isset($ret['data'])){
            $data=sm2_decrypt($ret['data'],$this->prikey);
            $data=json_decode($data,true);
            $data['auth_codes']=json_decode($data['auth_codes'],true);

            return $data;
        }
        return $ret;
    }


    /**
     * 获取卡证
     * @param $idnum
     * @param $code
     * @param string $returnType
     * @return array
     * @throws \Exception
     */
    public function getCardInfo($idnum,$code='',$returnType='text')
    {
        $data=[];
        $data['para']=[
            'card_id'=>$idnum,
            'card_code'=>$code,
            'card_status'=>1
        ];
        $ret=$this->request('/police/card/queryCardInfo',$data,'card');
        if (!$ret){
            throw new \Exception($this->errorMsg);
        }
        if (isset($ret['data']['file_data'])){
            $pdf=base64_decode($ret['data']['file_data']);
            $filename=$ret['data']['file_name'];
            switch ($returnType){
                case 'text':
                    $parser=(new Parser());
                    $pdfInfo=$parser->parseContent($pdf);
                    $content=$pdfInfo->getText();
                    $content=explode("\n",$content);
                    $data=['content'=>$content];
                    break;
                case 'file':
                    $content=$pdf;
                    $data=['content'=>$content,'filename'=>$filename];
                    break;
                default:
                    throw new \Exception('returnType error');
                    break;
            }
            return $data;
        }else{
            throw new \Exception('返回数据错误');
        }
    }


    public function realPerson($name,$idnum,$tel,$photo_base64,$longitude,$latitude,$area,$tranType='微警务')
    {
        $para['card_id']=$idnum;
        $para['card_name']=$name;
        $para['photo_begin']=6;
        $para['phone']=$tel;
        $para['longitude']=$longitude;
        $para['latitude']=$latitude;
        $para['area']=$area;
        $para['tranType']=$tranType;

        $data['para']=$para;
        $data['card_photo']=str_rand(6,4).$photo_base64;
        $ret=$this->request('/police/checkIdCardBaseFace',$data,'info');

        if (!$ret){
            throw new \Exception($this->errorMsg);
        }

        if (isset($ret['result_code'])){
            if ($ret['result_code']==0 && $ret['result_msg']=='认证成功'){
                return true;
            }else{
                return false;
            }
        }else{
            throw new \Exception('返回数据错误');
        }
    }


    public function realName($name,$idnum,$tel,$longitude,$latitude,$area,$tranType='微警务')
    {
        $para['card_id']=$idnum;
        $para['card_name']=$name;
        $para['phone']=$tel;
        $para['longitude']=$longitude;
        $para['latitude']=$latitude;
        $para['area']=$area;
        $para['tranType']=$tranType;

        $data['para']=$para;
        $ret=$this->request('/police/checkIdCardBase',$data,'info');

        if (!$ret){
            throw new \Exception($this->errorMsg);
        }

        if (isset($ret['result_code'])){
            if ($ret['result_code']==0 && $ret['result_msg']=='认证成功'){
                return true;
            }else{
                return false;
            }
        }else{
            throw new \Exception('返回数据错误');
        }
    }


    /************************************************** method **************************************************/

    /**
     * 根据身份证号码获取指定的证件信息文本
     * @param $idnum
     * @param string $cardName
     * @return array
     * @throws \Exception
     */
    public function getCardPdfTextByIdnum($idnum,$cardName='中华人民共和国居民身份证')
    {
        $ret=$this->getCardList($idnum);
        foreach ($ret['auth_datas'] as $k=>$v) {
            if ($v['name']==$cardName){
                $code=$ret['auth_codes'][$k];
                break;
            }
        }
        return $this->getCardInfo($idnum,$code);
    }


    /**
     * 根据身份证号码获取指定的证件信息PDF文件
     * @param $idnum
     * @param string $cardName 居民户口簿,中华人民共和国居民身份证,中华人民共和国机动车驾驶证,中华人民共和国机动车行驶证
     * @return array
     * @throws \Exception
     */
    public function getCardPdfFileByIdnum($idnum,$cardName='中华人民共和国居民身份证')
    {
        $ret=$this->getCardList($idnum);
        foreach ($ret['auth_datas'] as $k=>$v) {
            if ($v['name']==$cardName){
                $code=$ret['auth_codes'][$k];
                break;
            }
        }
        return $this->getCardInfo($idnum,$code,'file');
    }


    /**
     * 根据身份证号码获取姓名
     * @param $idnum
     * @throws \Exception
     */
    public function getNameByIdnum($idnum)
    {
        $ret=$this->getCardPdfTextByIdnum($idnum);
        $textArray=$ret['content'];
        $info='';
        foreach ($textArray as $text) {
            preg_match_all("/\d{12}\d+.*?[男|女].+/i",str_replace(" ","",$text),$r);
            if (count($r[0])>0){
                $info=$r[0][0];
                break;
            }
        }
        if ($info==''){
            throw new \Exception('获取失败');
        }
        if (strpos($info,'男')===false){
            $infoArr=explode('女',$info);
        }else{
            $infoArr=explode('男',$info);
        }
        if (count($infoArr)==1){
            throw new \Exception('数据格式错误');
        }
        $name=$infoArr[1];
        return $name;
    }



}