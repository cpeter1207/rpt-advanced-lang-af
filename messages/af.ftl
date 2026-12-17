no-links =
    .text = GEEN SKAKELS
    .tts = Geen skakels nie
    .morse = GEEN SKAKELS

incoming-text =
    .text = { $source } sê: { $body }
    .tts = { $kind ->
        [node] Nodus { $source } sê: { $body }
       *[callsign] { $source } sê: { $body }
        }
    .morse = { $source } SE { $body }

peer-connected-local =
    .text = { $peer } het verbind
    .tts = { $peer } het verbind
    .morse = { $peer } VERBIND

peer-disconnected-local =
    .text = { $peer } het ontkoppel
    .tts = { $peer } het ontkoppel
    .morse = { $peer } ONTKOPPEL

link-status =
    .text = { $count ->
        [1] SKAKEL { $peer } { $mode ->
            [transceive] SEND EN ONTVANG
            [monitor] LUISTER
           *[local] PLAASLIK
        }
       *[other] { $count } SKAKELS { $peer } { $mode ->
            [transceive] SEND EN ONTVANG
            [monitor] LUISTER
           *[local] PLAASLIK
        }
    }
    .tts = { $count ->
        [1] Skakel { $peer } { $mode ->
            [transceive] send en ontvang
            [monitor] luister
           *[local] plaaslik
        }
       *[other] { $count } skakels. { $peer } { $mode ->
            [transceive] send en ontvang
            [monitor] luister
           *[local] plaaslik
        }
    }
    .morse = { $count ->
        [1] SKAKEL { $peer } { $mode ->
            [transceive] TX RX
            [monitor] LUISTER
           *[local] PLAASLIK
        }
       *[other] { $count } SKAKELS { $peer } { $mode ->
            [transceive] TX RX
            [monitor] LUISTER
           *[local] PLAASLIK
        }
    }

last-keyed-none =
    .text = GEEN VORIGE RADIOSEIN
    .tts = Geen stasie het nog ’n sein gestuur nie
    .morse = GEEN VORIGE TX

last-keyed =
    .text = LAASTE STASIE WAT GESEND HET: { $peer }
    .tts = Laaste stasie wat gesend het: { $peer }
    .morse = LAASTE TX { $peer }

peer-connected-third-party =
    .text = { $first } HET MET { $second } VERBIND
    .tts = { $first } het met { $second } verbind
    .morse = { $first } VERBIND MET { $second }

peer-disconnected-third-party =
    .text = { $first } HET VAN { $second } ONTKOPPEL
    .tts = { $first } het van { $second } ontkoppel
    .morse = { $first } ONTKOPPEL VAN { $second }

day-of-week =
    .text = { $day ->
        [sunday] Sondag
        [monday] Maandag
        [tuesday] Dinsdag
        [wednesday] Woensdag
        [thursday] Donderdag
        [friday] Vrydag
        *[saturday] Saterdag
    }
    .tts = { $day ->
        [sunday] Sondag
        [monday] Maandag
        [tuesday] Dinsdag
        [wednesday] Woensdag
        [thursday] Donderdag
        [friday] Vrydag
        *[saturday] Saterdag
    }
    .morse = { $day ->
        [sunday] SONDAG
        [monday] MAANDAG
        [tuesday] DINSDAG
        [wednesday] WOENSDAG
        [thursday] DONDERDAG
        [friday] VRYDAG
        *[saturday] SATERDAG
    }

greeting-morning =
    .text = Goeiemôre
    .tts = Goeiemôre
    .morse = GOEIEMORE

greeting-afternoon =
    .text = Goeiemiddag
    .tts = Goeiemiddag
    .morse = GOEIEMIDDAG

greeting-evening =
    .text = Goeienaand
    .tts = Goeienaand
    .morse = GOEIENAAND

