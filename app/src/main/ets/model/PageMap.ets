import { WebPage } from "../pages/WebPage";
import { WebPageParam } from "./Param";
import { Constants } from "../constants/Constants"

@Builder
export function PageMap(name: string, param: Object) {
  if(name === Constants.WEB_PAGE_NAME) {
    WebPage({ param: param as WebPageParam })
  }
}