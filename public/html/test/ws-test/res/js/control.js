function control_move_start(direction) {
    mG.sceneL['map1'].control_move_direction=direction;
}


function control_move_end() {
    if (mG.sceneL['map1'].isMoving==true){
        mG.sceneL['map1'].isMoving==false;
        Game.action.move('');
    }
}

function checkKey() {
    control_move_end();
    let isMoving=false;
    if (mG.sceneL['map1'].input.keyboard.addKey("a").isDown) {
        Game.action.move('a');
        isMoving=true;
    }
    if (mG.sceneL['map1'].input.keyboard.addKey("d").isDown) {
        Game.action.move('d');
        isMoving=true;
    }
    if (mG.sceneL['map1'].input.keyboard.addKey("w").isDown) {
        Game.action.move('w');
        isMoving=true;
    }
    if (mG.sceneL['map1'].input.keyboard.addKey("s").isDown) {
        Game.action.move('s');
        isMoving=true;
    }
    mG.sceneL['map1'].isMoving=isMoving;

}