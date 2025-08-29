-- comment
{- block comment -}
-- | Doc comment
module Main where

import Prelude

import Data.Array (filter, foldl, (..))
import Data.Maybe (Maybe(..), fromMaybe)
import Effect (Effect)
import Effect.Console (log)
import Data.Map as Map

maxCount :: Int
maxCount = 10

data Color
  = Red
  | Green
  | Custom Int Int Int

derive instance eqColor :: Eq Color

newtype Wrapper a = Wrapper a

type Person =
  { name :: String
  , age :: Int
  , nickname :: Maybe String
  }

class Speaker a where
  speak :: a -> String

instance speakerPerson :: Speaker Person where
  speak person = person.name <> " says hello " <> show (person.age + 1)

foreign import debounce :: forall a. (a -> Effect Unit) -> Effect Unit

square :: forall a. Semiring a => a -> a
square value = value * value

classify :: Int -> String
classify n
  | n < 0 = "negative"
  | n == 0 = "zero"
  | otherwise = "positive"

process :: Array Int -> Int
process items = foldl (+) 0 $ map square $ filter even items
  where
  even n = n `mod` 2 == 0

main :: Effect Unit
main = do
  let
    person = { name: "Ada", age: 36, nickname: Just "A" }
    numbers = 1 .. maxCount
    ratio = 3.14e-2
    letter = 'a'
    text = "double \"quoted\"\n"
    raw = """triple "quoted" """
    updated = person { age = 37 }
  log $ speak person <> text
  case person.nickname of
    Just nick | nick /= "" -> log nick
    _ -> pure unit
  when (process numbers > 10 && not (person.age < 0)) do
    log (show ratio <> show letter <> raw)
