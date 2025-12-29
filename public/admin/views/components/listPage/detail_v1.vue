<template>
    <div>

      <el-card class="box-card">
        <div slot="header" class="clearfix">
          <span>详情</span>
        </div>
        <div>
          <div v-for="(field,i) in fieldsInfo">
            <el-row style="line-height: 30px;">
              <el-col :span="4">
                <div style="text-align: right;width: 85%;float: left;">{{field.fieldName}}</div>
                <div style="width: 15%;float: left;text-align: center">:</div>
              </el-col>
              <el-col :span="19" style="padding-left: 5px;">
                <div v-if="['switch','radio'].indexOf(field.formType)>-1">
                  {{field.option[detailInfo[field.field]]}}
                </div>
                <div v-else-if="field.formType=='imgs' && detailInfo[field.field]">
                  <img v-for="img in detailInfo[field.field].split(';')" :src="img" style="max-width: 100px;max-height: 100px;padding:5px;" @click="viewImg($event)">
                </div>
                <!--
                <div v-else-if="field.formType=='map' && detailOpened==1">
                    <div id="map-container" style="max-width: 80%;height: 400px;" :dataInitMap="initMapTimer(detailInfo[field.field])"></div>
                </div>
                -->
                <div v-else>{{detailInfo[field.field]}}</div>
              </el-col>
            </el-row>
          </div>
          <!--还有些字段手动加吧，比如图片、地图、视频-->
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