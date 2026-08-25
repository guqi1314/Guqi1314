
import { StateItem } from '../Views/StateItem'
import { convertMillSecondsTime } from '../utils/DateUtils'
import { createPost } from '../http/http/Api'
import { emitter } from '@kit.BasicServicesKit'

@Builder
function MyResetPractice():void{}

@Builder
function MyStartPractice():void{}

@CustomDialog
export struct ResultDialog {

  answerCount: number = 0
  rightCount: number = 0
  timeUsed: number = 0

  // ✅ 可选：添加回调，通知父组件弹窗操作
  resetPractice: () => void = MyResetPractice;

  StartPractice:()=>void=MyStartPractice;

  controller: CustomDialogController = new CustomDialogController({
    builder: ResultDialog
  })

  @StorageLink('currentTabIndex') currentTabIndex:number=0
  @StorageLink('token') token:string='';
  build() {
    Column() {
      Image($r('app.media.ic_close'))
        .width(25)
        .height(25)
        .alignSelf(ItemAlign.End)
        .margin({ right: 10, top: 10 })
        .onClick(() => {
          this.controller.close()
        })

      Column({ space: 10 }) {
        Image($r('app.media.img_post'))
          .width('100%')
          .borderRadius(10)

        StateItem({ name: '用时', icon: $r('app.media.ic_timer') }) {
          Text(convertMillSecondsTime(this.timeUsed))
        }

        StateItem({ name: '准确率', icon: $r('app.media.ic_accuracy') }) {
          Text(this.answerCount == 0 ? '0%' :
            (this.rightCount / this.answerCount * 100).toFixed() + '%')
        }

        StateItem({ name: '个数', icon: $r('app.media.ic_count') }) {
          Text(this.answerCount.toString())
        }

        Divider()

        Row({ space: 60 }) {
          Button('再来一局')
            .TestButtonStyle({
              bg: Color.White,
              font: Color.Black,
              border: Color.Black
            })
            .onClick(() => {
              this.controller.close()
              this.resetPractice()
              this.StartPractice()
            })

          Button(this.token?'立即打卡':'登录打卡')
            .TestButtonStyle({
              bg: Color.Black,
              font: Color.White,
              border: Color.Black
            })
            .onClick(async ()=>{
              this.controller.close()

              if(this.token){

                await createPost({
                  rightCount:this.rightCount,
                  answeredCount:this.answerCount,
                  timeUsed:this.timeUsed
                })
                 emitter.emit({eventId:1})
                this.getUIContext().getPromptAction().showToast({message:'打卡成功，即将跳转'})
              setTimeout(()=>{
                this.currentTabIndex=1
              },500)
              }else {
                this.getUIContext().getRouter().pushUrl({url:'pages/LoginPage',
                params:{
                  rightCount:this.rightCount,
                  answeredCount:this.answerCount,
                  timeUsed:this.timeUsed
                }})
              }
            })
        }
        .alignItems(VerticalAlign.Center)
      }
      .padding(20)
      .width('80%')
      .backgroundColor(Color.White)
      .borderRadius(15)
    }
  }
}

@Extend(Button)
function TestButtonStyle(color:OptionTestButtonClass) {
  .backgroundColor(color.bg)
  .fontColor(color.font)
  .border({
    width:1,
    color:color.border
  })
  .width(100)
  .height(40)
  .borderWidth(1)
  .type(ButtonType.Capsule)
}
interface OptionTestButtonClass{
  bg:ResourceColor,
  font:ResourceColor,
  border:ResourceColor,
}