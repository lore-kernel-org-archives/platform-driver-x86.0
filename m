Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284912;
	b=1UYZbzXDYpzCBEX+IHR7+6Vg31g/9BYhR8+JKN4tMomeGr8FNahp15LQHzkf09vJsu6K
	 GVue5RtvotJ4Y+yht7adBP1fDCuxQD5dLp79FUylSdjBQlp1ODUIYaHxm3XztAs+YyQA0
	 w1NyiH2GDPiIyqpe2BXZrGglM2Oj/lvWIkiwi3wWnYVxDBZ5iuKoxyPBNgwbgZSw0Kx32
	 DI/zg6FNH9zolblcO+Z9VcfI6jUk6XCKPinyfweNX4tLsadOF3jyPh7hksxYnuNo2MCrr
	 6jL4VvoLXcLfIHKrrwyX4f23mmzt47DcLa9G70OMGFIerMvp2GR8JKSlUDdmnGjlsvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ksr0OgMHq2z41vl2JS6b2MK8hjzj0c5kEhsipExyHTY=;
	b=BtMgf1jp+7lPsi8rT4vjCaxXYkhb6t0CSz2lo1plYki0oy1sb5nmMgxNlpzyizcCChKb
	 Qr67wdjc99B1PbRFGz0QhTdlS3yihX5e5M9zOMMkvLG7BH3D+PIJWOqV6yMBaT/42N06J
	 VKLxamgEKDTk4QUXhrEsPsoabNMtuP1W0SmQ8/QKr8aA4rJr9hTmLOKlJe/rh68j8a9pU
	 2hFRBX3FMPav3pJOIH2elDUJuypDojwyednGcB8Q4HQS6sNu9PxLuDt5CLRuHzZoscLF6
	 GFWkJpUBsAL7MEPX2cRd4T7LQi24+cu78ri0sUm8g5WdxnCs6rqPCCdarCyaqd8qcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKkT0miV;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87120606A320
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87120606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKkT0miV
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2504853f8f.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284911; x=1798889711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksr0OgMHq2z41vl2JS6b2MK8hjzj0c5kEhsipExyHTY=;
        b=KKkT0miVLhv7smJ0/FTEtDxGQyqj+/y3KPQfok9XLDrw94kM+4f8bkFRSuGU112kGJ
         UYNwyqfV7aTFkEBqn+6vFz9bv8nxPPFER+477xd2IYA52jVCX78oYYLB92Y0kB7SZfvT
         JCiYm+XRuVZzr1/TLHFtNm1jHuMtutbg5S5Hj/uWZGRM7UJau6/Moamq2l8Cad6kkbIr
         YokJ04Ywlg3m8NzYy/1FPvK4WVD3U20BFsUU0H5ZNPOqOBcwSTdXeqsdcrZ0jETPcskw
         qVvIjAFkR3NelVoXp+YLwhLjZRBW9+G8mt3aZSwhv2WH8mG46Xs9WJbaqrUvx98FSVAA
         pyAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284911; x=1798889711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksr0OgMHq2z41vl2JS6b2MK8hjzj0c5kEhsipExyHTY=;
        b=0NZbNBT0RPltFp4+BpwWkwrVJGTJbBywaKtvsShVyEqou1Hz4rGo7BwNRUBoHVVmBe
         U9Qc3Pr2ZfIS1piFVyebvo/BOqacKioXF+MhRhr3SntAZmYJknAwkbpsb/7yvtuYRco3
         1kKf3TmviT/rDy+EPb2Go4DcNG/C9x0BPvZA6mJjIacRQch3tUi5SsdkB/G80EZX3g7P
         myzja0/NrZk9/wjs8y2X7ctc1E3eAUrfbH+nxfCNtREczDXuF69PpN11X83Qo6/BY6GX
         9FR/PViEE60uUu/ZJF1TfZuOgqnCgNM+wHq8N5h/8Iny7tggOEvvpl/YYqDvC2H+e//O
         ueEA==
