<?php
namespace app\test\controller;

use app\admin\model\User;
use app\admin\model\WxUserinfo;
use app\admin\util\curdMaker\curdMaker;
use app\BaseController;
use app\api\controller\ApiBase;
use app\common\controller\Jamyadmin;
use app\common\controller\JwtAuth;
use app\common\controller\Weixin;
use app\common\util\qrcode;
use app\common\util\szt\area\AreaSzt;
use Carbon\Carbon;
use Intervention\Image\Gd\Color;
use phpseclib3\Crypt\RSA;
use think\App;
use think\cache\driver\Redis;
use think\facade\Db;
use app\common\util\captcha;
use think\facade\Queue;
use Zxing\QrReader;

class Test2 extends TestBase
{

    public function initialize()
    {
        parent::initialize();

    }

    public function index()
    {
        $data=input();
        queue('aaa',$data);
    }


    public function index2()
    {
        $admin=Db::name('admin')->where('id',1)->find();
        dump($admin);
    }

    
    

}
