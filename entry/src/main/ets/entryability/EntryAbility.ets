import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
import qpa from 'libplugins_platforms_qopenharmony.so'
import { Utils } from './../utils';
import { AppStorageV2 } from '@kit.ArkUI';
import { ShareDataStorage } from './../sharedata/ShareData'
export default class EntryAbility extends UIAbility {
  tag = "QtForOpenHarmony";
  domain = 0xFF00;
  private launchApplication: string = "libentry.so";
  private launchParams = ""
  private outReportFileParam:string = ""
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {

    const storage = AppStorageV2.connect(ShareDataStorage,'ShareDataStorage')! as ShareDataStorage;

    const runTestLib = want.parameters?.runTestLib;
    if (typeof runTestLib === 'string' && runTestLib.length > 0) {
      this.launchApplication = runTestLib;
      hilog.info(this.domain, this.tag, 'launchApplication set from want: %{public}s', this.launchApplication);
    } else {
      if(storage.currentApp.length > 0)
      {
        this.launchApplication = storage.currentApp
        hilog.info(this.domain, this.tag, 'launchApplication set from share data: %{public}s', this.launchApplication);
      } else {
        hilog.info(this.domain, this.tag, 'launchApplication is empty, use default: %{public}s', this.launchApplication);
      }
    }

    storage.currentApp = this.launchApplication;

    let appContext = this.context.getApplicationContext();
    let fileName: string = this.launchApplication.substring(0, this.launchApplication.indexOf('.'));

    this.outReportFileParam = appContext.filesDir + '/'+ fileName +'.xml,xml'
    let dirPath = Utils.getDirFromFilePath(this.outReportFileParam);
    Utils.createDirIfNotExist(dirPath);
    Utils.requestBluetoothPermissionsSync(this);
    super.onCreate(want, launchParam)
  }

  onDestroy(): void {
    hilog.info(this.domain, this.tag, '%{public}s', 'Ability onDestroy');
    qpa.handleDestroyed(this);
  }

  onWindowStageCreate(_windowStage: window.WindowStage): void {
    // Main window is created, set main page for this ability
    hilog.info(this.domain, this.tag, '%{public}s', 'Ability onWindowStageCreate');
    this.launchParamSet();
    qpa.startQtApplication(this);
  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(this.domain, this.tag, '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(this.domain, this.tag, '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(this.domain, this.tag, '%{public}s', 'Ability onBackground');
  }

  newLocalStorage() {
    return new LocalStorage()
  }

  async launchParamSet() {
    let params: string[] = ['-o', this.outReportFileParam, '-o', '-,txt']
    //NOTE：应用启动参数在此处使用params.push添加
    this.launchParams = params.join(' ');
    hilog.info(this.domain, this.tag, '=========%{public}s', this.launchParams);
  }

  /**
   * note：启动模式为singleton/specified才生效
   * @param want
   * @param launchParam
   */
  onNewWant(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    qpa.handleOnNewWant(want, launchParam);
  }
}