Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265751;
	b=LXzDcaukmLu8xOxpwfDLoIZwuGKGXN2ndvmfxtvQzBbY58n2eWho5QPS6zfNNZvVE47K
	 ou8EjBRg386ypqgAov+Ggah5c1JIdDhHB2HsOqG1GbEZXwSLIhjvsT5doGggc4vGH83wo
	 j+Nf+C+ldpYEmGvLUqFIhx9RF7ql6wSPKo6pMSniZN8hB52xtgUyIEnOqW5F40O1pV1kU
	 JCsm+f/CV2ZvkYROW++duFbU1WBfuBfY6q1XECQ7gLvxpfmIxItlzMLNjJkQFfTM5dLIm
	 9sEM4UbR+Re3P3kNlM3fEf0u/Lc+x4zvgY8HdCcSkJvO5g8/vco9N/KU0MagiXxcbXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265751;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KGokmDZKSh2udD672vT9QPb5A1ouXkviwzi7McwbsIE=;
	b=Q/gZKzAxFlNoNmzBZ2mDQVEMYNMT/zx3CQUQX8BllRDbntrTXk4fjIjyurZv3N5IE1wf
	 aKmBlL7nOhgf3S8ha1w/VNRcQ1o4WSeecMEWlO0ylDp9/YVoFAX0uhh74fmC1ZonFZxJj
	 nJ8zRsMY+cOhx93l9WZ+bBy+UELWo5i9jfG3mYaIJn15/E+E49NPtSc9UhYdYC7K3TKdj
	 GaTqICx6SxIQwqclFfoVTCO0XnDX9wN+iq/XLI3rDRIGNEJ+YD4+qpRFBCM6ViOsH5lYi
	 mvh8COhmGTxjWIlupZZtd+3xq7Cm9EUXWw3F2NjKdmRpfbV6sJULZ6ypW6tbzgoUUOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5eLlDR9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A02606A327;
	Mon, 14 Dec 2026 16:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5eLlDR9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797265751;
	b=FguJF4olel+FjGUeNHvhLViWL0YnHOlOrnfcfIHLhjnjUSZJ9oLIs40q+c54xf/eWCup
	 VJBbKPibHREez+zOJxBiMAFjk8fBo1b+KpJOVBJljYBGZKKJuPTVbdcH60kTfF31V3m3+
	 8tEy4F7LdL8+mK9w3YuOZ6dWAB5GDAYbkn0ZFnNkBoHaygJYWmP/9YWctQQif1RLDnj+C
	 GyJk/t4SfKou1/YUpQw6uZeMsW91HunBjQ+bAP8e4AVpo8GAVEy3Au9mx6i1j0cc/3MCB
	 pOXftST+zk11K+ddMIYycsmu2+dHQRge+WkOF558H7y6o59p+y41+i7a4fjfXFDcSxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265751;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KGokmDZKSh2udD672vT9QPb5A1ouXkviwzi7McwbsIE=;
	b=hP5KV3E579bnlD8owM8PHxdMBWFJBrCimnpbj+wq7TkqxrtSGWf02DS+JOFhzJAWlpkl
	 Wb6yPsPcDCpnFpDMdvtBhsszqudZ8T5DQw1osQKkVP8qUf4HacSieDq924L74la+G1H6s
	 Xgd0nBdD+8eMVPXFeJY/ifmIpIY0uPvYJuTTi8Y62FB+TFsS9GyIVOxGv/c4UbelvwRCq
	 3KqT5G67yeZZWm8cgDFMakc0jUbBW53z4oJR9ZIusmyZS3ExsFxNCPTBrlx5GfTR2PkLZ
	 o6MnOgRyln607kE6efKvUfXorjyyo8DpFfdFKZWXwIhiApBKQUntXb+ontmzpDmTV2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D997C1F01564;
	Mon, 14 Dec 2026 16:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265751;
	bh=KGokmDZKSh2udD672vT9QPb5A1ouXkviwzi7McwbsIE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=J5eLlDR9+hT0a0maTIYShYE+RzRQYUBSEPPQMHkCRUnEHb5HIDNHwBsuiUYoybMDK
	 WSjggMAuTyi20MKBQhI0IbR8pjvDMMJUHW3go/M++vs2oMODlm3H8/AwmKPZlCdRif
	 cIcyIwzxE+GzTEknCjQM17xtU3aLb4Bqlf8PQJ3jVieCwPCGVsOqfR0W7MYm762Imt
	 6/E7WFett9rhjSjwwKvKt2zgwWs6R6+wi6JmzNtz4Y84EI9nAFqBCxhVu2m7j+wiGm
	 VuIVgy80jeGbNASZqhGDb1OSKmbWlgG7hVJusqF33nZIFqP7lEwVvrDlecmbNwVRBP
	 VmTvxpNDKdiig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3366F53C36;
	Mon, 14 Dec 2026 16:29:10 +0000 (UTC)
