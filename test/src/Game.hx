// Test typedef with anonymous structure
typedef Player = { name: String, move: Move }

enum Move {
    Rock;
    Paper;
    Scissors;
}

class Game {
    static function main() {
        var playerA: Player = { name: "Simon", move: Paper };
        var playerB: Player = { name: "Nicolas", move: Rock };
        
        var result = switch [playerA.move, playerB.move] {
            case [Rock, Scissors] | [Paper, Rock] | [Scissors, Paper]:
                playerA.name + " wins!";
            case [Rock, Rock] | [Paper, Paper] | [Scissors, Scissors]:
                "Draw!";
            case _:
                playerB.name + " wins!";
        }
        
        trace(result);
    }
}