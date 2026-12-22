# Mini Chat

A lightweight Flutter chat demo with English/Telugu message toggles.

## Features

- Five sample Ravi/Me messages with independent English/Telugu toggles.
- Live English-to-Telugu translation through the MyMemory API.
- Send messages with whitespace-only input rejected.
- Timestamps and automatic scrolling to new messages.
- Light and dark theme switch.
- Translation loading feedback, retryable errors, and a 500-character limit.
- Uses the Flutter SDK and the `http` package.

## Sample chat output

| Sender | English | Telugu |
| --- | --- | --- |
| Ravi | Hi! How are you doing today? | హాయ్! ఈ రోజు ఎలా ఉన్నావు? |
| Me | I’m doing well, thanks. How about you? | నేను బాగున్నాను, ధన్యవాదాలు. మరి నువ్వు? |
| Ravi | Great! Are you free for coffee this afternoon? | బాగుంది! ఈ మధ్యాహ్నం కాఫీకి ఖాళీగా ఉన్నావా? |
| Me | Yes, that sounds lovely. What time? | అవును, బాగుంటుంది. ఏ సమయంలో? |
| Ravi | How about 3 o’clock at our usual place? | మనకు ఎప్పుడూ వెళ్లే చోట మధ్యాహ్నం 3 గంటలకు ఎలా ఉంటుంది? |

Tap **Translate to Telugu** to request a live translation; translated results are
cached for that message so toggling back and forth does not repeat the request.
New messages use the same live translation action.

Translation requests send message text to the third-party MyMemory service and
require an internet connection. The free service has usage limits and should not
be used for sensitive or confidential messages. Failed requests show an error
and can be retried.

## Run locally

```sh
flutter pub get
flutter run -d chrome
```

Run the translation service tests with `flutter test`.

## Validation

Flutter formatting, analysis, build, and browser execution were not run in the
authoring environment because the Flutter SDK was unavailable; the added tests
have not been executed here.