From: Ziqiang Xia via B4 Relay <devnull+xiazq123666.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] platform/x86: Add Emdoor Intel EWMI platform driver
Date: Mon, 14 Dec 2026 08:29:08 -0800
Message-Id: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNQQrCMBQE0KtI1kaS/NpQV95DXDTJT/1iG0lqV
 aR3N62bIojLgZk3L5YwEia2W71YxIEShS6HYr1i9lR3DXJyOTMlVCmlBI6tCyFy6nq88HtLPHr
 LldSwBWHA+ZLl6TWip8fMHo6fnG7mjLafrKlxotSH+Jx/Bzn1/lwMkgvutEbrFZQVmH3T1nTZ2
 NCy6WJQC0T9QlRGwBe1AFFtvcJvBJZI+QOBjGjnjdHCi6Kulsg4jm//U45cVAEAAA==
X-Change-ID: 20261113-emdoor-intel-wmi-rfc-2173530b3df6
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, Ziqiang Xia <xiazq123666@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797265749; l=5673;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=LuYfc09eaoBx772Fi1i7HPmZhNXbLJ2PS9OtKFZPxS0=;
 b=eONQ7FsLMvo6vNyewO+14tSUAEn/9GtavntMKN/YNaQehhc1oeGl9BPsmLkUdD9//1wc9s01R
 wrkuDFBi5flC8PfF7n9QPabFX4jDK87qmblZsE5G6wsAveQ1C3JJy0Q
X-Developer-Key: i=xiazq123666@gmail.com; a=ed25519;
 pk=mrJQOUoyemvqamFAwqXZF59Z8eZnI11ZI+BEtDNxq7Q=
X-Endpoint-Received: by B4 Relay for xiazq123666@gmail.com/20261113 with
 auth_id=1513
X-Original-From: Ziqiang Xia <xiazq123666@gmail.com>
Reply-To: xiazq123666@gmail.com

This series adds a pure-WMI Linux platform driver for the Intel EWMI
(\_SB.EWMI) interface found on Emdoor-based Intel laptops, verified on
the MECHREVO Wujie 14 2026 (WUJIE Series-Lark4-LNL, Intel Core Ultra 5
226V Lunar Lake, BIOS EM_LNL326_V1.0.19).

In response to review feedback on RFC v1 regarding direct EC register
access, v2 removes every ec_read() call and every board/BIOS-specific EC
offset so the driver operates strictly through standard ACPI WMI methods
(WMCD and _WED(0xD0)) using wmi_driver / wmidev_invoke_method(), gated
by WMI GUID and WMCD GVER protocol version 1.0.1.0:
- Dual fan tachometers (fan1_input, fan2_input) via hwmon (WMCD GFNS)
- Platform profile (balanced / performance) via WMCD GPFM / SPFM,
  synced with Fn+X hardware profile-switch events
- Read-only touchpad_enabled sysfs attribute via WMCD GTPS (0x03/0x07)
- Sparse keymap input reporting for _WED(0xD0) hotkey events

Notes on firmware quirks and dropped RFC v1 features:
- Legacy WMAA-WMCB methods on this DSDT allocate an 8-byte Local0 inside
  AML and define CreateField(Local0, 0x20, 0x3F, RES3), aborting with
  AE_AML_BUFFER_LIMIT regardless of input buffer size; they are unused.
- EC temperature sensors (TSR1..TSR4) are dropped because TSR2..TSR4 are
  already exposed via int3403_thermal (SEN2..SEN4 under \_SB.IETM) and
  CPU temperature is already covered by coretemp / x86_pkg_temp / TCPU.
- fn_lock / win_lock (EC5D 20 ms mailbox race) and auto_power_on (WMCC
  write-only with EC 0xF5 readback) are dropped so v2 has zero direct EC
  access and zero per-BIOS DMI tables.
