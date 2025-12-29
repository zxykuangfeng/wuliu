// 发送数据包格式： {dataType:'', data:data, action:''}
// 接收数据包格式： {dataType:'', data:data, action:''}

// params={
//     url:'',
//     heartbeat_time:10000,
//     onopen(){},
//     onmessage(){},
//     onclose(){},
//     onerror(){},
// };


var wsClient = {
    websocket: null,
    heartbeat_time: 10000, // 心跳周期(毫秒)
    heartbeat_timer: null, // 用于心跳检测
    active_close: false, // 是否主动关闭
    init: (params) => {
        wsClient.websocket = new WebSocket(params.url)
        wsClient.websocket.onopen = (data) => {
            wsClient.heartbeat()
            if (params.onopen) {
                params.onopen('webSocket已连接', data)
            }
        }
        wsClient.websocket.onmessage = (data) => {
            if (params.onmessage) {
                let message={};
                try{
                    message=JSON.parse(data.data);
                }catch (e) {
                    return;
                }
                params.onmessage(message)
            }
        }
        wsClient.websocket.onclose = () => {
            clearInterval(wsClient.heartbeat_timer)
            if (wsClient.active_close) {
                if (params.onclose) {
                    params.onclose('连接已手动关闭')
                }
            } else {
                wsClient.reconnect(params)
                if (params.onclose) {
                    params.onclose('连接已关闭, 正在重连')
                }
            }
        }
        wsClient.websocket.onerror = () => {
            clearInterval(wsClient.heartbeat_timer)
            if (params.onerror) {
                params.onerror('连接发生错误！等待五秒后重连')
                setTimeout(() => {
                    wsClient.reconnect(params)
                },5000)
            }
        }
    },
    heartbeat: () => {
        console.log('执行心跳')
        if (wsClient.heartbeat_timer) {
            clearInterval(wsClient.heartbeat_timer)
        }
        wsClient.heartbeat_timer = setInterval(function (){
            // wsClient.websocket.send('heartbeat')
            wsClient.send('ping','heartbeat')
        },wsClient.heartbeat_time)
    },
    reconnect: (params) => {
        console.log('执行重连')
        wsClient.active_close = false
        if (wsClient.websocket) {
            wsClient.websocket.close()
        }
        wsClient.init(params)
    },
    close: () => {
        console.log('手动关闭，无需重连')
        clearInterval(wsClient.heartbeat_timer)
        wsClient.active_close = true
        wsClient.websocket.close()
    },
    send: (data,action='') => {
        let Obj={dataType:'',data:data,action:''};
        let dataType=Object.prototype.toString.call(data);
        Obj.dataType=dataType.replace("[object ",'').replace(']','');
        wsClient.websocket.send(JSON.stringify(Obj));
    }
}