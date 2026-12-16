Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427677;
	b=0a4qOZaiJIuCnwDWY1lWx6TzTO2stlkfnQIKbjKeie70y4WaGD2T6xgMuSixqng4jajx
	 yzeOBKh4B/P1GV1HmHIkCTvZZbLTQh8hism533CgwJrgFTthKe31SQwXVYnLZf+ZLeORh
	 ilr7VszIXxLkZq+TC9STCsM6oLQSgonV/Ml3UlCppIv7WzMEbFtE0FWE8EpRH2WJlT0b1
	 LpaCSJ2tfbre2WKcvvSLcrznv8GP7PkJ0Txn/+8csBhIWl7YLRJl81B3lng9oDUFfyVAT
	 RjTkXjQuhApKR3lizAAp4dP4yYpSYNv4OzewJ6xtCz3BGK4eRKv7Poq37PZQitXd1cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427677;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O09/a1+t8muKgUK2H8kxbk4maUgbq8/6I3rQNNKAndI=;
	b=36Ucvc9ImxuRBc9Az2U5j1/eO07X94MppsmvDT7vnhqZKpegTIkpvf05W3mmIdGrjE1Q
	 9ljgDYoiE1gOsu8/kKOj2BtHjnyQy/NWEPRXlT2+lYeMFeNSZI+lI94AENUHZ3jpBnPSN
	 g3Cn1uX7u9db0ZA64prYleWbRDhoiWK6uhv1H0zXPoYC2/HMNpX9Xx7gDQsYG1dgkZh8F
	 xMMpwZz5jAwkODgZn9ABWJWw3w73Pxn50MrvAR6h2M6DW6b3OU441Y/fu+YkrvGdbF08H
	 8p5fbP2cFBnT3+qnlzfAUkEZu6hmm6hK6tu073UWw4gg5U4crWoK9ckXLdACFuu/REQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjEfGnhK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7E4606A31D;
	Wed, 16 Dec 2026 13:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjEfGnhK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427676;
	b=f53L7HRC4R316qessZkRwgNeQ5IDiGClz+cyRp8dIRagkSFKiyPgLlRC5ugh/Nbc2+pq
	 OxZDIZf7U205UQm4DTbuicEq4nTstkRj1hCsjqyzAqlHUPJ1VI5tcX84QK+Y0MGTo+2lY
	 VFd2wJiG+x4D8JN8tXBuHlRRNyF40z6mYYX6Q3rb2PTKsreaYw2ENaT+ib4Q8SXwqWFIH
	 rRzy0uByX/hIFek/SSWS70mMhN+5emrDS7WKfGiaKR8CCWhIRCuwBpzbuAgRDwHGzmwfX
	 3ufrlQdYn4E6A/pu+00NeQtxcTllnuQa8TmuZ3JIVfk2xOo4aqUsfz6fThSEB7hfoow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427676;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O09/a1+t8muKgUK2H8kxbk4maUgbq8/6I3rQNNKAndI=;
	b=tsE4PG0CkpNTI+QmtI0gG5cxfzd0RCFTiPPz7Mvpg/IfDuNLvivrPzYCIjU2mJ6uCIKA
	 s1nWHxUvpaaaCBuvEMX7IrBr/qPOIIo4u71mRZZRGJvTjYwRjMVkxnucWJIURFDcpig5a
	 gc+8Ho69ssUqFSaNw2K/dlCnUE9SDBi3qHv3n0zIRENpL5R5uZMEekE8AHNloIM8ZkrOs
	 NcYU2Aay35HKBP7UPAfdJJB7QpzWSkIBlLjkrtaNhewpeexwbZ/Ihke1w1+YNZ2bIzkV0
	 XGNgc+MNnrhWV/+q+LkYnCg/3w3IW92eAJowdzTH+iyRe823wSeUtEYp6lsxmZpx3xA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 213431F00936;
	Wed, 16 Dec 2026 13:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427676;
	bh=O09/a1+t8muKgUK2H8kxbk4maUgbq8/6I3rQNNKAndI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=OjEfGnhKpTwXsN92SCGto+E9YUxqbDyjwPrUnDY9D4TL+M9SX2DDL+qKGjrvqqOSO
	 OMZGchwVaXvekUXERefz60xs4P6gH3Mkel2onClW9HnVMmlCkoFkzxfehXaoKC/FEs
	 k4N5Px45vBQXd3UW/nTHyAjMf4M7D2bHzTER1cA0Em3/mcHQMpV9Cd39UJEhMUxABb
	 ZcJw/6DcWEtGrVK/I5+B/G1m49OfkHnrVsVtTRJWK/9bzmQKiaZJcLyshDRCt2NJST
	 CFsfuwZ/sViqTeO+y1EybsxeJygEJUY4FFpDoaiW4hAke1ZhyIsJJ31H32lbrv5NfP
	 bEPcSGxfd+Grg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78A36546F6;
	Wed, 16 Dec 2026 13:27:55 +0000 (UTC)
From: Ziqiang Xia via B4 Relay <devnull+xiazq123666.gmail.com@kernel.org>
Subject: [PATCH v5 0/2] platform/x86: Add Emdoor Intel EWMI platform driver
Date: Wed, 16 Dec 2026 05:27:53 -0800
Message-Id: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNzU7DMBAE4FepfMbI3nVsmRPvgTj4Z90aNUllh
 7SoyrvjlAOlUsRxpJlvrqxSyVTZy+7KCs255nFooXvasXBww554ji0zEKCllMipj+NYeB4mOvJ
 zn3lJgYM02KHwGJNmbXoqlPLlxr69/+T66T8oTKu1Ng65TmP5uv3Ocu39czFLLng0hkIC1Bb96
 753+fgcxp6tFzPcIbCFQEMwKSdQ2C4BPSJ4j+gNBBtiYvLeiCSUs4+I+kVAqg1ENQRAON1ZYyH
 9QZZl+QYIkrPmmQEAAA==
X-Change-ID: 20261113-emdoor-intel-wmi-rfc-2173530b3df6
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, Ziqiang Xia <xiazq123666@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427674; l=6187;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=cAbSn2X9aIHKXIp0Bs39PlMUxVMIZyrjpoBUVEMvJcw=;
 b=TGJ8YlhZDl+5MMayzX1IKygvx3fUSXV2A+wjBNldukPu5fAvkUTy5to2n63Jvf4H6oJJ3fU9x
 5sJFHEdoO6DCTfuDdN73y8TClt/BxjcKMhULcsn3+aVeoI8ANdOgG+X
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
Changes in v5:
- ABI doc: use [-X] suffix after the WMI GUID so both default and
  CONFIG_ACPI_WMI_LEGACY_DEVICE_NAMES sysfs paths are covered.
- Move hotkey input device registration and sparse_keymap_report_event()
  into ewmi_method after the 1.0.1.0 protocol version check so all
  interfaces are consistently gated on the verified protocol version,
  removing struct ewmi_event and ewmi_event_probe().
- Link to v4: https://patch.msgid.link/20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com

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
 drivers/platform/x86/emdoor-intel-wmi.c            | 549 +++++++++++++++++++++
 5 files changed, 580 insertions(+)
---
base-commit: 5680519168f65666d2c03cc6ed8fe2b7052aee12
change-id: 20261113-emdoor-intel-wmi-rfc-2173530b3df6

Best regards,
--  
Ziqiang Xia <xiazq123666@gmail.com>


