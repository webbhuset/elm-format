module StructuralVariants exposing (Failure, Loading, Pair, Success, describe, state)

import Dict exposing (Dict)
import Tags


type tag Loading
type tag Success value
type tag Failure error



-- Tags that belong to another group


type tag Waiting
type tag Ready


{-| A tag with documentation stands alone.
-}
type tag Pair first second


type tag Single


type alias Status =
    [ Loading, Success Int, Failure String ]


type alias Nested =
    [ Success (Maybe Int), Failure (Dict String (List Int)), Pair Int (Int -> String) ]


type alias Qualified r =
    [ r | Tags.Pending, Pair { a : Int } ( Int, String ) ]


type alias Empty =
    []


type alias Multiline r =
    [ r
        | Loading
        , Success Int
        , Failure String
    ]


type alias MultilineClosed =
    [ Loading
    , Success Int

    -- the last one
    , Failure String
    ]


state : Int -> [ r | Loading, Success Int ]
state n =
    if n > 0 then
        Success n

    else
        Loading


describe : [ Loading, Success Int ] -> String
describe s =
    case s of
        Loading ->
            "loading"

        Success n ->
            "got " ++ String.fromInt n


widened : [ r | Failure String ] -> List [ r | Failure String ] -> List [ r | Failure String ]
widened first rest =
    first :: rest
