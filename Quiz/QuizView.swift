import SwiftUI

struct QuizView: View {
    @Binding var currentScreen: Screen
    @Binding var score: Int
    @Binding var totalQuestions: Int
    
    // ここにクイズの問題と選択肢、正解を定義します
    let quizItems: [QuizItem] = [
        QuizItem(question: "人がくしゃみをするとき、目を閉じてしまう理由は？", options: ["目玉が飛び出ないようにするため", "脳が「今は危険！」と判断するため", "ただの反射で特に理由はない"], correctAnswerIndex: 2),
        QuizItem(question: "次のうち、実際に存在する職業はどれ？", options: ["ぬいぐるみに名前をつける専門家", "アイスクリームの溶け方を研究する人", "ペンギンに話しかける係"], correctAnswerIndex: 1),
        QuizItem(question: "カタツムリの歯の数はどれくらい？", options: ["約100本", "約1000本", "約10000本"], correctAnswerIndex: 2),
        QuizItem(question: "世界で一番「時間が正確」と言われているものは？", options: ["スイスの高級腕時計", "原子時計", "目覚ましに使われるスマホ"], correctAnswerIndex: 1),
        QuizItem(question: "次のうち、実は本当のことはどれ？", options: ["人は一生のうちに平均3回は道でコケる", "バナナは実はベリーの仲間", "左利きの人は右利きより短命"], correctAnswerIndex: 1)
    ]
    
    @State private var currentQuestionIndex = 0
    @State private var isCorrect: Bool = false
    @State private var isShowingFeedback = false
    
    //　このコードを書くと、currentQuestionIndexを更新するたびに自動でcurrentQuestionも更新される
    var currentQuestion: QuizItem {
        quizItems[currentQuestionIndex]
    }
    
    var body: some View {
        ZStack {
            VStack {
                Text("雑学 Quiz")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundStyle(Color(.white))
                    .padding(.top, 20)
                
                Spacer()
                
                // Question Text
                Text(currentQuestion.question)
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(Color(.white))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .frame(minHeight: 100, alignment: .center)
                
                Spacer()
                
                // Feedback Message Area
                Text(isCorrect ? "正解！" : "不正解... 正解は「\(currentQuestion.options[currentQuestion.correctAnswerIndex])」")
                    .font(.headline)
                    .padding(10)
                    .background(.thinMaterial)
                    .foregroundStyle(Color(isCorrect ? .green : .red))
                    .clipShape(.rect(cornerRadius: 10))
                    .opacity(isShowingFeedback ? 1 : 0) //不透明度
                
                Spacer()
                
                // Answer Options
                VStack(spacing: 16){
                    ForEach(0..<currentQuestion.options.count, id: \.self){ index in
                        Button{
                            answerTapped(index) //ボタンを押した時にanswerTappedという関数にindexを渡す
                        } label: {
                            Text(currentQuestion.options[index])
                                .font(.system(size: 18, weight: .bold))
                                .foregroundStyle(Color(.background))
                                .frame(maxWidth: .infinity, minHeight: 70)
                                .background(.white)
                                .clipShape(.rect(cornerRadius: 10))
                        }
                    }
                }
            }
            .padding()
        }
        .onAppear {
            // QuizViewが表示された際に、問題総数をContentViewに伝える
            totalQuestions = quizItems.count
        }
    }
    // ボタンがタップされたときの処理
    
    func answerTapped(_ index: Int){
        isShowingFeedback = true
        
        //正誤判定処理
        if index == currentQuestion.correctAnswerIndex{ //currentQuestion.correctAnswerIndexは正解が何番目かを覚えている数字でindexと比較して同じかどうかみてる
            isCorrect = true
            score += 1
        } else {
            isCorrect = false
        }
        
        //次の問題を表示する処理(2秒経ったら{}の中を実行する)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0){
            isShowingFeedback = false
            
            //まだ問題残ってるかを判定→残ってたら現在の問題番号にプラス。残ってなかったらresult画面に遷移
            if currentQuestionIndex < quizItems.count - 1{
                currentQuestionIndex += 1
                isShowingFeedback = false
            } else {
                //全問終了
                currentScreen = .result
            }
        }
    }
}

// MARK: - Preview
#Preview {
    @Previewable @State var currentScreen: Screen = .quiz
    @Previewable @State var score: Int = 0
    @Previewable @State var totalQuestions: Int = 5
    ZStack {
        Color(.background)
            .ignoresSafeArea()
        QuizView(
            currentScreen: $currentScreen,
            score: $score,
            totalQuestions: $totalQuestions
        )
    }
}

