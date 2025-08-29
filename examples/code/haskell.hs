-- comment
{- block comment -}
{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import Data.List (sortBy, foldl')
import qualified Data.Map.Strict as Map
import Control.Monad (forM_, when)

maxCount :: Int
maxCount = 10

data Color = Red | Green | Blue deriving (Show, Eq, Enum)

data Person = Person
  { name :: String
  , age  :: !Int
  } deriving (Show)

newtype Wrapper a = Wrapper { unwrap :: a }

class Speaker a where
  speak :: a -> String

instance Speaker Person where
  speak p = name p ++ " says hello"

square :: Num a => a -> a
square value = value * value

process :: [Int] -> Int
process items = sum . map square . filter even $ items

classify :: Int -> String
classify n
  | n < 0     = "negative"
  | n == 0    = "zero"
  | otherwise = "positive"

main :: IO ()
main = do
  let person = Person { name = "Ada", age = 36 }
      numbers = [1 .. maxCount]
      ratio = 3.14e-2 :: Double
      letter = 'a'
      table = Map.fromList [(1, "one"), (2, "two")]
  putStrLn $ speak person ++ "\n" ++ show (process numbers)
  forM_ numbers $ \n -> when (n > 5) $ print (n, ratio, letter)
  case Map.lookup 1 table of
    Just value -> putStrLn value
    Nothing    -> return ()
  where
    helper x = x `div` 2
