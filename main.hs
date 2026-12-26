import Fibonacci
import System.Environment
import Data.List

main = do
    (first_arg:_) <- getArgs
    let arg_integer = read first_arg :: Integer
    let fib_ret = fibonacci arg_integer :: [Integer]
    let fib_str = map show fib_ret :: [String]
    putStrLn $ concat $ intersperse " " fib_str
