Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798747214;
	b=VD9FW0AqAhMFNSWNzD0O3z+o193IKaVXmhTV7b215fq0UxoxQjFmI/j/INlJRNdGJ73y
	 jURLt1NphUeA8isbK9fO5EnZhF6Gl6iuZJEYQxsuXo95u/zhct1gQ11jV925RvQF1nZ15
	 34FZlA7ZZXWYq7ntoZEc2PG7QSwBIBecwdvuKbps+/en0cpGsj1fAiVpvlMx2jgqa1o7q
	 XdJ8464lzfFP+rzqv8IYtw7Q/TOp9X56UkixextDa/sfCn0M2GhAznycV7UP1ttd0w1XC
	 Ff5YNfNiapXhaVIGVCGz4FFyVqj2F0ICAXTSQzYycqkyWs/BdDIIT9AEKQKqAMC9C0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747214;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iFol7/1a4W/flDM0QGdKE8Ms5YkeIlXYKsa4gHgWBoY=;
	b=Am3GFLKhE4w7kGnZ3PD7Qszbe9liD+CgAMN1Bs/UyRF/JCCCa+2yp2IDOYJrAnvXkkjR
	 KktnOw6hCoH1pQghjD8tdegz/Mh1JtYkWdvrWNhutjKGb5MO+fDJyH89lmavTqMmpeDc6
	 w8ZfX8Tn+htZQHWh46IoWvKHf/clC7pkxtHU/YrJ66wix1FPirJy44ormVGQXU8zdvbMh
	 qnrTrwU4b2Ur6Y84xmsRiQ+Z5KoQSTEqSxsTkPH7SvU3OA+XG7Iq/yWURdQ1nrgnQFCZ6
	 /pr9vBnpJ6+2hEFjBoUtIPZ17oYOqJEVE//ffT1HogOuPpx9bN0bTNgoe6MLNPMpPwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXp8hLkB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B3F606A683
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 20:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXp8hLkB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798747214;
	b=YzorL9p+0IBzwtKJiXzFolo/5ok9IXJ8BqdG/wocGPha3Kx18vp5kelt9z2QaBM74z2f
	 MReIXFdd4ZejlYpPsQLN2SsJ9OqVfmZqNOX4aMtrp8Hb2NGyDDsXrtFbO27Lmw0BSpN87
	 tyDSbQ1Xtr9dpKGhvdPou9ZPojd9SD43xCkhGcqdO1VjopXeMG5k1iEE4AH59CUlDVXS3
	 FASdhOwc38RYBTXAIiovdzgg43qrtuV1MRUgqjuHL8KdNMDyuUV1qNPQg4bkUOLMqxirI
	 kJizIRB/tl70kb7CqArkTGqpstboBmKHWbPtlkSNsqt4C9hp4u1UBIX1yT1ua/GBvWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798747214;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iFol7/1a4W/flDM0QGdKE8Ms5YkeIlXYKsa4gHgWBoY=;
	b=n3LVNZolhUqk4deBVGynS0tO+XDRTHIoW7U/HSSLQs/mu5wxXONrpRRxPFyfQxbHV/9q
	 oQXr5/DbMeNYQ0yeSK1KT6PTDXQO8H+2jnCWLrOq7WDBwqWXAy6yOmRUjkJoRxPQZ2hBZ
	 RKbJ2P3hYuSU07PUGPLxslq4qtJ5zdXVO3y/u9hG0p5zjCmc2lyr3HUlKlVcDeo4Qscj9
	 3PQdo1YKAXMcYXC53nJHCaUIofkdTqQlFgg9fTY44ziioFthiKp388+AI4C7pPItHjquS
	 GL8oTa5eeLoIbkKr5oXIoqWow6de039dS9Md3RDXjEl3vhh5GvN7rB2JXcclcyfth2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD1351F000C4;
	Thu, 31 Dec 2026 20:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747214;
	bh=iFol7/1a4W/flDM0QGdKE8Ms5YkeIlXYKsa4gHgWBoY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jXp8hLkBhMH4qwGTdb9HRg24q6K3hfEkuT6h8r1k9SLuxlLcXXMxkEcpDcCHhn3j4
	 xZMdOehMYp77Com3ZniasFllfN/TGfhA2gGqSW1AwLBJrOL48DaTxN1ecRmIOn9khx
	 dS1tCT1Yd1lHyJSkz7NcCyt0K4ESZf62Ezb9pYLbZChGyxVFO3daK+i6+WSYxX+rkJ
	 Aki3b6jYOfKcH2lP6rSESYU2DaJRZ6Xi822bs7MLZFqe+wWMK6u5Gbh3ZeFHgGcexB
	 pY6vbd1vefK1uN6pYKA6SRr7Xcq00jgVvY6R6KLaM6vCT4+rL9WQFkwKX9o38R4wsf
	 WscvcChyN/rZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63FCC54EC4;
	Thu, 31 Dec 2026 20:00:13 +0000 (UTC)
