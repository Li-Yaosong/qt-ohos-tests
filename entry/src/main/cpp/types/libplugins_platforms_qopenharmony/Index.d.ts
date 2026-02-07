import { AbilityConstant, UIAbility, AbilityStage, Want } from '@kit.AbilityKit';

export const startQtApplication: (ability : UIAbility) => void;

export const handleDestroyed: (ability : UIAbility) => void;

export const attachAbilityStage: (stage : AbilityStage) => void;

export const handleOnNewWant: (want: Want, launchParam: AbilityConstant.LaunchParam) => void;

