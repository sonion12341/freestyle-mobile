import SwiftUI

let sounds: [[String]] = """
night light fight right sight tight bright flight height might write bite kite white
day way play say stay gray pay weigh clay sway spray delay okay
flow go show know glow throw slow pro snow blow grow low though toe
beat heat seat street sweet feet meet fleet treat cheat repeat complete elite
game name fame same flame came aim claim frame blame tame
time rhyme climb crime dime lime prime slime chime sublime
line mine shine sign fine nine design spine vine dine pine
back track stack pack black crack snack attack rack sack
chill skill hill will still thrill drill fill spill grill bill
more floor door score roar pour soar core store shore explore four war
rain brain chain train main lane plane gain pain insane explain reign
year fear clear gear near here cheer steer appear sincere sphere
crown town down brown frown gown drown renown
rock block clock lock knock shock stock sock dock flock
dream team stream beam steam scream gleam theme seem cream
cool rule school fool tool pool drool spool
best rest test chest west quest nest vest pressed blessed guest
boat coat float goat note wrote throat quote vote
made fade shade blade grade trade paid played raid upgrade parade
think drink link pink sink blink wink ink shrink
car star far bar scar jar guitar are
sound ground round found pound bound mound profound surround
king ring sing thing bring wing swing spring string sting
room boom zoom bloom doom gloom broom loom tomb
quick trick stick brick click pick kick thick slick sick
creation dedication elevation foundation imagination generation frustration motivation destination celebration innovation reputation domination revelation sensation
ambition mission position tradition condition competition edition permission ignition intuition recognition demolition
reality mentality fatality brutality vitality originality personality technicality mortality legality
velocity ferocity atrocity monstrosity animosity generosity curiosity luminosity virtuosity pomposity
perfection direction reflection connection collection protection affection rejection resurrection intersection selection
psychology biology ecology apology technology mythology geology ideology anthology chronology
intense immense suspense defense expense dense sense commence pretense condense
glorious victorious notorious laborious meritorious uproarious censorious inglorious
surrender contender defender pretender splendor offender spender tender slender bender
never ever clever sever endeavor whatever forever however whenever
rise wise prize surprise disguise eyes skies despise demise comprise revise arise
proceed succeed exceed stampede concede supersede speed breed greed indeed bleed precede
end friend bend defend transcend extend ascend contend blend attend amend apprehend
trust just must dust robust adjust disgust combust thrust unjust
drive thrive arrive alive survive revive strive five contrive deprive
gold cold bold hold told uphold behold controlled unfold enrolled
burn turn learn earn yearn concern discern stern return adjourn
pride ride side wide guide stride collide divide provide override coincide abide
doubt shout clout scout about devout drought without sprout throughout
great late state weight fate create debate await straight narrate translate
respect effect collect reflect detect connect direct protect neglect inspect correct
success excess stress finesse impress express possess confess obsess compress profess
art heart start smart chart apart part depart impart cart
smoke joke broke spoke provoke evoke invoke cloak folk oak stroke revoke
cash flash crash dash clash splash smash stash rash thrash
free see degree decree guarantee agree plea pedigree jubilee key sea
move prove groove improve approve remove disprove reprove
""".split(separator: "\n").map { $0.split(separator: " ").map(String.init) }

@main
struct FreestyleApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @AppStorage("beats") private var beats = 8
    @State private var word = ""
    @State private var words: [String] = []
    @State private var queue: [Int] = []
    @State private var sound = 0
    @State private var count = 0

    var body: some View {
        VStack(spacing: 24) {
            Stepper("Beats per sound: \(beats)", value: $beats, in: 1...99)
            Spacer()
            Text(word).font(.system(size: 52, weight: .bold)).lineLimit(1).minimumScaleFactor(0.4)
            Text("Beat \(count) of \(beats)").foregroundColor(.secondary)
            Spacer()
            Button(action: next) {
                Text("Next rhyme").font(.title2.bold()).frame(maxWidth: .infinity, minHeight: 90)
            }.buttonStyle(.borderedProminent)
            Button("New sound") { newSound(); next() }
        }
        .padding()
        .onAppear { if count == 0 { newSound(); next() } }
    }

    func newSound() {
        if queue.isEmpty { queue = Array(sounds.indices).shuffled() }
        sound = queue.removeLast()
        words = []
        count = 0
    }

    func next() {
        if count >= beats { newSound() }
        if words.isEmpty {
            words = sounds[sound].shuffled()
            if words.last == word { words.swapAt(0, words.count - 1) }
        }
        word = words.removeLast()
        count += 1
    }
}
