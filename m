Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798747215;
	b=KcHmL/S6vWve3F3VqNYucXgNuQtPULFt1PMcvT7c5+4cl1WpSzsTJuflZNYZOkZTy3OI
	 oRYc/uSOP4DOlZ/r1e51HBAwdCImXkXkk2rcjNwv65vLkl0D8ObtvPhlziYcXy0Ufuay1
	 fxkYq0sZgXVLjutdOdy+4DcvmKP7DqagTUoEHt2GaAH+z+tb05neEsAyx3HqOEF7ZsWKj
	 PzU/85bgH20KqGDDF1KFVBZX9QISZwR/V8JZ+1FLKV6EiIjrETO8eAyEaGuPDWy+3g/lQ
	 Y4qa9ywOdFXG1qt+D7cstsDcxGMQJrFxS5bC2dHeWnNyBvuJfWP5Bq7K6WGonqzULQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747215;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sgf+tME5p2DgXaXPZUucA+tbvmBCN3+MFuet3U6LO2A=;
	b=HX1IEb714DHfMkY2UUgy6pS9LteoXbwb2iPh8iGcwGGranVNZHHJWJ7Cm6b8PinfOJ6K
	 /lGt0ZA7uYqMWQV0Xeo/0Wti+45xQYA3Gn4OzaTCd4cm5TUl0no3eXkHDWMnvZUuyGYrz
	 aDLZdZJY2ukx8gSAlD7NJXeZd6Dy6BT5Y7KqGmJFyDMvck7bLEogxdmsOlS7jOIOV7nC7
	 SgnSZIJ9xNHMQ3hzgszVIVRrdt9gf9+6NZ0i92QYqnP0gwmL7w+ticPNjM9TrwSmBwGnu
	 ZiVR41mDWBXZ8wvQEixVnXJjemtPZxKWNencDDUzb0i2LB9DQbMUh87Fti/7uLUuWWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRoaeI4b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4763606A68B
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 20:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRoaeI4b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798747215;
	b=Gy6AySvpi0o2f03N3yFVCfNBKR0rgTHRMXUW442NQ4pwfX55p6oPwwFstIfr8oBCsUBZ
	 RpNkQePR/WZhA5cX6O4KlkhuPm11Db2EbKsF1dx9n2sSYca2/eabNx7wvNFJ4hjJzJ44I
	 rCjeu4Y6d82YKbYjYjbtR6ZQhRqjTrV+NBGqulbYK5BOPmkLKAyqh9lFMId1vwTdDHkC1
	 fD/nM0sENYwZ+P4EY0f+u5T6LkfZ/IRykCQBJqxSdN77Vs9SE8KYpBaOZGV6SXfFgClrj
	 9PuLEC+SYLqpNTKs8P28v6L1XwRxMm0NEgN4E0n/ewevH0iR37U0/67fRaflgthYnsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798747215;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sgf+tME5p2DgXaXPZUucA+tbvmBCN3+MFuet3U6LO2A=;
	b=tgW1mobbmbgtgbUbD+jdvElEaPNXvVLIT2PrrcaWWprviimPGB9mjan8HQib2J/kbANH
	 OzdkvMQ1ViE/SmFceeDdg1sAgQBuIcCaN5zZ2vW97Hm0MXUjM/Yq3Z7OujGei+UVwfdXj
	 jEh4pvdVNmNRtsQ0C97Y49Tt187Ty6nfiuSOkUmYouWSWgajkQM0O1YfIUvvgAbQd0rNb
	 xssWD5ZdkWZJaeM+ferA1538/x9KR7xrfGUj2hsjelXSnPddBuAK2M8XxUQxcH6SYXg+2
	 lxL2olvJKWqsqLr9z8VE9c/Npgk0PQlOjbhMJEC9zUmObtUNFa61G3Xx5FMSPbiGXMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E4431F000D0;
	Thu, 31 Dec 2026 20:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798747215;
	bh=sgf+tME5p2DgXaXPZUucA+tbvmBCN3+MFuet3U6LO2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SRoaeI4bamy0GNbVv+FZ0rAIB+pO/E70YX3ViADgEN5amjqy18Kxd4AzyqDfHebqh
	 6BflIo6kgK70dDKngvPVIcW62sqFZK5v4EtOt7DCEj0P9RGKdEY5VaapvEDVDzKZ4a
	 tp767vgt+OcwZDhsbaI++R5Gg8NWgRC/hwAT4ztDI02ZeQfIRxQiw1x4ejbx3mCrt/
	 joq3AAYIFJshA9UaMx5eJR17VaWV3mpTp/DnqjOy25GPex/fI1/krqh1ZxduVnZ7f9
	 yR8osIkkyW0v1BjMHo+pbWG37Q2n5MOhhiGbEjL/BQriAgUeA8hRGpo7BWhxn0kYat
	 ygmY+4j6Evddg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBD2F54EC8;
	Thu, 31 Dec 2026 20:00:13 +0000 (UTC)
