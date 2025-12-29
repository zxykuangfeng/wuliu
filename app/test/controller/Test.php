<?php
namespace app\test\controller;

use app\admin\model\FlowDemo;
use app\admin\model\User;
use app\admin\model\WxUserinfo;
use app\admin\util\curdMaker\curdMaker;
use app\BaseController;
use app\api\controller\ApiBase;
use app\common\controller\attendance\Chaonao;
use app\common\controller\attendance\Haikang;
use app\common\controller\Jamyadmin;
use app\common\controller\JwtAuth;
use app\common\controller\Weixin;
use app\common\util\OpenAI;
use app\common\util\jamyWorkflow\JWF;
use app\common\util\jamyWorkflow\model\Common;
use app\common\util\jamyWorkflow\model\FlowBill;
use app\common\util\jamyWorkflow\model\FlowStep;
use app\common\util\qrcode;
use app\common\util\szt\area\AreaSzt;
use Carbon\Carbon;
use Intervention\Image\Gd\Color;
use MongoDB\BSON\ObjectId;
use phpseclib3\Crypt\RSA;
use think\App;
use think\cache\driver\Redis;
use think\facade\Db;
use app\common\util\captcha;
use think\facade\Queue;
use tools\classes\Lunar;
use Zxing\QrReader;
use GuzzleHttp\Client;
use tools\upload\Upload;
use function MongoDB\BSON\toJSON;
use Symfony\Component\ExpressionLanguage\ExpressionLanguage;

class Test extends TestBase
{

    public function initialize()
    {
        parent::initialize();

    }

    public function index()
    {
        function get_millisecond()
        {
            list($usec, $sec) = explode(" ", microtime());
            $msec=round($usec*1000);
            return $msec;
        }

        $GLOBALS['base']['site']=['id'=>1,'intro'=>['a'=>888]];
        $mt=get_millisecond();
        echo $mt."\n";
        echo gv('site.intro.a');
        echo get_millisecond()-$mt;
    }

    public function test()
    {
        // $r=sendSms('17551615969',['name'=>'test','count'=>6],1);
        // var_dump($r);

        // $this->index();
        // $this->qrcode();
        //
        // $data=['name'=>'abc','value'=>123];
        // Db::name('test')->strict(false)->insert($data);
        //
        // $jiami=(new Jamyadmin())->encrypt('jamyadfgwegwsfsgerghsdf');
        // var_dump($jiami);
        // echo '<br>';
        // $jiemi=(new Jamyadmin())->decrypt($jiami[0]);
        // var_dump($jiemi);

        // $data=file_get_contents('php://input');
        // $list=M('dog_info','new_','new_ycwjw')->select();
        // echo($data);
        // die;

        // $c=Carbon::create('2022-03-01');
        // $a=$c->getTimestamp();
        // return successJson(input());

        // /* https://phpseclib.com/docs/rsa */

        // $private = RSA::createKey(128);
        // $public = $private->getPublicKey();
        // dump($private->toString('PKCS8'));
        // dump($public->toString('PKCS8'));

        // $a=Db::name('admin')->where('id','not in',[1,2])->select();
        // dump($a);

        // try{
        //     $status_code=0;
        //     $response = (new Client(['handler'=>function($a){echo $status_code=2;var_dump($a->getHeaders());}]))->get('http://106.15.179.52/ISAPI/Security/userCheck?format=json');
        //     echo $status_code;
        // }catch (\Exception $e){
        //     var_dump($e->getMessage());
        // }

        // echo AES_encrypt('flow_demo','^table&Name*');


        // (new \app\test\model\TestTe2())->test();

        // var_dump(env('config.ResponseDataEncrypt',false));


        // $GLOBALS['base']=['user'=>['id2'=>123]];
        // gv('user.id3','base',['name'=>'abc']);
        // dump(gv('user.id2'));
        // dump(gv('user.id3'));

        // gsd('name','good');
        // dump(gsd('name'));


        // 农历转阳历
        // $ln=new Lunar();
        // dump($ln->convertLunarToSolar(2022,11,9));

        // 网络请求
        // $client=httpClient();
        // $ret=$client->postFile("http://127.0.0.1:562/suishoupai.php?a=upload",['file'=>'http://p2.itc.cn/q_70/images03/20200924/46b1c0b9772048138f91938a87db78bc.png','name'=>'test'],['file']);
        // var_dump($ret);

        // 日志记录器
        // $logger=Logger('test','good.log');
        // $logger->error('文件不存在',[1,2,3]);



    }




    public function qrcode()
    {
        $options=[
            'content'=>'http://jamyadmin.t.t/test/test/qrcode/',
            'size'=>200,
            'margin'=>10,
            'foregroundColor'=>[0,0,0,0],
            'backgroundColor'=>[255,255,255,0],
            'logo'=>['path'=>'I:\sites\jamyAdmin\jamyAdmin\public\storage\uploads\1\image\common\20211230\1a0fb18819bbcb1e08d85b14c4032e24.jpg','punchout'=>true],
            'label'=>['text'=>'test'],

        ];
        echo qrcodeEncode('good',[0],$options)->getDataUri();
    }


    public function qrreader()
    {
        echo qrcodeDecode('Z:\qr.png');
    }


