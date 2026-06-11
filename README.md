# Flutter Bart

A lightweight and customizable animated bar chart package for Flutter.

Create beautiful animated bar charts with gradients, tooltips, value formatting, max/min highlighting, and custom bar styling.

---

## Features

✅ Animated Bars

✅ Custom Colors

✅ Gradient Bars

✅ Tooltip Support

✅ Max Value Highlight

✅ Min Value Highlight

✅ Custom Bar Width

✅ Value Formatting

✅ Responsive Layout

✅ Rounded Corners

✅ Animation Curves

✅ Lightweight

---

## Installation

Add dependency to your `pubspec.yaml`

```yaml
dependencies:
  flutter_bart: 
    path: ../
```

Run:

```bash
flutter pub get
```

---

## Import

```dart
import 'package:flutter_bart/flutter_bart.dart';
```

---

## Basic Usage

```dart
Bart(
  data: [
    Model(
      label: 'Jan',
      value: 120,
    ),
    Model(
      label: 'Feb',
      value: 80,
    ),
    Model(
      label: 'Mar',
      value: 150,
    ),
  ],
)
```

---

## Gradient Bars

```dart
Bart(
  data: [
    Model(
      label: 'Jan',

      value: 120,

      gradient: LinearGradient(
        colors: [
          Colors.blue,
          Colors.purple,
        ],
      ),
    ),
  ],
)
```

---

## Tooltip Support

```dart
Model(
  label: 'Jan',

  value: 120,

  tooltip: 'January Sales',
)
```

---

## Value Formatting

```dart
Model(
  label: 'Jan',

  value: 120000,

  formattedValue: '120K',
)
```

---

## Custom Bar Width

```dart
Bart(
  barWidth: 40,

  data: [
    Model(
      label: 'Jan',
      value: 120,
    ),
  ],
)
```

---

## Full Example

```dart
Bart(
  chartHeight: 300,

  barWidth: 40,

  highlightMax: true,

  highlightMin: true,

  showTooltip: true,

  data: [

    Model(
      label: 'Jan',

      value: 120000,

      formattedValue: '120K',

      tooltip: 'January Sales',

      gradient: LinearGradient(
        colors: [
          Colors.blue,
          Colors.purple,
        ],
      ),
    ),

    Model(
      label: 'Feb',

      value: 80000,

      formattedValue: '80K',
    ),

    Model(
      label: 'Mar',

      value: 150000,

      formattedValue: '150K',
    ),
  ],
)
```

---

## Bart Parameters

| Parameter    | Type        | Description             |
| ------------ | ----------- | ----------------------- |
| data         | List<Model> | Chart data              |
| chartHeight  | double      | Chart height            |
| showTooltip  | bool        | Show tooltip            |
| highlightMax | bool        | Highlight maximum value |
| highlightMin | bool        | Highlight minimum value |
| barWidth     | double      | Width of each bar       |

---

## Model Parameters

| Parameter      | Type      | Description          |
| -------------- | --------- | -------------------- |
| label          | String    | Label below bar      |
| value          | double    | Bar value            |
| color          | Color?    | Bar color            |
| gradient       | Gradient? | Gradient color       |
| tooltip        | String?   | Tooltip text         |
| formattedValue | String?   | Custom value display |

---


## License

MIT License
Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:
The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