From: Jiatao Shen via B4 Relay <devnull+qq2524715857.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 04:00:14 +0800
Subject: [PATCH v2 2/3] platform/x86: bitland-mifs-wmi: use EC/ACPI thermal
 profile backend on TM2107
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
Message-Id: <20270101-b4-tm2107-v2-v2-2-61f924defe97@gmail.com>
References: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
In-Reply-To: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
To: Mingyou Chen <qby140326@gmail.com>, 
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Matias Civadda <matias.civadda2342001@gmail.com>, 
 platform-driver-x86@vger.kernel.org, Jiatao Shen <qq2524715857@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798747212; l=10917;
 i=qq2524715857@gmail.com; s=20261231; h=from:subject:message-id;
 bh=r1KI/jqLLId2+/mic408CJ1LYdebxLCtnq3KDs1e7Uo=;
 b=X/vLZpxb1UtXdn+6TFcNTfitSV5GcNnSmLjNWO55BrtjSCeNPBb1d//hJCiQHJ8uruH2xR3Lh
 lOWEztxApYqA7/HPlbOvnLtKVdAtJS+yRrR9QJUPLQPOah8Mrl6z1Wr
X-Developer-Key: i=qq2524715857@gmail.com; a=ed25519;
 pk=k8NTtf5jd3wGCxmLoIfVpRGejbu2lFbrCMZrMtodEDY=
X-Endpoint-Received: by B4 Relay for qq2524715857@gmail.com/20261231 with
 auth_id=2067
X-Original-From: Jiatao Shen <qq2524715857@gmail.com>
Reply-To: qq2524715857@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiatao Shen <qq2524715857@gmail.com>

