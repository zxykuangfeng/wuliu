<?php
namespace app\common\util;

use Endroid\QrCode\ErrorCorrectionLevel\ErrorCorrectionLevelMedium;
use Endroid\QrCode\QrCode as QrCode_tool;
use Endroid\QrCode\Color\Color;
use Endroid\QrCode\Encoding\Encoding;
use Endroid\QrCode\ErrorCorrectionLevel\ErrorCorrectionLevelLow;
use Endroid\QrCode\Label\Label;
use Endroid\QrCode\Logo\Logo;
use Endroid\QrCode\RoundBlockSizeMode\RoundBlockSizeModeMargin;
use Endroid\QrCode\Writer\PngWriter;

class qrcode{

    public $options;

    public function __construct($options=[])
    {
        if (!is_array($options) && !is_string($options)){
            throw new \Exception('options必须为数组或字符串类型');
        }
        $this->options=[
            'content'=>'',
            'size'=>200,
            'margin'=>10,
            'foregroundColor'=>[0,0,0,0],
            'backgroundColor'=>[255,255,255,0],
            'logo'=>['path'=>''],
            'label'=>['text'=>''],
        ];
        if (is_string($options)){
            $options=['content'=>$options];
        }
        $this->options=array_merge($this->options,$options);
    }


    /**
     * 创建二维码(PngResult对象，可直接链式操作)
     * @return \Endroid\QrCode\Writer\Result\ResultInterface
     * @throws \Exception
     */
    public function create($options=[])
    {
        if (!is_array($options) && !is_string($options)){
            throw new \Exception('options必须为数组或字符串类型');
        }
        if (is_string($options)){
            $options=['content'=>$options];
        }
        $this->options=array_merge($this->options,$options);
        $options=$this->options;

        if (!isset($options['content']) || $options['content']==''){
            throw new \Exception('二维码内容不可为空');
        }

        $writer = new PngWriter();
        $qr=QrCode_tool::create($options['content'])
            ->setSize($options['size'])
            ->setMargin($options['margin'])
            ->setEncoding(new Encoding('UTF-8'))
            ->setErrorCorrectionLevel(new ErrorCorrectionLevelMedium())
            ->setRoundBlockSizeMode(new RoundBlockSizeModeMargin())
            ->setForegroundColor(new Color(
                $options['foregroundColor'][0],
                $options['foregroundColor'][1],
                $options['foregroundColor'][2],
                $options['foregroundColor'][3]?$options['foregroundColor'][3]:0
                )
            )
            ->setBackgroundColor(new Color(
                $options['backgroundColor'][0],
                $options['backgroundColor'][1],
                $options['backgroundColor'][2],
                $options['backgroundColor'][3]?$options['backgroundColor'][3]:0
                )
            );

        $logoObject=null;
        if (isset($options['logo']) && isset($options['logo']['path']) && $options['logo']['path']!=''){
            isset($options['logo']['width'])?'':$options['logo']['width']=40;
            isset($options['logo']['height'])?'':$options['logo']['height']=40;
            isset($options['logo']['punchout'])?'':$options['logo']['punchout']=false; // 与背景连接，为true时在低容错率下可能会导致二维码无法被识别
            $logoObject=new Logo($options['logo']['path'],$options['logo']['width'],$options['logo']['height'],$options['logo']['punchout']);
        }

        $labelObject=null;
        if (isset($options['label']) && isset($options['label']['text']) && $options['label']['text']!=''){
            // 详细参数见Label类定义，有的参数是其它对象实例，这里没有做封装
            isset($options['label']['font'])?'':$options['label']['font']=null;
            isset($options['label']['alignment'])?'':$options['label']['alignment']=null;
            isset($options['label']['margin'])?'':$options['label']['margin']=null;
            isset($options['label']['textColor'])?'':$options['label']['textColor']=null;
            $labelObject=new Label($options['label']['text'],$options['label']['font'],$options['label']['alignment'],$options['label']['margin'],$options['label']['textColor']);
        }

        $result=$writer->write($qr, $logoObject, $labelObject);
        return $result;
    }

    /**
     * 获取二维码图像资源对象 GdResource
     * @return mixed
     * @throws \Exception
     */
    public function getImage()
    {
        $res=$this->create();
        $img=$res->getImage();
        return $img;
    }

    /**
     * 获取Base64格式的二维码图片
     * @return string
     * @throws \Exception
     */
    public function getDataUri()
    {
        $res=$this->create();
        $img_base64=$res->getDataUri();
        return $img_base64;
    }

    /**
     * 保存二维码图片文件
     * @param $path
     * @return bool
     * @throws \Exception
     */
    public function saveToFile($path)
    {
        $res=$this->create();
        $res->saveToFile($path);
        $image = imagecreatefromstring(file_get_contents($path));
        $ret=($image!==false);
        unset($image);
        return $ret;
    }

    /**
     * 获取二维码图像文件
     * @return string
     * @throws \Exception
     */
    public function getString()
    {
        $res=$this->create();
        $str=$res->getString();
        return $str;
    }
    
    /**
     * 获取二维码文件类型
     * @return string
     */
    public function getMimeType()
    {
        return 'image/png';
    }



    
    
    
}
