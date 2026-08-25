import CircleViews from '../Views/CircleViews'
import {MineViews} from '../Views/MineViews'
import { PracticeViews } from '../Views/PracticeViews'

PersistentStorage.persistProp('currentIndex','')


PersistentStorage.persistProp('token','')
@Entry
@Component
struct Index {
  @StorageLink('currentTabIndex') currentTabIndex:number=0

  @Builder
  barBuilder(index: number, icon: Resource, title: string,
    iconSelected: Resource){
      Column() {
        Image(this.currentTabIndex === index ? iconSelected : icon)
          .width(25)
          .height(25)

        Text(title)
          .fontColor(this.currentTabIndex === index ? '#c1cfb4' : '#a8a7a7')
          .fontSize(12)
    }
  }

  build() {
   Tabs(){
     TabContent(){
        PracticeViews()
     }.tabBar(this.barBuilder(0,$r('app.media.ic_practice'),
       '答题',$r('app.media.ic_practice_selected')))

     TabContent(){
       CircleViews()
     }
       .tabBar(this.barBuilder(1,$r('app.media.ic_circle'),
       '圈子',$r('app.media.ic_circle_selected')))

     TabContent(){
        MineViews()
     }
       .tabBar(this.barBuilder(2,$r('app.media.ic_mine'),
       '我的',$r('app.media.ic_mine_selected')))
   }
   .width('100%')
   .height('100%')
   .vertical(false)
   .backgroundColor(Color.White)
   .barPosition(BarPosition.End)
   .onChange((index)=>{
     this.currentTabIndex=index;
   })
  }
}