time-announcement =
    .text = { $greeting_text }. Dit is { $time }.
    .tts = { $greeting_tts }. Dit is { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [twaalf] { $period ->
                [am] middernag
               *[pm] twaalf{ $join }uur{ $join }die middag
            }
           *[other] { $hour }{ $join }uur{ $join }{ $period ->
                [am] voormiddag
               *[pm] namiddag
            }
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }en{ $join }{ $second }{ $join }{ $second_number ->
                [1] sekonde
               *[other] sekondes
            }
           *[no] { "" }
        }{ $join }{ $period ->
            [am] voormiddag
           *[pm] namiddag
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [nul] middernag
           *[other] { $hour }{ $join }uur{ $join }presies
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }en{ $join }{ $second }{ $join }{ $second_number ->
                [1] sekonde
               *[other] sekondes
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = nul{ $join }{ $number ->
        [0] nul
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] nul
        [1] een
        [2] twee
        [3] drie
        [4] vier
        [5] vyf
        [6] ses
        [7] sewe
        [8] agt
        [9] nege
        [10] tien
        [11] elf
        [12] twaalf
        [13] dertien
        [14] veertien
        [15] vyftien
        [16] sestien
        [17] sewentien
        [18] agtien
        [19] negentien
        [20] twintig
        [21] een-en-twintig
        [22] twee-en-twintig
        [23] drie-en-twintig
        [24] vier-en-twintig
        [25] vyf-en-twintig
        [26] ses-en-twintig
        [27] sewe-en-twintig
        [28] agt-en-twintig
        [29] nege-en-twintig
        [30] dertig
        [31] een-en-dertig
        [32] twee-en-dertig
        [33] drie-en-dertig
        [34] vier-en-dertig
        [35] vyf-en-dertig
        [36] ses-en-dertig
        [37] sewe-en-dertig
        [38] agt-en-dertig
        [39] nege-en-dertig
        [40] veertig
        [41] een-en-veertig
        [42] twee-en-veertig
        [43] drie-en-veertig
        [44] vier-en-veertig
        [45] vyf-en-veertig
        [46] ses-en-veertig
        [47] sewe-en-veertig
        [48] agt-en-veertig
        [49] nege-en-veertig
        [50] vyftig
        [51] een-en-vyftig
        [52] twee-en-vyftig
        [53] drie-en-vyftig
        [54] vier-en-vyftig
        [55] vyf-en-vyftig
        [56] ses-en-vyftig
        [57] sewe-en-vyftig
        [58] agt-en-vyftig
        [59] nege-en-vyftig
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = nodus,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Dit is { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatuur: { $temperature }
    .tts = Die temperatuur is { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } nie beskikbaar nie
    .tts = { $label } is nie beskikbaar nie.
    .morse = { $label } NIE BESKIKBAAR NIE

site-query-unavailable =
    .text = Aangevraagde meting ontbreek
    .tts = Die aangevraagde meting is nie beskikbaar nie.
    .morse = METING ONTBREEK

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktief
    .tts = { $label } is aktief.
    .morse = { $label } AKTIEF

site-input-inactive =
    .text = { $label } onaktief
    .tts = { $label } is onaktief.
    .morse = { $label } ONAKTIEF

site-unit-volts =
    .text = volt
    .tts = volt
    .morse = V

site-unit-amps =
    .text = ampère
    .tts = ampère
    .morse = A

site-unit-celsius =
    .text = grade Celsius
    .tts = grade Celsius
    .morse = C

site-unit-watts =
    .text = watt
    .tts = watt
    .morse = W

site-unit-joules =
    .text = joule
    .tts = joule
    .morse = J

site-unit-rpm =
    .text = RPM
    .tts = omwentelings per minuut
    .morse = RPM

site-unit-percent =
    .text = persent
    .tts = persent
    .morse = PERSENT

loop-rejected =
    .text = SKAKEL NA NODUS { $node } GEWEIER: DIT SOU ’N LUS VORM
    .tts = Skakel na { $node } geweier om ’n skakellus te voorkom
    .morse = SKAKEL { $node } GEWEIER WEENS LUS

remote-command-unsupported =
    .text = NODUS { $node } AANVAAR NIE AFSTANDOPDRAGTE NIE
    .tts = { $node } aanvaar nie afstandopdragte nie
    .morse = NODUS { $node } GEEN AFSTANDOPDRAGTE

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] nodus { $node } { $callsign }
       *[node] nodus { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] nodus { $node } { $callsign }
       *[node] nodus { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODUS { $node } { $callsign }
       *[node] NODUS { $node }
    }

priority-group-selected =
    .text = { $group }: NODUS { $peer } VERBIND
    .tts = { $group }. { $peer } het verbind
    .morse = { $group } NODUS { $peer } VERBIND

priority-group-unavailable =
    .text = { $group } NIE BESKIKBAAR NIE
    .tts = { $group } is nie beskikbaar nie
    .morse = { $group } NIE BESKIKBAAR NIE

scheduled-link-change =
    .text = { $direction ->
        [connect] Verbind oor { $time_remaining } met { $target }
       *[disconnect] Ontkoppel oor { $time_remaining } van { $target }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] VERBIND MET { $target } OOR { $time_remaining }
       *[disconnect] ONTKOPPEL VAN { $target } OOR { $time_remaining }
        }

repeater-timed-out =
    .text = Herhaler se uitsaaityd het ná { $duration } verstryk.
    .tts = Herhaler se uitsaaityd het ná { $duration } verstryk.
    .morse = TX TYD VERSTRYK NA { $duration }

