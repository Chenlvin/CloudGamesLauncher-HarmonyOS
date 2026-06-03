import { webview } from "@kit.ArkWeb"
import { EMPTY_WEB_PAGE_PARAM, WebPageParam } from "../model/Param"
import { HdsNavDestination } from "@hms.hds.hdsBaseComponent"
import { AppUtil, DialogUtil } from "@pura/harmony-utils"
import BgTaskUtils from "../utils/BgTaskUtils"
import { common, Want } from "@kit.AbilityKit"

@Entry
@ComponentV2
export struct WebPage {
  @Consumer('pageInfos') pageInfos: NavPathStack = new NavPathStack()
  @Param param: WebPageParam = EMPTY_WEB_PAGE_PARAM

  controller: webview.WebviewController = new webview.WebviewController()
  userAgent: string = 'Mozilla/5.0 (Linux; Android 12; HarmonyOS) AppleWebKit/537.36 Chrome/114 Mobile Safari/537.36'

  backPressAction = (): boolean => {
    if(this.param.isSecond) {
      this.pageInfos.pop()
      return true
    }
    DialogUtil.showDialog({
      title: '确认返回操作',
      message: '',
      buttons: [
        {
          value: '返回上一级',
          action: () => { this.controller.backward() }
        },
        {
          value: '退出云游戏',
          fontColor: Color.Red,
          action: () => {
            DialogUtil.showPrimaryDialog({
              title: '确认',
              message: '退出当前云游戏？',
              primaryButton: '取消',
              secondaryButton: {
                value: '退出',
                fontColor: Color.Red,
                action: () => {
                  this.pageInfos.pop()
                }
              }
            })
          }
        },
        {
          value: '取消',
          action: () => {},
          fontColor: $r('app.color.reverse')
        }]
    })
    return true
  }

  aboutToAppear(): void {
    if(!this.param.isSecond)
      BgTaskUtils.start()
  }

  aboutToDisappear(): void {
    if(!this.param.isSecond)
      BgTaskUtils.stop()
  }

  private openExternalApp(url: string): void {
    let context = AppUtil.getContext() as common.UIAbilityContext
    let want: Want = {
      action: 'ohos.want.action.viewData',
      uri: url
    }
    context.startAbility(want).catch((err: BusinessError) => {
      console.error(`openExternalApp failed, code=${err.code}, message=${err.message}`)
    })
  }

  private shouldOpenExternalApp(url: string): boolean {
    return url.startsWith('weixin://') ||
      url.startsWith('mqq://') ||
      url.startsWith('wtloginmqq://') ||
      url.startsWith('mqqapi://') ||
      url.startsWith('mqqopensdkapi://') ||
      url.startsWith('alipays://') ||
      url.startsWith('tel:') ||
      url.startsWith('sms:') ||
      url.startsWith('mailto:')
  }

  private isPaymentUrl(url: string): boolean {
    const paymentPatterns = [
      'wx.tenpay.com',
      'mclient.alipay.com'
    ]
    return paymentPatterns.some(p => url.includes(p))
  }

  build() {
    HdsNavDestination() {
      Column() {
        Web({
          src: this.param.url,
          controller: this.controller
        })
          .width('100%')
          .height('100%')
          .domStorageAccess(true)
          .allowWindowOpenMethod(true)
          .horizontalScrollBarAccess(true)
          .verticalScrollBarAccess(true)
          .fileAccess(true)
          .domStorageAccess(true)
          .javaScriptAccess(true)
          .imageAccess(true)
          .onlineImageAccess(true)
          .onControllerAttached(() => {
            this.controller.setCustomUserAgent(this.userAgent)
          })
          .onLoadIntercept((event) => {
            let url = event.data.getRequestUrl()
            if (this.shouldOpenExternalApp(url)) {
              this.openExternalApp(url)
              return true
            }
            if (this.isPaymentUrl(url)) {
              this.openExternalApp(url)
              return true
            }
            return false
          })

      }
    }
    .hideTitleBar(true)
    .onBackPressed(this.backPressAction)
  }
}