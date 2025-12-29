<?php
namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;

class Blacklist extends AdminBaseController
{
    /**
     * 黑名单列表
     * 返回结构 rows/total，给 listPage 用
     */
    public function getList()
{
    $page     = input('pagination.currentPage/d', 1);
    $pageSize = input('pagination.pageSize/d', 10);
    $keyword  = input('search.keyword', '', 'trim');

    $where = [];
    // 正确处理 delete_time IS NULL
    $where[] = Db::raw('delete_time IS NULL');

    if ($keyword !== '') {
        $where[] = ['name|mobile|idnum', 'like', "%{$keyword}%"];
    }

    $query = Db::name('black_list')->where($where);

    $total = $query->count();

    $rows  = $query
        ->order('id', 'desc')
        ->page($page, $pageSize)
        ->select()
        ->toArray();

    foreach ($rows as &$v) {
        $v['create_time'] = $v['create_time'] ? date('Y-m-d H:i:s', $v['create_time']) : '';
        $v['update_time'] = $v['update_time'] ? date('Y-m-d H:i:s', $v['update_time']) : '';

        if (!empty($v['mobile']) && function_exists('decData')) {
            $v['mobile'] = decData($v['mobile']);
        }
        if (!empty($v['idnum']) && function_exists('decData')) {
            $v['idnum'] = decData($v['idnum']);
        }
    }

    return json([
        'code' => 200,
        'msg'  => '操作成功',
        'data' => [
            'rows'  => $rows,
            'total' => $total,
        ],
    ]);
}


    /**
     * 新增黑名单
     * POST: name, mobile, idnum, face_img, reason
     */
    public function addInfo()
    {
        if (!Request::isPost()) {
            return json(['code' => 405, 'msg' => '请求方式错误']);
        }

        // var_dump(111);
        // die;
        $name     = input('post.name', '', 'trim');
        $mobile   = input('post.mobile', '', 'trim');
        $idnum    = input('post.idnum', '', 'trim');
        $face_img = input('post.face_img', '', 'trim');
        $reason   = input('post.reason', '', 'trim');

        if ($name === '') {
            return json(['code' => 400, 'msg' => '姓名不能为空']);
        }

        $data = [
            'name'        => $name,
            'mobile'      => $mobile ? (function_exists('encData') ? encData($mobile) : $mobile) : '',
            'idnum'       => $idnum ? (function_exists('encData') ? encData($idnum) : $idnum) : '',
            'face_img'    => $face_img,
            'reason'      => $reason,
            'status'      => 1,
            'create_time' => time(),
            'update_time' => time(),
        ];

        $id = Db::name('black_list')->insertGetId($data);
        if (!$id) {
            return json(['code' => 500, 'msg' => '保存失败']);
        }

        return json(['code' => 200, 'msg' => '保存成功']);
    }

    /**
     * 删除（软删）
     */
    public function deleteInfo()
    {
        $id = input('post.id/d', 0);
        if (!$id) {
            return json(['code' => 400, 'msg' => '参数错误']);
        }

        Db::name('black_list')
            ->where('id', $id)
            ->update([
                'delete_time' => time(),
            ]);

        return json(['code' => 200, 'msg' => '删除成功']);
    }

    /**
     * 启用/停用
     */
    public function changeStatus()
    {
        $id     = input('post.id/d', 0);
        $status = input('post.status/d', 1);

        if (!$id || !in_array($status, [0, 1])) {
            return json(['code' => 400, 'msg' => '参数错误']);
        }

        Db::name('black_list')
            ->where('id', $id)
            ->update([
                'status'      => $status,
                'update_time' => time(),
            ]);

        return json(['code' => 200, 'msg' => '操作成功']);
    }
}
