import SwiftUI

struct ResultView: View {
    @Binding var currentScreen: Screen
    @Binding var score: Int
    // @BindingでQuiz画面の値を受け渡せる。他のビューが持っている @State を借りるイメージ
    // この宣言によってResultViewの中でもscoreを読み書きできるようになる
    
    let totalQuestions: Int
    
    var body: some View {
        ZStack {
            VStack {
                Text("雑学 Quiz")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(Color(.white))
                    .padding(.top, 20)
                
                Spacer()
                
                VStack{
                    Text("結果")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundStyle(Color (.white))
                    Text("\(score) / \(totalQuestions) 問正解")
                        .font(.system(size: 28, weight: .medium))
                        .foregroundStyle(Color (.white))
                }
                
                Spacer()
                
                Button{
                    score = 0
                    //currentQuestionIndexはQuizViewの @State なので、QuizViewが再生成されるときにリセットされる
                    currentScreen = .start
                } label: {
                    Text("タイトルへ戻る")
                        .font(.system(size: 18, weight: .bold))
                        .padding(.vertical, 20)
                        .padding(.horizontal, 70)
                        .background(.white)
                        .foregroundStyle(Color(.background))
                        .clipShape(.rect(cornerRadius: 10))
                }
            }
            .padding()
        }
    }
}

#Preview {
    @Previewable @State var currentScreen: Screen = .result
    @Previewable @State var score: Int = 4
    ZStack {
        Color(.background)
            .ignoresSafeArea()
        ResultView(
            currentScreen: $currentScreen,
            score: $score,
            totalQuestions: 5
        )
    }
}