From: Jiatao Shen via B4 Relay <devnull+qq2524715857.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] platform/x86: bitland-mifs-wmi: probe optional
 features and add TM2107 EC/ACPI support
Date: Fri, 01 Jan 2027 04:00:12 +0800
Message-Id: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDI3MDQwND3SQT3ZJcI0MDc90yI13DJAMjE2MzsyRTkxQloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAvq8FknAAAAA=
X-Change-ID: 20270101-b4-tm2107-v2-1b024366b54d
To: Mingyou Chen <qby140326@gmail.com>, 
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Matias Civadda <matias.civadda2342001@gmail.com>, 
 platform-driver-x86@vger.kernel.org, Jiatao Shen <qq2524715857@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798747212; l=4670;
 i=qq2524715857@gmail.com; s=20261231; h=from:subject:message-id;
 bh=QLYA3fo+nVlq5cO7GQWO6hh+fQarUStKb5JehP1clUU=;
 b=H3Rnp9KXTkTzv46OI2oOKX8GXctWvwX0BBBkAdWfIgCXmDAcoAHiM8I0iTSc4smaE6a0CF3ay
 s9pYcI9wfBLA/Tsu+5GfMinOkU3f02f6gscca25kiXwRjvFC9Oomh3F
X-Developer-Key: i=qq2524715857@gmail.com; a=ed25519;
 pk=k8NTtf5jd3wGCxmLoIfVpRGejbu2lFbrCMZrMtodEDY=
X-Endpoint-Received: by B4 Relay for qq2524715857@gmail.com/20261231 with
 auth_id=2067
X-Original-From: Jiatao Shen <qq2524715857@gmail.com>
Reply-To: qq2524715857@gmail.com

Hi Mingyou, Ilya, Hans, Ilpo, and Matias,

