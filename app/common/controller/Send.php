<?php
namespace app\common\controller;

class Send{

    //
    private $url;
    //
    public function __construct()
    {
        $this->url = 'http://10.39.138.39:8080/bms/services/XD_BMS_WBS?wsdl';//C('BMS_SERVICE_URL');
    }

    /**
     * 互联网调用发送短信接口
     * @param $mobile
     * @param $content
     */
    public function sendWeb($mobile,$content){
        $client = new HttpClient();
        $client->sendRequest([
            'url' => 'http://221.231.109.86:8123/ycpolice/ww/test.php',
            'data' => [
                'mobile' => $mobile,
                'content' => $content
            ]
        ]);
    }

    //内网发送短信
    public function send($mobile,$content){
        $mobile = str_replace(array("\r\n","\r","\n"),"",$mobile);
//        "<idSystem>SJNW</idSystem><pwdSystem>sjnw</pwdSystem>"
        //$url = "http://10.39.138.39:8080/bms/services/XD_BMS_WBS?wsdl";
        $client = new \SoapClient( $this->url );
        $xml = '<?xml version="1.0" encoding="utf-8"?>
			<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:thir="http://third.service.xdja.com/">
			    <soapenv:Header/>	
              <soapenv:Body>
			  <thir:XDBulkSendMessage>选择审核人
                    <arg0>
                        <recvNumbers>'.$mobile.'</recvNumbers>
                        <yysFlag>1</yysFlag>
                        <content>'.$content.'</content>
                        <idSystem>ydzhgl</idSystem>
                        <pwdSystem>TxMT.58-k2</pwdSystem>
                        <delayMinute>0</delayMinute>
                        <idMessage>'. mt_rand(100,999) . mt_rand(100,999) .'</idMessage>
                        <isReport>1</isReport>
                        <flag>1</flag>
                    </arg0>
			    </thir:XDBulkSendMessage>
			  </soapenv:Body>
			</soapenv:Envelope>';

        $data = $client->__doRequest($xml,$this->url,'',1,0);
        //return $data;
        //var_dump($data);
    }


    public function xml($obj = null){
        $url = "http://10.39.138.39:8080/bms/services/XD_BMS_WBS?wsdl";
        $client = new \SoapClient($url);
        $xml = '<?xml version="1.0" encoding="utf-8"?>
			<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:thir="http://third.service.xdja.com/">
			    <soapenv:Header/>	
              <soapenv:Body>
			  <thir:XDBulkSendMessage>			  
				<arg0>
				    <recvNumbers><![CDATA[15995094591]></recvNumbers>
				    <yysFlag><![CDATA[1]></yysFlag>
				    <content><![CDATA[测试一下]></content>
				    <idSystem><![CDATA[SJNW]></idSystem>
				    <pwdSystem><![CDATA[sjnw]></pwdSystem>
				    <delayMinute><![CDATA[3]></delayMinute>
				    <idMessage><![CDATA['.mt_rand(1000,99999).']></idMessage>
				    <isReport><![CDATA[0]></isReport>
				    <flag>0</flag>
				</arg0>
				</thir:XDBulkSendMessage>
			  </soapenv:Body>
			</soapenv:Envelope>';

        $data = $client->__doRequest($xml,$url,'',1,0);

        preg_match_all('/<XDBulkSendMessageResponse>(.*)<\/XDBulkSendMessageResponse>/', $data,$data);

        var_dump($data);
    }
}
