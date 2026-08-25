export  interface postObj{
  id: number,
  postText: string,
  rightCount: number,
  answeredCount: number,
  timeUsed: number,
  createTime: string,
  likeCount: number,
  nickname: string,
  avatarUrl: string,
  isLike: boolean
}
@Observed export class  PostInfo{
  id: number;
  postText: string;
  rightCount: number;
  answeredCount: number;
  timeUsed: number;
  createTime: string;
  likeCount: number;
  nickname: string;
  avatarUrl: string;
  isLike: boolean;

  constructor(obj:postObj) {
    this.id = obj.id;
    this.postText = obj.postText;
    this.rightCount = obj.rightCount;
    this.answeredCount = obj.answeredCount;
    this.timeUsed = obj.timeUsed;
    this.createTime = obj.createTime;
    this.likeCount = obj.likeCount;
    this.nickname = obj.nickname;
    this.avatarUrl = obj.avatarUrl;
    this.isLike = obj.isLike;
  }
}
//获取所有帖子
export interface GetAllRes{
  page: number,
  size:number,
  total:number,
  records:postObj[]
}
//获取所有帖子参数
export interface GetAllParams{
  page: number,
  size:number,
 // data:string,
}