repeater-timeout-cleared =
    .text = Herhaler se tydbeperking is teruggestel.
    .tts = Herhaler se tydbeperking is teruggestel.
    .morse = TX TYD TERUGGESTEL

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } maand
           *[other] { $count } maande
            }
        [week] { $count ->
            [one] { $count } week
           *[other] { $count } weke
            }
        [day] { $count ->
            [one] { $count } dag
           *[other] { $count } dae
            }
        [hour] { $count ->
            [one] { $count } uur
           *[other] { $count } uur
            }
        [minute] { $count ->
            [one] { $count } minuut
           *[other] { $count } minute
            }
       *[second] { $count ->
            [one] { $count } sekonde
           *[other] { $count } sekondes
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] U
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } en { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Piekvlak { $peak_dbfs } dBFS. RMS-vlak { $rms_dbfs } dBFS.
    .tts = Piekvlak { $peak_dbfs } dBFS. RMS-vlak { $rms_dbfs } dBFS.
    .morse = PIEK { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = geen syfers nie
    .tts = geen syfers nie
    .morse = GEEN SYFERS
pad-test-overflow =
    .text = te veel syfers
    .tts = te veel syfers
    .morse = TE VEEL SYFERS
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] sterretjie
        [pound] hutsmerk
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STERRETJIE
        [pound] HUTSMERK
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Opdrag op afgeleë radio uitgevoer.
    .morse = AFSTAND OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Afgeleë radio is besig. Probeer weer.
        [stopped] Afgeleë radio is nie beskikbaar nie.
        [stale_source] Opdrag op afgeleë radio gekanselleer.
       *[rejected] Afstandopdrag het misluk. Fout { $code }.
        }
    .morse = REMOTE { $reason ->
        [busy] BESIG
        [stopped] NIE BESKIKBAAR NIE
        [stale_source] GEKANSELLEER
       *[rejected] FOUT { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertz
        [2] milliwatt
        [3] D C S
        [4] desibel
        [5] WPM
        [6] verhouding
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] VERHOUDING
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Ontvangfrekwensie
        [2] Sendfrekwensie
        [3] Modus
        [4] Deurlaatbandwydte
        [5] Ontvang-V F O
        [6] Send-V F O
        [7] Gesplete frekwensies
        [8] Herhalerverskuiwing
        [9] Inkrementele ontvanginstelling
        [10] Inkrementele sendinstelling
        [11] Sendkrag
        [12] Send-C T C S S
        [13] Ontvang-C T C S S
        [14] Send-D C S
        [15] Ontvang-D C S
        [16] C T C S S enkodeer
        [17] C T C S S dekodeer
        [20] Druk om te praat
        [21] Draergolfbespeuring
        [100] Oudioversterking
        [101] Radiofrekwensieversterking
        [102] Mikrofoonversterking
        [103] Ruisonderdrukker
        [104] Kompressie
        [105] Outomatiese versterkingsbeheer
        [106] IF-verskuiwing
        [107] Voorversterker
        [108] Verswakker
        [109] Geraasvermindering
        [110] Keerfilter
        [111] Seinsleutelspoed
        [200] Antenna
        [300] Pulsruisonderdrukker
        [301] Geraasvermindering aan
        [302] Outomatiese keerfilter
        [303] Handmatige keerfilter
        [304] Kompressor aan
        [305] Antennainstemmer aan
        [306] Luister
        [307] Inkrementele ontvanginstelling aan
        [308] Inkrementele sendinstelling aan
        [400] Enkodeerbron
        [401] Dekodeerseinbron
        [402] Dekodeerprogrammeringsbron
        [403] Send-D C S omgekeer
        [404] Ontvang-D C S omgekeer
       *[other] Instelling { $selector }
        }
    .morse = INST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Aangevraagde instellings.
        [applied] Toegepaste instellings.
        [observed] Waargenome instellings.
       *[memory] Geheue-instellings.
        } { $available ->
        [0] Nie beskikbaar nie.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] AANVR
        [applied] TOEG
        [observed] WAARG
       *[memory] GEH
        } { $available ->
        [0] N B
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Ontvang-hertz
        [tx_hz] Send-hertz
        [mode] Modus
        [bandwidth_hz] Deurlaatband-hertz
        [rx_vfo] Ontvang-V F O
        [tx_vfo] Send-V F O
        [split] Gesplete frekwensies aan
        [offset_hz] Verskuiwing in hertz
        [rit_hz] Inkrementele ontvanginstelling in hertz
        [rit_enabled] Inkrementele ontvanginstelling aan
        [xit_hz] Inkrementele sendinstelling in hertz
        [xit_enabled] Inkrementele sendinstelling aan
        [power_mw] Krag in milliwatt
        [channel] Kanaal
        [encode_source] Enkodeerderbron
        [encode_control_source] Enkodeerderbeheerbron
        [encode_enabled] Enkodeerder aan
        [encode_ctcss_tenths_hz] C T C S S-enkodering in hertz
        [encode_dcs_bits] D C S-enkodeerkode
        [encode_inverted] Enkodering omgekeer
        [decode_source] Dekodeerderbron
        [decode_control_source] Dekodeerderbeheerbron
        [decode_enabled] Dekodeerder aan
        [decode_ctcss_tenths_hz] C T C S S-dekodering in hertz
        [decode_dcs_bits] D C S-dekodeerkode
        [decode_inverted] Dekodering omgekeer
        [tx_inhibited] Uitsending geblokkeer
        [receive_permitted] Ontvangs toegelaat
        [serviced_ptt] P T T toegepas
        [running] Skandering aktief
        [paused] Skandering gepouseer
        [list] Skandeerlys
        [activity_hold] Hou by seinaktiwiteit
        [direction] Skandeerrigting
        [priority] Prioriteitsgeheue
        [failed_memory] Geheue het misluk
        [last_error] Laaste skandeerfout
        [deadline_ms] Volgende aksie in millisekondes
        [skipped] Oorgeslane items
        [dwell_ms] Wagtyd in millisekondes
        [resume_delay_ms] Hervatvertraging in millisekondes
       *[memory] Huidige geheue
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODUS
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] VERSK HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] KRAG MW
        [channel] KAN
        [encode_source] ENC BRON
        [encode_control_source] ENC BEH
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC BRON
        [decode_control_source] DEC BEH
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX BLOK
        [receive_permitted] RX OK
        [serviced_ptt] PTT STEL
        [running] SKANDEER
        [paused] POUSE
        [list] LYS
        [activity_hold] HOU
        [direction] RIG
        [priority] PRI
        [failed_memory] GEH FOUT
        [last_error] SKAN FOUT
        [deadline_ms] VOLG MS
        [skipped] OOR
        [dwell_ms] WAG MS
        [resume_delay_ms] HERVAT MS
       *[memory] GEH
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Boonste syband
            [4] Onderste syband
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] Beheerder se D S P
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] Beheerder se D S P
            [2] Ekstern
            [3] Radio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] nie beskikbaar nie
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N B
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Geheue
       *[scans] Skandeerlys
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] GEH
       *[scans] SKANDEER
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, { $selector }. Lees { $read }, skryf { $write }. { $minimum } tot { $maximum } { remote-unit.tts }, { $places } desimale.
    .morse = INST { $selector } L { $read } S { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DES { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Kieser { $selector }, keuse { $value }.
    .morse = INST { $selector } WAARDE { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Geen verdere { $catalog ->
        [capabilities] instellings
        [memories] geheues
       *[scans] skandeerlyste
        } nie.
    .morse = EINDE { $catalog ->
        [capabilities] INST
        [memories] GEH
       *[scans] SKANDEER
        }

dtmf-macro-stopped =
    .text = Opdragmakro gestop
    .tts = Opdragmakro gestop
    .morse = MAKRO GESTOP

phone-authentication =
    .text = { $state ->
        [login] Voer die posbusnommer in, dan die hutsmerk
        [password] Voer die toegangskode in, dan die hutsmerk
        [authenticated] Posbus geverifieer
        [unavailable] Gevraagde handeling nie beskikbaar nie
        [failed] Opdrag het misluk
       *[retry] Aanmelding het misluk. Voer die posbusnommer en hutsmerk in
        }
    .tts = { $state ->
        [login] Voer jou posbusnommer in, dan die hutsmerk
        [password] Voer jou toegangskode in, dan die hutsmerk
        [authenticated] Posbus geverifieer
        [unavailable] Gevraagde handeling nie beskikbaar nie
        [failed] Opdrag het misluk
       *[retry] Aanmelding het misluk. Voer die posbusnommer en hutsmerk in
        }
    .morse = { $state ->
        [login] POSBUS HUTSMERK
        [password] KODE HUTSMERK
        [authenticated] AANMELD OK
        [unavailable] HANDELING NIE BESKIKBAAR NIE
        [failed] OPDRAG MISLUK
       *[retry] AANMELD MISLUK POSBUS HUTSMERK
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Gevraagde handeling nie beskikbaar nie
        [muted] Gedemp
        [unmuted] Klank herstel
        [failed] Opdrag het misluk
       *[completed] Opdrag uitgevoer
        }
    .morse = { $result ->
        [unavailable] HANDELING NIE BESKIKBAAR NIE
        [muted] GEDEMP
        [unmuted] KLANK HERSTEL
        [failed] OPDRAG MISLUK
       *[completed] OPDRAG UITGEVOER
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Die lyn is besig.
        [unanswered] Niemand het geantwoord nie.
        [declined] Die oproep is geweier.
       *[failed] Die oproep kon nie verbind nie.
        }
    .morse = OPROEP MISLUK

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Posbusnommer, dan { $terminator }.
        [pin] Toegangskode, dan { $terminator }. { voice-menu-back.tts }
        [retry] Aanmelding het misluk. Posbusnommer, dan { $terminator }.
        [menu] { $voice ->
                [shown] 1 luister. 2 los boodskap.
               *[hidden] { "" }
            } { $phone ->
                [shown] 3 telefoon na radio.
               *[hidden] { "" }
            } { $announcement ->
                [shown] 4 aankondigings.
               *[hidden] { "" }
            } Sluit af met { $terminator }.
        [folders] 1 inkassie, 2 gestoor. { voice-menu-back.tts }
        [inbox] 1 speel, 2 slaan oor, 3 stoor, 4 vee uit. { voice-menu-back.tts }
        [empty] Geen verdere boodskappe nie. { voice-menu-back.tts }
        [destination] Ontvanger se posbusnommer, dan { $terminator }. { voice-menu-back.tts }
        [record-rf] Druk P T T om op te neem. Laat los om klaar te maak. { voice-menu-back.tts }
        [record-phone] Neem ná die piep op. Eindig met { $terminator }. { voice-menu-back.tts }
        [review] Opname gereed. 1 speel, 2 neem weer op, 3 { $review_action ->
                [send] stuur
               *[save] stoor
            }. { voice-menu-back.tts }
        [saved] Gestoor.
        [full] Boodskapberging is vol.
        [interval] Tussenpose in minute, dan { $terminator }. { voice-menu-back.tts }
        [announcement] 0 nuwe aankondiging. 1 vorige aankondigings. { voice-menu-back.tts }
       *[unavailable] Handeling nie beskikbaar nie.
        }
    .morse = { $state ->
        [mailbox] POSBUS { $terminator }
        [pin] KODE { $terminator } { voice-menu-back.morse }
        [retry] AANMELD MISLUK POSBUS { $terminator }
        [menu] { $voice ->
                [shown] 1 LUISTER 2 LOS BOODSKAP
               *[hidden] { "" }
            } { $phone ->
                [shown] 3 TELEFOON NA RADIO
               *[hidden] { "" }
            } { $announcement ->
                [shown] 4 AANKONDIGINGS
               *[hidden] { "" }
            } SLUIT AF MET { $terminator }
        [folders] 1 INKASSIE 2 GESTOOR { voice-menu-back.morse }
        [inbox] 1 SPEEL 2 SLAAN OOR 3 STOOR 4 VEE UIT { voice-menu-back.morse }
        [empty] GEEN VERDERE BOODSKAPPE { voice-menu-back.morse }
        [destination] ONTVANGER POSBUS { $terminator } { voice-menu-back.morse }
        [record-rf] DRUK PTT VIR OPNAME LAAT LOS OM KLAAR TE MAAK { voice-menu-back.morse }
        [record-phone] NEEM NA PIEP OP EINDIG MET { $terminator } { voice-menu-back.morse }
        [review] 1 SPEEL 2 NEEM WEER OP 3 { $review_action ->
                [send] STUUR
               *[save] STOOR
            } { voice-menu-back.morse }
        [saved] GESTOOR
        [full] BERGING VOL
        [interval] TUSSENPOSE MINUTE { $terminator } { voice-menu-back.morse }
        [announcement] 0 NUUT 1 VORIGE { voice-menu-back.morse }
       *[unavailable] HANDELING NIE BESKIKBAAR NIE
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Terug: { $back } nul, dan { $terminator }.
    .morse = TERUG { $back } NUL { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [1] { $callsign } het een nuwe boodskap.
       *[other] { $callsign } het { $count } nuwe boodskappe.
        }
    .morse = { $count ->
        [1] { $callsign } HET EEN NUWE BOODSKAP
       *[other] { $callsign } HET { $count } NUWE BOODSKAPPE
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 volgende. 2 tussenpose. 3 vervang. { voice-menu-back.tts }
    .morse = { $name } 1 VOLGENDE 2 TUSSENPOSE 3 VERVANG { voice-menu-back.morse }
