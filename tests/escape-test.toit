// Copyright (C) 2026 Toit contributors
// Use of this source code is governed by a Zero-Clause BSD license that can
// be found in the tests/TESTS_LICENSE file.

import desktop show escape-for-cmd_
import expect show *

main:
  expect-equals "https://example.com/a%20b" (escape-for-cmd_ "https://example.com/a%20b")
  expect-equals "https://example.com/?a=1^&b=2^&c=3"
      escape-for-cmd_ "https://example.com/?a=1&b=2&c=3"
  expect-equals "^^^|^<^>^(^)" (escape-for-cmd_ "^|<>()")
