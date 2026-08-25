import { StateItem } from "./StateItem"
import {OptionButtonItem} from "./OptionButtonItem"
import {  PracticeState } from "../models/enums"
import { getRandomQuestions, Question } from "../http/model/Question"
import { AnswerStatus } from "../http/enums/AnswerStatus"
import {ResultDialog} from "../Dialog/ResultDialog"
@Component
struct PracticeViews{
//登录状态
  @StorageLink('token') token:string='';
//题目索引
  @State currentIndex:number=0
  //状态切换
  @State starController:boolean=false
  @State PracticeState: PracticeState=PracticeState.Stopped
  //个数选择
  @State totalCount:number=5
  private countRange: string[] = ['5','10','15','20'];

  //数组
  @State questions:Question[]=getRandomQuestions(this.totalCount)

//答题状态
  @State answerState:AnswerStatus=AnswerStatus.Answering
  //存储选择的答案
  @State selectOption:string=''
//回答题目的数量
  @State answerCount:number=0
//回答正确的数量
  @State rightCount:number=0
  //时间
  @State timeUsed:number=0

  //弹窗
  dialogController: CustomDialogController=new CustomDialogController({
    builder:ResultDialog({
      answerCount: this.answerCount,
      rightCount:this.rightCount,
      timeUsed:this.timeUsed,
      resetPractice:()=>{
        this.questions=getRandomQuestions(this.totalCount)
        this.currentIndex=0
        this.answerCount=0
        this.rightCount=0
        this.timeUsed=0
        this.timerController.reset()
        this.answerState=AnswerStatus.Answering
      },
      StartPractice:()=>{
        this.timerController.start()
        this.PracticeState=PracticeState.Running
      }
    }),
    autoCancel:false,
    customStyle:true,

  })

  aboutToAppear(): void {
    console.log('questions'+JSON.stringify((this.questions)))
  }
  //定时器实例
  timerController:TextTimerController =new TextTimerController()
  build() {
Column(){
  //统计部分
 Column({space:20}){
   StateItem({name:'准确率',icon:$r('app.media.ic_accuracy')})
   {
     Text((this.answerCount==0?'0%':(this.rightCount/this.answerCount*100).toFixed()
       +'%'))
       .width(100)
       .textAlign(TextAlign.Center)
   }
   StateItem({name:'进度',icon:$r('app.media.ic_progress')}){
     Progress({value:this.answerCount,total:this.totalCount})
       .width(100)
   }
   StateItem({name:'个数',icon:$r('app.media.ic_count')}){
     Button(`${this.totalCount}`)
       .width(100)
       .backgroundColor('#ecebeb')
       .height(25)
       .fontColor(Color.Black)
       .onClick(()=>{
        this.getUIContext().showTextPickerDialog({
          range:this.countRange,
          value:'',
          selected:this.countRange.indexOf(this.totalCount.toString()),
          onAccept:(res)=>{
            this.totalCount=parseInt(res.value as string)
            this.questions=getRandomQuestions(this.totalCount)
          }
        })
       })
   }
   StateItem({name:'用时',icon:$r('app.media.ic_timer')}){
     TextTimer({controller:this.timerController})
       .onTimer((utc,elapsedTime)=>{
     this.timeUsed=elapsedTime
       })
   }

 }//统计部分
  .ColumnStyle()

  //答题部分
    //答题部分
  Column() {
    Text(this.questions[this.currentIndex].word)
      .WordStyle()
    Text(this.questions[this.currentIndex].sentence)
      .sentenceStyle()
  } //答题部分
  // .ColumnStyle()

  //选项
  Column({space:10}){
ForEach(
  this.questions[this.currentIndex].options
  ,(option:string)=>{
  OptionButtonItem({
    option:option,
    answer:this.questions[this.currentIndex].answer,
    selectedOption:this.selectOption,
    answerStatus:this.answerState
  })
    .onClick(()=>{
      if(this.PracticeState!==PracticeState.Running){
        this.getUIContext().getPromptAction().showToast({
          message:'请点击开始测试'
        })
        return
      }
      //选项判定
      this.selectOption=option
      this.answerState=AnswerStatus.Answered
      this.answerCount++
      //切换下一题
      if (this.currentIndex<this.questions.length-1) {
        setTimeout(()=>{
            if (option==this.questions[this.currentIndex].answer) {
              this.rightCount++
            }

          this.currentIndex++
          this.answerState=AnswerStatus.Answering
          this.selectOption=''
        },500)

      }else if(this.currentIndex==this.questions.length-1){
        //弹窗
        this.dialogController.open()
        //归零
        setTimeout(()=>{
          this.questions=getRandomQuestions(this.totalCount)
          this.currentIndex=0
          this.selectOption=''
          this.answerState=AnswerStatus.Answering
          this.answerCount=0
          this.rightCount=0
          //停止计时器
          this.timerController.pause()
          this.timerController.reset()
          //改变状态
          this.PracticeState=PracticeState.Stopped
        },800)

      }
    })
},
    (option:string)=>this.questions[this.currentIndex].word+option
)}//选项
  // .ColumnStyle()

  //底部按钮
  Row({ space:80 }){
    Button('结束测试')
      .TestButtonStyle({bg:Color.White,font:'#939393', border:Color.Gray})
      .onClick(()=>{
        this.timerController.pause()
        this.timerController.reset()
        this.PracticeState=PracticeState.Stopped
        this.dialogController.open()
        //归零
        this.questions=getRandomQuestions(this.totalCount)
        this.currentIndex=0
        this.selectOption=''
        this.answerState=AnswerStatus.Answering
        this.answerCount=0
        this.rightCount=0
      })
    Button(this.PracticeState==PracticeState.Running?'暂停测试':'开始测试')
      .TestButtonStyle({
        bg:this.PracticeState==PracticeState.Running?Color.Gray:Color.Black,
        font:Color.White,
      border:Color.Gray
      })
      .onClick(()=>{
        this.starController=!this.starController
        if (this.starController==true) {
          this.timerController.start()
          this.PracticeState=PracticeState.Running
        }else {
          this.timerController.pause()
          this.PracticeState=PracticeState.Paused
        }

      })
  }//底部按钮
  .justifyContent(FlexAlign.Center)
}
.PracticeStyle()
  }

  @Styles
  ColumnStyle() {
    //答题部分
    //答题部分
    .width('90%')
    .backgroundColor(Color.White)
    .borderRadius(10)
    .padding(10)
  }
}
export {PracticeViews}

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

@Extend(Text)
function sentenceStyle() {
  .fontSize(14)
  .height(40)
  .fontWeight(FontWeight.Medium)
  .fontColor('#9da4a7')
}

@Extend(Text)
function WordStyle() {
  .fontSize(70)
  .fontWeight(FontWeight.Bold)
}



@Extend(Column)
function  PracticeStyle(){
  .width('100%')
  .height('100%')
  .backgroundImage($r('app.media.img_practice_bg'))
  .backgroundImageSize({width:'100%',height:'100%'})
  .justifyContent(FlexAlign.SpaceEvenly)
}

interface OptionTestButtonClass{
  bg:ResourceColor,
  font:ResourceColor,
  border:ResourceColor,
}