## Advent of Code 2026
This winter I am trying to learn `elixir` with AoC 2026!

Happy Holidays!

```
+----------------------------------------------------------------------------+
|   .      *           .      *              .      *            .       *   |
|      *            .      '                    .             '      .       |
|  .           |         .           _.-.   *        .                     . |
|        .   \ | /    *       .    .' .-'       '         |        *         |
|    *      -- * --        .      /  /      .      .    - * -           .    |
|         .   /|\      '      *   |  |        .           |     .          * |
|  '         / o \  .             \  '._          *           .        .     |
|      .    / * + \        .       '._.-'   '          .          .       .  |
|   *      /_  @  _\   .       .        *       .           *              ' |
|       .   /  *  \       '         .        .        '         .    ~       |
|  .       / o   + \         .            .        *         .       ( )   . |
|     '   / *  @  o \    *        '            .         .       .    (  )   |
|   .    /_  o   *  _\       .         .     *      .         '       ( )    |
|  .      /  @   +  \     .     *         .     .    _______________   (_)   |
|     *  / *   o   @ \      '        .        '     /   ~       ~   \  ___   |
|  '    / o  *   +  * \  .     .           .       / ~      ~     ~  \|###|  |
|    . /_  @   *   o  _\     *       '        .   /    ~       ~      \###|  |
|  .    /  +   @   *  \    .                '    /  ~      ~       ~   \##|  |
|   '  / o   *   o   @ \      .     _____   .   / ~     ~       ~    ~  \#|  |
| .   / *  @   +   o  * \   .      |     |     /_________________________\   |
|  . / o   *   @   *   o \    '   _|==*==|_    `* o * o * o * o * o * o *'   |
| ' /_____________________\  .     ( o>o )      |  ___    _____    ___  |    |
|  .  _\/_    |#|    _v_         Y ~=====~ Y    | | | |  | (*) |  | | | |    |
| .  +-++-+   |#|   +-+-+  _v_    \(  o  )/     | |-+-|  |    o|  |-+-| |    |
|  ' |=++=|   |#|   |=+=| +-+-+   (   o   )     | |_|_|  |     |  |_|_| |    |
|____+-++-+__/|#|\__+-+-+_|_|_|__(    o    )____|________|_____|________|____|
| .  ~    .      ~        .   ~  `---------'  ~   .     /  . .  \   .   ~  . |
|   ~  .    ~     .   ~    .     ~     .   ~     .     / .  .  . \   ~   .   |
+------------------*  MERRY CHRISTMAS  *  HAPPY NEW YEAR  *------------------+
```

### Solutions
#### Day 1
Brute force the answer

#### Day 2
The optimal long path is obtained by checking all occurences in the order of `rvbgyo`

#### Day 3
To count the rotated squares, we can iterate over all pair of trees and assume them be to ends of a diagonal of a square and find out if there are trees at the other two corners of the square. This can be done in $O(tree^{2})$ or $O(n^{2}m^{2})$.
