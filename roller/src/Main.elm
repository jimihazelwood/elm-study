module Main exposing (Model, Msg(..), init, main, subscriptions, update, view, viewVis)

import Array
import Browser
import Html exposing (..)
import Html.Events exposing (..)
import Random
import Svg exposing (..)
import Svg.Attributes exposing (..)



-- MAIN


main =
    Browser.element
        { init = init
        , update = update
        , subscriptions = subscriptions
        , view = view
        }



-- MODEL


type alias Model =
    { dieFace : Int
    }


init : () -> ( Model, Cmd Msg )
init _ =
    ( Model 1
    , Cmd.none
    )



-- UPDATE


type Msg
    = Roll
    | NewFace Int


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        Roll ->
            ( model
            , Random.generate NewFace (Random.int 1 6)
            )

        NewFace newFace ->
            ( Model newFace
            , Cmd.none
            )



-- SUBSCRIPTIONS


subscriptions : Model -> Sub Msg
subscriptions model =
    Sub.none



-- VIEW


diceDotIndices : Array.Array (List Int)
diceDotIndices =
    Array.fromList
        [ []
        , [ 4 ]
        , [ 0, 8 ]
        , [ 0, 4, 8 ]
        , [ 0, 2, 6, 8 ]
        , [ 0, 2, 4, 6, 8 ]
        , [ 0, 2, 3, 5, 6, 8 ]
        ]


diceDot : Int -> Html Msg
diceDot number =
    circle
        [ cx (String.fromInt (modBy 3 number * 50 + 50))
        , cy (String.fromInt (number // 3 * 50 + 50))
        , r "20"
        , fill "white"
        ]
        []


viewVis : Model -> Html Msg
viewVis model =
    svg
        [ width "200"
        , height "200"
        , viewBox "0 0 200 200"
        ]
        ([ rect
            [ x "0"
            , y "0"
            , width "200"
            , height "200"
            , rx "20"
            , ry "20"
            , fill "red"
            ]
            []
         ]
            ++ List.map diceDot (Maybe.withDefault [] (Array.get model.dieFace diceDotIndices))
        )


view : Model -> Html Msg
view model =
    div []
        [ viewVis model
        , button [ onClick Roll ] [ Html.text "Roll" ]
        ]
