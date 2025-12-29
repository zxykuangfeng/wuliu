<template>
    <div>

      <el-card class="box-card">
        <div slot="header" class="clearfix">
          <span>流程</span>
        </div>
        <div>
          <!--操作记录-->
          <div v-if="flowstatus.log">
            <el-divider content-position="left">操作记录</el-divider>
            <div class="div_act_log" style="overflow: scroll;max-height: 300px;">
              <el-table :data="flowstatus.log" border style="width: 100%">
                <el-table-column prop="step_count" label="轮次" width="50" align="center"></el-table-column>
                <el-table-column prop="step_name" label="步骤"></el-table-column>
                <el-table-column prop="u_name" label="操作人"></el-table-column>
                <el-table-column prop="act_type_text" label="状态"></el-table-column>
                <el-table-column label="表单">
                  <template slot-scope="scope">
                    <div v-for="f in scope.row.audit_form">[{{f.name}}]: {{f.value}}</div>
                  </template>
                </el-table-column>
                <el-table-column prop="create_time" label="时间" width="160"></el-table-column>
              </el-table>
            </div>
          </div>

          <!--审批表单-->
          <div v-if="flowstatus.step && flowstatus.step.id>0 && flowstatus.bill.flow_status==0 && isInArray(flowstatus.bill.now_auditor_id,ls.user.id)">
            <el-divider content-position="left">审批表单</el-divider>

            <el-form label-width="100px" style="width: 80%;">

              <div v-for="formEl,i in formFlowOption.audit_form">
                <!--文本型-->
                <div v-if="formEl.formType=='text'">
                  <el-form-item :label="formEl.name">
                    <el-input v-model="formEl.value" type="textarea"></el-input>
                  </el-form-item>
                </div>
              </div>

            </el-form>
          </div>

          <!--流程操作-->
          <div v-if="flowstatus.step && flowstatus.step.id>0 && flowstatus.bill.flow_status==0 && isInArray(flowstatus.bill.now_auditor_id,ls.user.id)">
            <el-divider content-position="left">流程操作</el-divider>

            <div style="float: left;" v-if="isInArray(flowstatus.step.audit_act_list_arr,2)">
                <span>
                    <span>退回至</span>
                    <el-select v-model="formFlowOption.auditId" style="width: 150px;">
                        <el-option :value="0" label="上一步">上一步</el-option>
                        <el-option v-if="audit.step_count==0" v-for="audit in flowstatus.audit"
                                   :key="audit.id"
                                   :value="audit.id"
                                   label="申请人">
                            申请人
                        </el-option>
                        <el-option :disabled="true" v-if="audit.step_count>0" v-for="audit in flowstatus.audit"
                                   :key="audit.id"
                                   :value="audit.id"
                                   :label="audit.opt_name+'('+audit.act_type_text+')'">
                            {{audit.opt_name}}({{audit.act_type_text}})(某一步，待开发)
                        </el-option>
                        <el-option :disabled="true" value="" label="">(某一步，待开发)</el-option>
                    </el-select>
                </span>
              <span>
                    <el-popconfirm title="确认退回吗？" @confirm="doAct(2)">
                        <el-button type="danger" slot="reference">退回</el-button>
                    </el-popconfirm>
                </span>
            </div>
            <div style="float: left;margin-left: 10px;" v-if="isInArray(flowstatus.step.audit_act_list_arr,1)">
              <!--选择审批人员（步骤为由上步指定人员模式）-->
              <div></div>
              <!--选择下一步骤（自由流程模式）-->
              <div></div>
              <!--下一步按钮-->
              <el-popconfirm title="确认通过吗？" @confirm="doAct(1)">
                <el-button type="primary" slot="reference">下一步</el-button>
              </el-popconfirm>
            </div>
            <div style="float: left;margin-left: 10px;" v-if="isInArray(flowstatus.step.audit_act_list_arr,4)">
              <!--否决-->
              <el-popconfirm title="确认否决吗？" @confirm="doAct(4)">
                <el-button type="danger" slot="reference">否决</el-button>
              </el-popconfirm>
            </div>
            <div style="float: left;margin-left: 10px;" v-if="isInArray(flowstatus.step.audit_act_list_arr,3)">
              <!--批准-->
              <el-popconfirm title="确认批准吗？" @confirm="doAct(3)">
                <el-button type="primary" slot="reference">批准</el-button>
              </el-popconfirm>
            </div>
            <div style="clear: both;"></div>
          </div>
        </div>
      </el-card>

    </div>
</template>

<script>
    module.exports = {
        props:['flowstatus'],
        data: function() {
            return {
                ls:ls.data,
                formFlowOption:{
                    act:999,
                    audit_form:{}, // 审批表单
                    auditorIds:'', // 勾选的下一步审核人员
                    nextStepId:0, // 指定下一步骤，自由流程会用到，顺序流程不需要指定
                    auditId:0, // 撤回到指定步骤，默认0为上一步
                },
                formFlowOption_default:{}
            }
        },
        watch: {
            'flowstatus.bill.id': function (newQuestion, oldQuestion) {
                this.formFlowOption=cloneObject(this.formFlowOption_default);
                let form={};
                let step=cloneObject(this.flowstatus.step);
                if (!step){return;}
                step.audit_form_arr.forEach((f)=>{
                    form[f.field]=f;
                });
                this.formFlowOption.audit_form=form;
                this.scrollToBottom('.div_act_log');
            }
        },
        mounted(){
            this.formFlowOption_default=cloneObject(this.formFlowOption);
        },
        methods:{
            isInArray(arrOrStr,value,split=','){
                let arr=[];
                if (typeof arrOrStr == 'string'){
                    arr=arrOrStr.split(split);
                }else{
                    arr=arrOrStr;
                }
                let isIn=false;
                arr.forEach((item)=>{
                    if (isNumber(item) && isNumber(value)){
                        item=item*1;
                        value=value*1;
                    }
                    if (item==value){
                        isIn=true;
                    }
                });
                return isIn;
            },
            scrollToBottom(el){
                app.scrollToBottom_el=el;
                setTimeout(()=>{let el=app.scrollToBottom_el;$(el)[0].scrollTop=$(el)[0].scrollHeight},10);
            },
            doAct(actType){
                let that=this;
                let act='act_'+actType;
                let actList={
                    act_1:that.act_next,
                    act_2:that.act_revoke,
                    act_3:that.act_agree,
                    act_4:that.act_disagree,
                };
                this.formFlowOption.act=actType;
                let formFlowOption=actList[act](this.formFlowOption);
                let ret={
                    data_id:this.flowstatus.bill.data_id,
                    formFlowOption:formFlowOption,
                };
                ret.result={error:1,data:{},msg:'api return error'};

                let formData={
                    flow_num:this.flowstatus.flow.num,
                    id:this.flowstatus.bill.data_id,
                    option:formFlowOption
                };
                http.post('admin/WorkFlow/doFlowAct',formData,function (res) {
                    console.log(res);
                    ret.result.error=0;
                    ret.result.msg='';
                    showMsg(res.msg);
                }).then(function(){
                    that.$emit('act-done',ret)
                });

            },
            act_next(formFlowOption){
                console.log('act_next');
                return formFlowOption;
            },
            act_revoke(formFlowOption){
                console.log('act_revoke');
                return formFlowOption;
            },
            act_agree(formFlowOption){
                console.log('act_agree');
                return formFlowOption;
            },
            act_disagree(formFlowOption){
                console.log('act_disagree');
                return formFlowOption;
            }
        }

    }
</script>

<style scoped>

</style>