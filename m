Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083715;
	b=rooJJ6KuCf4S1phboGWRZyZmjWUsLcCzQK3AHzhgulM3RV9+Vg9Ya9WudPZihZwexoZx
	 MOAFiZQxzHFzgP6hkYwe9bGEmwvvg9grczt9hgdkjULbJeMsdaWPHWKYdf2gW8sXMZL2O
	 XWGtYX4e6XecABgrwEmwjpK7cjL7x+iigTfZS6l4Dg7o+4CqJstuPBNHmS54LmogkQWbT
	 fN6jRGZuU9dnwZZAABus79Z2l7ELQTq+xkpqRVrAhb1vOJ3ownbePM3Yv10cqo1ohZh7C
	 e5sh8Fsq0HgrYslHtfPkGJgC5z9OyasxXv1AT3wgTOUXtnVPjI+FAf/oQi/lA4YR5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dYZStP5njgDC4ArcpxhJbAG0Gm8Pyf8P8XDjl65BfF8=;
	b=WPrH5E6uQw4I/jXJT4MI3eSrEmzHRv1O+nxtrllcNrATxftEGTU08v7pXGvZjK1SLD/V
	 p3Z444gqUMpxNT/rzspWNoRDnP+TKicFpMhRKkunHpyHR+qCvUYfhwuei6K8H+AfF/wgt
	 1ENiTzsCovTESIeMZ0FtjGsDQ8MbDEwLK+sdmmPCwgL5dt6PGYKOXiB6hmPsL/VsdddBu
	 PzSIwasxjfh9O5W9dZuwQuVLN3vhrhwzgNb1581e0gffOliBi242jctr27Ro30DIFmbF5
	 vtOoMwPSfM0//fB/URmf1/0pvO/Ok8Wd6esM7SkPFqxI48J6xGUzyI3k0HhkMvQbi2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlSDLkyy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A98606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlSDLkyy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so20811285e9.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 05:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797083714; x=1797688514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYZStP5njgDC4ArcpxhJbAG0Gm8Pyf8P8XDjl65BfF8=;
        b=VlSDLkyya3rww6FwJ358HOdTP1U91mcwCUNO7PUdXP9IhTLtlHOIXKbyihD39mN3ti
         paJG6kUvhoYf/1z+b9k0pOwFcjKYVuD08X505Fnxwslrm4xQApPrrBMC62TJxkqgDPxO
         yiiv8Km34mVo8ozJKJaaT3TKkbhV7zeD33Ic2lURDhBFWIqXfkploJ8xj8DW1HaFN/wc
         wS7N12tcKyN/GlBvuONFMRNMXboLJegfVsvaTD9obqsftMUHm4ycGZU6yUuekMR0cmk2
         na1oHM4fCTD5kvxSOu6Hl+hWOnSUORa5a4PTEQnNDKSh90JmfYN1Lz86tr2/4tlQJFPl
         lcsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083714; x=1797688514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYZStP5njgDC4ArcpxhJbAG0Gm8Pyf8P8XDjl65BfF8=;
        b=sqclOHncQbv3q4kvdz/6IahHPANJAbZiskeGIDoYLoGslRVmjqK6IoFxFKG3J7QwDl
         DnjIvksaW+NCoE8Q9rPS7SoiFWjAM8zjq389ChJ7bHx+4Bu0tDUBi4G+51ywWtM6h43B
         aZdNTND9EY+mJNCM4u4nvPzza7w/3QnkZohxZablxwSmhyz5ZFpfyEyjwAPI2wrOFEPs
         yb/kUzPDOdxBB5YZt4itK5IkdWV7ZtBAVsIE5Iiuu7z+i4kmaDK6kFcwhnpLIU8d+Yox
         X1JwgbReZP0Zqt9mv+Q5urYYZMOPxHNaOKvJdHkwa/T5bm68ziM6ZPZsDgQVQA06dnYU
         FYAw==
X-Forwarded-Encrypted: i=1; AL+hErGxQ0K9L1TcOkEH/7tgBQqkDt+PThf/8EjGs5kKJIaP6pAO1K+o7UJ+udrhY0FVsEJxGjFDMGuh1/l3GVVd4Kk8PmAf@vger.kernel.org
X-Gm-Message-State: APuU4Z/+JdtvZNkXvJGMkIq+aVBWKxtzuVxaJld211qOacMzqoBjXPRe
	uNzqM59N38l1fRyKmZBU9XCFgSil22fZUz1mCKQDi4oH+Q7rxc9dQlwY
X-Gm-Gg: AZFdTZdVZxI5rk2lFmmIRFopl3qVXDgYPgSw8BqrWFu8x2ObHfS3BSysnqMYZutBges
	CrEZX3uCA5K4txvUNBdm0XPuddU9MpCiIUAmBg3TYljqQJfyLGrN1BMm1nGsT7SjCkKeP+0+rla
	sPy7LALxCB7hjssgiwTu0WR3qwtGfJV/QeFwZEorp//mnMJU/S9/KP5NUEgs/3Z+Yzu47DFApzJ
	nU+jitQtkGi49ZANVYxDSVILyf/5TaIpE9QVfTRFOOrHMAnLjQiOChSY9U2ibfSjkNPmwpOEdhT
	EEigTqSXeUm/IYjP5c74keUNKmRy0MxLxrWlaRIxucaAXcyMjBrJXtW+JFJPZyLZ9nxLXY0LoaF
	KhwV11PK5BVmwTnzoSenwNr0/6nVK0tnMaIkT/WyAHHAHgoLWVbiorItZNDidDh3vuJEJ/+5ASz
	pJiCrT/RqoqFtJxIZgku2ILvOBnvbgofP+/c8fuAa0oDtLv0LcKsx4A8izYs75MwI8qRdMnFy0K
	Ibg6ZAv5zQPvE80inTFRXWd2nV9MKtkoY5bHGz4YcvLEN//OpZ5mGonFgwayN9pJAEg3mKxWnda
	zqBTquzDH06EoEPYQgyO89qfedBi23fEVvH6yMxoWQQkVFq03jXwDozWsTWeDuOPTv3YNTvFzMN
	vBDZ7lmFm9648fpF1yR4NHAAty5Xdrgyp7zR+AOHaKiowpcg=
X-Received: by 2002:a05:600c:4f82:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc368ae882mr23275395e9.19.1797083713657;
        Sat, 12 Dec 2026 05:55:13 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm99571045e9.14.2026.12.12.05.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:55:13 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: "Lee, Chun-Yi" <jlee@suse.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi: Add hwmon support for Predator PA08-I51
Date: Sat, 12 Dec 2026 13:55:00 +0000
Message-ID: <20261212135500.55742-1-mezigore@gmail.com>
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

