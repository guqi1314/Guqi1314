
@Entry
@Component
struct First_Page {
  @State flag:boolean=false
  //logo动画
  logoEffect=TransitionEffect.asymmetric(
    TransitionEffect.OPACITY.combine(TransitionEffect.translate({x:-150})),
    TransitionEffect.IDENTITY
  )
    .animation({
      duration:1500,

    })

  //文本动画
textEffect=TransitionEffect.asymmetric(
  TransitionEffect.OPACITY.combine(TransitionEffect.translate({x:150})),
  TransitionEffect.IDENTITY
)
  .animation({
    duration:1500,
  })



  aboutToAppear(): void {
    setTimeout(() => {
     this.getUIContext().getRouter().pushUrl({
        url: 'pages/Index'
      })
    }, 5000)  // 5000毫秒 = 5秒
  }

  build() {
    Column() {
      Image($r('app.media.ic_logo'))
        .width(90)
        .height(90)
        .margin({ top: 100, bottom: 15 })
        .transition(this.logoEffect)
      Text('快速单词记忆神器')
        .fontColor(Color.White)
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .transition(this.textEffect
        )

      Blank()

      Text('welcome')
        .margin({ bottom: 30 })
        .fontColor(Color.White)
    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.img_splash_bg'))
    .backgroundImageSize({ width: '100%', height: '100%' })

  }
}