import { AxiosResponse } from "@ohos/axios";
import { info } from "../http/http/Api";
import { UserInfo } from "../http/model/PostInfo";

@Component

struct MineViews{
  @State userInfo:UserInfo={
    nickName:'',
    avatarUrl:''
  }
  async onTokenChange(){
    let res:AxiosResponse=await info()
    this.userInfo=res.data.data
  }
  @StorageLink('token') token:string='';

 async  aboutToAppear() {
   let res:AxiosResponse=await info()
   this.userInfo=res.data.data
   console.log('userInfo'+JSON.stringify(this.userInfo.avatarUrl))
   console.log('userInfo'+JSON.stringify(this.userInfo.nickName))
  }

  // @Builder
  // mineItemBuilder(icon:Resource,title:string,callback:()=>void){
  //   Row(){
  //     Image(icon)
  //       .imageStyle()
  //
  //     Text(title)
  //       .layoutWeight(1)
  //       .margin({left:12})
  //
  //     Image($r('app.media.ic_arrow_right'))
  //       .imageStyle()
  //       .onClick(()=>{})
  //   }
  //   .width('100%')
  //   .padding({top:16, bottom:16})
  //
  // }

  build() {
    Column(){

      Column(){
        Image(this.token?this.userInfo.avatarUrl:$r('app.media.img_avatar'))
          .width(70)
          .height(70)
          .borderRadius(40)
          .onClick(()=>{
            if (!this.token) {
              this.getUIContext().getRouter().pushUrl({url:'pages/LoginPage'})

            }
          })
        Text(this.token?this.userInfo.nickName:'请登录后查看')
          .fontSize(22)
          .fontWeight(FontWeight.Medium)
      }
      .width('100%')
      .padding({top:60, bottom:50})
      .backgroundImageSize(ImageSize.Cover)
      .justifyContent(FlexAlign.Center)
      .backgroundImage(this.token?this.userInfo.avatarUrl:$r('app.media.img_avatar'))
     .backgroundImageSize({height:'100%',width:'100%'})
      .backgroundBlurStyle(BlurStyle.Regular)

      Column({space:30}){
        List({space:20}){
          ListItem(){
            Row(){
              Image($r('app.media.ic_mine_card'))
                .imageStyle()

              Text('打卡记录')
                .layoutWeight(1)
                .margin({left:12})
              Image($r('app.media.ic_arrow_right'))
                .imageStyle()
               .onClick(()=>{
                 this.getUIContext().getRouter().pushUrl({url:'pages/GetPostPage'})
               })
            }

            .width('100%')
            .padding({top:16, bottom:16})

          }
          ListItem(){
            Row(){
              Image($r('app.media.ic_mine_update'))
                .imageStyle()

              Text('检查更新')
                .layoutWeight(1)
                .margin({left:12})
              Image($r('app.media.ic_arrow_right'))
                .imageStyle()
            }
            .width('100%')
            .padding({top:16, bottom:16})
          }

          ListItem(){
            Row(){
              Image($r('app.media.ic_mine_about'))
                .imageStyle()

              Text('关于')
                .layoutWeight(1)
                .margin({left:12})

              Image($r('app.media.ic_arrow_right'))
                .imageStyle()
            }
            .width('100%')
            .padding({top:16, bottom:16})
          }
        }
        .divider({
          strokeWidth:1,
          color:'#E8E8E8',
          startMargin:0,
          endMargin:0
        })
        // 退出登录按钮
        Button('退出登录', {stateEffect:true})
          .width('100%')
          .height(48)
          .borderRadius(24)
          .backgroundColor('#cccccc')
          .fontSize(18)
          .margin({top:120})
          .onClick(()=>{
            this.token=''
            this.onTokenChange()
            this.userInfo={nickName:'',avatarUrl:''}
            this.getUIContext().getRouter().pushUrl({url:'pages/LoginPage'})
          })
      }

      .width('100%')
      .padding({left:24, right:24, top:10, bottom:30})
      .backgroundColor(Color.White)
      .borderRadius({topLeft:24, topRight:24})
      .margin({top:-8})

      Blank()

    }
    .width('100%')
    .height('100%')
  }

  // maskPhone(str: string): string {
  //   if (str.length <= 7) {
  //     return str; // 长度不够就不遮掩
  //   }
  //   const prefix = str.substring(0, 3);       // 前3位
  //   const suffix = str.substring(str.length - 4); // 后4位
  //   const middle = '*'.repeat(str.length - 7);    // 中间用*填充
  //   return prefix + middle + suffix;
  // }

  @Styles
  imageStyle() {
    .width(20)
    .height(20)
  }
}



export  {MineViews}