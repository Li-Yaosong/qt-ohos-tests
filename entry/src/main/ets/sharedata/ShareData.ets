@ObservedV2
export class ShareDataStorage {
  @Trace list: Array<string> = []; // 用类包装基础类型数组
  @Trace currentApp: string = '';
}