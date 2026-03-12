import fs from '@ohos.file.fs'
import { UIAbility } from '@kit.AbilityKit';
import { abilityAccessCtrl, Context, PermissionRequestResult, common, Permissions } from '@kit.AbilityKit';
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

  static async requestBluetoothPermissionsSync(ability: UIAbility): Promise<PermissionRequestResult | null> {
    try {
      let atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
      let context: Context = ability.context as common.UIAbilityContext;
      let permissions: Array<Permissions> = [
        'ohos.permission.ACCESS_BLUETOOTH',
        'ohos.permission.USE_BLUETOOTH',
        'ohos.permission.DISCOVER_BLUETOOTH'
      ];

      // 使用 await 等待异步结果
      const data: PermissionRequestResult = await atManager.requestPermissionsFromUser(context, permissions);

      console.info(`requestPermissionsFromUser success, result: ${data}`);
      console.info('data permissions: ' + data.permissions);
      console.info('data authResults: ' + data.authResults);
      console.info('data dialogShownResults: ' + data.dialogShownResults);

      return data;
    } catch (err) {
      const error = err as BusinessError;
      console.error(`requestPermissionsFromUser fail, code: ${error.code}, message: ${error.message}`);
      return null;
    }
  }
}