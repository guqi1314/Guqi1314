export function  convertMillSecondsTime(timeUsed:number){
  //时间计算
  const  hours=Math.floor(timeUsed/360000)
  const minutes=Math.floor((timeUsed%360000)/6000)
  const seconds=Math.floor((timeUsed%6000)/100)

  if (hours>0) {
return `${hours}时 ${minutes}分 ${seconds}秒`
  }else if (minutes>0) {
    return `${minutes}分 ${seconds}秒`
  }else {
    return `${seconds}秒`
  }
}
