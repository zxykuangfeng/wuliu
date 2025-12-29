
class mainGame extends Phaser.Game{
    constructor(){
        super({
            type:Phaser.AUTO,
            // width:window.innerWidth-20,
            width:300,
            height:300,
            physics: { // 物理系统
                default: 'arcade',
                arcade: {
                    gravity: { y: 0 }, // y 重力
                    debug: false
                }
            },
        });

        this.playerL={};
        this.sceneL={};

        this.playerL['me']={};

        this.sceneL['map1']=new Scene();
        this.scene.add("map1",this.sceneL['map1']);



    };




}


class Scene extends Phaser.Scene{
    constructor(){
        super({active:true})
    }
    create(){
        // this.cursors = this.input.keyboard.createCursorKeys();
        // this.input.keyboard.on('keydown',checkKey);
        this.img=this.add.image(110,75,"trees").setDisplaySize(1200, 1800);



    }
    preload(){
        this.load.image("trees","res/imgs/trees.png");
        this.load.spritesheet('zj', "res/imgs/bs-blue.png", { frameWidth: 30, frameHeight: 30 })
    }
    update(){
        // console.log(this.control_move_direction)
        if (this.control_move_direction){
            this.isMoving=true;
            Game.action.move(this.control_move_direction);
        }else{
            control_move_end();
        }

        checkKey();


    }

}


var mG = new mainGame(); // 运行