X-Forwarded-Encrypted: i=1; AL+hErEGpZovqybB60lkN96xKlfn/lIIeT253BogfrBIaAhoaGRyCdCDYVGQ4rWazxLqvKxQDD0szgCgG82Xx3jv9qbwW7A7@vger.kernel.org
X-Gm-Message-State: AB4q+uGssLrI2uTF8wfGY7k4pFEm2FNXG+/5CbFBOHaZemgMu7IuJXNo
	Tdq1u9Xpr4FDO7ewzUNEwyy/PM9Wg+9mZ+sfOH43FQcW4zVsuYI2G9MB
X-Gm-Gg: AZFdTZex3AosLVgoJVhKmI9BoVBOFNdlELxm7b9YXKtCnX/eKTf2CuoNvsoBrhYEZxr
	k0+H8SN9X/Aak+Uza7d98SdLTZMFSOMYg2l5lrwFjA1vZIEPenHI5vSX3fvpwcDUCT6dLp75yl9
	TLoLmxUgiCruLQGLF1xPLOx/dUoH1P43o+XRmfoxGyCAQbLpEdf7GHa87zbslaRxDu3L9YWux3m
	E9/HAg2CFInWlSahVP+h+TI4bvvD6jhEltxmc5m/sdZMMRCzrrC/+XOm7kF3dW94tA/AZZO1ygE
	tv5IXer36qdA/SuEPKxCUPiR5pFycLiIjLiHQ1fVYxKcdZ+s7+8mAtMTqM5eAru6pyZ0dxDDrF+
	9/hzyKVGA7YGtvvuWXMxTDtGlrqGndFP2Zwzf9faxUnxHnv/jY7f/vCLLqFeN6JkoBTYNfJAyP7
	XJ5x0G9lYAx3OnkJKQsE6fQsywf/zpquBlNzKilc6+ienildYUqRzHSlidWIOYFwhlnTwYm2JcO
	OQsKJpK9ICBdWstmTf2QkM8VzDc0xCTVoaAdUeE4TLEuorAgsO+RFtBEOR1gNPCQDav7vnVC7zY
	5UwORzsK0Mk2pa0KzqtV9dt/v7COspEIJBZopSSTjVxgoMhv/oydMtGSVEpn1DwKI4PoVHFbzo+
	RCnjEsHEFm9qLV2hwz1eM8/dPZ+mktYzcqc6piqYUt53VFpc=
X-Received: by 2002:a05:6000:288b:b0:4f1:382e:8708 with SMTP id ffacd0b85a97d-4f1382e8a30mr20386705f8f.51.1798284910918;
        Sat, 26 Dec 2026 03:35:10 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm46420765f8f.50.2026.12.26.03.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:35:10 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: "Lee, Chun-Yi" <jlee@suse.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] platform/x86: acer-wmi: Add fan control for Predator PA08-I51
Date: Sat, 26 Dec 2026 11:34:53 +0000
Message-ID: <20261226113453.120717-2-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226113453.120717-1-mezigore@gmail.com>
References: <20261226113453.120717-1-mezigore@gmail.com>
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

The gaming fan behavior and fan speed methods address each fan through a
bit in a fan bitmap and a fan ID. The driver only knows the CPU fan (bit 0,
ID 1) and the GPU fan (bit 3, ID 4), and hard-codes the positions of
their mode fields. The Acer Predator Atlas 8 handheld (PA08-I51) has two
system fans instead, at bits 1 and 2 with IDs 2 and 3, as used by Acer's
Windows software.

Describe each fan with its speed sensor, fan ID and behavior bit, and
compute the position of its mode field from the bit: two bits per fan,
starting at bit 16 when setting and at bit 8 when getting, which matches
the existing CPU and GPU masks. Enable pwm for the PA08-I51 with its two
fans.

Report a stored fan mode of 0 as pwm_enable 2. The firmware returns 0
when no mode has been set, as after an EC reset, and then runs its own
automatic control; reading pwm_enable failed with -ENXIO in that case.

Tested on a PA08-I51 (BIOS V1.05, EC 1.3): pwm1 and pwm2 at 30 % and
70 % give about 1700 and 3900 rpm, pwm_enable 0 about 5500 rpm, and
pwm_enable 2 returns both fans to the firmware's automatic control,
which stopped them again within 20 s at idle. With the stored mode 0
left by an EC reset, pwm_enable reads 2.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and tested it on the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
New in v2; it applies on top of 1/2.

 drivers/platform/x86/acer-wmi.c | 107 ++++++++++++++++++--------------
 1 file changed, 62 insertions(+), 45 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index d0460bb0a..377a38dbf 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -78,14 +78,16 @@ MODULE_LICENSE("GPL");
 #define ACER_WMID_GET_GAMING_MISC_SETTING_METHODID 23
 
 #define ACER_GAMING_FAN_BEHAVIOR_CPU BIT(0)