    public function redis()
    {
        $redis=new Redis(['host'=>'r-uf6sl34fr71k7dokxmpd.redis.rds.aliyuncs.com','username'=>'r-uf6sl34fr71k7dokxm','password'=>'Lysoo889900']);
        dump($redis);
        $redis->set('user',['name'=>'admin','id'=>1],5);
        $value=$redis->get('user');
        dump($value);
        new Queue();
    }


    public function szt()
    {
        $szt=new AreaSzt([
            'appid'=>'31656062948234tduxqe',
            'pubkey'=>'04AD4FFCD62F2A84C5240A2D069949855F9CD3A6A4B468A80ECE5FCCB2AEB9435C24743050F7219BE0ADBA91BD7A39F7F291AECB8D0EE6F5FEB56FB2C7EE8C49EE',
            'prikey'=>'0E8B7C61A971E7CCF133C604D2A70053D34E96411F3093989F0A3692D3110AEF',
        ]);


        // $ret=$szt->realName('陈晓兵','320982198408092514','13156357550','120.225679','33.362459','320999','微警务');
        $ret=$szt->getCardList('320622196111275959');
        dump($ret);
    }


    public function queue()
    {
        // 监听：php think queue:listen --queue doit ，投递时没有指定队列名称则可以不指定--queue
        // $ret=Queue::push( 'app\common\Job\Test', ['name'=>'无名队列'] );
        $ret=Queue::push( 'app\common\queue\Test', ['name'=>'队列'], 'doit');
        // $ret=Queue::later(5, 'app\common\Job\Test', ['name'=>'延迟队列'], 'doit');
        $ret=Queue::later(5, 'app\common\queue\Test@func1', ['name'=>'延迟队列func1'], 'doit');
        dump($ret);

    }


    public function weather()
    {
        $r=api_getWeather('盐城');
        dump($r);
    }

    public function chaonao()
    {
        $chaonao=new Chaonao();
        $user=[
            'name'=>'test',
            'uni_num'=>md5(time()),
            'dis_pic'=>'http://106.15.179.52:8060/storage/uploads/1/image/common/20220802/6216f6399519a97cbb3a3e70aa0429d1.jpg',
            'stime'=>time(),
            'etime'=>time()+3600
        ];
        // $r=$chaonao->addSubject($user);

        // $r=$chaonao->addUserToGroups('876cbde45b245b614d1841c436c694da',[8]);

        // var_dump($r);
        // var_dump($chaonao->ErrMsg);
    }


    public function sfd()
    {
        $r=(new FlowDemo())->getList();
        dump($r);
    }


    public function jwf()
    {
        $option=[
            'flow_num'=>'FlowTest', // 流程编号或流程id
            'lineData'=>Db::name('test_flow')->where('id',1)->find(), // 业务数据
        ];

        $GLOBALS['base']=[
            'site'=>['id'=>2],
        ];

        $jwf=new JWF();

        // 创建单据
        // $r=$jwf->flow_init_create_bill($option);
        // dump($r);


        // 下一步
        // $option['operatorInfo']=Common::getUser(8);
        // $option['auditorIds']='';
        // $option['act']=1;
        // $r=$jwf->flow_act_do(1,$option);
        // dump($r);


        // 退回至指定操作
        // $option['operatorInfo']=Common::getUser(6);
        // $option['auditId']=0;
        // $option['act']=2;
        // $r=$jwf->flow_act_do(1,$option);
        // dump($r);


        // 批准
        // $option['operatorInfo']=Common::getUser(7);
        // $option['act']=3;
        // $option['audit_form']=[
        //     'percent'=>['name'=>'让价比例','value'=>'3%']
        // ];
        // $r=$jwf->flow_act_do(1,$option);
        // dump($r);


        // 否决
        // $option['operatorInfo']=Common::getUser(7);
        // $option['act']=4;
        // $r=$jwf->flow_act_do(1,$option);
        // dump($r);


        // 查看操作日志
        // $r=$jwf->flow_watch_getActLog(1);
        // dump($r);


        // 查看现在状态
        // $r=$jwf->flow_watch_getNowStatus(1);
        // dump($r);


        // 查看操作记录
        // $r=$jwf->flow_watch_getAuditorLog(1);
        // dump($r);



    }


    public function extend()
    {
        // upload
        $a=new Upload();
        $ret=$a->set('ext','tmp')->set('name','test')->set('path','./storage/uploads')->save();
        return json($ret);
    }


    public function sms()
    {
        $ret=sendSms('15*********',['time'=>date('Y年m月d日 13时30分'),'thing'=>'去北京路校区学习'],2);
        var_dump($ret);
    }


    public function ocr()
    {
        $url='http://221.231.109.86:2124/ocr_single';
        $data['image']=base64_encode(file_get_contents('http://p2.itc.cn/q_70/images03/20200924/46b1c0b9772048138f91938a87db78bc.png'));
        $data['suffix']='png';
        $data['ocrtype']='other';
        $ret=httpClient()->postForm($url,$data)->getBody();
        var_dump(toArray($ret));
    }


    public function chatgpt()
    {
        $question=input('q/s');
        $client=new OpenAI();
        $ret=$client->completions($question);
        // dump($ret['origin_data']);
        // echo "<textarea rows='50' cols='50'>{$ret['text']}</textarea>";
        echo json_encode($ret,JSON_UNESCAPED_UNICODE);
    }

}
