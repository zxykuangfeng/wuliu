/**
 * 列表页公共方法，请勿修改！！！
 * 需要修改就在页面里重写方法，不要在这里面修改！！！
 *
 * 如果升级本文件，必须新建一个版本保存，否则会影响其它引用该文件的页面
 *
 */

/****************************** 添加、编辑、删除 ******************************/
let listpage_formActions={
    editInfo: function (index,row) {
        this.dialog.title='编辑';
        this.mode='update';
        this.dialog.dialogFormVisible=true;
        let row_json=JSON.stringify(row);
        this.form=JSON.parse(row_json);
        if(this.form.imgInfo){
            this.fileList.push({name:this.form.imgInfo.file_name,url:this.form.imgInfo.img_thumb_path});
        }

    },
    deleteInfo: function (index,row) {
        let that=this;
        http.post(this.apis.deleteInfo,{id:row.id},function(data){
            showMsg(data.msg);
            that.getList();
        })
    },
    addChildInfo: function (index,row) {
        this.dialog.title='添加子级';
        this.mode='add';
        this.dialog.dialogFormVisible=true;
        this.form.sort=99;
        this.form.status=1;
        this.form.pid=row.id;
        this.form.level=row.level+1;
        if (row.children){
            this.form.sort=row.children.length+1;
        }else{
            this.form.sort=1;
        }
        let form_json=JSON.stringify(this.form);
        this.form=JSON.parse(form_json); // 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。
    },
    addFirstLevelInfo: function (){
        this.dialog.title='添加';
        this.mode='add';
        this.dialog.dialogFormVisible=true;
        this.form.sort=99;
        this.form.status=1;
        let form_json=JSON.stringify(this.form);
        this.form=JSON.parse(form_json); // 避免数据变动而页面不渲染，也可以直接this.form={sort:99,...}这样赋值。
    },
    submitInfo: function (){
        let that=this;
        that.disabled.submit=true;
        this.$refs.form.validate((valid) => {
            if (valid) {
                that.loading.form=true;
                http.post(this.apis.saveInfo[this.mode],that.form,function(data){
                    showMsg(data.msg);
                    that.hideDialog();
                    that.getList(that.pagination.currentPage);
                }).then(
                    function (response) {
                        that.loading.form=false;
                        that.disabled.submit=false;
                    }
                )
            }else{
                that.disabled.submit=false;
            }
        })
    },
}


/****************************** 页面渲染完成后执行操作 ******************************/
let listpage_afterRendering={
    onMounted: function(){
        let that=this;
        this.initSearch();
        // this.getFlowInfo(); // getList的返回数据里会携带flowInfo
        this.getList().then(function () {
            // 加载完列表数据之后执行
            that.getInfoFields();
        });
    },
    initSearch: function(){
        let search=getUrlParams();
        this.search=Object.assign({},this.search, search);
    }
}

/****************************** 普通方法 ******************************/
let listpage_common={
    // 预览图片
    viewImg: function(e){
        let viewer=new Viewer($(e.target).parent()[0],{hidden() {viewer.destroy();}});
        viewer.show();
    },
    // 表格索引序号
    calcTableIndex: function(index){
        return (this.pagination.currentPage-1)*this.pagination.pageSize+index+1;
    },
    // 判断是否有操作权限
    hasActAuth: function(actName){
        return ls.data.actNames.indexOf(actName)>-1;
    },
    // 判断是否有指定角色权限
    hasRoleAuth: function(role_ids){
        for (let i = 0; i < role_ids.length; i++) {
            let role_id=role_ids[i];
            if (ls.data.user.role_ids.indexOf(role_id)>-1){
                return true;
            }
        }
        return false;
    },
    timestampToTime: function(row, column, cellValue, index) {
        return timestampToTime(cellValue);
    },
    isMyData: function (row){
        return row.uid*1===ls.data.user.id*1;
    }
}


/****************************** 表单模态框 ******************************/
let listpage_formDialog={
    hideDialog: function (){
        this.dialog.dialogFormVisible = false;
        this.form={
            id: 0,
            name: '',
            // logoUrl: ''
        };
        this.mode=0;
        this.fileList=[];
        this.flowStatus={};
    }
}

/****************************** 查询 ******************************/
let listpage_query={
    getList: function (page=1){
        let that=this;
        that.loading.table=true;
        let promise = http.post(this.apis.getList,{pagination: {page: page, limit: that.pagination.pageSize}, search:that.search},function (res) {
            that.tableData=res.data.rows;
            // 流程信息
            if (res.data.flowInfo){
                that.flow=res.data.flowInfo;
            }
            if (res.data.noticeInfo){
                that.noticeInfo=res.data.noticeInfo;
            }
            that.pagination.total=res.data.total;
            that.loading.table=false;
        });
        return promise;
    },
    searchInfo: function(){
        this.pagination.currentPage=1;
        this.getList(1);
    },
}