Commit da028623c2a7 ("platform/x86: bitland-mifs-wmi: Fix TM2107 profile
handling") fixed MIFS return_code_at_end parsing on the TIMI Redmi Book
Pro 14 2022 (TM2107), allowing WMI function 0x0800
(WMI_FN_SYSTEM_PER_MODE) to return 0x8000 instead of -EIO.

However, live power measurements and inspection of the official
RMARB4B0P1111 BIOS SMM modules and ACPI tables show that WMI 0x0800 does
not actually control runtime thermal/power limits on this firmware:
- In OemWMISmmCallback.efi, 0xFB00/0x0800 writes 0/1/2 to offset 0x24F
  of the UEFI Setup NVRAM variable (causing unnecessary SPI flash writes
  on every toggle), calls OemOdmSmmService[+0x60], ignores its return
  status, and unconditionally returns 0x8000.
- In OemODMSmmServiceDriver.efi (protocol GUID
  d6ca51d1-6e56-4359-9aca-663a247d39cd), +0x60 (and +0x68..+0x88) are
  stubbed to return EFI_UNSUPPORTED.
- Consequently, changing profiles via WMI leaves the real APU wattage
  unchanged and out of sync with Fn+K.

In DSDT and SSDT7 (XMCC2107), runtime thermal profiles are implemented
via EC RAM offset 0x7E (ERAM.STNM, a dedicated 8-bit field) and ACPI
\_SB.PCI0.LPC0.EC0.HPTC():
- 2 = low-power   (HAC1 -> SDTP: STPL 15W, SPPT 20W, FPPT 35W)
- 1 = balanced    (HAC1 -> SDTP: STPL 35W, SPPT 50W, FPPT 60W)
- 3 = performance (HAC1 -> SDTP: STPL 48W, SPPT 54W, FPPT 65W)
Pressing Fn+K (_Q24 -> EV20(0x16)) reads \_SB.PCI0.LPC0.EC0.FUNR(0x16)
(STNM), cycles STNM (3 -> 2 -> 1 -> 3), writes STNM directly in AML,
calls HPTC(), and emits WMI event 0x16 (WMI_EVENT_PERFORMANCE_PLAN_ALT).
Neither HPTC() nor any other ACPI method writes STNM, so updating the
profile requires ec_write() on STNM before calling HPTC().

Add a dedicated DMI entry for AMD Ryzen TM2107 variants above the
existing TM2107 entry (preserving existing behavior for non-RMARB4B0P
variants such as Intel RMAAD4B0P*), guarded by:
1. Exact DMI vendor/product/board match plus BIOS version prefix
   "RMARB4B0P";
2. acpi_has_method() checks for both FUNR and HPTC;
3. Probe-time consistency check verifying FUNR(0x16) == ec_read(0x7e) <= 3.
If the safety check fails, skip registering platform_profile rather than
writing to an unverified EC offset or wearing Setup NVRAM via WMI 0x0800.
Add the ACPI_EC Kconfig dependency required for ec_read()/ec_write().

Tested on TIMI Redmi Book Pro 14 2022 (Ryzen 7 6800H, TM2107, BIOS
RMARB4B0P1111):
- power-saver (STNM=2): ~11W APU, ~1.15 GHz CPU, 1209 MHz iGPU
- balanced    (STNM=1): 35W STPL / 60W boost, 2200 MHz iGPU
- performance (STNM=3): 44-53W APU, ~3.0 GHz CPU, 2200 MHz iGPU
- Fn+K cycles STNM and immediately synchronizes platform_profile,
  power-profiles-daemon, amd-pstate-epp, and KDE PowerDevil.

Note: Developed with Google Antigravity (Gemini) assistance (BIOS/ACPI
analysis, patch drafting, and review); all changes were reviewed, built,
and tested on hardware by the submitter.

Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
---
 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 144 ++++++++++++++++++++++++++++++--
 2 files changed, 139 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 8097f51..e30ef9a 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -111,6 +111,7 @@ config GIGABYTE_WMI
 
 config BITLAND_MIFS_WMI
 	tristate "Bitland MIFS (MiInterface) WMI driver"
+	depends on ACPI_EC
 	depends on ACPI_WMI
 	depends on HWMON
 	depends on INPUT
diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index bdd14b2..af8b738 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -10,6 +10,7 @@
 #include <linux/acpi.h>
 #include <linux/array_size.h>
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/container_of.h>
 #include <linux/dev_printk.h>
 #include <linux/dmi.h>
@@ -23,6 +24,7 @@
 #include <linux/input/sparse-keymap.h>
 #include <linux/kernel.h>
 #include <linux/leds.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/notifier.h>
 #include <linux/platform_profile.h>
@@ -45,6 +47,15 @@
 #define BITLAND_MIFS_GUID	"B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B"
 #define BITLAND_EVENT_GUID	"46C93E13-EE9B-4262-8488-563BCA757FEF"
 
+#define TM2107_EC_STNM_REG	0x7e
+#define TM2107_FUNR_STNM	0x16
+#define TM2107_STNM_DEFAULT	0
+#define TM2107_STNM_BALANCED	1
+#define TM2107_STNM_LOW_POWER	2
+#define TM2107_STNM_PERFORMANCE	3
+#define TM2107_ACPI_FUNR	"\\_SB.PCI0.LPC0.EC0.FUNR"
+#define TM2107_ACPI_HPTC	"\\_SB.PCI0.LPC0.EC0.HPTC"
+
 enum bitland_mifs_operation {
 	WMI_METHOD_GET	= 0xFA00,
 	WMI_METHOD_SET	= 0xFB00,
@@ -100,6 +111,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool ec_acpi_profile;
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -127,6 +139,21 @@ static const struct bitland_mifs_quirks tm2107_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static const struct bitland_profile_entry tm2107_amd_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   TM2107_STNM_LOW_POWER },
+	{ PLATFORM_PROFILE_BALANCED,    TM2107_STNM_BALANCED },
+	{ PLATFORM_PROFILE_BALANCED,    TM2107_STNM_DEFAULT, .no_set = true },
+	{ PLATFORM_PROFILE_PERFORMANCE, TM2107_STNM_PERFORMANCE },
+};
+
+static const struct bitland_mifs_quirks tm2107_amd_quirks = {
+	.profile_entries = tm2107_amd_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(tm2107_amd_profile_entries),
+	.return_code_at_end = true,
+	.skip_ac_type_check = true,
+	.ec_acpi_profile = true,
+};
+
 static const struct bitland_profile_entry tm2135_profile_entries[] = {
 	{ PLATFORM_PROFILE_LOW_POWER,		0x02 },
 	{ PLATFORM_PROFILE_BALANCED,		0x01 },
@@ -170,6 +197,15 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 };
 
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TIMI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Redmi Book Pro 14 2022"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "TM2107"),
+			DMI_MATCH(DMI_BIOS_VERSION, "RMARB4B0P"),
+		},
+		.driver_data = (void *)&tm2107_amd_quirks,
+	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TIMI"),
@@ -292,7 +328,7 @@ struct bitland_fan_notify_data {
 
 struct bitland_mifs_wmi_data {
 	struct wmi_device *wdev;
-	struct mutex lock;		/* Protects WMI calls */
+	struct mutex lock;		/* Protects WMI and EC/ACPI calls */
 	struct mutex profile_lock;	/* Serializes profile changes */
 	struct led_classdev kbd_led;
 	struct notifier_block notifier;
@@ -309,6 +345,7 @@ struct bitland_mifs_wmi_data {
 	bool has_gpu_mode;
 	bool has_kb_mode;
 	bool has_fan_boost;
+	bool use_ec_profile;
 };
 
 static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
@@ -378,6 +415,81 @@ static bool bitland_mifs_fn_supported(struct bitland_mifs_wmi_data *data,
 	return bitland_mifs_wmi_call(data, &input, NULL) == 0;
 }
 
+static int tm2107_ec_funr_get(u8 *val)
+{
+	union acpi_object arg = {
+		.integer = {
+			.type = ACPI_TYPE_INTEGER,
+			.value = TM2107_FUNR_STNM,
+		},
+	};
+	struct acpi_object_list args = {
+		.count = 1,
+		.pointer = &arg,
+	};
+	unsigned long long res;
+	acpi_status status;
+
+	status = acpi_evaluate_integer(NULL, TM2107_ACPI_FUNR, &args, &res);
+	if (ACPI_FAILURE(status) || res > U8_MAX)
+		return -EIO;
+
+	*val = (u8)res;
+	return 0;
+}
+
+static bool tm2107_ec_profile_supported(void)
+{
+	u8 funr_val, ec_val;
+
+	if (!acpi_has_method(NULL, TM2107_ACPI_FUNR) ||
+	    !acpi_has_method(NULL, TM2107_ACPI_HPTC))
+		return false;
+
+	if (tm2107_ec_funr_get(&funr_val))
+		return false;
+
+	if (ec_read(TM2107_EC_STNM_REG, &ec_val))
+		return false;
+
+	return funr_val == ec_val && ec_val <= TM2107_STNM_PERFORMANCE;
+}
+
+static int tm2107_ec_profile_get(struct bitland_mifs_wmi_data *data, u8 *val)
+{
+	guard(mutex)(&data->lock);
+
+	return tm2107_ec_funr_get(val);
+}
+
+static int tm2107_ec_profile_set(struct bitland_mifs_wmi_data *data, u8 val)
+{
+	union acpi_object arg = {
+		.integer = {
+			.type = ACPI_TYPE_INTEGER,
+			.value = val,
+		},
+	};
+	struct acpi_object_list args = {
+		.count = 1,
+		.pointer = &arg,
+	};
+	acpi_status status;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = ec_write(TM2107_EC_STNM_REG, val);
+	if (ret)
+		return ret;
+
+	status = acpi_evaluate_object(NULL, TM2107_ACPI_HPTC, &args, NULL);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	return 0;
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -388,15 +500,23 @@ static int laptop_profile_get(struct device *dev,
 		.function = cpu_to_le16(WMI_FN_SYSTEM_PER_MODE),
 	};
 	struct bitland_mifs_output_head_rc result;
+	u8 mode_val;
 	size_t i;
 	int ret;
 
-	ret = bitland_mifs_wmi_call(data, &input, &result);
-	if (ret)
-		return ret;
+	if (data->use_ec_profile) {
+		ret = tm2107_ec_profile_get(data, &mode_val);
+		if (ret)
+			return ret;
+	} else {
+		ret = bitland_mifs_wmi_call(data, &input, &result);
+		if (ret)
+			return ret;
+		mode_val = result.data[0];
+	}
 
 	for (i = 0; i < quirks->num_profile_entries; i++) {
-		if (quirks->profile_entries[i].wmi_val == result.data[0]) {
+		if (quirks->profile_entries[i].wmi_val == mode_val) {
 			*profile = quirks->profile_entries[i].profile;
 			return 0;
 		}
@@ -473,6 +593,9 @@ static int bitland_profile_set(struct bitland_mifs_wmi_data *data,
 	if (!entry)
 		return -EOPNOTSUPP;
 
+	if (data->use_ec_profile)
+		return tm2107_ec_profile_set(data, entry->wmi_val);
+
 	if (!entry->battery &&
 	    (profile == PLATFORM_PROFILE_PERFORMANCE ||
 	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE)) {
@@ -1069,8 +1192,17 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	drv_data->has_fan_boost = drv_data->has_fan_speeds ||
 				  bitland_mifs_fn_supported(drv_data, WMI_FN_MAX_FAN_SWITCH);
 
+	if (drv_data->quirks->ec_acpi_profile) {
+		drv_data->use_ec_profile = tm2107_ec_profile_supported();
+		if (!drv_data->use_ec_profile)
+			dev_warn(&wdev->dev,
+				 "TM2107 EC/ACPI profile check failed, skipping\n");
+	}
+
 	/* Register platform profile only when supported by firmware */
-	if (bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE)) {
+	if (drv_data->use_ec_profile ||
+	    (!drv_data->quirks->ec_acpi_profile &&
+	     bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE))) {
 		drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME,
 								  drv_data,
 								  &laptop_profile_ops);

-- 
2.98.0


