Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996783;
	b=sQ5ASXkd7+WkS60zJLjvmgowwStm+5y6wZVZPcCY+2FdjIMotKcVcrjzdH0uMkr9jLVM
	 yuGuKXZvHW4DzJyjiHV4vA80rF5Kf+Yk9C6h9Ly0s+t0vvpgL/AX/V4owEOdjZH4EC4TP
	 7lMW81mqYDVLK5N7QTOWZ1dMNy9Q6uO/RXei1dg/PezVsxOvgzxNxk4ik1xaRF++D1ejm
	 LJi3CUOtl9/e+RO6YWhzwA/c1dK5DWQfoABeMGGL09M0HdBL/LEVLAh6rucQmh4yPKgw+
	 a0BTA55+TjtToyVRcRVR0GfbzqG8Gsi3LGXLnRIECrxDa0/fMKwNFzbOsVX8d0VZfgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eVuWI2WPR2aJBfkFGuF7nntWqM0L6gLOfxkS3GZDXEk=;
	b=sibGhlrvMlziTckHb4zqCbQwHUUh6+YVWQ9CFPE2puq8Uxf3vGvT1g+ZPssuOvMLzsMS
	 YSji79PIXf711VUsNtnjHlMVymYN6Tk6QW+WGefiEf1Mt2Pdqc477IPI/VOgWk6CQ4z4c
	 H6sWz+TsJDYG59zWF4s9mUVhWMp2GacQ5Ud34Tda/BaR1DzH6Beu06h1M7AaOC6jybynh
	 2k6QEdIRA8L8GL933twCSoJjpYgzhqhR2HmIWYwO7HotH4HFH9PjvsI8zTDxMsFcR0jTr
	 hCD/dDMbZseUauZtP46OTMYabwAImF3rAKJSEkp9WAClsC4D+grDHgvA9iTcigkEEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSN+MCxH;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FAC606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 13:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSN+MCxH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so549487f8f.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 05:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996782; x=1797601582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eVuWI2WPR2aJBfkFGuF7nntWqM0L6gLOfxkS3GZDXEk=;
        b=oSN+MCxHfdv055UaNaVQmHs1twb2HwrcF5oE7xIe8dDnJHp5hPiWDWIG8hOn08Hxg7
         xFSbmOI7MhnugJ/LJ0DrwwRgUACzbe3qgbuSwMF2Tl5l5M9swO39+tiLeYLl0QJ22fYy
         52CSurqaF4fRbW+f0vrjF0UcQYpOXSTTgk0Tpfps+Mpe+HMIQrHXeyOZWQxjai8qJtl4
         oTFiqGdz4kvg/evPwVc/wO5RiiI+UPnt8+l8zmvAJf30EBsIU/y0q/NAUMfB/G5ov1w+
         Rw7YJk4gLkmapJHrGDGC0b+vfhvPyBCz6hEU9b3GKSn45yO6X2Z6f6OZpmV/gF9pF8AM
         Ekig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996782; x=1797601582;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVuWI2WPR2aJBfkFGuF7nntWqM0L6gLOfxkS3GZDXEk=;
        b=bhgX1Szb18NYvqMMycSdy0ftocPobSI05cuIhoqaUB5JY2CqhN6zPihMdXlHGLVbzH
         iWOhMMp6DMu9moHD4AT6VuwzFvcyTp7WuQEsCM/7pU9vBSvpudPOq6XfBiEuzHzZrdI+
         aZGKWHcQAX9ZBcaktRg6Sh1pyeOeX7Jr8UmYjhimjp9GH5RTcOUr8dG7nSkQKVvMEmVM
         GAhNXyK12wIHjx0ABzYFjvtLmaEYfCH40mROB5GNhqjh/5XpcdsHrag2rYLqzvzWTVYn
         3g3faP2Lln8ys9cleD/cmJFnbHvXkpZkhtCyq9ZPlGZW7eYR7vVCuYw/HhqAcAuBU0ol
         2Ogg==
