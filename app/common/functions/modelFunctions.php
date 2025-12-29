<?php
use think\facade\Db;

/**
 * 判断where条件数组中是否有指定的字段条件，有则返回该条件
 * @param $whereArray
 * @param $field
 * @return bool
 */
function hasFieldInWhereArr($whereArray,$field){
    foreach ($whereArray as $where){
        $fieldArr=explode('|',$where[0]);
        $fieldArr=array_filter($fieldArr);
        foreach ($fieldArr as $f) {
            if ($f==$field){
                return $where;
            }
        }
    }
    return false;
}

/**
 * 更新where条件数组中的条件
 * @param $whereArray
 * @param $whereMember
 * @return mixed
 */
function updateWhereArr($whereArray,$whereMember){
    $replace=hasFieldInWhereArr($whereArray,$whereMember[0]);
    $index=array_search($replace,$whereArray);
    array_splice($whereArray,$index,1,$whereMember);
    return $whereArray;
}

/**
 * 删除where条件数组中的条件
 * @param $whereArray
 * @param $field
 * @return mixed
 */
function deleteFromWhereArr($whereArray,$field){
    $replace=hasFieldInWhereArr($whereArray,$field);
    $index=array_search($replace,$whereArray);
    array_splice($whereArray,$index,1);
    return $whereArray;
}

/**
 * 从where条件数组中获取某个字段的条件
 * @param $whereArray
 * @param $field
 * @param string|int $type 'array':条件数组, 1:条件类型, 2:条件值
 * @return mixed|null
 */
function getFormWhereArr($whereArray,$field,$type='array'){
    $replace=hasFieldInWhereArr($whereArray,$field);
    if ($type=='array'){
        return $whereArray[$replace];
    }
    if ($type==1 || $type==2){
        if (isset($whereArray[$replace][$type])){
            return $whereArray[$replace][$type];
        }else{
            return null;
        }
    }
}


/**
 * 将模糊的条件参数whereOrId转变为where条件数组
 * @param $whereOrId
 * @param $pk 主键名
 * @return array
 */
function formatWhereOrIdToWhereArr($whereOrId,$pk)
{
    if (is_numeric($whereOrId)){
        $where[]=[$pk,'=',$whereOrId];
    }else{
        $where=$whereOrId;
    }
    return $where;
}


/**
 * 从条件中获取id条件值
 * @param $whereOrId
 * @return mixed|null
 */
function getIdValueFromWhereArr($whereOrId){
    if (is_numeric($whereOrId)){
        return $whereOrId;
    }else{
        return getFormWhereArr($whereOrId,'id',2);
    }
}


/**************************************** 解析表字段注释 ****************************************/

/**
 * 解析表字段注释
 * @param $table
 */
function parseTableFieldsCommont($table,$filteFields=[],$otherFields=[]){
    $prefix=config('database.connections.mysql.prefix');
    $table=$prefix.$table;
    $fields=Db::query('SHOW FULL COLUMNS FROM `'.$table.'`');
    $data=['columns'=>$fields,'parsedInfo'=>[]];
    foreach ($fields as $field) {
        if (in_array($field['Field'],$filteFields)){
            continue;
        }
        $comment=$field['Comment'];
        $commentArr=explode('|',$comment);
        $defaultComment=[$field['Field'],'text',null];
        foreach ($defaultComment as $k=>$commentItem) {
            if (!isset($commentArr[$k])){
                $commentArr[$k]=$commentItem;
                continue;
            }
            if ($commentArr[$k]=='' && $commentItem!=$commentArr[$k]){
                $commentArr[$k]=$commentItem;
            }
        }
        $fieldInfo=[
            'field'=>$field['Field'],
            'fieldName'=>$commentArr[0],
            'formType'=>$commentArr[1],
            'option'=>$commentArr[2]?json_decode($commentArr[2],true):'',
        ];
        $data['parsedInfo'][]=$fieldInfo;
    }
    return $data;
}