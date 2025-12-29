<template>
    <div>

      <el-card class="box-card">
        <div slot="header" class="clearfix">
          <span>详情</span>
        </div>
        <div>
          <el-descriptions title="" :column="2" border>
            <template v-for="(field,i) in fieldsInfo">
              <el-descriptions-item :label="field.fieldName">
                <div v-if="['switch','radio'].indexOf(field.formType)>-1">
                  {{field.option[detailInfo[field.field]]}}
                </div>
                <div v-else>{{detailInfo[field.field]}}</div>
                <!--还有些字段手动加吧，比如图片、地图、视频-->
              </el-descriptions-item>
            </template>
          </el-descriptions>
        </div>
      </el-card>


    </div>
</template>

<script>
    module.exports = {
        props:['fieldsInfo','detailInfo'],
        data: function() {
            return {

            }
        },
        watch: {

        },
        mounted(){

        },
        methods:{

        }

    }
</script>

<style scoped>

</style>