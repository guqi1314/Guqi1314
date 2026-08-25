import { PositionItem } from "../Views/PositionItem"
import { getAllPost } from "../http/http/Api"
import { PostInfo, postObj } from "../models/Position"
import { AxiosResponse } from "@ohos/axios"
import { promptAction } from "@kit.ArkUI"
import { convertMillSecondsTime } from "../utils/DateUtils"

@Entry
@Component
struct getPost {
  @StorageLink('token') @Watch('onTokenChange') token: string = ''
  @State postInfoList: PostInfo[] = []
  @State isLoading: boolean = false
  @State isRefreshing: boolean = false
  page: number = 1
  total: number = 0
  scroller: Scroller = new Scroller()

  // 获取打卡记录（分页）
  async getPostInfoPage() {
    if (this.isLoading) return
    this.isLoading = true
    try {
      let response: AxiosResponse = await getAllPost(this.page, 10)
      console.log('response: ' + JSON.stringify(response))
      response.data.data.records.forEach((post: postObj) => {
        this.postInfoList.push(new PostInfo(post))
      })
      this.total = response.data.data.total
      this.page++
    } catch (e) {
      promptAction.showToast({
        message: '加载失败，请重试',
        duration: 2000
      })
    } finally {
      this.isLoading = false
      this.isRefreshing = false
    }
  }

  // 刷新打卡记录
  async refresh() {
    this.postInfoList = []
    this.page = 1
    this.total = 0
    this.isRefreshing = true
    await this.getPostInfoPage()
  }

  aboutToAppear(): void {
    if (this.token) {
      this.getPostInfoPage()
    }
  }

  onTokenChange() {
    if (this.token) {
      this.getPostInfoPage()
    } else {
      this.postInfoList = []
      this.total = 0
      this.page = 0
    }
  }

  build() {
    Column() {
      // 顶部导航栏
      this.titleBar()

      // 内容区域
      if (this.token) {
        this.listBuilder()
      } else {
        this.unLoginBuilder()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  // 顶部标题栏
  @Builder
  titleBar() {
    Row() {
      Button({ type: ButtonType.Circle }) {
        Image($r('app.media.ic_back'))
          .width(20)
          .height(20)
      }
      .width(36)
      .height(36)
      .backgroundColor(Color.Transparent)
      .onClick(() => {
        this.getUIContext().getRouter().back()
      })

      Text('打卡记录')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)

      // 占位，保持标题居中
      Blank()
        .width(36)
        .height(36)
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor(Color.White)
  }

  // 未登录提示
  @Builder
  unLoginBuilder() {
    Column({ space: 30 }) {
      Image($r('app.media.ic_unLogin_bg'))
        .width(180)
        .height(180)

      Text('未登录暂无打卡记录')
        .fontSize(14)
        .fontColor('#989898')

      Button('去登录')
        .width(120)
        .height(40)
        .fontSize(14)
        .fontColor(Color.White)
        .backgroundColor('#43c6a0')
        .borderRadius(20)
        .onClick(() => {
          this.getUIContext().getRouter().pushUrl({ url: 'pages/LoginPage' })
        })
    }
    .width('100%')
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
  }

  // 打卡记录列表
  //打卡记录列表
  @Builder
  listBuilder() {
    Stack() {
      Refresh({ refreshing: $$this.isRefreshing }) {
        List({ scroller: this.scroller }) {
          ForEach(this.postInfoList, (post: PostInfo) => {
            ListItem() {
              // 直接在这里渲染四个字段，不引入PositionItem
              Column({ space: 10 }) {
                Text(post.createTime)
                  .fontSize(14)
                  .fontColor('#9a9a9a')

                Row({ space: 20 }) {
                  Text(`用时：${convertMillSecondsTime(post.timeUsed)}`)
                  Text(`准确率：${(post.answeredCount == 0 ? 0 : (post.rightCount / post.answeredCount * 100).toFixed())}%`)
                  Text(`个数：${post.answeredCount}`)
                }
                Stack() {
                  Image($r('app.media.ic_history_date'))
                    .width(60)
                    .height(60)
                  Text(post.createTime.substring(8,10))
                    .fontSize(24)
                    .fontColor(Color.Black)
                }
                .width(60)
                .height(60)
                .alignContent(Alignment.Center)

              }
              .width('100%')
              .padding(16)
              .backgroundColor(Color.White)
              .borderRadius(12)
            }
            .margin({
              left: 16,
              right: 16,
              top: 8,
              bottom: 8
            })
          }, (post: PostInfo) => JSON.stringify(post))

          // 底部加载状态
          ListItem() {
            Row() {
              if (this.isLoading) {
                LoadingProgress()
                  .width(24)
                  .height(24)
                Text('加载中...')
                  .fontSize(12)
                  .fontColor('#999999')
                  .margin({ left: 8 })
              } else if (this.postInfoList.length >= this.total && this.total > 0) {
                Text('已经到底了~')
                  .fontSize(12)
                  .fontColor('#999999')
              }
            }
            .width('100%')
            .height(50)
            .justifyContent(FlexAlign.Center)
          }
        }
        .width('100%')
        .height('100%')
        .alignListItem(ListItemAlign.Center)
        .scrollBar(BarState.Off)
        .edgeEffect(EdgeEffect.Spring)
        .onReachEnd(() => {
          if (this.postInfoList.length === 0) return
          if (this.postInfoList.length >= this.total) {
            return
          } else {
            this.getPostInfoPage()
          }
        })
      }
      .onRefreshing(() => {
        this.refresh()
      })

      //悬浮按钮
      Column({ space: 16 }) {
        Button({ type: ButtonType.Circle }) {
          Image($r('app.media.ic_top'))
            .width(16)
            .height(16)
        }
        .width(40)
        .height(40)
        .backgroundColor(Color.Black)
        .opacity(0.5)
        .onClick(() => {
          this.scroller.scrollToIndex(0, true)
        })

        Button({ type: ButtonType.Circle }) {
          Image($r('app.media.ic_refresh'))
            .width(16)
            .height(16)
        }
        .width(40)
        .height(40)
        .backgroundColor(Color.Black)
        .opacity(0.5)
        .onClick(() => {
          this.refresh()
        })
      }
      .offset({ x: -20, y: -50 })
    }
    .width('100%')
    .layoutWeight(1)
    .alignContent(Alignment.BottomEnd)
  }
}