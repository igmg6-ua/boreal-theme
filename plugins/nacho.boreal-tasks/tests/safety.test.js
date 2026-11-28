const test=require('node:test'),assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path');
const {parseTodos}=require('../Model.js');
test('markup-shaped task titles remain literal text',()=>{
 const title='<img src="https://example.invalid/pixel"> & <b>paso</b>';
 assert.equal(parseTodos(JSON.stringify([{title,completed:false}]))[0].title,title);
});
test('malformed task storage cannot break the panel',()=>{
 for(const raw of ['{','{}','null','[1,null,{"title":42}]']) assert.deepEqual(parseTodos(raw),[]);
});
test('pending work stays before completed tasks',()=>assert.deepEqual(parseTodos('[{"title":"done","completed":true},{"title":"next","completed":false}]').map(x=>x.title),['next','done']));
test('all direct task Text sinks explicitly use PlainText',()=>{
 const src=fs.readFileSync(path.join(__dirname,'../Panel.qml'),'utf8');
 const textBlocks=[...src.matchAll(/\bText\s*\{([^{}]*)/g)];
 assert.ok(textBlocks.length>0);
 for(const match of textBlocks)assert.match(match[1],/textFormat:\s*Text\.PlainText/);
});
test('shared task tooltip and bar label render text literally',()=>{
 const toolkit='/usr/share/omarchy/shell/Ui/';
 for(const file of ['PanelToolTip.qml','WidgetButton.qml'])assert.match(fs.readFileSync(toolkit+file,'utf8'),/textFormat:\s*Text\.PlainText/);
});
