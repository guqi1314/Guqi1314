import { cancelLike, like } from '../http/http/Api'
import { PostInfo } from '../models/Position'
import {  convertMillSecondsTime } from '../utils/DateUtils'
import { StateItem } from './StateItem'

@Component
 export struct PositionItem {
  @ObjectLink post: PostInfo

  build() {
    Column({space:10}) {
      Row({space:10}) {
        Image(this.post.avatarUrl)
          .width(40)
          .height(40)
          .borderRadius(20)
        Text(this.post.nickname)
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .height(40)

        Blank()

        Text(this.post.createTime)
          .fontSize(14)
          .fontColor('#9a9a9a')
          .fontWeight(FontWeight.Medium)
          //.alignSelf(ItemAlign.End)
          .height(40)
      }
      .width('100%')

      Text(this.post.postText)
        //.fontSize(18)
        //.fontColor(Color.Black)
        .width('100%')

      Row() {
        Column() {
          //用时
          StateItem({ icon: $r('app.media.ic_timer_white'), name: '用时',fontcolor:Color.White }) {
            Text( convertMillSecondsTime(this.post.timeUsed))
              .stateTextStyle()
          }

          //准确率
          StateItem({ icon: $r('app.media.ic_accuracy_white'), name: '准确率' ,fontcolor:Color.White}) {
            Text(
              (this.post.answeredCount == 0 ? 0 : (this.post.rightCount / this.post.answeredCount * 100).toFixed()) +
                '%')
              .stateTextStyle()
          }

          //个数
          StateItem({ icon: $r('app.media.ic_count_white'), name: '个数' ,fontcolor:Color.White}) {
            Text(this.post.answeredCount.toString())
              .stateTextStyle()
          }
        }
        .padding(10)
        .borderRadius(10)
        .layoutWeight(1)
        .backgroundImage($r('app.media.img_post_bg'))
        .backgroundImageSize(ImageSize.Cover)


            Column() {
              Text(this.post.likeCount.toString())
                .fontSize(12)
                .fontWeight(FontWeight.Medium)
                .fontColor(this.post.isLike?'#6fd2b3':Color.Black)

              Image(this.post.isLike? $r('app.media.ic_post_like_selected') :$r('app.media.ic_post_like'))
                .width(25)
                .height(25)
                .onClick(()=>{
                  if (this.post.isLike) {
                    cancelLike(this.post.id)
                    this.post.isLike=false
                    this.post.likeCount--
                  }else {
                    like(this.post.id)
                    this.post.isLike=true
                    this.post.likeCount++

                  }
                })
                // .onClick(() => {
                //   this.post.isLike=!this.post.isLike
                //   this.post.likeCount++
                // })
            }.width(50)
            //.alignSelf(ItemAlign.End)


      }.width('100%')
      .alignItems(VerticalAlign.Bottom)

    }
    .width('90%')
    .padding(10)
    .margin({top:10})
    .borderRadius(10)
    .shadow({ radius: 20, color: '#aaa' })
  }
}

@Extend(Text)
function stateTextStyle() {
  .fontColor(Color.White)
  .fontWeight(FontWeight.Bold)
  .fontSize(14)
}
