module StructuralVariants exposing (..)


type tag Loading
type tag {- with an argument -} Success value
type {- before tag -} tag Pair first second


x =
    1


type tag AfterDefinition


type alias AfterTag =
    Int


type alias Status =
    [ Loading, Success Int ]


type alias Open r =
    [ r | Loading, Success (List Int) ]


type alias Empty =
    []


type alias Broken =
    [ Loading
    , Success Int
    ]


type alias BrokenOpen r =
    [ r
        | Loading
        , Success Int
    ]
