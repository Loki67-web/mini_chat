# Mini Chat

A lightweight Flutter chat demo with English/Telugu message toggles.

## Features

- Five sample Ravi/Me messages with independent English/Telugu toggles.
- Send messages with whitespace-only input rejected.
- Timestamps and automatic scrolling to new messages.
- Light and dark theme switch.
- Uses Flutter SDK widgets only; no third-party packages.

## Sample chat output

| Sender | English | Telugu |
| --- | --- | --- |
| Ravi | Hi! How are you doing today? | హాయ్! ఈ రోజు ఎలా ఉన్నావు? |
| Me | I’m doing well, thanks. How about you? | నేను బాగున్నాను, ధన్యవాదాలు. మరి నువ్వు? |
| Ravi | Great! Are you free for coffee this afternoon? | బాగుంది! ఈ మధ్యాహ్నం కాఫీకి ఖాళీగా ఉన్నావా? |
| Me | Yes, that sounds lovely. What time? | అవును, బాగుంటుంది. ఏ సమయంలో? |
| Ravi | How about 3 o’clock at our usual place? | మనకు ఎప్పుడూ వెళ్లే చోట మధ్యాహ్నం 3 గంటలకు ఎలా ఉంటుంది? |

Newly sent messages show the typed English text; their Telugu toggle displays
“(Translation unavailable)” because this demo does not call a translation service.

## Run locally

```sh
flutter pub get
flutter run -d chrome
```

## Validation

Source-level checks covered the sample messages, translation state, blank-input
handling, fallback text, timestamps, auto-scroll, theme switching, and web
manifest. Flutter formatting, analysis, build, and browser execution were not
run in the authoring environment because the Flutter SDK was unavailable.