X-Gm-Message-State: AB4q+uFyg87X2RIcqcuWbs0k1MdYKIbfu2hOVL2Z3ULLGEKoCN3HjUlP
	dRBhrm8Q+ziobBAGJoHqrqn4hgQSet3AgKHvdbpR+j2gfy8w9d6TCq51vks08Lm1
X-Gm-Gg: AZFdTZfM0yNSN4w+7ht6akHjEfvwfek1znUKcjiKdMpNmj/5Xy1Bu7TY5/SsUMjSN2l
	cJCrNIplsn4xXXxNOHcXMBSgZC2FE6vCeAwp8iP9mkkF34e234cEMFRCz0BGz9Nua/YFTglZXvH
	64Z+s6eeeVdYy3xKl7D2ONMAx/HOPcqI0/FU7oz4G8bd71iD5prDlNPaXPpVGUSR277aTOu9ae+
	sqcHlY3cgYvwD8vqFmjVnWs4rvO41DpXTtXB5x5BC5SpvSm+gBPflrOOpvmBIu3NlUAYDn9EbKy
	g04kybk0EzyCKg6Js3QCO2GERU7NyA+tZBjkC0TaccjxE3f/ZpwmqFkcWXQ68t+toYvyF+GEs77
	5IfP6lcqPLJk4Tgg2YUCadt9vfOmZN/GPUFRpO1LXZz71P7GRAnFgezFr3DS5HdEIbXraYcLzTS
	gmdb556/o7cLmktIExGNqYw1JvKzXUZB3VFkgIbth37OLMcA1ZYVFKw8mJuCkjG6tJ3OdcVOby2
	atCmBVHnU3dIhKzB908jtOlpLM827dBc32TqWii6A1gXKZ2XvXq/0exC0EWEdQva4zgws64uGlx
	bZEXGfP88+8ZxNgGT8ImkQmwNYC1WZRJgYfvjNgJgG4bw/LMHsGYz7Ka8XmVHT2cVX6S9XcXsog
	zLrrQ2PU=
X-Received: by 2002:adf:e952:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4e340569a80mr3803141f8f.49.1796996781545;
        Fri, 11 Dec 2026 05:46:21 -0800 (PST)
