@Component
struct StateItem{
  @Prop icon:Resource=$r('app.media.ic_count')
  @Prop name:string='个数'
  @Prop fontcolor:Color=Color.White
@BuilderParam statComp:()=>void=TestState;
  build() {
    Row({space:10}){
      Image(this.icon)
        .width(30)
        .height(30)
      Text(this.name)
        .fontSize(14)
        .fontColor(this.fontcolor)
            Blank()

    this.statComp()

    }
    .width('100%')
    .height(30)
  }
}

@Builder
function  TestState():void{
Text('5')
}
interface TestStateItem{
  icon:Resource,
  name:string,
  show:string
}
export {StateItem}