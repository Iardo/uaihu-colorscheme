-- comment
{- block comment -}
module Main exposing (main, Model, Msg(..))

import Browser
import Html exposing (Html, button, div, text)
import Html.Attributes exposing (class, id)
import Html.Events exposing (onClick)


maxCount : Int
maxCount =
    10


type alias Model =
    { count : Int
    , name : String
    , ratio : Float
    }


type Msg
    = Increment
    | Decrement
    | Set Int


type Status
    = Active
    | Inactive


init : Model
init =
    { count = 0, name = "Ada", ratio = 3.14 }


update : Msg -> Model -> Model
update msg model =
    case msg of
        Increment ->
            { model | count = model.count + 1 }

        Decrement ->
            { model | count = model.count - 1 }

        Set value ->
            { model | count = value }


view : Model -> Html Msg
view model =
    let
        label =
            "Count: " ++ String.fromInt model.count
    in
    div [ class "counter", id "main" ]
        [ button [ onClick Decrement ] [ text "-" ]
        , text label
        , if model.count > maxCount then
            text "big"

          else
            text ('a' |> String.fromChar)
        ]


main : Program () Model Msg
main =
    Browser.sandbox { init = init, update = update, view = view }
