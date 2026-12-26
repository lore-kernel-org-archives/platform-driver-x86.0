Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281274;
	b=Qgn5yS6FNhTt5CBaGKq8qPvhp3WW1IgDb3TLUgUEzYB9qNISbiA8LBSpbJ58smH6DVWu
	 40/wxE8HCBuTbFTGjkV1TCUNMGKR18FVO+B9KBKZ1j9qhGlW6i4LUnMS7Q9PlLvHEkEzf
	 g/d2O9/G7QifxDiW3SDoXicLEwY7psrIVw7MWTpZQmzL4P55Ccos16Xf8kBx5rV9iNBB8
	 0+/dEjmHf6Wl60srIG8ovyMWUuo74dKEBZb5+8chGxXmC4Q8KaBeCZii2qSdPlYv5x9iX
	 fWd86XrWHFs59Vl79TS1rHHW5+zGvFZ5aNxdT2oz1GKOjDyD4S0wwS92mvGbh5l0BLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Mfl7si28JMvt9TxjYyYJn5wW2Vx42AnBbT9kiOPa75w=;
	b=5qc7taPR74HDzONgtlGr56GDoKQpN2Gwhu1A1TORUNIJumeBrY7tSi+0LhYZIEfnF6Ju
	 7xBGMPELIUGuo9hgKrgGtf47mHPpJNuc4hQG/VJNCd7c0iW5/5Qb7QR2noI4dmTRGG7Yn
	 hO4mmUJ+S0TXfyWEbrPgnm62HgjaTlphj0BZ6OIjPfu6IyAPKIrzhBbtZWLAoWlTnIC1U
	 Zafk+p8o08ORYWJjI7oRRv2QunibZlV8guM2yh9jSiAfb9F5m93KPb3g+eKgiOxfHfLSe
	 aamDKqAItVkksBh0gO1Wi0UugMspbNN6f5yY8s4DKjMH4Uboc4wKRQ7A/P6798kzTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeQ7yhVv;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C98E606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 10:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C98E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeQ7yhVv
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac8664ea6so204806eec.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 02:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281272; x=1798886072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mfl7si28JMvt9TxjYyYJn5wW2Vx42AnBbT9kiOPa75w=;
        b=DeQ7yhVvFfV+KkJrSRzo29GSDSJo3fWRBKks5VDl7cW6FAgxo3IlLO0jScHz+5ypua
         ihwgJHEuf15m3AlzFEpta0RgtkVRqecjwGmZCFEbAjPdSQ6sHV4OPf9Ci/EYGiquSLiG
         sn1toT2TtOuS/rghMhyKCQ9/Pg62Y3fC621VdLpfPGrZttXd5jstYQaHbWjlE93QzIDs
         0eZoNbLDNqFRfRX3vlf5tT2eIpv8dMHiWuO+R4KwRUa1mZKM4n38UIF8re1o53ykzXG2
         BJUOoXZtRH0oNlgIoMDhnUB+2EnNE6MuoKpui6dSZk70PoHxp4kOKIkUUGEHEYYT4GqW
         IJ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281272; x=1798886072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mfl7si28JMvt9TxjYyYJn5wW2Vx42AnBbT9kiOPa75w=;
        b=evUOh+mIcqaJm+Wk/SQt5cl6G5k4bdT0ORbNIpnRDSVzrxaqezmYMZUOKkm0/Vugqc
         Fr/aImdY/2kz9K/I8WDbqtqdczVvPtQ1J7NS4UV7NE+oxUQCRa0h5FKkIXw/ZIOf4+pl
         maV2qbu3fbucmH36GuFqHPSjSJUi16ykTcK53+V8J7AfzWW9evYGwk0c/F0G5jS77NUF
         HA2dtkgKmcjey2puizJ/R09tj+FIvovuq5ZUmfl98QTx0XYMVJMxhpSF/ZZ0VGlrE+F7
         Ubb71Orva/4Bch/8zEtt+1r2kq3ocRc8qXbkLcy0VBU2x8BjEGSdrjySGkSFjOIpZMiS
         MwpQ==
