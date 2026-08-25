import { createPost, CreatePostData, login, sendCode } from '../http/http/Api';
import {AxiosResponse} from '@ohos/axios'

interface CodeResponse {
  data: string
}
interface ApiResponse {
  data: CodeResponse
}
@Entry
@Component
struct LoginPage {
  @StorageLink('currentTabIndex') currentTabIndex:number=0
  @State phone: string ='';
  @State code:string='';
@StorageLink('token') token:string='';

  build() {
      Column() {
        Image($r('app.media.ic_back'))
          .backStyle()
          .alignSelf(ItemAlign.Start)

        Column() {
          Text('欢迎登录')
            .titleStyle(Color.Black)
            .padding({ bottom: 30 })

          Row() {
            Image($r('app.media.ic_phone'))
              .width(20)
              .height(20)
            TextInput({ text: this.phone, placeholder: '请输入手机号' })
              .height(45)
              .width(250)
              .fontColor(Color.Black)
              .type(InputType.Number) // 数字键盘
              .maxLength(11) // 手机号11位
              .onChange((value: string) => {
                this.phone = value
              })
              .caretColor(Color.Black)
          }

          Divider()
            .color(Color.Gray)
            .strokeWidth(2)
            .margin({ right: 0 })


          Row({ space: 3 }) {
            Image($r('app.media.ic_code'))
              .iconStyle()

            TextInput({ text: this.code, placeholder: '请输入验证码' })
              .height(45)
              .width(130)
              .fontColor(Color.Black)
              .type(InputType.Number) // 数字键盘
              .maxLength(6) // 验证码6位
              .onChange((value: string) => {
                this.code = value
              })
              .caretColor(Color.Black)

            Button('获取验证码')
              .type(ButtonType.Normal)
              .fontColor(Color.Black)
              .width(111)
              .backgroundColor(Color.White)
              .borderRadius(10)
              .borderWidth(1)
              .onClick(async ()=>{
                if (!this.phone) {
                  return this.getUIContext().getPromptAction().showToast({
                    message:'请输入账号'
                  })
                }
                const res:AxiosResponse=await sendCode(this.phone)
                this.code=res.data.data
              })
          }

          Divider()
            .color(Color.Gray)
            .strokeWidth(2)
            .margin({ right: 110 })

          Column() {
            Button('立即登录')
              .backgroundColor(Color.Black)
              .borderRadius(4)
              .width(250)
              .type(ButtonType.Normal)
              .onClick(async ()=>{
                if (!this.phone) {
                  return this.getUIContext().getPromptAction().showToast({
                    message:'请输入账号'
                  })
                }
                if (!this.code) {
                  return this.getUIContext().getPromptAction().showToast({
                    message:'请输入验证码'
                  })
                }
                const  res :AxiosResponse=await login(this.phone,this.code)

                this.getUIContext().getPromptAction().showToast({
                  message:'登录成功'
                })
                this.token=res.data.data
                console.log(this.token)

                setTimeout(()=>{
                this.getUIContext().getRouter().pushUrl({url:'pages/Index'})
                },1000)
                if (this.currentTabIndex==0) {
                  //答题页请求
                  console.log('打卡')
                  const  params= this.getUIContext().getRouter().getParams() as CreatePostData

                  await createPost({
                    rightCount:params.rightCount,
                    answeredCount:params.answeredCount,
                    timeUsed:params.timeUsed
                  })
                  this.getUIContext().getPromptAction().showToast(({message:'打卡成功,即将跳转'}))
                  setTimeout(()=>{
                    this.currentTabIndex=1
                  },500)
                }
              })

            Row() {
              Text('登陆即表示已同意')
                .fontColor('#e4e3eb')
                .fontSize(12)
              Text('《用户使用协议》')
                .fontColor('#82cbf6')
                .fontSize(12)
            }
            .padding({ top: 20 })
          }
          .padding({ top: 20 })

        }
        .formStyle()

        Column() {
          Row() {
            Image($r('app.media.ic_logo'))
              .width(40)
              .height(40)
            Text('小鸿速记单词神器')
              .titleStyle('#556a99')
          }

          Text('Developed By Togogo')
            .fontColor('#82cbf6')

        }
        .padding({ top: 90, right: 20 })
      }

    .LocalBgStyles()
  }

  @Styles
  formStyle() {
    .backgroundColor(Color.White)
    .borderRadius(20)
    .padding(30)
    .margin({ top: 123,right:20 })
  }

  @Styles
  iconStyle() {
    .width(20)
    .height(20)
  }

  @Styles
  backStyle() {
    .width(45)
    .height(45)
    .onClick(()=>{
      this.getUIContext().getRouter().back()
    })
  }

  @Styles
  LocalBgStyles() {
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.img_login_bg'))
    .backgroundImageSize({ width: '100%', height: '100%' })
    .padding({top:30,left:30})
  }
}

@Extend(Text)
function titleStyle(TextColor:ResourceColor) {
  .fontSize(30)
  .fontWeight(FontWeight.Bold)
  .fontColor(TextColor)

}