+#define ACER_GAMING_FAN_BEHAVIOR_SYS_1 BIT(1)
+#define ACER_GAMING_FAN_BEHAVIOR_SYS_2 BIT(2)
 #define ACER_GAMING_FAN_BEHAVIOR_GPU BIT(3)
 
 #define ACER_GAMING_FAN_BEHAVIOR_STATUS_MASK GENMASK_ULL(7, 0)
 #define ACER_GAMING_FAN_BEHAVIOR_ID_MASK GENMASK_ULL(15, 0)
-#define ACER_GAMING_FAN_BEHAVIOR_SET_CPU_MODE_MASK GENMASK(17, 16)
-#define ACER_GAMING_FAN_BEHAVIOR_SET_GPU_MODE_MASK GENMASK(23, 22)
-#define ACER_GAMING_FAN_BEHAVIOR_GET_CPU_MODE_MASK GENMASK(9, 8)
-#define ACER_GAMING_FAN_BEHAVIOR_GET_GPU_MODE_MASK GENMASK(15, 14)
+/* Two mode bits per fan bitmap bit, from bit 16 when setting and bit 8 when getting */
+#define ACER_GAMING_FAN_BEHAVIOR_SET_MODE_SHIFT(bit) (16 + 2 * (bit))
+#define ACER_GAMING_FAN_BEHAVIOR_GET_MODE_SHIFT(bit) (8 + 2 * (bit))
+#define ACER_GAMING_FAN_BEHAVIOR_MODE_MASK GENMASK_ULL(1, 0)
 
 #define ACER_GAMING_FAN_SPEED_STATUS_MASK GENMASK_ULL(7, 0)
 #define ACER_GAMING_FAN_SPEED_ID_MASK GENMASK_ULL(7, 0)
