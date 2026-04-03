import { vibrator } from '@kit.SensorServiceKit';
import { BusinessError } from '@kit.BasicServicesKit';

export class HapticService {
  /**
   * Starts a short vibration for tactile feedback.
   */
  static triggerFeedback() {
    try {
      vibrator.startVibration({
        type: 'preset',
        effectId: 'haptic.feedback.soft',
        count: 1
      }, {
        usage: 'unknown'
      }, (error: BusinessError) => {
        if (error) {
          console.error(`Failed to trigger vibration: ${error.message}`);
        }
      });
    } catch (err) {
      console.error(`Haptic feedback error: ${JSON.stringify(err)}`);
    }
  }

  /**
   * Starts a "heartbeat" style vibration for goal alerts.
   */
  static triggerGoalAlert() {
    try {
      vibrator.startVibration({
        type: 'preset',
        effectId: 'haptic.alarm.heavy',
        count: 3
      }, {
        usage: 'alarm'
      }, (error: BusinessError) => {
        if (error) {
          console.error(`Failed to trigger goal alert: ${error.message}`);
        }
      });
    } catch (err) {
      console.error(`Haptic goal error: ${JSON.stringify(err)}`);
    }
  }
}
