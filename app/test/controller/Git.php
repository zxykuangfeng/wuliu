<?php
namespace app\test\controller;

use app\admin\model\User;
use app\admin\model\WxUserinfo;
use app\admin\util\curdMaker\curdMaker;
use app\BaseController;
use app\api\controller\ApiBase;
use app\common\controller\JwtAuth;
use app\common\controller\Weixin;
use think\facade\Db;

class Git extends TestBase
{

    public function webHook()
    {
        if (input('password')!='YjHcFzX'){
            return;
        }
        file_get_contents('http://127.0.0.1:18001/pull?dir='.dirname(getcwd()));

    }


    // python 服务代码

    /*

    import os
    from flask import Flask, request, jsonify

    app = Flask(__name__)

    @app.route('/pull', methods=['GET','POST'])
    def pull():
        os.system('cd '+request.args.get('dir')+' && '+'git pull')
        return jsonify({"status": 200})


    if __name__ == '__main__':
        app.run(port=18001,debug=True)


    */


}
