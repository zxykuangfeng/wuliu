<?php
namespace app\addons\controller;

class Enter extends AddonsBaseController
{

    protected function initialize()
    {
        parent::initialize();
    }

    public function plugin_init()
    {
        return $this->plugin_enter();
    }


}
