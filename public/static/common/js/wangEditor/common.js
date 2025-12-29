/*
const {editor,toolbar,editorName,toolbarName}=initWangEditor({
    editorName: 'editor',
    editorElementId: 'editorDiv',
    html: 'abc',
    editorConfig:{
        onChange: (editor) => {
            console.log(editor.getHtml())
        },
        onCreated: (editor) => {
            editor.setHtml('112233')
        },
    },
});
*/


function initWangEditor(userConfig) {
    const Config = {
        editorElementId: '', // 必填，编辑器div的id
        toolbarElementId: '', // 可选，工具栏div的id，不写会自动生成
        editorName: '', // 可选，编辑器对象变量名（工具栏对象变量名是 编辑器名_toolbar）
        html: '', // 可选，默认内容
        editorConfig:{ // 可选
            placeholder: '请输入...',
            MENU_CONF: {
                uploadImage: {
                    // server: '/api/upload-img',
                    fieldName: 'file',
                    base64LimitSize: 5 * 1024 * 1024 // 5M 以下插入 base64
                }
            },
            onChange:(editor)=>{},
            onCreated:(editor)=>{},
        },
        toolbarConfig:{ // 可选

        }

    };

    // 合并配置项
    Object.assign(Config.editorConfig, userConfig.editorConfig);
    delete userConfig.editorConfig;
    Object.assign(Config.toolbarConfig, userConfig.toolbarConfig);
    delete userConfig.toolbarConfig;
    Object.assign(Config, userConfig);


    // 创建工具栏div元素
    const editorElement = document.getElementById(Config.editorElementId);
    if (Config.toolbarElementId==''){
        let newElement = document.createElement("div");
        Config.toolbarElementId=Config.editorElementId+'_toolbar';
        newElement.id=Config.toolbarElementId;
        newElement.style.borderBottom = "1px solid #ccc";
        let parent = editorElement.parentNode;
        parent.insertBefore(newElement, editorElement);
    }

    const E = window.wangEditor;

    // 切换语言
    const LANG = location.href.indexOf('lang=en') > 0 ? 'en' : 'zh-CN';
    E.i18nChangeLanguage(LANG);

    // 初始化编辑器
    function randomString(length) {
        let result = '';
        const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
        for (let i = 0; i < length; i++) {
            result += characters.charAt(Math.floor(Math.random() * characters.length));
        }
        return result;
    }
    if (Config.editorName==''){
        Config.editorName='editor_'+randomString(4)
    }
    let editor = window[Config.editorName] = E.createEditor({
        selector: '#'+Config.editorElementId,
        html: Config.html,
        config:Config.editorConfig
    });

    // 初始化工具栏
    window[Config.editorName+'_toolbar'] = E.createToolbar({
        editor,
        selector: '#'+Config.toolbarElementId,
        config: Config.toolbarConfig
    })

    return {
        editor:window[Config.editorName],
        toolbar:window[Config.editorName+'_toolbar'],
        editorName:Config.editorName,
        toolbarName:Config.editorName+'_toolbar',
    };

}