import { BookDetailCard } from '../component/BookDetailCard';
import BookModel from '../model/BookModel';
import { HapticService } from '../utils/HapticService';
import { promptAction } from '@kit.ArkUI';

@Builder
export function BookDetailPageBuilder() {
  BookDetailPage()
}

@Entry
@Component
struct BookDetailPage {
  scroller: Scroller = new Scroller()
  @Consume('mainStack') pathStack: NavPathStack
  @State book: BookModel = {
    title: '',
    pageCount: 0,
    image: '',
    description: '',
    categories: []
  }

  aboutToAppear(): void {
    // get the parameters
    this.book = this.pathStack.getParamByName('BookDetailPage')[0] as BookModel
  }

  private startTimer() {
    HapticService.triggerFeedback();
    promptAction.showToast({
      message: $r('app.string.reading_timer_started'),
      duration: 2000
    });

    // For demo purposes, we'll use a 15-second timer instead of 15 mins
    // to align with the "15 mins" message while keeping it short for demo.
    setTimeout(() => {
      HapticService.triggerGoalAlert();
      promptAction.showDialog({
        title: $r('app.string.reading_goal_reached'),
        buttons: [{ text: 'OK', color: '#000000' }]
      });
    }, 10000);
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        Column() {
          BookDetailCard({
            image: this.book.image,
            title: this.book.title,
            description: this.book.description
          })
        }

        Button($r('app.string.start_reading'))
          .backgroundColor($r('app.color.blue'))
          .width('80%')
          .height(30)
          .margin({ bottom: 10 })
          .onClick(() => {
            this.startTimer();
          })
      }
      .width('100%')
      .height('100%')
    }
    .hideBackButton(true)
  }
}
