Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284913;
	b=GpiLnA3DosvRfhfccpRF/wTS48abj5QO/iBUhy0vy3kIToaRiUcbu5GT0OUEA2eAzx9f
	 wkmTaLuCp0tgzu+e/G/rJ3buLVERQw/x0N+I+LPUCZ3Gj3wiM1M+GhpWfS5vPH1+zA5hP
	 tGkFiodlxZfozi6lH1IovesH1hgLchvC4VORdboQjMmI8xyA7cum0YJDxm4YREUzrsPF6
	 DlwYSpIG79W8NZXjPXRxUjCnuCKXh8ZpGnnwl1MNK+8cnOq8RZwyERZFCJgleJ9e3w9rO
	 AZtJfvlzJYiKl+ctWP9s8tlOc26DpQEqGpTmerkEEQB9qIPdoYff4c8yE2bJKV7WMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yW2x9p1WpDW8Kbdnm8x8Afo2Y6HRjtQU3rPN45nqtAI=;
	b=Nakp5c040tnJAuEKRGfdzOUzEIPl/L+6GOwkEFf0LqmkBPyD9BZue/zlHifRcoelM/Wu
	 v9PquwIG2Cl5SVg90xtM8ER4RUPOpSsYjveb9Gim/GVRgc3b1qxs8WlKRa9HztGOtvEoo
	 wtykmRMgf7iqd6EPaR382NP94EMfECnEoDVNAESYR8hNWAXIkVYjihhK+XEcntr9RD/Yy
	 jJkbk2P8G8iJ/hGR25uyc953asJGR2AC0CYncOBhseJFOkpVptstyReVj7MTnwlkrV1Ub
	 PBNROTUmQHiNrKv/611CN3rMhD5dGyEw1O+DwKTj2FSnXmnqJR8uPqy6oHKqAz/TFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUtqyNIi;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454CE606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUtqyNIi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2923514f8f.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 03:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284910; x=1798889710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yW2x9p1WpDW8Kbdnm8x8Afo2Y6HRjtQU3rPN45nqtAI=;
        b=CUtqyNIid2+LUwzb+R/MbPN/sInBemh4kt1o4xyUw5XmKfUPR88rwE4r0ekR+AVXPp
         896/yT877eK0r4I+ZOCypAujWm6RZuAZgfcXXC7dWGF+L/93GOwCA81KHmkNG+7sm15v
         F7oJsShBacT+9NOuwcdyh6Q7plxNfnWKNhv8JQcW69uogQ2xm73JdbjEjKZESwItzXjI
         +FNfPFh9kPFbIca3xBanfjtT/SWaBClgmnl8dOv31yyWtF6O8cujtYzTAKcZSZ1y6X+G
         08U5UtUOc85vPEPzw+AutsaIhQ2JCSxGCrO9aWmIxk8Mo/T60Zt2kgoSkZoU9EC/V/Xv
         SaTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284910; x=1798889710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yW2x9p1WpDW8Kbdnm8x8Afo2Y6HRjtQU3rPN45nqtAI=;
        b=b6FTjcM3o1DLP4kkYyy7BndELYHb4B9vpceoQErBBgSZABBBX0BjEck0TMf3l0yxbh
         8NoAE8nVx6tjBjEsKjYyIiLg6+UVh0psPPBpDD6dGXVkJkwB5z2WaVqChycVu5YMmMlR
         OOVdptF4fGyJzY1wwywYdJa3gZMY0eqRn4NyIuZgcZt0YCeJZFSmVGcrwNj/2WkxZGAa
         p9BqZZuRQyIkWuIbdxdlxiKHn5iMNysDPUmBo/D00IwdErLh7evK2UnaLv3+x+z2//sw
         KknqJ/8Dv7m4Ax4o8yINDeqHikugZGtjye2Y6L20D8VUKYPH1l1gtw/NpnPA2gIX+aWb
         Jq+w==
