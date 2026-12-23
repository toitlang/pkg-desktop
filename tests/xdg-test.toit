// Copyright (C) 2026 Toit contributors
// Use of this source code is governed by a Zero-Clause BSD license that can
// be found in the tests/TESTS_LICENSE file.

import desktop
import expect show *
import host.os
import system

main:
  is-windows := system.platform == system.PLATFORM-WINDOWS
  home := is-windows ? "C:\\home" : "/home/test"
  separator := is-windows ? "\\" : "/"
  os.env["HOME"] = home

  test-home "XDG_DATA_HOME" "$home$(separator).local/share": desktop.data-home
  test-home "XDG_CONFIG_HOME" "$home$(separator).config": desktop.config-home
  test-home "XDG_STATE_HOME" "$home$(separator).local/state": desktop.state-home
  test-home "XDG_CACHE_HOME" "$home$(separator).cache": desktop.cache-home

  test-dirs "XDG_DATA_DIRS" ["/usr/local/share", "/usr/share"]: desktop.data-dirs
  test-dirs "XDG_CONFIG_DIRS" ["/etc/xdg"]: desktop.config-dirs

test-home variable/string fallback/string [block] -> none:
  os.env.remove variable
  expect-equals fallback block.call
  os.env[variable] = ""
  expect-equals fallback block.call
  os.env[variable] = "/xdg"
  expect-equals "/xdg" block.call

test-dirs variable/string fallback/List [block] -> none:
  os.env.remove variable
  expect-equals fallback block.call
  os.env[variable] = ""
  expect-equals fallback block.call
  if system.platform == system.PLATFORM-WINDOWS:
    os.env[variable] = "C:\\a;D:\\b;"
    expect-equals ["C:\\a", "D:\\b"] block.call
  else:
    os.env[variable] = "/a:/b:"
    expect-equals ["/a", "/b"] block.call
