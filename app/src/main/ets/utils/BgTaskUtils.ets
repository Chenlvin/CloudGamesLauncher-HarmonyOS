import { WantAgent, wantAgent } from '@kit.AbilityKit';
import { BUNDLE_NAME } from 'app/BuildProfile';
import { backgroundTaskManager } from '@kit.BackgroundTasksKit';
import { AppUtil } from '@pura/harmony-utils';

class BgTaskUtils {
  start() {
    let wantAgentInfo: wantAgent.WantAgentInfo = {
      wants: [
        {
          bundleName: BUNDLE_NAME,
          abilityName: "AppAbility"
        }
      ],
      actionType: wantAgent.OperationType.START_ABILITY,
      requestCode: 0,
      actionFlags: [wantAgent.WantAgentFlags.UPDATE_PRESENT_FLAG]
    };

    wantAgent.getWantAgent(wantAgentInfo).then((wantAgentObj: WantAgent) => {
      let bgModes = ["audioPlayback"]
      backgroundTaskManager.startBackgroundRunning(
        AppUtil.getContext(),
        bgModes,
        wantAgentObj
      )
        .catch((err: BusinessError) => {
        })
    })
  }

  stop() {
    backgroundTaskManager.stopBackgroundRunning(AppUtil.getContext()).then(() => {
    }).catch((err: BusinessError) => {
      // LogUtil.error(TAG, `结束长时任务 Stop Background Running 失败：Code - ${err.code}, Message - ${err.message}`);
    })
  }
}

const bgTaskUtils = new BgTaskUtils()
export default bgTaskUtils as BgTaskUtils