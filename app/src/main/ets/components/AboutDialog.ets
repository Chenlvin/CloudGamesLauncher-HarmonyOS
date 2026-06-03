import { Dimens } from '../constants/Dimens'

@CustomDialog
export struct AboutDialog {
  controller: CustomDialogController

  build() {
    Column({ space: Dimens.PADDING_MD }) {
      Text('关于应用')
        .fontSize(Dimens.TEXT_TITLE)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.reverse'))

      Text('CloudGamesLauncher\nBy Chenlvin').textStyle()

      Text('https://github.com/Chenlvin/CloudGamesLauncher-HarmonyOS').textStyle()

      // Button('确定')
      //   .onClick(() => {
      //     this.controller.close()
      //   })
      //   .margin({ top: 10, bottom: 20 })
    }
    .width('80%')
    .borderRadius(10)
    .padding(Dimens.PADDING_MD)
  }
}

@Extend(Text) function textStyle() {
  .fontColor($r('app.color.reverse'))
  .fontSize(Dimens.TEXT_MD)
  .textAlign(TextAlign.Center)
}