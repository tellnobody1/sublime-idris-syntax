-- SYNTAX TEST "idris.sublime-syntax"

g : Nat -> Nat
g x' = f x' + 2
-- ^^^^^^^^ source.idris - constant.character.idris
--            ^ constant.numeric.integer.idris

single = x'
--        ^^ source.idris - constant.character.idris

primes = x'y' + x''
--        ^^^ source.idris - constant.character.idris
--               ^^ source.idris - constant.character.idris

chars = ['a','b']
--       ^ punctuation.definition.string.begin.idris
--        ^ constant.character.idris
--         ^ punctuation.definition.string.end.idris
--           ^^^ constant.character.idris

ascii = ['\n','\'','\\']
--        ^^ constant.character.escape.ascii.idris
--             ^^ constant.character.escape.ascii.idris
--               ^ punctuation.definition.string.end.idris
--                  ^^ constant.character.escape.ascii.idris

numeric = ['\65','\x41','\o101']
--          ^^^ constant.character.escape.numeric.idris
--                ^^^^ constant.character.escape.numeric.idris
--                       ^^^^^ constant.character.escape.numeric.idris

text = "x' 'a' \n" -- 'b'
--         ^^^ string.quoted.double.idris - constant.character.idris
--             ^^ constant.character.escape.ascii.idris
--                    ^^^ comment.line.double-dash.idris - constant.character.idris

adjacent = f 'a''b'
--           ^^^ constant.character.idris
--             ^ punctuation.definition.string.end.idris
--              ^ punctuation.definition.string.begin.idris
--              ^^^ constant.character.idris

compact = f 1'a' 0xff'b' 2 x'
--          ^ constant.numeric.integer.idris
--           ^^^ constant.character.idris
--               ^^^^ constant.numeric.integer.hexadecimal.idris
--                   ^^^ constant.character.idris
--                         ^^ source.idris - constant.character.idris

primedDigit = x1'a'
--              ^^^ source.idris - constant.character.idris
