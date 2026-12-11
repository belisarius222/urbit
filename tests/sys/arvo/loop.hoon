/+  *test
|%
::  The empty plan must be skipped. A hurl applies to just one move.
::  Both gifts go Outside, in order, with the first duct frame removed.
::
++  test-loop
  ^-  tang
  =/  eng  le:part
  =/  one=card  [%one 1]
  =/  two=card  [%two 2]
  =/  fir=move  [[//first ~] %hurl [%exit ~] %give %& !>(one)]
  =/  sec=move  [[//second ~] %give %& !>(two)]
  =/  tog=move  [~ %slip %$ %& !>([%verb ~])]
  =/  job=(list plan)
    :~  [[%a ~] ~]
        [[%b ~] fir tog ~]
        [[%c ~] sec ~]
    ==
  =/  pro  loop:eng(run job, lac.fad &)
  =/  out=(list ovum)  [[/first one] [/second two] ~]
  %+  expect-eq
    !>(&)
  !>(=([& out +<+:eng(lac.fad |)] pro))
::
++  test-loop-poke
  ^-  tang
  =/  eng  le:part
  =/  pro  loop:(poke:eng(lac.fad &) //arvo %verb ~)
  %+  expect-eq
    !>(&)
  !>(=([& ~ +<+:eng(lac.fad |)] pro))
::
::  An upgrade must hand off pending plans and effects before dispatch.
::
++  test-loop-reboot
  ^-  tang
  =/  eng  le:part
  =/  job=(list plan)  [[[%a ~] ~] ~]
  =/  out=(list ovum)  [[/a %one 1] [/b %two 2] ~]
  =/  gat  |=(hir=heir |.(hir))
  =/  pro  loop:eng(run job, out out, but `[gat ~ ~])
  %+  expect-eq
    !>(&)
  !>(?:(?=(%& -.pro) | =([arvo [job out ~ ~] +<+:eng] $:p.pro)))
--
