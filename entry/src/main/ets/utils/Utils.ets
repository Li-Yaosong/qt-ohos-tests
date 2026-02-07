import fs from '@ohos.file.fs'
import { BusinessError } from '@kit.BasicServicesKit';
export class Utils {
  /**
   * 从文件路径获取目录
   */
  static getDirFromFilePath(filePath: string): string {
    if (!filePath) {
      return '';
    }

    const index = filePath.lastIndexOf('/');
    if (index === -1) {
      return '';
    }

    return filePath.substring(0, index);
  }

  /**
   * 如果目录不存在则创建
   */
  static createDirIfNotExist(dirPath: string): void {
    try {
      let res = fs.accessSync(dirPath);
      if (res) {
        console.info("file exists");
      } else {
        fs.mkdirSync(dirPath, true);
      }
    } catch (error) {
      let err: BusinessError = error as BusinessError;
      console.error("accessSync failed with error message: " + err.message + ", error code: " + err.code);
    }
  }
}