While testing current mainline drivers/platform/x86/bitland-mifs-wmi.c
(at commit 82fcec964621, including da028623c2a7 "platform/x86:
bitland-mifs-wmi: Fix TM2107 profile handling") on a TIMI Redmi Book Pro
14 2022 (AMD Ryzen 7 6800H, board TM2107, latest official BIOS
RMARB4B0P1111 dated 02/27/2024, EC 1.17 / A28S_P_111), I ran into three
issues addressed by this series:

1. Optional WMI features are exposed unconditionally even when absent
   from firmware, and control sysfs attributes are also exposed on the
   WMI event device (46C93E13-EE9B-4262-8488-563BCA757FEF).
   On RMARB4B0P1111, OemWMISmmCallback.efi only dispatches 0x0800..0x0C00;
   hwmon (0x0D00/0x1600), kbd_backlight (0x1200), kb_mode (0x1000),
   fan_boost (0x1400), and gpu_mode (0x0900 -> EFI_UNSUPPORTED) all fail
   with -EIO or -EOPNOTSUPP. Patch 1/3 probes all six features before
   registering/exposing them, hides control attributes on the event WMI
   device, and fixes laptop_kbd_led_get() returning negative errno as
   enum led_brightness.

2. On RMARB4B0P1111, WMI 0x0800 (WMI_FN_SYSTEM_PER_MODE) does not change
   runtime thermal/power limits and writes UEFI Setup NVRAM on every
   toggle. Disassembly of OemWMISmmCallback.efi + OemODMSmmServiceDriver.efi
   confirms 0xFB00/0x0800 writes offset 0x24F of the Setup NVRAM variable,
   invokes OemOdmSmmService[+0x60] (stubbed to return EFI_UNSUPPORTED),
   ignores the status, and unconditionally returns 0x8000. Meanwhile,
   DSDT + SSDT7 (XMCC2107) implement real runtime thermal profile control
   (15W / 35W / 48W-65W) via EC RAM 0x7E (ERAM.STNM) + EC0.HPTC(mode),
   which Fn+K (_Q24 -> EV20(0x16)) uses. Patch 2/3 adds a dedicated AMD
   TM2107 DMI entry (guarded by RMARB4B0P BIOS prefix + FUNR/HPTC
   presence + FUNR(0x16) == ec_read(0x7e) <= 3 consistency check) above
   the existing TM2107 entry, leaving non-RMARB4B0P variants untouched.

3. On RMARB4B0P1111, WMI 0x1200 (WMI_FN_RGB_KB_BRIGHTNESS) is absent, so
   no keyboard backlight LED is registered and F10 only emits WMI event
   0x05. EC RAM 0x12 low nibble (ERAM.KBBL) controls the backlight
   (off/low/high/auto), while EC firmware (A28S_P_111) disassembly
   confirms bits 4..7 are unused or read-only at runtime. Patch 3/3 adds
   an EC keyboard backlight backend for RMARB4B0P* (guarded by a
   probe-time ACPI KBBL == ec_read(0x12) & 0x0f check) with a
   thinkpad_acpi-style "bitland-kbd-auto" private hardware-control
   trigger and suspend/resume restoration.

@Matias: Could you check whether switching profiles under da028623c2a7
actually changes live APU power limits (or EC[0x7E]) on your TM2107, and
which BIOS version your unit runs?

@Maintainers: Patch 1/3 is independent and can be applied on its own
(I am also aware of Bozhen Peng's recent feature-flag discussion for
bitland-mifs-wmi and am happy to rebase if that lands first). Full
acpidump / ASL snippets for FUNR, HPTC, EV20, _Q24, and KBBL are
available if helpful.

Changes since v1:
- Drop RFC and resend via b4 send (v1 was line-wrapped in transit by
  Gmail, breaking git am / b4 am).
- Patch 1/3: fix laptop_kbd_led_get() returning negative errno as
  enum led_brightness (return LED_OFF on error); add inline comment
  explaining the has_fan_boost fallback.
- Patch 2/3: add missing depends on ACPI_EC in Kconfig; include
  <linux/cleanup.h> and <linux/limits.h> explicitly; replace magic
  numbers with named TM2107_* constants; drop Fixes: da028623c2a7;
  document why STNM requires ec_write().
- Patch 3/3: new patch adding EC keyboard backlight + "bitland-kbd-auto"
  hardware-control trigger support on AMD TM2107.
- Add Google Antigravity (Gemini) AI-assistance disclosure in commit
  messages per Documentation/process/generated-content.rst.

Link: https://lore.kernel.org/platform-driver-x86/CABSrMeiweC7cX2zBoQTMnchR1yZvOKByoin8+s_fvLtRwGND2A@mail.gmail.com/ [v1]

Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
---
Jiatao Shen (3):
      platform/x86: bitland-mifs-wmi: probe optional WMI features before exposing them
      platform/x86: bitland-mifs-wmi: use EC/ACPI thermal profile backend on TM2107
      platform/x86: bitland-mifs-wmi: add EC keyboard backlight support on TM2107

 drivers/platform/x86/Kconfig            |   2 +
 drivers/platform/x86/bitland-mifs-wmi.c | 556 +++++++++++++++++++++++++++++---
 2 files changed, 510 insertions(+), 48 deletions(-)
---
base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
change-id: 20270101-b4-tm2107-v2-1b024366b54d

Best regards,
--  
Jiatao Shen <qq2524715857@gmail.com>


