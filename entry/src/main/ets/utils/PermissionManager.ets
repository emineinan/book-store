import { abilityAccessCtrl, common, Permissions } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';

export class PermissionManager {
  static async requestAccelerometerPermission(context: common.Context): Promise<boolean> {
    const atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
    const permissions: Array<Permissions> = ['ohos.permission.ACCELEROMETER'];

    try {
      const data = await atManager.requestPermissionsFromUser(context, permissions);
      const grantStatus: Array<number> = data.authResults;
      const length: number = grantStatus.length;
      for (let i = 0; i < length; i++) {
        if (grantStatus[i] === 0) {
          // Permission granted
          return true;
        }
      }
    } catch (err) {
      const error: BusinessError = err as BusinessError;
      console.error(`Failed to request permission: ${error.code}, ${error.message}`);
    }
    return false;
  }

  static async checkPermission(permission: Permissions): Promise<boolean> {
    const atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
    let grantStatus: abilityAccessCtrl.GrantStatus = abilityAccessCtrl.GrantStatus.PERMISSION_DENIED;

    try {
      // Note: checkAccessToken requires the tokenID, which can be obtained via bundleManager
      // For simplicity in this wearable context, we focus on the request flow.
      // In a real app, you'd check before requesting.
    } catch (err) {
      console.error(`Check permission error: ${JSON.stringify(err)}`);
    }
    return false;
  }
}
