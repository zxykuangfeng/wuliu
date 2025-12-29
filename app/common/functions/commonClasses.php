<?php

/************************************************** 网络 **************************************************/

/**
 * 网络请求
 * 封装 \GuzzleHttp\Client
 * Class client
 * @package app\common\functions
 */
class GuzzleHttpClient{
    public $client;
    public $client_options=[];
    public $request_options=[];
    public $headers=[];

    public function __construct($client_options)
    {
        $defaultOption=[
            'returnBodyWithParsed'=>true, // 直接返回解析过的body，不需要再调用getBody()，如果是json就解析成数组返回，否则就返回字符串
            'clearRequestOptionsEverytime'=>true, // 每次请求后清除 request_options
        ];
        $client_options=array_merge($defaultOption,$client_options);
        $this->client_options=$client_options;
        $this->client=new \GuzzleHttp\Client($client_options);
    }

    /**
     * 设置头信息，属于请求选项，单独提取出来操作了
     * @param array $headers
     * @return $this
     */
    public function setHeaders($headers=[])
    {
        // $headers=null 为默认不携带GuzzleHttp\Client的默认头信息
        $this->request_options['headers']=$headers;
        return $this;
    }

    /**
     * 设置代理，属于请求选项，单独提取出来操作了
     * @param $proxyInfo
     * @return GuzzleHttpClient
     */
    public function setProxy($proxyInfo)
    {
        if (is_array($proxyInfo)){
            $this->request_options['proxy']=[
                'http'=>$proxyInfo['http'], // http代理
                'https'=>$proxyInfo['https'], // https代理
                'no'=>$proxyInfo['no'], // 不走代理
            ];
        }else{
            $this->request_options['proxy']=$proxyInfo;
        }
        return $this;
    }

    /**
     * 设置证书，属于请求选项，单独提取出来操作了
     * true/false/'/path/to/cert.pem'
     * @param $bool_or_cert
     * @return $this
     */
    public function setVerify($bool_or_cert)
    {
        $this->request_options['verify']=$bool_or_cert;
        return $this;
    }

    /**
     * 设置请求选项，与client_options不同，request_options每次请求完都会被清除
     * @param array $options
     * @return $this
     */
    public function setRequestOptions($options=[])
    {
        $this->request_options=array_merge($this->request_options,$options);
        return $this;
    }

    /**
     * get请求
     * @param string $uri
     * @param string $params
     * @return array|mixed|\Psr\Http\Message\ResponseInterface|string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function get($uri='/',$params='')
    {
        $option['query']=$params;
        return $this->request('GET',$uri,$option);
    }

    /**
     * post提交数据
     * @param string $uri
     * @param string $data
     * @return array|mixed|\Psr\Http\Message\ResponseInterface|string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function postBinary($uri='/',$data='')
    {
        $option['body']=$data;
        return $this->request('POST',$uri,$option);
    }

    /**
     * post提交json
     * @param string $uri
     * @param array $data
     * @return array|mixed|\Psr\Http\Message\ResponseInterface|string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function postJson($uri='/', Array $data=[])
    {
        $option['json']=$data;
        return $this->request('POST',$uri,$option);
    }

    /**
     * post提交表单
     * @param string $uri
     * @param array $data
     * @return array|mixed|\Psr\Http\Message\ResponseInterface|string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function postForm($uri='/', Array $data=[])
    {
        $option['form_params']=$data;
        return $this->request('POST',$uri,$option);
    }

    /**
     * post上传文件
     * @param string $uri
     * @param array $data
     * @param string $fileField
     * @return array|mixed|\Psr\Http\Message\ResponseInterface|string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function postFile($uri='/', Array $data=[], $fileField='file')
    {
        if (!is_array($fileField)){
            $fileField=explode(',',$fileField);
        }
        $finalData=[];
        if (count($data)>0){
            foreach ($data as $k=>$v) {
                $d['name']=$k;
                $d['contents']=(in_array($k,$fileField))?fopen($v,'r'):$v;
                $finalData[]=$d;
            }
        }
        $option['multipart']=$finalData;
        return $this->request('POST',$uri,$option);
    }

    /**
     * 执行请求
     * @param $method
     * @param $uri
     * @param $option
     * @return array|mixed|\Psr\Http\Message\ResponseInterface|string
     * @throws \GuzzleHttp\Exception\GuzzleException
     */
    public function request($method,$uri,$option){
        $this->request_options=array_merge($this->request_options,$option);
        try{
            $response=$this->client->request($method,$uri,$this->request_options);
            if ($this->client_options['returnBodyWithParsed']===true){
                $body=$response->getBody();
                $body->seek(0);
                $bodyContents=$body->getContents();
                if (substr(trim($bodyContents),0,1)=='{' && substr(trim($bodyContents),-1)=='}'){
                    $jsonDecoded=json_decode(trim($bodyContents),true);
                    if (is_array($jsonDecoded)){
                        $bodyContents=$jsonDecoded;
                    }
                }
                return $bodyContents;
            }
            return $response;
        }catch (\GuzzleHttp\Exception\ConnectException $e){
            throw new Exception('error:连接失败,'.$uri,$e->getCode());
        }catch (Exception $e){
            $code=$e->getCode();
            $msg=$e->getMessage();
            switch ($code){
                case 404:
                    $msg='error:404,'.$uri;
                    break;
                case 500:
                    $msg='error:500,'.$uri;
                    break;
            }
            throw new Exception($msg,$code);
        }finally{
            $this->request_options=[];
        }
    }

}