X-Forwarded-Encrypted: i=1; AL+hErGT2sOz3l+L391GFvpFACp4/4Ftup9ubNhHa/SE9AYwtlMA6UaE5XNq5tEEWzTvpg38yO5LSNc2dzKcYwsRXeL1yk15@vger.kernel.org
X-Gm-Message-State: AB4q+uFTQipVlBF1WiGimlrFsN86WwSZ51qqyEKVr41AvXGtOK8Ir4Il
	WX/mstffrivMZTw1d2JTmrj8O+5LPRytCSxURFIMA3RTl7vFzgYAw3tS
X-Gm-Gg: AZFdTZf0tjPVOUNKYSa2uj27X8FqCmpngwlGD6VZkrnjXGh1T7+xlTQn+7yTRweMJPC
	RtK0HTJLfeZyYIGdSl82DbEO48XbPiEUKRYzDWzYql2PymlmTp90Lbu+0z2rGgAOi4nOpWEG348
	NTmJExZGN0wCh8tmlhMRmpxGsutGPhDxIj22NE+XCJQZcfWE+sCI5+2EORrlAckv/rpVkZ3igLW
	RvpaAohRb/RjnkZqbqvhlp3xpyg6MBo622xb/3dn5ZYL6zA6ptrML1j4zx4wUdyGFaus56guoMr
	8fBQ0U5N5QPXASMwdbhkX6yLdBp6Y3/0DjpdLn+kVpDjcXa8DW7l/ag+EtRCYIKGqwJvJhPkvkb
	mxO6ZK4nXGRe9cRLKZBpOr1KA8wvaTZcnj8Uvpm0b2vt4NXjGPl5HJtpWnKjuUa2U6Fe0TCvpan
	JiJ+vtAUabPDowCVxrzPR5B8e9UyC9WmxnhmkjjVt38mWuHeuFi1odBemRrF2H0GLGXYwZqTIoU
	vV4mGqcCx+T5TcKz41Lhw88fGfHuClVryMwObP7AbRhCxu31ehEEFw0BBF3EpxdhCRB3mdSzuhb
	xh2XVhDZZmPOpyfhjOLFxsTkAljpEq+Projphzk3i1X0HMmwHtPjzslnseOD9scczEK/PkC2H1K
	Rz722hEztFqchkqMQgR87QehcJSOoKE5uqTczwqv4v1kN1oY=
X-Received: by 2002:a05:6000:41d1:b0:4ec:3253:79c3 with SMTP id ffacd0b85a97d-4f00e1d868emr22850144f8f.52.1798284910308;
        Sat, 26 Dec 2026 03:35:10 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm46420765f8f.50.2026.12.26.03.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:35:09 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: "Lee, Chun-Yi" <jlee@suse.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: acer-wmi: Add hwmon support for Predator PA08-I51
Date: Sat, 26 Dec 2026 11:34:52 +0000
Message-ID: <20261226113453.120717-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Acer Predator Atlas 8 handheld (PA08-I51) implements the
GetGamingSysInfo() sensor interface, but its firmware reports its two
fan speeds with sensor IDs 0x04 and 0x08 instead of the CPU and GPU fan
IDs 0x02 and 0x06. The supported sensor bitmap is 0x8D (IDs 1, 3, 4 and
8), so the fans are currently not exposed.

Allow a quirk to override the fan sensor IDs and enable hwmon for this
model. The platform profile interface is not enabled because reading
the current profile fails on this firmware.

Tested on a PA08-I51 (BIOS V1.05, EC 1.3): fan1_input matches the CPU
fan speed read from the EC (about 2350 RPM), fan2_input reads 0 while
the second fan is stopped, and temp1_input/temp3_input match the EC CPU
and external temperatures. The platform profile and rfkill are
unaffected.

This patch was drafted with an LLM coding assistant (opencode with
Claude Opus 5.5) from my ACPI table dumps and EC readings; I reviewed
the code and tested it on the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v2:
 - None. Sent again as 1/2 of a series, because the new 2/2 (fan
   control) builds on it.