- SPFM (0x03/0x0a) arms ZZTT/TIZZ before Notify(IETM, 0x88) and before
  writing EC5F, so an EC scan during the notify can consume a stale EC5F
  and return RTNC=0 without updating PPMD (or return RTNC=1). The driver
  verifies WMCD 0x03/0x09 readback and reissues the absolute mode up to
  3 times using pure WMI calls.
- Sanitized ACPI tables (DSDT + SSDT1..SSDT28, Windows licensing table
  omitted) and decoded ewmi.mof are available at:
  https://gist.github.com/winddd666/8f739d1cab5beb503f606093ade10d65

Signed-off-by: Ziqiang Xia <xiazq123666@gmail.com>
---
Changes in v4 (thanks to Ilpo Järvinen for the review):
- Add explicit <linux/build_bug.h> include for static_assert().
- Return -EIO instead of -EPROTO on unexpected firmware values in
  touchpad_enabled_show() and ewmi_profile_get().
- Return -EINVAL instead of -EOPNOTSUPP for out-of-range hwmon channels
  in ewmi_hwmon_read() and ewmi_hwmon_read_string().
- Deduplicate the profile readback check in ewmi_profile_set() with a
  bounded loop (EWMI_PROFILE_READBACKS).
- Move devm_work_autocancel() after devm_platform_profile_register() in
  ewmi_method_probe() to avoid a teardown use-after-free.
- Rename struct ewmi_event *priv to ev in ewmi_event_probe() and
  ewmi_event_notify() to differentiate it from struct ewmi_method *priv.
- Link to v3: https://patch.msgid.link/20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com

Changes in v3 (thanks to Ilpo Järvinen for the detailed review):
- ABI doc: update KernelVersion from 7.4 to 7.5.
- Replace EWMI_FAN_COUNT with ARRAY_SIZE(ewmi_fan_labels) and add explicit
  headers (<linux/array_size.h>, <linux/dev_printk.h>,
  <linux/devm-helpers.h>, <linux/stddef.h>).
- Use __free(kfree) with in-place declaration for the WMCD reply buffer.
- Replace magic numbers (WMCD groups/commands, profile modes, event codes)
  with named defines.
- Switch mutex_init() to devm_mutex_init() and INIT_WORK() to
  devm_work_autocancel() with proper error handling.
- Move version-query error handling inside scoped_guard(mutex, ...).
- Use 1-based retry counter in ewmi_profile_set() to drop + 1 adjustments,
  align ewmi_hwmon_read_string() early-return flow with ewmi_hwmon_read(),
  relocate the profile skip comment, and add blank lines / braces for
  multiline blocks.
- Populate semantic keycodes (KEY_RESERVED, KEY_KBDILLUMTOGGLE, KEY_FN_ESC)
  on KE_IGNORE entries in ewmi_keymap[].
- Link to v2: https://patch.msgid.link/20261123-emdoor-intel-wmi-rfc-v2-0-3f4a03095f2e@gmail.com

Changes in v2:
- Drop RFC prefix.
- Remove all direct ec_read() calls, ACPI_EC dependency, and per-BIOS
  DMI/EC offset tables (drop temp_regs, fn_lock, win_lock, and
  auto_power_on / WMCC driver).
- Keep the driver strictly pure WMI (WMCD + _WED(0xD0)) using WMI GUID
  matching and WMCD GVER (1.0.1.0) protocol version validation.
- Update ABI documentation, Kconfig, and commit descriptions accordingly.
- Link to v1: https://patch.msgid.link/20261113-emdoor-intel-wmi-rfc-v1-0-d77ecf23693b@gmail.com

To: Armin Wolf <W_Armin@gmx.de>
To: Ziqiang Xia <xiazq123666@gmail.com>
To: Hans de Goede <hansg@kernel.org>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-hwmon@vger.kernel.org

---
Ziqiang Xia (2):
      Documentation: ABI: testing: Add emdoor-intel-wmi sysfs ABI
      platform/x86: Add Emdoor Intel EWMI platform driver

 .../ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi  |   7 +
 MAINTAINERS                                        |   7 +
 drivers/platform/x86/Kconfig                       |  16 +
 drivers/platform/x86/Makefile                      |   1 +
 drivers/platform/x86/emdoor-intel-wmi.c            | 562 +++++++++++++++++++++
 5 files changed, 593 insertions(+)
---
base-commit: 5680519168f65666d2c03cc6ed8fe2b7052aee12
change-id: 20261113-emdoor-intel-wmi-rfc-2173530b3df6

Best regards,
--  
Ziqiang Xia <xiazq123666@gmail.com>


