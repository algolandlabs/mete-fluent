emails = { $n ->
    [0] No e-mails
    [one] One e-mail
   *[other] { $n } e-mails
}
-brand = { $case ->
   *[nominative] Firefox
    [genitive] Firefoxa
}
    .gender = masculine
of = Of { -brand(case: "genitive") }
says = { -brand.gender ->
    [masculine] He
   *[other] It
}
kind = { $k ->
    [cat] A cat
   *[other] Something
}
