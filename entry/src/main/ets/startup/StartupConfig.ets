import { StartupConfig, StartupConfigEntry } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { AppStorageV2 } from '@kit.ArkUI';
import { ShareDataStorage } from './../sharedata/ShareData'

export default class MyStartupConfigEntry extends StartupConfigEntry {
  tag = "QtForOpenHarmony";
  domain = 0xFF00;
  onConfig() {
    hilog.info(this.domain, this.tag, `onConfig`);
    const storage = AppStorageV2.connect(ShareDataStorage,'ShareDataStorage',() => new ShareDataStorage())!;
    storage.list = ["libentry.so", "tests/char/libtst_qatomicinteger_char.so"];

    let config: StartupConfig = {
      'timeoutMs': 10000,
      'startupListener': {
        'onCompleted': this.onCompletedCallback
      }
    };
    return config;
  }
  onCompletedCallback(error: BusinessError<void>){
    hilog.info(this.domain, this.tag, `onCompletedCallback`);
      if (error) {
        hilog.error(this.domain, this.tag, 'onCompletedCallback: %{public}d, message: %{public}s', error.code,
          error.message);
      } else {
        hilog.info(this.domain, this.tag, `onCompletedCallback: success.`);
      }
  }
}