@@ -145,10 +147,20 @@ enum acer_wmi_predator_v4_sensor_id {
 
 enum acer_wmi_gaming_fan_id {
 	ACER_WMID_CPU_FAN	= 0x01,
+	ACER_WMID_SYS_FAN_1	= 0x02,
+	ACER_WMID_SYS_FAN_2	= 0x03,
 	ACER_WMID_GPU_FAN	= 0x04,
 };
 
+/* A fan as seen by the gaming WMI methods */
+struct acer_wmi_fan {
+	enum acer_wmi_predator_v4_sensor_id sensor;
+	enum acer_wmi_gaming_fan_id id;
+	u16 behavior;
+};
+
 enum acer_wmi_gaming_fan_mode {
+	ACER_WMID_FAN_MODE_DEFAULT	= 0x00,
 	ACER_WMID_FAN_MODE_AUTO		= 0x01,
 	ACER_WMID_FAN_MODE_TURBO	= 0x02,
 	ACER_WMID_FAN_MODE_CUSTOM	= 0x03,
@@ -409,7 +421,7 @@ struct quirk_entry {
 	bool platform_profile;
 	bool pwm;
 	bool commun_bluetooth;
-	const enum acer_wmi_predator_v4_sensor_id *fan_sensors;
+	const struct acer_wmi_fan *fans;
 };
 
 static struct quirk_entry *quirks;
@@ -522,15 +534,24 @@ static struct quirk_entry quirk_acer_predator_pt14_51 = {
 	.pwm = true,
 };
 
-/* Fan sensor IDs used by the Predator Atlas 8 firmware instead of 0x02/0x06 */
-static const enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_sensors_2[] = {
-	[0] = ACER_WMID_SENSOR_CPU_FAN_SPEED_2,
-	[1] = ACER_WMID_SENSOR_GPU_FAN_SPEED_2,
+/* The Predator Atlas 8 has two system fans instead of a CPU and a GPU fan */
+static const struct acer_wmi_fan acer_wmi_fans_pa08_i51[] = {
+	{
+		.sensor = ACER_WMID_SENSOR_CPU_FAN_SPEED_2,
+		.id = ACER_WMID_SYS_FAN_1,
+		.behavior = ACER_GAMING_FAN_BEHAVIOR_SYS_1,
+	},
+	{
+		.sensor = ACER_WMID_SENSOR_GPU_FAN_SPEED_2,
+		.id = ACER_WMID_SYS_FAN_2,
+		.behavior = ACER_GAMING_FAN_BEHAVIOR_SYS_2,
+	},
 };
 
 static struct quirk_entry quirk_acer_predator_pa08_i51 = {
 	.hwmon = true,
-	.fan_sensors = acer_wmi_fan_sensors_2,
+	.pwm = true,
+	.fans = acer_wmi_fans_pa08_i51,
 };
 
 static struct quirk_entry quirk_acer_predator_v4 = {
@@ -1787,13 +1808,13 @@ static int WMID_gaming_set_fan_behavior(u16 fan_bitmap, enum acer_wmi_gaming_fan
 	u64 input = 0;
 	u64 result;
 
-	input |= FIELD_PREP(ACER_GAMING_FAN_BEHAVIOR_ID_MASK, fan_bitmap);
+	unsigned long bitmap = fan_bitmap;
+	unsigned int bit;
 
-	if (fan_bitmap & ACER_GAMING_FAN_BEHAVIOR_CPU)
-		input |= FIELD_PREP(ACER_GAMING_FAN_BEHAVIOR_SET_CPU_MODE_MASK, mode);
+	input |= FIELD_PREP(ACER_GAMING_FAN_BEHAVIOR_ID_MASK, fan_bitmap);
 
-	if (fan_bitmap & ACER_GAMING_FAN_BEHAVIOR_GPU)
-		input |= FIELD_PREP(ACER_GAMING_FAN_BEHAVIOR_SET_GPU_MODE_MASK, mode);
+	for_each_set_bit(bit, &bitmap, 16)
+		input |= (u64)mode << ACER_GAMING_FAN_BEHAVIOR_SET_MODE_SHIFT(bit);
 
 	status = WMI_gaming_execute_u64(ACER_WMID_SET_GAMING_FAN_BEHAVIOR_METHODID, input,
 					&result);
@@ -1825,14 +1846,13 @@ static int WMID_gaming_get_fan_behavior(u16 fan_bitmap, enum acer_wmi_gaming_fan
 		return -EIO;
 
 	/* Theoretically multiple fans can be specified, but this is currently unused */
-	if (fan_bitmap & ACER_GAMING_FAN_BEHAVIOR_CPU)
-		value = FIELD_GET(ACER_GAMING_FAN_BEHAVIOR_GET_CPU_MODE_MASK, result);
-	else if (fan_bitmap & ACER_GAMING_FAN_BEHAVIOR_GPU)
-		value = FIELD_GET(ACER_GAMING_FAN_BEHAVIOR_GET_GPU_MODE_MASK, result);
-	else
+	if (!fan_bitmap)
 		return -EINVAL;
 
-	if (value < ACER_WMID_FAN_MODE_AUTO || value > ACER_WMID_FAN_MODE_CUSTOM)
+	value = (result >> ACER_GAMING_FAN_BEHAVIOR_GET_MODE_SHIFT(__ffs(fan_bitmap))) &
+		ACER_GAMING_FAN_BEHAVIOR_MODE_MASK;
+
+	if (value > ACER_WMID_FAN_MODE_CUSTOM)
 		return -ENXIO;
 
 	*mode = value;
@@ -3031,29 +3051,24 @@ static const enum acer_wmi_predator_v4_sensor_id acer_wmi_temp_channel_to_sensor
 	[2] = ACER_WMID_SENSOR_EXTERNAL_TEMPERATURE_2,
 };
 
-static const enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_channel_to_sensor_id[] = {
-	[0] = ACER_WMID_SENSOR_CPU_FAN_SPEED,
-	[1] = ACER_WMID_SENSOR_GPU_FAN_SPEED,
+static const struct acer_wmi_fan acer_wmi_fans_default[] = {
+	{
+		.sensor = ACER_WMID_SENSOR_CPU_FAN_SPEED,
+		.id = ACER_WMID_CPU_FAN,
+		.behavior = ACER_GAMING_FAN_BEHAVIOR_CPU,
+	},
+	{
+		.sensor = ACER_WMID_SENSOR_GPU_FAN_SPEED,
+		.id = ACER_WMID_GPU_FAN,
+		.behavior = ACER_GAMING_FAN_BEHAVIOR_GPU,
+	},
 };
 
-static enum acer_wmi_predator_v4_sensor_id acer_wmi_fan_sensor_id(int channel)
+static const struct acer_wmi_fan *acer_wmi_get_fan(int channel)
 {
-	if (quirks->fan_sensors)
-		return quirks->fan_sensors[channel];
-
-	return acer_wmi_fan_channel_to_sensor_id[channel];
+	return &(quirks->fans ?: acer_wmi_fans_default)[channel];
 }
 
-static const enum acer_wmi_gaming_fan_id acer_wmi_fan_channel_to_fan_id[] = {
-	[0] = ACER_WMID_CPU_FAN,
-	[1] = ACER_WMID_GPU_FAN,
-};
-
-static const u16 acer_wmi_fan_channel_to_fan_bitmap[] = {
-	[0] = ACER_GAMING_FAN_BEHAVIOR_CPU,
-	[1] = ACER_GAMING_FAN_BEHAVIOR_GPU,
-};
-
 static umode_t acer_wmi_hwmon_is_visible(const void *data,
 					 enum hwmon_sensor_types type, u32 attr,
 					 int channel)
@@ -3071,7 +3086,7 @@ static umode_t acer_wmi_hwmon_is_visible(const void *data,
 
 		fallthrough;
 	case hwmon_fan:
-		sensor_id = acer_wmi_fan_sensor_id(channel);
+		sensor_id = acer_wmi_get_fan(channel)->sensor;
 		break;
 	default:
 		return 0;
@@ -3111,7 +3126,7 @@ static int acer_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 		return 0;
 	case hwmon_fan:
 		command |= FIELD_PREP(ACER_PREDATOR_V4_SENSOR_INDEX_BIT_MASK,
-				      acer_wmi_fan_sensor_id(channel));
+				      acer_wmi_get_fan(channel)->sensor);
 
 		ret = WMID_gaming_get_sys_info(command, &result);
 		if (ret < 0)
@@ -3122,7 +3137,7 @@ static int acer_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 	case hwmon_pwm:
 		switch (attr) {
 		case hwmon_pwm_input:
-			fan = acer_wmi_fan_channel_to_fan_id[channel];
+			fan = acer_wmi_get_fan(channel)->id;
 			ret = WMID_gaming_get_gaming_fan_speed(fan, &speed);
 			if (ret < 0)
 				return ret;
@@ -3130,12 +3145,14 @@ static int acer_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			*val = fixp_linear_interpolate(0, 0, 100, U8_MAX, speed);
 			return 0;
 		case hwmon_pwm_enable:
-			fan_bitmap = acer_wmi_fan_channel_to_fan_bitmap[channel];
+			fan_bitmap = acer_wmi_get_fan(channel)->behavior;
 			ret = WMID_gaming_get_fan_behavior(fan_bitmap, &mode);
 			if (ret < 0)
 				return ret;
 
 			switch (mode) {
+			/* Nothing stored (after an EC reset): the firmware's own curve */
+			case ACER_WMID_FAN_MODE_DEFAULT:
 			case ACER_WMID_FAN_MODE_AUTO:
 				*val = 2;
 				return 0;
@@ -3167,13 +3184,13 @@ static int acer_wmi_hwmon_write(struct device *dev, enum hwmon_sensor_types type
 	case hwmon_pwm:
 		switch (attr) {
 		case hwmon_pwm_input:
-			fan = acer_wmi_fan_channel_to_fan_id[channel];
+			fan = acer_wmi_get_fan(channel)->id;
 			speed = fixp_linear_interpolate(0, 0, U8_MAX, 100,
 							clamp_val(val, 0, U8_MAX));
 
 			return WMID_gaming_set_gaming_fan_speed(fan, speed);
 		case hwmon_pwm_enable:
-			fan_bitmap = acer_wmi_fan_channel_to_fan_bitmap[channel];
+			fan_bitmap = acer_wmi_get_fan(channel)->behavior;
 
 			switch (val) {
 			case 0:
-- 
2.56.1

