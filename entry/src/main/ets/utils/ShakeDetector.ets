import { sensor } from '@kit.SensorServiceKit';
import { BusinessError } from '@kit.BasicServicesKit';

export class ShakeDetector {
  private static readonly SHAKE_THRESHOLD = 15;
  private static lastShakeTime = 0;

  static subscribe(onShake: () => void) {
    try {
      sensor.on(sensor.SensorId.ACCELEROMETER, (data: sensor.AccelerometerResponse) => {
        const x = data.x;
        const y = data.y;
        const z = data.z;

        const acceleration = Math.sqrt(x * x + y * y + z * z);
        const currentTime = new Date().getTime();

        if (acceleration > ShakeDetector.SHAKE_THRESHOLD) {
          if (currentTime - ShakeDetector.lastShakeTime > 1000) {
            ShakeDetector.lastShakeTime = currentTime;
            onShake();
          }
        }
      }, { interval: 100000000 }); // 100ms interval
    } catch (err) {
      const error = err as BusinessError;
      console.error(`Failed to subscribe to accelerometer: ${error.message}`);
    }
  }

  static unsubscribe() {
    try {
      sensor.off(sensor.SensorId.ACCELEROMETER);
    } catch (err) {
      const error = err as BusinessError;
      console.error(`Failed to unsubscribe from accelerometer: ${error.message}`);
    }
  }
}
