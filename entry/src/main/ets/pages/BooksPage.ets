import { BookCardComponent } from '../component/BookCardComponent'
import { BookViewModel } from '../viewmodel/BookViewModel';
import BookModel from '../model/BookModel';
import { HapticService } from '../utils/HapticService';

@Builder
export function BooksPageBuilder() {
  BooksPage()
}

@Entry
@Component
struct BooksPage {
  scroller: Scroller = new Scroller()
  @State viewModel: BookViewModel = BookViewModel.instance;
  @Consume('mainStack') pathStack: NavPathStack;

  // get  books when open the page
  aboutToAppear() {
    this.viewModel.fetchBooks(this.getUIContext())
  }

  build() {
    NavDestination() {
      List({ scroller: this.scroller }) {
        ForEach(this.viewModel.allBooks, (book: BookModel, index: number) => {
          ListItem() {
            Column() {
              BookCardComponent({
                image: book.image,
                title: book.title,
                pageCount: book.pageCount,
                categories: book.categories
              }).padding({ bottom: 4 })
                .onClick(() => {
                  this.pathStack.pushPath({
                    name: 'BookDetailPage',
                    param: book
                  })
                })
              Divider().height(2).color(0xCCCCCC).padding({ left: 40, right: 40, bottom: 10 });
            }
          }
        }, (item: BookModel, index: number) => index.toString())
      }
      .width('100%')
      .height('100%')
      .onScrollIndex((start: number) => {
        HapticService.triggerFeedback();
      })
      .onScrollEdge((side: Edge) => {
        HapticService.triggerFeedback();
      })
      .scrollBar(BarState.Auto)
      .padding({ top: 15, bottom: 15 })
    }
    .hideBackButton(true)
  }
}