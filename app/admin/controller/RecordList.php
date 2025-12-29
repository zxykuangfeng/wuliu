<?php
namespace app\admin\controller;

use think\facade\Db;
use think\facade\Request;

class RecordList extends AdminBaseController
{
    /**
     * 获取预约列表
     */
    public function getList()
    {
        $page      = input('pagination.currentPage', 1);
        $pageSize  = input('pagination.pageSize', 10);
        $keyword   = input('search.keyword', '');
        $dateRange = input('search.create_time', []);
        $status    = input('search.status', '');

        $where = [];

        // 状态筛选
        if ($status !== '' && $status !== null) {
            $where[] = ['vr.status', '=', $status];
        }

        // 创建时间筛选
        if (is_array($dateRange) && count($dateRange) == 2) {
            $start = strtotime($dateRange[0] . ' 00:00:00');
            $end   = strtotime($dateRange[1] . ' 23:59:59');
            $where[] = ['vr.create_time', 'between', [$start, $end]];
        }

        // 关键字筛选（姓名、理由）
        if ($keyword) {
            $where[] = ['u.name|vr.reason', 'like', "%{$keyword}%"];
        }

        // 查询总数
        $total = Db::name('visit_record')
            ->alias('vr')
            ->join('user u', 'u.id = vr.uid', 'left')
            ->whereNull('vr.delete_time')
            ->where($where)
            ->count();

        // 查询分页数据
        $rows = Db::name('visit_record')
            ->alias('vr')
            ->join('user u', 'u.id = vr.uid', 'left')
            ->field('
                vr.id,
                u.name AS user_name,
                u.mobile,
                vr.reason,
                vr.stime,
                vr.etime,
                vr.create_time,
                vr.status
            ')
            ->whereNull('vr.delete_time')
            ->where($where)
            ->order('vr.id DESC')
            ->page($page, $pageSize)
            ->select()
            ->toArray();

        // 格式化
        foreach ($rows as &$v) {
            $v['stime_text'] = date('Y-m-d H:i', $v['stime']);
            $v['etime_text'] = date('Y-m-d H:i', $v['etime']);
            $v['create_time'] = date('Y-m-d H:i:s', $v['create_time']);

            $v['status_text'] = [
                1 => '待审核',
                2 => '已审核',
                3 => '已拒绝'
            ][$v['status']] ?? '未知';

            // 解密手机号（如果你的项目有 encData）
            if ($v['mobile']) {
                try {
                    $v['mobile'] = decData($v['mobile']);
                } catch (\Exception $e) {}
            }
        }

        // 返回 listPage 需要的格式
        return json([
            'code' => 200,
            'data' => [
                'rows'  => $rows,
                'total' => $total
            ],
            'msg'  => '操作成功'
        ]);
    }

    /**
     * 删除记录（软删除）
     */
    public function deleteInfo()
    {
        $id = input('id/d', 0);
        if (!$id) return errorJson('参数错误');

        $res = Db::name('a_visit_record')
            ->where('id', $id)
            ->update(['delete_time' => time()]);

        if ($res === false) {
            return errorJson('删除失败');
        }

        return successJson('删除成功');
    }


    /**
 * 审核通过
 */
public function approve()
{
    $id = input('id/d');
    if (!$id) return json(['code'=>400,'msg'=>'缺少ID']);

    // 查询记录
    $record = Db::name('visit_record')->where('id', $id)->find();
    if (!$record) return json(['code'=>404, 'msg'=>'记录不存在']);

    if ($record['status'] != 1) {
        return json(['code'=>400, 'msg'=>'当前状态不可审核']);
    }

    // 更新状态：通过
    Db::name('visit_record')->where('id', $id)->update([
        'status' => 2,
    ]);

    return json(['code'=>200, 'msg'=>'审核通过']);
}

/**
 * 审核拒绝
 */
public function reject()
{
    $id = input('id/d');
    $reason = input('reason', '');

    if (!$id) return json(['code'=>400,'msg'=>'缺少ID']);

    $record = Db::name('visit_record')->where('id', $id)->find();
    if (!$record) return json(['code'=>404, 'msg'=>'记录不存在']);

    if ($record['status'] != 1) {
        return json(['code'=>400, 'msg'=>'当前状态不可拒绝']);
    }

    Db::name('visit_record')->where('id', $id)->update([
        'status' => 3,
        'reject_reason' => $reason,
    ]);

    return json(['code'=>200, 'msg'=>'已拒绝']);
}
}
