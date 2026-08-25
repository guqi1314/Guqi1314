import { AnswerStatus } from "../http/enums/AnswerStatus"
import { OptionStatus } from "../http/enums/OptionStatus"


@Component
export struct OptionButtonItem{
  option:string=''
  answer:string=''
//选择状态(默认/正确/错误)
@State optionState:OptionStatus=OptionStatus.Default
  @Prop selectedOption:string
  @Prop @Watch('onAnswerStatusChange') answerStatus:AnswerStatus

  onAnswerStatusChange(){
    if (this.option==this.answer) {
      this.optionState=OptionStatus.Right
    }else {
      if (this.option==this.selectedOption) {
        this.optionState=OptionStatus.Wrong
      }else {
        this.optionState=OptionStatus.Default
      }
    }
    }

    getBackcolor() {
      switch (this.optionState){
        case OptionStatus.Right:
          return '#1DBF7B'
        case OptionStatus.Wrong:
          return '#FA635F'
        default:
          return Color.White
      }
    }

  build() {
    Stack(){
      Button(this.option)
        .ButtonStyle({
          bg:this.getBackcolor(),
          font:this.optionState==OptionStatus.Default?Color.Black:Color.White})
      if (this.optionState==OptionStatus.Right){
        Image($r('app.media.ic_right'))
          .width(22)
          .height(22)
          .offset({x:10})
      }
      else if (this.optionState==OptionStatus.Wrong) {
        Image($r('app.media.ic_wrong'))
          .width(22)
          .height(22)
          .offset({x:10})
      }
    }
    .alignContent(Alignment.Start)
    }

}

@Extend(Button)
function ButtonStyle(color:OptionButtonClass) {
  .height(50)
  .type(ButtonType.Normal)
  .fontColor(color.font)
  .backgroundColor(color.bg)
  .borderWidth(0)
  .width(240)
  .borderRadius(8)
}
interface OptionButtonClass{
  bg:ResourceColor,
  font:ResourceColor,
}