X-Gm-Message-State: AB4q+uFu7s+k1VIwGZLMlEp6Y3GkmRr44BbBKP6lmgfsUeUw3X2aPyEX
	71oQQs5bVi4hvGbH8RVTAqtzABLBiagKsYh2J40stsLg9joPsQ9J4KLWHMHElCEjHD0Y6A==
X-Gm-Gg: AZFdTZefs6mo12uicggAF7ow11rTMAqWE695wNWV4kx1k2ro4sFg+xn1FAv5dowL4dk
	RMXfE0pdisNRtQc1RUh1ABnylF1p0eV9bIWRFFkUa3fErxbxlbSXlFgGACl3p5pzmaIbc4R0YgQ
	5wfAU/mq2RHj44V4XaoroAe14QPVfwAewGW4724FiitHxpC/EwNXsHNlaBFtw0t0xMXflrd6UuM
	SzusAvErF3lbOZdx3zUiKWBbOTNxQCYZtlhjVMs556cVzZmz4yPFEkZaVNnuCaHY+6DQUvzLrJA
	j5b2YjG7cmOmckD2glaUcRD/F9DfNygN8n2GCLnq1re0MrEsayaf0mreIVDZ/JJYb16w/YAFTfk
	7pP8uGSAgHzunguSRG2JT/AWKMeozQTTbkFp8wClZh7lxIfxNRJB4YIi6H1RciP4QP0KFhjD76I
	1dINlf3XzjL5mc9VtZRVsBZskPyzi/yyzpCL2osi4zgNJp5hU8VKVgwIEsLpiHf1A/1mqKkj5t+
	XpBKfDYAUa1wBbAI4ZGo8p3dFb1nSVDEmRSKVc66Cqrnwf/S1v7z/rL9C7aQW+6zd1+K/uWOoxf
	qzvbJhg41pYt+hfDA50cYToHXf0YhlPhz7e+3M1hLe7bmLgAISqrV5XZZQ==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr23702113eec.10.1798281271977;
        Sat, 26 Dec 2026 02:34:31 -0800 (PST)