v1: https://lore.kernel.org/r/20261212135500.55742-1-mezigore@gmail.com

 drivers/platform/x86/acer-wmi.c | 35 +++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 8b28f4610..d0460bb0a 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -137,7 +137,9 @@ enum acer_wmi_predator_v4_sensor_id {
 	ACER_WMID_SENSOR_CPU_TEMPERATURE	= 0x01,
 	ACER_WMID_SENSOR_CPU_FAN_SPEED		= 0x02,
 	ACER_WMID_SENSOR_EXTERNAL_TEMPERATURE_2 = 0x03,
+	ACER_WMID_SENSOR_CPU_FAN_SPEED_2	= 0x04,
 	ACER_WMID_SENSOR_GPU_FAN_SPEED		= 0x06,
+	ACER_WMID_SENSOR_GPU_FAN_SPEED_2	= 0x08,
 	ACER_WMID_SENSOR_GPU_TEMPERATURE	= 0x0A,
 };
 
@@ -407,6 +409,7 @@ struct quirk_entry {
 	bool platform_profile;
 	bool pwm;
 	bool commun_bluetooth;
+	const enum acer_wmi_predator_v4_sensor_id *fan_sensors;
 };
 
 static struct quirk_entry *quirks;
@@ -519,6 +522,17 @@ static struct quirk_entry quirk_acer_predator_pt14_51 = {
 	.pwm = true,
 };
 
+/* Fan sensor IDs used by the Predator Atlas 8 firmware instead of 0x02/0x06 */
+static const enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_sensors_2[] = {
+	[0] = ACER_WMID_SENSOR_CPU_FAN_SPEED_2,
+	[1] = ACER_WMID_SENSOR_GPU_FAN_SPEED_2,
+};
+
+static struct quirk_entry quirk_acer_predator_pa08_i51 = {
+	.hwmon = true,
+	.fan_sensors = acer_wmi_fan_sensors_2,
+};
+
 static struct quirk_entry quirk_acer_predator_v4 = {
 	.hwmon = true,
 	.platform_profile = true,
@@ -754,6 +768,15 @@ static const struct dmi_system_id acer_quirks[] __initconst = {
 		},
 		.driver_data = &quirk_acer_nitro_anv16_71,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Acer Predator PA08-I51",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+		.driver_data = &quirk_acer_predator_pa08_i51,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "Acer Predator PH315-53",
@@ -3013,6 +3036,14 @@ static const enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_channel_to_sensor_
 	[1] = ACER_WMID_SENSOR_GPU_FAN_SPEED,
 };
 
+static enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_sensor_id(int channel)
+{
+	if (quirks->fan_sensors)
+		return quirks->fan_sensors[channel];
+
+	return acer_wmi_fan_channel_to_sensor_id[channel];
+}
+
 static const enum acer_wmi_gaming_fan_id acer_wmi_fan_channel_to_fan_id[] = {
 	[0] = ACER_WMID_CPU_FAN,
 	[1] = ACER_WMID_GPU_FAN,
@@ -3040,7 +3071,7 @@ static umode_t acer_wmi_hwmon_is_visible(const void *data,
 
 		fallthrough;
 	case hwmon_fan:
-		sensor_id = acer_wmi_fan_channel_to_sensor_id[channel];
+		sensor_id = acer_wmi_fan_sensor_id(channel);
 		break;
 	default:
 		return 0;
@@ -3080,7 +3111,7 @@ static int acer_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 		return 0;
 	case hwmon_fan:
 		command |= FIELD_PREP(ACER_PREDATOR_V4_SENSOR_INDEX_BIT_MASK,
-				      acer_wmi_fan_channel_to_sensor_id[channel]);
+				      acer_wmi_fan_sensor_id(channel));
 
 		ret = WMID_gaming_get_sys_info(command, &result);
 		if (ret < 0)
-- 
2.56.1

