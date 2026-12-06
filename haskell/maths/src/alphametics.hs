module Main where


allPossibilities = 
-- e.g. [('H', [1, 3, 5])]
type Unfinished = [(Char, [Int])]

data AMExpr t = UnfinishedLit t | Add Expr Expr | Equals Expr Expr
    deriving (Eq, Show)

parseExpr :: String -> AMExpr Unfinished
parseExpr = undefined

evalExpr :: AMExpr Unfinished -> AMExpr Int
evalExpr = undefined