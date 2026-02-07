import { AbilityStage, Want } from '@kit.AbilityKit';
import qpa from 'libplugins_platforms_qopenharmony.so'

export default class EntryAbilityStage extends AbilityStage {
  onCreate(): void {
    qpa.attachAbilityStage(this);
  }
}