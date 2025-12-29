<?php
namespace addons\TestPlugin\config;

class Setup{

    public function install_callback()
    {
        
    }

    public function uninstall_callback()
    {
        
    }

    public function getConfig()
    {
        return require_once(__DIR__ . '/config.php');
    }

    public function getSql_of_install()
    {
        return file_get_contents(__DIR__.'/install.sql');
    }

    public function getSql_of_uninstall()
    {
        return file_get_contents(__DIR__.'/uninstall.sql');
    }

    public function getSql_of_update()
    {
        return file_get_contents(__DIR__.'/update.sql');
    }


}