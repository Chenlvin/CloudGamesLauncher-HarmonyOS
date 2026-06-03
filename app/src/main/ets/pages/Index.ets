import { HdsNavigation, HdsNavigationTitleMode } from '@hms.hds.hdsBaseComponent'
import { AboutDialog } from '../components/AboutDialog'
import { Constants } from '../constants/Constants'
import { Dimens } from '../constants/Dimens'
import { Radius } from '../constants/Radius'
import { CloudGameInfo } from '../model/CloudGameInfo'
import { PageMap } from '../model/PageMap'
import { WebPageParam } from '../model/Param'

@Entry
@ComponentV2
struct Index {
  @Provider('pageInfos') pageInfos: NavPathStack = new NavPathStack()
  dialogController: CustomDialogController = new CustomDialogController({
    builder: AboutDialog(),
    autoCancel: true,
    alignment: DialogAlignment.Center,
    backgroundBlurStyle: BlurStyle.Regular,
    cornerRadius: Radius.CARD
  })
  private games: CloudGameInfo[] = [
    {
      name: '云·原神',
      url: 'https://ys.mihoyo.com/cloud/#/',
      icon: $r('app.media.game_genshin')
    },
    {
      name: '云·星穹铁道',
      url: 'https://sr.mihoyo.com/cloud/#/',
      icon: $r('app.media.game_starrail')
    },
    {
      name: '云·鸣潮',
      url: 'https://mc.kurogames.com/cloud/index.html#/',
      icon: $r('app.media.game_wutheringwaves')
    }
  ]

  build() {
    HdsNavigation(this.pageInfos) {
      Grid() {
        ForEach(this.games, (item: CloudGameInfo) => {
          GridItem() {
            Button() {
              Column({ space: 8 }) {
                Image(item.icon)
                  .width(64)
                  .height(64)
                  .borderRadius(16)

                Text(item.name)
                  .fontSize(Dimens.TEXT_MD)
                  .fontWeight(FontWeight.Medium)
                  .maxLines(1)
                  .fontColor($r('app.color.reverse'))
              }
              .width('100%')
              .padding(16)
              .justifyContent(FlexAlign.Center)
            }
            .type(ButtonType.Normal)
            .borderRadius(Radius.CARD)
            .backgroundColor($r('app.color.main'))
            .shadow({
              radius: 12,
              color: '#15000000',
              offsetX: 0,
              offsetY: 2
            })
            .clickEffect({ scale: 0.9, level: ClickEffectLevel.LIGHT })
            .onClick(() => {
              // 跳转
              const param: WebPageParam = { title: item.name, url: item.url, isSecond: false }
              this.pageInfos.pushPathByName(Constants.WEB_PAGE_NAME, param)
            })
          }
        })
        GridItem() {
          Text('关于应用').fontColor(Color.Gray).fontSize(Dimens.TEXT_MD)
            .onClick(() => {
              this.dialogController.open()
            })
        }
        .columnStart(0).columnEnd(1)
      }
      .contentStartOffset(Dimens.TITLE_BAR_HEIGHT)
      .columnsTemplate('1fr 1fr')
      .columnsGap(12)
      .rowsGap(12)
      .padding({ left: Dimens.PADDING_XL, right: Dimens.PADDING_XL, top: Dimens.PADDING_SM, bottom: Dimens.PADDING_MD })
      .width('100%')
      .height('100%')
    }
    .backgroundColor($r('app.color.background'))
    .navDestination(PageMap)
    .mode(NavigationMode.Stack)
    .width('100%')
    .height('100%')
    .titleMode(HdsNavigationTitleMode.MINI)
    .hideBackButton(true)
    .titleBar({
      content: {
        title: {
          mainTitle: '云游戏',
          subTitle: `Version ${Constants.VERSION}`
        }
      }
    })
  }
}