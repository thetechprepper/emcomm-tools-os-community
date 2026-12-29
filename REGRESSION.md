# EmComm Tools  Regression Tests 

- **Build**: ETC R7.1 Build 4
- **Date**: 28 December 2026

## First Login

* [ ] User configuration presented
* [ ] et-user-restore

## Desktop/Launcher Icons

* [ ] EmComm Tools icon (et-user-app)
* [ ] JS8Call icon
* [ ] fldigi icon
* [ ] et-predict
* [ ] et-aircraft
* [ ] Terminal
* [ ] Navit
* [ ] Min web browser

## et-predict

* [ ] Map rendered
* [ ] Callsign search 
  * [ ] KT7RUN (U.S.)
  * [ ] VA1AAD (Canada)
* [ ] Run prediction (e.g, ardop, ssb, vara-500, etc.)
* [ ] Verify "later" and "24-hour" dark mode fix

## GPS

* [ ] Conky 
  * [ ] lat,lon
  * [ ] Dynamic grid
* [ ] et-api - http://localhost:1981/api/geo/position
* [ ] GPS Time
* [ ] et-predict - location geodetected
* [ ] Navit
  * [ ] State-level map rendered
  * [ ] Location geodetected

## User Configuration

* [ ] Launch JS8Call before et-user init (not allowed)
* [ ] Launch fldigi before et-user init (not allowed)
* [ ] et-user
* [ ] Conky updated with callsign and grid

## Radio

* [ ] et-radio
  * [ ] TX-500MP
  * [ ] IC-7200
* [ ] JS8Call
  * [ ] Callsign and grid displayed
  * [ ] Call groups (TTP, TTPNET, @GHOSTNET, @GSTFLASH, @AMRRON)
  * [ ] Decode data
  * [ ] Tune up + full TX power out
  * [ ] SNR + full TX power out
  * [ ] Settings > Station Info = ETC_<BUILD>
  * [ ] alsamixer level (IC-7200 = 82 PCM)
* [ ] fldigi
  * [ ] Tune up + full TX power out
  * [ ] Callsign displayed

## SDR

* [ ] et-aircraft-app
  * [ ] Launch app before SDR is connected (not allowed)
  * [ ] Map rendered
  * [ ] Location geodetected
  * [ ] Tail # labels rendered horizontally
  * [ ] RTL-SDR v4
  * [ ] Offline FAA info
  * [ ] RTL-SDR v3
  * [ ] RTL-SDR v2
  * [ ] ADS-B Exchange
* [ ] SDR++
  * [ ] WFM broadcast
  * [ ] Shortwave AM broadcast

## et-mode

* [ ] winlink-ardop
  * [ ] Callsign displayed
  * [ ] Listener enabled
  * [ ] RMS station listed
  * [ ] Select RMS gateway => VFO updated
  * [ ] Connect
* [ ] winlink-xara (RMS)
* [ ] winlink-mercury (P2P)
* [ ] wwv

## Reticulum
  * [ ] rnsd version pinned to 1.6.0
  * [ ] Python 3.11.17
  * [ ] Blueprints
    * [ ] Rnode
    * [ ] Packet
    * [ ] Modem73
    * [ ] Mercury
    * [ ] Local network
    * [ ] Internet
    * [ ] Transport
  * [ ] MeshChat (launcher)
  * [ ] NomadNet
  * [ ] lxmd -p
  * [ ] partyline (launcher)

## Bluetooth TNC

* [ ] et-uv-pro
  * [ ] pair
  * [ ] connect
  * [ ] Reticulum
  * [ ] Winlink
  * [ ] QtTermTCP
  * [ ] YAAC
  * [ ] unpair

## xara

* [ ] bbs-client (1200 baud)
* [ ] bbs-client2 (xara-hf: 500)
* [ ] DigiRig Lite & winlink-xara-hf (2300)

## VarAC

* [ ] varac (xara-hf: 500)
* [ ] VarAC callsign and grid updated on start
* [ ] VarAC connects to xara (VARA HF v4.9.1)
* [ ] et-kill-all stops VarAC

## VARA

* [ ] et-radio => DigiRig Lite
* [ ] VARA restore
* [ ] et-mode VARA FM (Winlink)
* [ ] et-mode VARA HF (Winlink)

## Mercury HF

* [ ] et-mode Mercury HF (Winlink)
* [ ] et-mercury-stats

## Security

* [ ] GNU Privacy Guard (OpenPGP)
* [ ] gpa
* [ ] Paranoia File & Text Encryption
* [ ] VeraCrypt

## fldigi/flmsg/flamp

* [ ] Launch fldigi from Application Launcher 
* [ ] Confirm flmsg starts with fldigi
* [ ] Confirm flamp starts with fldigi
* [ ] On fldigi
  * [ ] Confirm hamlib and callsign in application title
  * [ ] Confirm custom AmRRON forms
  * [ ] Confirm two rows of macros
* [ ] Confirm AmRRON 2022 macros under: File > Macros > Open
* [ ] On flmsg
  * [ ] Confirm callsign under Config > Personal data
  * [ ] Confirm flmsg modem syncs with fldigi modem
* [ ] On flamp
  * [ ] Confirm callsign
  * [ ] Confirm flamp modem syncs with fldigi modem

# WSJT-X

* [ ] Available via application search
* [ ] Callsign and grid displayed
* [ ] Tune up + full TX power out
* [ ] Decode data

## Offline Resources

* [ ] `offline` folder on Desktop
* [ ] Check `nets` folder for `amrron` and `ghostnet`
* [ ] Test gpg signature verifcation (see gpg crypto doc)

## LoRa

* [ ] LoRa listed in Conky
* [ ] Heltec v4 PnP (/dev/et-lora)
  * [ ] Offline firmware: rnodeconf --autoinstall --nocheck --fw-version 1.86 
* [ ] et-reticulum
  * [ ] rnode blueprint
  * [ ] packet radio blueprint
  * [ ] transport blueprint
  * [ ] modem73 blueprint
  * [ ] local network blueprint
  * [ ] internet blueprint
  * [ ] All permutations of radios and LoRa connected/disconnected

## Modems

* [ ] modem73

## Email/Internet

* [ ] Thunderbird installed
* [ ] et-mode: winlink-telnet

## Multimedia

* [ ] VLC & DVD playback

## Documentation

* [ ] man et-user


## Maintenance

* [ ] et-index
