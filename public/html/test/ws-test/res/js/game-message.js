var Game={
    user:{},
    action:{
        join(){
            if (ls.get('gameUser')){
                console.log('已经参与');
                return;
            }
            wsClient.send({'action':'join',data:{name:$('#name').val()}})
        },
        move(direction){
            if (Game.user.uid==undefined){
                console.log('uid is undefined');
                return;
            }
            console.log('tt',{uid:Game.user.uid,direction:direction});
            wsClient.send({'action':'move',data:{uid:Game.user.uid,direction:direction}})
        }
    },
    actionBack:{
        join(data){
            ls.set('gameUser',data.data);
            Game.user=data.data;
            app.user=Game.user;
            mG.playerL.me=mG.sceneL['map1'].physics.add.sprite(150, 150, 'zj').setBounce(0.2).setCollideWorldBounds(true);
            mG.playerL[data.data.uid]=mG.playerL.me;
            console.log('join成功',data.data);
        },
        move(data){
            console.log('move',data.data);
        }
    },
    mass:{
        // 群发消息处理
        joinNew(data){
            mG.playerL[data.data.uid]=mG.sceneL['map1'].physics.add.sprite(150, 150, 'zj').setBounce(0.2).setCollideWorldBounds(true);
            console.log('其他玩家join成功',data.data);
        },
        move(data){
            console.log('--move--',data);

            // if (data.data.uid==Game.user.uid){
            //     switch (data.data.direction) {
            //         case 'w':
            //             mG.sceneL['map1'].img.y++;
            //             break;
            //         case 's':
            //             mG.sceneL['map1'].img.y--;
            //             break;
            //         case 'a':
            //             mG.sceneL['map1'].img.x++;
            //             break;
            //         case 'd':
            //             mG.sceneL['map1'].img.x--;
            //             break;
            //         default:
            //             break;
            //     }
            // }else{
            //     switch (data.data.direction) {
            //         case 'w':
            //             mG.playerL[data.data.uid].setVelocityY(1);;
            //             break;
            //         case 's':
            //             mG.playerL[data.data.uid].setVelocityY(-1);
            //             break;
            //         case 'a':
            //             mG.playerL[data.data.uid].setVelocityX(-1);
            //             break;
            //         case 'd':
            //             mG.playerL[data.data.uid].setVelocityX(1);
            //             break;
            //         default:
            //             break;
            //     }
            // }

            switch (data.data.direction) {
                case 'w':
                    mG.playerL[data.data.uid].setVelocityY(-10);;
                    break;
                case 's':
                    mG.playerL[data.data.uid].setVelocityY(10);
                    break;
                case 'a':
                    mG.playerL[data.data.uid].setVelocityX(-10);
                    break;
                case 'd':
                    mG.playerL[data.data.uid].setVelocityX(10);
                    break;
                default:
                    mG.playerL[data.data.uid].setVelocityX(0);
                    mG.playerL[data.data.uid].setVelocityY(0);
                    break;
            }


        }
    }
};