Received: from fedora ([2409:40e5:104b:308f:f842:5aab:955f:9b10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm5636727eec.19.2026.12.26.02.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:34:31 -0800 (PST)
From: Rishi <royalrishiraj123@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	Rishi <royalrishiraj123@gmail.com>
Subject: [PATCH RFC] platform/x86: acer-dchu: add A715-79G RGB LED driver
Date: Sat, 26 Dec 2026 16:01:55 +0530
Message-ID: <20261226103155.96675-1-royalrishiraj123@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add an experimental, RGB-only platform driver for the Acer Aspire A715-79G
(DMI sys_vendor "Acer", product_name "Aspire A715-79G", board_name
"Aspire A715-79G", bios_vendor "INSYDE Corp.", bios_version "1.07.06RAC1")
using the ACPI CLV0001 (\_SB.DCHU) _DSM interface
(GUID 93f224e4-fbdc-4bbf-add6-db71bdc0afad) to expose a standard Linux
multicolor LED device (rgb:kbd_backlight).

This laptop exposes its keyboard RGB interface through the CLV0001 DCHU
ACPI device rather than the WMI GUIDs handled by acer-wmi.c, so this RFC
proposes a small standalone driver for review rather than extending
acer-wmi.

Confirmed findings (static DSDT/SSDT AML analysis of BIOS 1.07.06RAC1):
- Device \_SB.DCHU has _HID "CLV0001", _UID 1, and _STA returning 0x0F on
  the audited host. No SSDT table references DCHU, CLV0001, or this GUID.
- \_SB.DCHU._DSM matches GUID 93f224e4-fbdc-4bbf-add6-db71bdc0afad and
  ignores Arg1 (revision).
- _DSM omits Case (0x00): calling function 0 falls through to integer
  0x80000002 instead of returning a capability bitmap buffer.
- Function 0x67 is present and dispatches to SCMD, which reads Arg3[0] as
  a Buffer and extracts bits 0..31 via CreateField(ARGP, Zero, 0x20, BINT)
  (little-endian in ASL). The driver therefore passes a 4-byte __le32
  ACPI_TYPE_BUFFER inside the 1-element ACPI_TYPE_PACKAGE.
- SCMD unconditionally returns integer 0x67 even if ^^PC00.LPCB.EC.ECOK is
  0 or ECMD skips internally (FLSH != 0 or mutex timeout). Checking
  ret_val == 0x67 confirms AML dispatch only, not EC execution success.
- Subcommand payloads observed in AML:
  * 0xE007F001 / 0xE0003001 -> EC {0x03, 0x00, 0xC4, 0x0C, 0x3F|0x20, ...}
  * 0xF4000000 | brightness -> EC {0x05, 0x00, 0xCA, 0x06, val, 0, 0, 0}
  * 0xF0000000 | packed     -> EC {0x05, 0x00, 0xCA, 0x03, b, r, g, 0}

Design highlights:
- Uses pure devm_led_classdev_multicolor_register() and registers
  devm_add_action_or_reset() to disable the backlight on probe failure or
  unbind.
- Uses DMI_EXACT_MATCH() on both the driver DMI gate and the narrow
  function-0 bypass quirk, requiring all five audited DMI fields
  (SYS_VENDOR, PRODUCT_NAME, BOARD_NAME, BIOS_VENDOR, BIOS_VERSION) to
  match verbatim before skipping the function-0 bitmap check.
- Rejects _DSM fallback error values by requiring ret_val == (u32)func
  (while documenting that this checks AML dispatch only).
- Clamps brightness and subled intensity to 0..255 and serializes _DSM
  evaluations and state mutations under a single mutex with
  lockdep_assert_held() on internal locked helpers.
- Intentionally excludes fan monitoring/control, FlexiKey, FlexiCharger,
  custom /dev nodes, custom IOCTLs, and direct EC access.

Testing status / NOT verified on hardware:
- Physical hardware testing has NOT been performed.
- This unsigned out-of-tree module has NOT been loaded on the host, which
  currently runs with Secure Boot enabled and only distribution/vendor
  keys enrolled.
- The following runtime behaviors remain UNVERIFIED assumptions pending a
  future hardware test:
  * Physical RGB LED output and actual color response.
  * BGR channel order and the inherited 1-zone scaling (180/255, 200/255).
  * Brightness-zero behavior: brightness == 0 followed by a color write
    issues two independent EC commands (0xCA 0x06 0, then 0xCA 0x03 b r g);
    whether EC firmware keeps the LEDs dark or re-enables them is unknown.
  * EC execution stability, ECOK state at runtime, and suspend/resume.
- Verified statically only: prior isolated kernel module build against
  Fedora 45 kernel 7.3.9-300.fc45.x86_64 (0 errors, 0 warnings) and
  checkpatch.pl.

Note on MAINTAINERS:
- A MAINTAINERS entry is intentionally deferred pending maintainer
  confirmation of driver placement and designated maintainer identity.

Feedback requested:
- Whether this should live as a standalone driver or under a shared
  Clevo/Insyde DCHU helper.
- Preferred handling of the missing _DSM function-0 bitmap quirk.
- Whether brightness == 0 should skip the trailing color-write command
  once runtime testing is performed.

Signed-off-by: Rishi <royalrishiraj123@gmail.com>
---
 drivers/platform/x86/Kconfig     |  13 ++
 drivers/platform/x86/Makefile    |   1 +
 drivers/platform/x86/acer-dchu.c | 386 +++++++++++++++++++++++++++++++
 3 files changed, 400 insertions(+)
 create mode 100644 drivers/platform/x86/acer-dchu.c

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -165,6 +165,19 @@ config ACERHDF
 	  If you have an Acer Aspire One netbook, say Y or M
 	  here.
 
+config ACER_DCHU_RGB
+	tristate "Acer Aspire A715-79G (DCHU) RGB keyboard backlight"
+	depends on ACPI
+	depends on DMI
+	depends on LEDS_CLASS_MULTICOLOR
+	help
+	  Experimental driver supporting 1-zone RGB keyboard backlight control
+	  on the Acer Aspire A715-79G via the ACPI CLV0001 DCHU _DSM interface
+	  (GUID 93f224e4-fbdc-4bbf-add6-db71bdc0afad).
+
+	  If you choose to compile this driver as a module, it will be called
+	  acer-dchu.
+
 config ACER_WIRELESS
         tristate "Acer Wireless Radio Control Driver"
         depends on ACPI
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -15,6 +15,7 @@ obj-$(CONFIG_EMDOOR_INTEL_WMI)		+= emdoor-intel-wmi.o
 
 # Acer
+obj-$(CONFIG_ACER_DCHU_RGB)	+= acer-dchu.o
 obj-$(CONFIG_ACERHDF)		+= acerhdf.o
 obj-$(CONFIG_ACER_WIRELESS)	+= acer-wireless.o
 obj-$(CONFIG_ACER_WMI)		+= acer-wmi.o
 obj-$(CONFIG_ACER_WMI_BATTERY)	+= acer-wmi-battery.o
diff --git a/drivers/platform/x86/acer-dchu.c b/drivers/platform/x86/acer-dchu.c
new file mode 100644
index 000000000000..000000000000
--- /dev/null
+++ b/drivers/platform/x86/acer-dchu.c
@@ -0,0 +1,386 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Experimental RGB-only Acer Aspire A715-79G DCHU LED driver
+ *
+ * Uses ACPI _DSM on CLV0001 (GUID 93f224e4-fbdc-4bbf-add6-db71bdc0afad) and
+ * registers a standard Linux multicolor LED device (rgb:kbd_backlight).
+ *
+ * Intentionally excludes fan monitoring/control, FlexiKey, FlexiCharger,
+ * custom /dev/acer_io nodes, and custom IOCTLs.
+ */
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/acpi.h>
+#include <linux/dmi.h>
+#include <linux/led-class-multicolor.h>
+#include <linux/leds.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+
+#define ACER_DCHU_HID				"CLV0001"
+#define ACER_DCHU_DSM_REV			0x00
+
+#define ACER_CMD_SET_KB_RGB_LEDS		0x67
+#define ACER_CMD_SET_KB_LEDS_ZONE_0		0xF0000000U
+#define ACER_CMD_SET_KB_LEDS_BRIGHTNESS		0xF4000000U
+#define ACER_CMD_KB_STATUS_BASE			0xE0000000U
+#define ACER_CMD_KB_STATUS_ENABLE		0x0007F001U
+#define ACER_CMD_KB_STATUS_DISABLE		0x00003001U
+
+#define ACER_DCHU_MAX_BRIGHTNESS		0xFFU
+
+static const guid_t acer_dchu_guid =
+	GUID_INIT(0x93f224e4, 0xfbdc, 0x4bbf,
+		  0xad, 0xd6, 0xdb, 0x71, 0xbd, 0xc0, 0xaf, 0xad);
+
+struct acer_dchu_rgb_data {
+	struct acpi_device *adev;
+	struct mutex lock; /* Serializes _DSM evaluations, enabled, and brightness */
+	struct led_classdev_mc mc_cdev;
+	struct mc_subled subleds[3];
+	u8 brightness;
+	bool enabled;
+};
+
+static const struct dmi_system_id acer_dchu_dmi_table[] = {
+	{
+		.ident = "Acer Aspire A715-79G",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Aspire A715-79G"),
+		},
+	},
+	{ }
+};
+
+/*
+ * BIOS 1.07.06RAC1 omits Case (0x00) in \_SB.DCHU._DSM and returns integer
+ * 0x80000002 instead of a capability bitmap buffer. Limit the bypass strictly
+ * to the statically audited firmware revision (alongside acer_dchu_dmi_table,
+ * this exact-matches SYS_VENDOR, PRODUCT_NAME, BOARD_NAME, BIOS_VENDOR, and
+ * BIOS_VERSION).
+ */
+static const struct dmi_system_id acer_dchu_no_func0_dmi_table[] = {
+	{
+		.ident = "Acer Aspire A715-79G BIOS 1.07.06RAC1",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Aspire A715-79G"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "Aspire A715-79G"),
+			DMI_EXACT_MATCH(DMI_BIOS_VENDOR, "INSYDE Corp."),
+			DMI_EXACT_MATCH(DMI_BIOS_VERSION, "1.07.06RAC1"),
+		},
+	},
+	{ }
+};
+
+static u8 acer_dchu_clamp_u8(unsigned int val)
+{
+	return (u8)min(val, ACER_DCHU_MAX_BRIGHTNESS);
+}
+
+static u8 acer_dchu_clamp_brightness(enum led_brightness brightness)
+{
+	int val = (int)brightness;
+
+	if (val < 0)
+		return 0;
+	return (u8)min_t(unsigned int, (unsigned int)val,
+			 ACER_DCHU_MAX_BRIGHTNESS);
+}
+
+static u32 acer_dchu_pack_color(unsigned int red, unsigned int green,
+				unsigned int blue, bool scale_1zone)
+{
+	u8 r = acer_dchu_clamp_u8(red);
+	u8 g = acer_dchu_clamp_u8(green);
+	u8 b = acer_dchu_clamp_u8(blue);
+
+	if (scale_1zone) {
+		r = (u8)((180U * r) / 255U);
+		b = (u8)((200U * b) / 255U);
+	}
+
+	/* Firmware expects BGR-packed payload: (blue << 16) | (red << 8) | green */
+	return ((u32)b << 16) | ((u32)r << 8) | (u32)g;
+}
+
+static int acer_dchu_validate_int_response(const union acpi_object *obj, u32 *out)
+{
+	if (!obj)
+		return -ENODATA;
+	if (obj->type != ACPI_TYPE_INTEGER)
+		return -EPROTO;
+	if (out)
+		*out = (u32)obj->integer.value;
+	return 0;
+}
+
+static bool acer_dchu_func_in_bitmap(const u8 *buf, u32 len, u64 func)
+{
+	u64 byte_idx = func / 8;
+	u8 bit_mask = (u8)(1U << (func % 8));
+
+	if (!buf || byte_idx >= len)
+		return false;
+	return (buf[byte_idx] & bit_mask) != 0;
+}
+
+/*
+ * Check whether _DSM supports a function index >= 64 (0x67 = 103).
+ * acpi_check_dsm() takes a u64 bitmask (functions 0..63 only), so shifting
+ * BIT_ULL(0x67) would be undefined behavior. Query ACPI _DSM function 0
+ * directly and inspect the returned capability bitmap instead.
+ */
+static bool acer_dchu_dsm_supports_func(acpi_handle handle, u64 func)
+{
+	union acpi_object *obj;
+	bool supported = false;
+
+	if (!acpi_has_method(handle, "_DSM"))
+		return false;
+
+	obj = acpi_evaluate_dsm(handle, &acer_dchu_guid, ACER_DCHU_DSM_REV,
+				0, NULL);
+	if (!obj)
+		return false;
+
+	if (obj->type == ACPI_TYPE_BUFFER)
+		supported = acer_dchu_func_in_bitmap(obj->buffer.pointer,
+						     obj->buffer.length, func);
+
+	ACPI_FREE(obj);
+	return supported;
+}
+
+static int acer_dchu_eval_dsm_locked(struct acer_dchu_rgb_data *data, u64 func,
+				     u32 arg, u32 *result)
+{
+	/*
+	 * \_SB.DCHU.SCMD reads Arg3[0] as a Buffer and extracts bits 0..31 via
+	 * CreateField(ARGP, Zero, 0x20, BINT), which is little-endian in ASL.
+	 */
+	__le32 payload = cpu_to_le32(arg);
+	union acpi_object argv4_elem = {
+		.buffer.type = ACPI_TYPE_BUFFER,
+		.buffer.length = sizeof(payload),
+		.buffer.pointer = (u8 *)&payload,
+	};
+	union acpi_object argv4 = {
+		.package.type = ACPI_TYPE_PACKAGE,
+		.package.count = 1,
+		.package.elements = &argv4_elem,
+	};
+	union acpi_object *obj;
+	acpi_handle handle;
+	u32 ret_val = 0;
+	int ret;
+
+	lockdep_assert_held(&data->lock);
+
+	handle = acpi_device_handle(data->adev);
+	if (!handle)
+		return -ENODEV;
+
+	obj = acpi_evaluate_dsm(handle, &acer_dchu_guid, ACER_DCHU_DSM_REV,
+				func, &argv4);
+
+	ret = acer_dchu_validate_int_response(obj, &ret_val);
+	ACPI_FREE(obj);
+	if (ret)
+		return ret;
+
+	/*
+	 * Reject _DSM fallback errors (e.g. 0x80000002). Note: in DSDT AML,
+	 * SCMD returns func (0x67) unconditionally even if ECOK == 0 or ECMD
+	 * fails internally, so this confirms AML dispatch, not EC completion.
+	 */
+	if (ret_val != (u32)func)
+		return -EIO;
+
+	if (result)
+		*result = ret_val;
+	return 0;
+}
+
+static int acer_dchu_set_kb_status_locked(struct acer_dchu_rgb_data *data, bool enable)
+{
+	u32 arg = ACER_CMD_KB_STATUS_BASE |
+		  (enable ? ACER_CMD_KB_STATUS_ENABLE : ACER_CMD_KB_STATUS_DISABLE);
+	int ret;
+
+	lockdep_assert_held(&data->lock);
+
+	ret = acer_dchu_eval_dsm_locked(data, ACER_CMD_SET_KB_RGB_LEDS, arg, NULL);
+	if (!ret)
+		data->enabled = enable;
+	return ret;
+}
+
+static int acer_dchu_set_kb_status(struct acer_dchu_rgb_data *data, bool enable)
+{
+	int ret;
+
+	mutex_lock(&data->lock);
+	ret = acer_dchu_set_kb_status_locked(data, enable);
+	mutex_unlock(&data->lock);
+	return ret;
+}
+
+static void acer_dchu_disable_action(void *ctx)
+{
+	struct acer_dchu_rgb_data *data = ctx;
+
+	mutex_lock(&data->lock);
+	if (data->enabled)
+		acer_dchu_set_kb_status_locked(data, false);
+	mutex_unlock(&data->lock);
+}
+
+static int acer_dchu_brightness_set(struct led_classdev *led_cdev,
+				    enum led_brightness brightness)
+{
+	struct led_classdev_mc *mc_cdev = lcdev_to_mccdev(led_cdev);
+	struct acer_dchu_rgb_data *data =
+		container_of(mc_cdev, struct acer_dchu_rgb_data, mc_cdev);
+	u8 clamped_brightness = acer_dchu_clamp_brightness(brightness);
+	u32 packed;
+	int ret;
+
+	/*
+	 * Note: brightness == 0 followed by a color write issues two separate
+	 * EC commands (0xCA 0x06 0, then 0xCA 0x03 b r g). EC firmware behavior
+	 * for brightness-zero remains unverified pending runtime testing.
+	 */
+	mutex_lock(&data->lock);
+	ret = acer_dchu_eval_dsm_locked(data, ACER_CMD_SET_KB_RGB_LEDS,
+					ACER_CMD_SET_KB_LEDS_BRIGHTNESS |
+					(u32)clamped_brightness,
+					NULL);
+	if (ret)
+		goto out_unlock;
+
+	packed = acer_dchu_pack_color(mc_cdev->subled_info[0].intensity,
+				      mc_cdev->subled_info[1].intensity,
+				      mc_cdev->subled_info[2].intensity,
+				      true);
+
+	ret = acer_dchu_eval_dsm_locked(data, ACER_CMD_SET_KB_RGB_LEDS,
+					ACER_CMD_SET_KB_LEDS_ZONE_0 | packed,
+					NULL);
+	if (ret)
+		goto out_unlock;
+
+	data->brightness = clamped_brightness;
+
+out_unlock:
+	mutex_unlock(&data->lock);
+	return ret;
+}
+
+static int acer_dchu_rgb_probe(struct platform_device *pdev)
+{
+	struct acpi_device *adev = ACPI_COMPANION(&pdev->dev);
+	struct acer_dchu_rgb_data *data;
+	acpi_handle handle;
+	int ret;
+
+	if (!adev)
+		return -ENODEV;
+
+	if (!dmi_check_system(acer_dchu_dmi_table))
+		return -ENODEV;
+
+	handle = acpi_device_handle(adev);
+	if (!handle)
+		return -ENODEV;
+
+	if (!acer_dchu_dsm_supports_func(handle, ACER_CMD_SET_KB_RGB_LEDS)) {
+		if (!acpi_has_method(handle, "_DSM") ||
+		    !dmi_check_system(acer_dchu_no_func0_dmi_table))
+			return dev_err_probe(&pdev->dev, -ENODEV,
+					     "DCHU _DSM function 0x%x not advertised by firmware\n",
+					     ACER_CMD_SET_KB_RGB_LEDS);
+		dev_info(&pdev->dev,
+			 "Using audited BIOS quirk: skipping _DSM function 0 check\n");
+	}
+
+	data = devm_kzalloc(&pdev->dev, sizeof(*data), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->adev = adev;
+	mutex_init(&data->lock);
+	platform_set_drvdata(pdev, data);
+
+	data->subleds[0].color_index = LED_COLOR_ID_RED;
+	data->subleds[0].intensity = ACER_DCHU_MAX_BRIGHTNESS;
+	data->subleds[0].max_intensity = ACER_DCHU_MAX_BRIGHTNESS;
+	data->subleds[1].color_index = LED_COLOR_ID_GREEN;
+	data->subleds[1].intensity = ACER_DCHU_MAX_BRIGHTNESS;
+	data->subleds[1].max_intensity = ACER_DCHU_MAX_BRIGHTNESS;
+	data->subleds[2].color_index = LED_COLOR_ID_BLUE;
+	data->subleds[2].intensity = ACER_DCHU_MAX_BRIGHTNESS;
+	data->subleds[2].max_intensity = ACER_DCHU_MAX_BRIGHTNESS;
+
+	data->mc_cdev.subled_info = data->subleds;
+	data->mc_cdev.num_colors = ARRAY_SIZE(data->subleds);
+	data->mc_cdev.led_cdev.name = "rgb:kbd_backlight";
+	data->mc_cdev.led_cdev.max_brightness = ACER_DCHU_MAX_BRIGHTNESS;
+	data->mc_cdev.led_cdev.brightness = ACER_DCHU_MAX_BRIGHTNESS;
+	data->mc_cdev.led_cdev.brightness_set_blocking = acer_dchu_brightness_set;
+
+	ret = acer_dchu_set_kb_status(data, true);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "Failed to enable DCHU keyboard backlight\n");
+
+	ret = devm_add_action_or_reset(&pdev->dev, acer_dchu_disable_action, data);
+	if (ret)
+		return ret;
+
+	/* Pure devm registration: do NOT call devm_*_unregister manually */
+	return devm_led_classdev_multicolor_register(&pdev->dev, &data->mc_cdev);
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int acer_dchu_rgb_suspend(struct device *dev)
+{
+	struct acer_dchu_rgb_data *data = dev_get_drvdata(dev);
+
+	return acer_dchu_set_kb_status(data, false);
+}
+
+static int acer_dchu_rgb_resume(struct device *dev)
+{
+	struct acer_dchu_rgb_data *data = dev_get_drvdata(dev);
+
+	return acer_dchu_set_kb_status(data, true);
+}
+#endif
+
+static DEFINE_SIMPLE_DEV_PM_OPS(acer_dchu_rgb_pm_ops,
+				acer_dchu_rgb_suspend, acer_dchu_rgb_resume);
+
+static const struct acpi_device_id acer_dchu_acpi_ids[] = {
+	{ ACER_DCHU_HID, 0 },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, acer_dchu_acpi_ids);
+
+static struct platform_driver acer_dchu_rgb_driver = {
+	.probe = acer_dchu_rgb_probe,
+	.driver = {
+		.name = "acer-dchu-rgb",
+		.acpi_match_table = acer_dchu_acpi_ids,
+		.pm = pm_sleep_ptr(&acer_dchu_rgb_pm_ops),
+	},
+};
+module_platform_driver(acer_dchu_rgb_driver);
+
+MODULE_DESCRIPTION("Experimental RGB-only Acer Aspire 7 A715-79G DCHU LED driver");
+MODULE_LICENSE("GPL");
-- 
2.47.0