Received: from Zbook.tail8cb26f.ts.net (195-192-77-110.dyn.cablelink.at. [195.192.77.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7af27sm5047775f8f.26.2026.12.11.05.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:46:21 -0800 (PST)
From: =?UTF-8?q?Hasan-H=C3=BCseyin=20Kayisci?= <kayiscihasan@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: =?UTF-8?q?Hasan-H=C3=BCseyin=20Kayisci?= <kayiscihasan@gmail.com>
Subject: [PATCH v2 2/2] platform/x86: hp-wmi: Add fan speed readout for ZBook Studio G8
Date: Fri, 11 Dec 2026 14:44:51 +0100
Message-ID: <20261211134554.12411-3-kayiscihasan@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211134554.12411-1-kayiscihasan@gmail.com>
References: <20261211134554.12411-1-kayiscihasan@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The HP ZBook Studio G8 (board 8873) doesn't support the gaming notebook
fan WMI commands, so its hwmon device has no fan attributes at all.

Its firmware does report fan tachometer readings through the thermal
status query (0x28, page 0x07), which returns a 16-bit tachometer period
for each fan starting at byte 2. Convert the period to RPM the same way
the firmware's own \_TZ.GFRM method does. The firmware rejects the query
unless the input size is exactly 4 bytes.

Byte 0 of the reply is the index of the last fan with a non-zero
reading rather than a fan count, so add a fan_count field to the fan
profile parameters and take the fan count from the board data instead.

This board provides get_fan_speed() but no fan table, so it can't do
manual fan control. Make hp_wmi_fan_control_supported() also require a
fan table. The only existing profile with get_fan_speed(),
victus_s_fan_profile_params, also sets fan_table, so this doesn't change
behavior for any existing board.

The board doesn't support HPWMI_FAN_SPEED_MAX_SET_QUERY either, so add
a readout_only flag that hides pwm1_enable and skips applying the
initial fan settings. Without it, pwm1_enable would reject every write
and probe would log "Failed to apply initial fan settings: -22".

Tested on a ZBook Studio G8 with BIOS T92 01.25.00: fan1_input and
fan2_input match the values from the EC tachometer registers, and
pwm1_enable is not exposed.

Signed-off-by: Hasan-Hüseyin Kayisci <kayiscihasan@gmail.com>
---
Changes in v2:
- Move the refactoring into its own patch (1/2)
- State up front that existing boards keep their behavior
- Make offset unsigned int
- Include <linux/math.h> for DIV_ROUND_CLOSEST()
- Add readout_only so pwm1_enable stays hidden on this board now that
  the max fan mode patch is dropped
- Move the AI assistance note below the --- line

This patch was written with the help of an AI coding assistant (Claude
Opus 5.5, via Claude Code), which drafted the code and changelog. I
reviewed it and tested it on hardware.

 drivers/platform/x86/hp/hp-wmi.c | 89 ++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 0e5078d4d..973598e33 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -29,6 +29,7 @@
 #include <linux/kernel.h>
 #include <linux/kstrtox.h>
 #include <linux/limits.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -39,6 +40,7 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 #include <linux/workqueue.h>
 
 #include <acpi/battery.h>
@@ -148,7 +150,11 @@ static const struct thermal_profile_params omen_v1_no_ec_thermal_params = {
 
 struct hp_wmi_fan_profile_params {
 	int (*get_fan_speed)(int fan);
+	/* Number of fans, 0 to query it with HPWMI_FAN_COUNT_GET_QUERY */
+	int fan_count;
 	bool fan_table;
+	/* Fan speed readout only, no pwm1_enable */
+	bool readout_only;
 };
 
 struct hp_wmi_board_params {
@@ -183,6 +189,22 @@ static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
 	.fan_profile		= &victus_s_fan_profile_params,
 };
 
+static int hp_wmi_get_fan_speed_thermal_status(int fan);
+
+/*
+ * Business notebooks (e.g. ZBook) without the gaming fan commands, which
+ * report fan tachometer readings through the thermal status query.
+ */
+static const struct hp_wmi_fan_profile_params thermal_status_fan_profile_params = {
+	.get_fan_speed	= hp_wmi_get_fan_speed_thermal_status,
+	.fan_count	= 2,
+	.readout_only	= true,
+};
+
+static const struct hp_wmi_board_params thermal_status_board_params = {
+	.fan_profile		= &thermal_status_fan_profile_params,
+};
+
 static const struct hp_wmi_board_params *active_board_params;
 
 static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
@@ -243,8 +265,13 @@ static const char * const victus_thermal_profile_boards[] = {
 	"8A26",
 };
 
-/* DMI board-specific feature data for Omen and Victus laptops. */
+/* DMI board-specific feature data for Omen, Victus and ZBook laptops. */
 static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
+	{
+		/* HP ZBook Studio 15.6 inch G8 Mobile Workstation PC */
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8873") },
+		.driver_data = (void *)&thermal_status_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8902") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
@@ -441,6 +468,7 @@ enum hp_wmi_commandtype {
 	HPWMI_HOTKEY_QUERY		= 0x0c,
 	HPWMI_FEATURE2_QUERY		= 0x0d,
 	HPWMI_WIRELESS2_QUERY		= 0x1b,
+	HPWMI_THERMAL_STATUS_QUERY	= 0x28,
 	HPWMI_POSTCODEERROR_QUERY	= 0x2a,
 	HPWMI_BATTERY_CHARGE_MODE	= 0x2b,
 	HPWMI_SYSTEM_DEVICE_MODE	= 0x40,
@@ -867,6 +895,44 @@ static int hp_wmi_get_fan_speed_victus_s(int fan)
 	return fan_data[fan] * 100;
 }
 
+/*
+ * Thermal status query, fan tachometer page. The output holds a 16-bit
+ * tachometer period per fan starting at byte 2. Byte 0 is the index of the
+ * last fan with a non-zero reading, so it can't be used as the fan count.
+ * The period is converted to RPM the same way the firmware does in its own
+ * \_TZ fan speed methods.
+ */
+#define HP_THERMAL_STATUS_FAN_TACH	0x07
+#define HP_THERMAL_STATUS_TACH_OFFSET	2
+#define HP_THERMAL_STATUS_MAX_FANS	2
+#define HP_FAN_TACH_PERIOD_TO_RPM	0x3c000
+
+static int hp_wmi_get_fan_speed_thermal_status(int fan)
+{
+	u8 data[128] = { HP_THERMAL_STATUS_FAN_TACH };
+	unsigned int offset;
+	u16 period;
+	int ret;
+
+	if (fan < 0 || fan >= HP_THERMAL_STATUS_MAX_FANS)
+		return -EINVAL;
+
+	/* The firmware rejects any input size other than 4 bytes */
+	ret = hp_wmi_perform_query(HPWMI_THERMAL_STATUS_QUERY, HPWMI_READ,
+				   data, sizeof(u32), sizeof(data));
+	if (ret)
+		return ret < 0 ? ret : -EINVAL;
+
+	offset = HP_THERMAL_STATUS_TACH_OFFSET + fan * sizeof(period);
+	period = get_unaligned_le16(&data[offset]);
+
+	/* A stopped fan reports an empty period */
+	if (!period)
+		return 0;
+
+	return DIV_ROUND_CLOSEST(HP_FAN_TACH_PERIOD_TO_RPM, period);
+}
+
 static int hp_wmi_read_int(int query)
 {
 	int val = 0, ret;
@@ -2282,7 +2348,14 @@ static bool hp_wmi_fan_control_supported(void)
 {
 	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
 
-	return params && params->get_fan_speed;
+	return params && params->get_fan_speed && params->fan_table;
+}
+
+static bool hp_wmi_fan_mode_supported(void)
+{
+	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
+
+	return !params || !params->readout_only;
 }
 
 static bool hp_wmi_fan_table_supported(void)
@@ -2966,7 +3039,7 @@ static umode_t hp_wmi_hwmon_is_visible(const void *data,
 
 	switch (type) {
 	case hwmon_pwm:
-		if (priv->fan_count <= 0)
+		if (priv->fan_count <= 0 || !hp_wmi_fan_mode_supported())
 			return 0;
 		if (attr == hwmon_pwm_input && !hp_wmi_fan_control_supported())
 			return 0;
@@ -3125,6 +3198,7 @@ static void hp_wmi_hwmon_keep_alive_handler(struct work_struct *work)
 
 static int hp_wmi_setup_fan_settings(struct hp_wmi_hwmon_priv *priv)
 {
+	const struct hp_wmi_fan_profile_params *params;
 	u8 fan_data[128] = { 0 };
 	struct victus_s_fan_table *fan_table;
 	u8 min_rpm, max_rpm;
@@ -3134,7 +3208,11 @@ static int hp_wmi_setup_fan_settings(struct hp_wmi_hwmon_priv *priv)
 
 	/* Default behaviour on hwmon init is automatic mode */
 	priv->mode = PWM_MODE_AUTO;
-	priv->fan_count = hp_wmi_get_fan_count_userdefine_trigger();
+	params = hp_wmi_fan_profile();
+	if (params && params->fan_count)
+		priv->fan_count = params->fan_count;
+	else
+		priv->fan_count = hp_wmi_get_fan_count_userdefine_trigger();
 
 	/* Bypass devices without fan control support. */
 	if (!hp_wmi_fan_table_supported())
@@ -3224,6 +3302,9 @@ static int hp_wmi_hwmon_init(void)
 		return 0;
 	}
 
+	if (!hp_wmi_fan_mode_supported())
+		return 0;
+
 	ret = hp_wmi_apply_fan_settings(priv);
 	if (ret)
 		dev_warn(dev, "Failed to apply initial fan settings: %d\n", ret);
-- 
2.56.1

