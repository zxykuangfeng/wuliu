<template>
    <div class="userSelector">

        <div class="main">
            <div class="left">
                <div class="search">
                    <el-input
                            size="small"
                            placeholder="输入关键字进行过滤"
                            v-model="filterText">
                    </el-input>
                </div>
                <div class="tree">
                    <el-tree
                            ref="UserTree"
                            :data="deptList"
                            show-checkbox node-key="tree_id"
                            :props="{label:'name',children:'children'}"
                            :filter-node-method="filterUser"
                            :default-expanded-keys="expanded"
                            :default-checked-keys="datas.DefaultCheckedKeys">
                        <div class="custom-tree-node" slot-scope="{ node, data }">
                            <div style="height: 25px;line-height: 25px;">
                                <i class="el-icon-s-flag" v-if="data.type=='dept'" style="color:#009cff;"></i>
                                <img :src="data.headimg" v-if="data.headimg" style="width: 25px;height: 25px;">
                                <div style="height: 25px;line-height: 25px;float: right;margin-left: 5px;">{{ data.name }}</div>
                                <div style="clear: both;"></div>
                            </div>
                        </div>
                    </el-tree>
                </div>
            </div>
            <!--<div class="right" v-show="false">-->
            <!--    <div class="title">-->
            <!--        已选择的人员：-->
            <!--    </div>-->
            <!--    <div class="selectedList">-->
            <!--        <div class="selectedUser" v-for="user in selectedList">-->
            <!--            <div class="username">{{user.nickname}}</div>-->
            <!--            <div class="deleteUser">-->
            <!--                <i class="el-icon-close"></i>-->
            <!--            </div>-->
            <!--            <div style="clear: both;"></div>-->
            <!--        </div>-->
            <!--    </div>-->
            <!--</div>-->
            <div style="clear: both;"></div>
        </div>
        <div class="bottom">
            <div style="float: right;margin-right: 2px;margin-top: 5px;">
                <el-button size="small" @click="close">取消</el-button>
                <el-button type="primary" size="small" @click="selectDone">确定</el-button>
            </div>
            <div style="clear: both;"></div>
        </div>


    </div>
</template>

<script>
    module.exports = {
        props:['DefaultCheckedKeys'],
        data: function() {
            return {
                ls:ls.data,
                expanded:[],
                // selectedList:[
                //     {id:2,nickname:'admin',detp_id:1,dept_name:'客服中心'}
                // ],
                deptList:[],
                filterText:'',
                selectedInfo:{},
                datas:{
                    DefaultCheckedKeys:[]
                }
            }
        },
        watch: {
            filterText(val) {
                this.$refs.UserTree.filter(val);
            },
            DefaultCheckedKeys(val){
                this.formatDefaultCheckedKeys(val)
            }
        },
        mounted(){
            this.getDeptList();
            this.formatDefaultCheckedKeys(this.DefaultCheckedKeys);
        },
        methods:{
            getDeptList(){
                let that=this;
                http.get('/admin/PublicApi/getDeptTree',{},function (res) {
                    that.deptList=res.data.tree;
                    that.expanded=res.data.expanded;
                })
            },
            filterUser(value, data) {
                if (!value) return true;
                return data.name.indexOf(value) !== -1;
            },
            selectDone(){
                let checkedNodes=this.$refs.UserTree.getCheckedNodes();
                let ret={list:[],keys:[],ids:[],names:[]};
                checkedNodes.forEach((cn)=>{
                    if (cn.type=='dept' && cn.pid>0){
                        ret.keys.push(cn.tree_id);
                        ret.ids.push(cn.id);
                        ret.names.push(cn.name);
                        ret.list.push(cloneObject(cn));
                    }
                });
                ret.keys_str=ret.keys.join(',');
                ret.ids_str=ret.ids.join(',');
                ret.names_str=ret.names.join(',');
                this.selectedInfo=ret;
                this.$emit('select-done',this.selectedInfo);
            },
            close(){
                this.$emit('close');
            },
            formatDefaultCheckedKeys(val){
                if (!val){return;}
                let manager_ids=[];
                if (typeof val == 'string'){
                    manager_ids=val.split(',');
                }
                if (typeof val == 'number'){
                    manager_ids=[val];
                }
                if (typeof val == 'array' || typeof val == 'object'){
                    manager_ids=val;
                }
                let manager_treeid=[];
                manager_ids.forEach((id)=>{
                    manager_treeid.push('d'+id);
                });
                this.datas.DefaultCheckedKeys=manager_treeid;
            }
        }

    }
</script>

<style scoped>
    .userSelector{
        width: 300px;
        max-width: 500px;
    }
    .userSelector .left{
        width: calc(100% - 2px);
        float: left;
    }
    .userSelector .right{
        width: calc(50% - 2px);
        float: left;
    }
    .userSelector .left .search{
        border-right: 1px solid #F2F2F2;
    }
    .userSelector .left .tree{
        border: 1px solid #F2F2F2;
        padding: 5px;
        max-height: 500px;
        overflow-y: scroll;
    }
    .userSelector .right .title{
        border-left: 1px solid #F2F2F2;
    }
    .userSelector .right .selectedList{
        border: 1px solid #F2F2F2;
    }
    .userSelector .right .selectedUser .username{
        float: left;
        width: calc(100% - 20px);
    }
    .userSelector .right .selectedUser .deleteUser{
        float: left;
        width: 20px;
        text-align: center;
        cursor: pointer;
    }

</style>