/****************************** 导出 ******************************/
let listpage_output={
    output_checkAllChange: function(val){
        this.output.checked = val ? this.output.keys : [];
        this.output.isIndeterminate = false;
    },
    output_checkChange: function(value){
        let checkedCount = value.length;
        this.output.checkAll = checkedCount === this.output.keys.length;
        this.output.isIndeterminate = checkedCount > 0 && checkedCount < this.output.keys.length;
    },
    outputXlsx: function(){
        let that=this;
        that.output.showFieldsSelector=false;
        that.loading.table=true;
        http.post(this.apis.getList,{search:that.search},function (res) {
            let rows=res.data.rows;
            // 定义标题字段及顺序
            let header = [];
            // 定义标题字段显示名称
            let headerStr=[];
            that.output.checked.forEach((v)=>{
                header.push(that.output.fields[v]);
                headerStr.push(that.output.fieldsStr[v]);
            });

            let headerDisplay={};
            headerStr.forEach(function(value,index){
                headerDisplay[header[index]]=value;
            });

            // 字段内容处理
            for (let i in rows) {
                rows[i].index=i*1+1;
                let arrs={
                    status:{0:'未启用',1:'已启用'},
                };
                for (let j in rows[i]) {
                    if (!arrs[j]){continue;}
                    let j_v=rows[i][j];
                    rows[i][j]=arrs[j][j_v];
                }
            }

            const newData = [headerDisplay, ...rows];
            const worksheet = XLSX.utils.json_to_sheet(newData, {header:header, skipHeader:true});
            var workbook = XLSX.utils.book_new();
            XLSX.utils.book_append_sheet(workbook, worksheet, "sheet1");
            XLSX.writeFile(workbook, "列表.xlsx");
            that.loading.table=false;
        })
    },
}

/****************************** 上传 ******************************/
let listpage_upload={
    uploadBefore: function(file){
        this.loading.form=true;
        this.uploadHeaders.token=getToken();// 获取最新的token
    },
    uploadSuccess: function (response, file, fileList){
        this.loading.form=false;
        if (response.code==200){
            this.form.img_id=response.data.id;
        }else if(response.code==500){
            refreshToken({resendRequest:false});
            this.$refs.upload.clearFiles();
            showMsg({message: 'token已刷新，请重新上传',type: 'error',duration: 5000});
        }else{
            showMsg(response.msg,'error');
        }
    },
    uploadError: function(err){
        this.loading.form=false;
        let msg=JSON.parse(err.message).msg;
        showMsg(msg,'error');
    },
    uploadRemove: function(file, fileList){
        this.form.img_id=null;
    },
};

/****************************** 流程 ******************************/
let listpage_flow={
    getInfoFields(){
        let that=this;
        http.post(that.apis.getFields,{table:that.datas.tableName},function (res) {
            that.datas.fieldsInfo=res.data;
        })
    },
    viewInfo(index,row){
        this.datas.showDetail=true;
        this.datas.detailInfo=row;
        this.getFlowStatus(row.id);
    },
    closeDetailInfo(){
        this.datas.showDetail=false;
        this.flowStatus={};
    },
    getFlowInfo(){
        if (this.flow.num!=''){
            let that=this;
            http.post('admin/WorkFlow/getFlowInfo',{flow_num:that.flow.num},function (res) {
                if (res.code==200){
                    that.flow=res.data;
                }else{
                    showMsg('获取流程信息失败');
                }
            })
        }
    },
    getFlowStatus(id){
        if (this.flow.num!=''){
            let that=this;
            http.post('admin/WorkFlow/getFlowStatus',{flow_num:this.flow.num,id:id},function (res) {
                that.flowStatus=res.data;
            })
        }
    },
    flowActDone(actInfo){
        console.log(actInfo)
        this.getList();
        this.flowStatus={};
        this.datas.showDetail=false;
    }
}


/****************************** 详情页 ******************************/
let listpage_detail_map={
    initMapTimer(latlng){
        /* 记得引入地图 //map.qq.com/api/js?v=2.exp&key=DS6BZ-655WK-LKBJI-AAHET-SYJ45-W4BWD */
        this.$nextTick(() => {
            this.initMap(latlng)
        });
    },
    initMap(latlng){
        let lat=latlng.split(';')[0];
        let lng=latlng.split(';')[1];
        let that=this;
        let map = that.map = new qq.maps.Map(document.getElementById("map-container"), {
            center: new qq.maps.LatLng(lat, lng), // 中心点设为当前地址
            zoom: 13,
            zoomControl: false,
            mapTypeControl: false,
            scrollwheel: true,
        });
        let marker = this.marker = new qq.maps.Marker({
            position: map.getCenter(),
            map: map,
            draggable: true,
        });
    },
}