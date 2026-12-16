Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451690;
	b=sRmYVSAmL0js0j6b7o1mNO8g274utH8lx47PtplNn165wDzNjWYfrUlW3qNTE/CqsI6Y
	 pr7GcVkcZ6jMuGPo24w3YMB+0LD+K0Lcnb6wHvQ8urfVBKrsJ+54uXEwsSVmkm81X+gUD
	 PGOZTuxiBTJ5WjJj5UcHLGCgb1GhvFKBVqN4rwYVIhW6Dv4wkn9TlQNpnNvfdwjv7CXfO
	 lzh7jQPxwKdon8RTBfv9BoULUnUpz+qNGRIW0QGSkZEzYLvCqxXsTHifnyHpt10zaarrf
	 fyChTjc6+85FBb8V/lrLF17qbLxh+DliQp1VlP3fJq541B4LQDJxOq3IuV/QhdGzzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AT4hMIih8J5ZKw3OtD9AcPqRVjNgYcaRLcGm8EyyoyM=;
	b=k8ZElUnbTDDl4+aFNHUK7GC9WT4saI6uxbEpo3xVcskSZigTsuH3LUJxhNQGK/iCvtTo
	 eI4YmbdETXskrmxpl9d0MXz53DPySFwbd7QX0MO5nQiAwdBTuH/fOn2irJBK8ML3UJYW7
	 za9bYGuPW77ajfkmjr/DrNSSdwvOzZl/WBnuRBvBRAtGh3OmwrCYXm/MtJ13zwf7kTHGr
	 eBvqdEPFLr3QiFfB0xMIiExQ0YoXbN82DK7ELM+AFjC5C30oL1Lc9OlaIRAsvehx3kurD
	 kq82CPvLSmhCFF019K9t/ez5btuI4lBbjWlNOwGhFdmUGKCzFgeP1QyocUMF3Pfmigw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uxvr4Gwm;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A50606A6A7
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 20:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A50606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uxvr4Gwm
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1892089f8f.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 12:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451680; x=1798056480; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AT4hMIih8J5ZKw3OtD9AcPqRVjNgYcaRLcGm8EyyoyM=;
        b=Uxvr4Gwmma7WcKHxhQ6WhTd4rMH3I1dRP7yWGj2y7KfDtx+vKFQaTFZxnhjwRWUjXT
         D/Yi6Inq0awMBKmWDrnKYdkE3W8AZmMqq2DczpXnDk859QYHOUXD4827LLniNkA8+8+e
         lhJlLIxYbNfl1DzGIpu3+aIce5Q78nxZvxOrllW5BzwcGIUd6n4pxQfCO0ZBpRg4gEjJ
         gZc3Nk2fFuK7Nby8BlQQJIawDVA8XXOEbV0O0qjpsxQ0kYILdsz3avSfKW9181PnKUuw
         r5rILB7gIfHz2rrlF2hBm96HxMmyQpQAXPPEVkc6Kc4392DLq0lkfW1Tvz5biujwk4BW
         6rfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451680; x=1798056480;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AT4hMIih8J5ZKw3OtD9AcPqRVjNgYcaRLcGm8EyyoyM=;
        b=t7O1cllCjmqmW0pvGzfB8T+i6E8+3HnsH900xE6L598tP01IEDJqILJd7dfwy6YF2r
         Z6TqFG6/9OI4g8SFrZlDbNo97Mbm/GsHy5h6ldoATk1YAOOYlpOCNqqG8lJEDw3ov896
         /2BR/Em4cdnlOkIUQb3Rq14vnkUkfaAywKON+yTRNDki5UmJ2OnAelZh1OuMKcO9bvdC
         jFKa87/jYCY16r7/XDoFXhTknvhRBV5JdNtMi4TcnD2aeprN15QVBnlia+KsSX1w5o4p
         /waj/mLZMR1aIL5YowitptiiLjXHZ4NV/aQOS4BTYjZZzpRR7bTfqeL6+CtN4r9/pvN4
         3PsA==
X-Forwarded-Encrypted: i=1; AL+hErFh6IVutOLje1Q6IQ0FE2d/l1Hk5DxG2o83hAdLeDOPMWuzpe0y3ybRisQYp5ibRfyRRaqCtRwqfSy4pfD/0Pgy/Rh3@vger.kernel.org
X-Gm-Message-State: AB4q+uG6e9v//RTCAnREGj/HsY9fvwGfPbSImAyqmsTVDAlZNthwXZJe
	OOx6G6NhoQQ2JFg1TExOmrbj3k77osSz8yZk2aSHlrSQGMfgc3MhQsWm
X-Gm-Gg: AZFdTZfK7B7Z78PaPfaNleTL5wNq4Hc1fWmZ1FNzesYPboQPe/rYGzZ6V39O9rA5lRS
	LgCZMh5c54+EVPD7sXtGK3ElD33ahEmX+/QjgnqlnkZIQ9S24QyCZE+74ZpnP+qpn2lysA4G1gZ
	s5U+XLUg3Qi2HkNkhCeV+e48VS1tkftAs1bRj2VsT7CXpc7aAuMfXsDd267ElAwAuTc9Isja5kl
	0rzSv6++6jTW+ywSW/C0T3zyHm58SyXaaBPcNMqJIEQ+GBkDaHNywMiIbCuPYNz08XkOuo7G0xb
	d9Qvuh18r0krci8tCrook2ZJp4xQsDodDEiR2dvDJWT0REDNkyAPXlYFLuiK0YgFVuw15O8Pabo
	zhpBSD+pXsla1omQe4/6pKw4ihjGkZb2olAmkk7DjaM2mrCpUPRwsZG85iejt+VFEfOFBqz7MSR
	uHEtCraOqkCGLAf8jZD0x0i7tUQA1ULQLba/8CIyXPYShsy884abF94eSwFzySOxUgGab0TwKWW
	9MsNsBRsWKxjHpMIA66F6uif4O8mOb6YUD/iWzKEqkmvhqvldtsB6vvn1kevk8/n0kKlYPHrAFs
	1tVhEWiJ3g6PC+0pl9MVpv0zt9DwjVvQth0DC91DPjwociwa8bwH/InAuukiJu3mXgLHbU/YnBA
	pNpekv6rHNVQ4M4TIk5I0XBfHN8hLqv5Y7G6T9E+rd3zlKA==
X-Received: by 2002:a05:6000:18a5:b0:4a4:368:409d with SMTP id ffacd0b85a97d-4ea7ad5e177mr7188383f8f.3.1797451679891;
        Wed, 16 Dec 2026 12:07:59 -0800 (PST)
Received: from dev.local ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm8121216f8f.10.2026.12.16.12.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:07:59 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Wed, 16 Dec 2026 21:07:59 +0100
Subject: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via
 pwm1_enable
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
Message-Id: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0WNS26DMBQAr4K87pPsB9iYq1RZ+PPcuAJMbUMiR
 bl7oKnU5UijmQcrlCMVNjYPlmmPJablAPHRMHc1yxdB9Acz5CgFCgmBTIWJlrQnuM0RUr1ShrB
 NU1mJPAQvUBnrlUJiR2XNFOL99/B5eXPZ7De5emb/jEw/27Gub+3/PDYmkJQ9WZjOWTALrLcZ7
 GBFx7W2XOK4i7NiTSFwaZ5jHRs9ONurtrWIfWe8kR0awtChH1qvNHdaYs/FwC7P5wtucsT/AwE
 AAA==
X-Change-ID: 20261216-feat-lenovo-wmi-other-fullspeed-fd127abd772e
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Antheas Kapenekakis <lkml@antheas.dev>, 
 Aditya Dash <mradityadash@gmail.com>, 
 Punnay Sharma <punnaysharma805@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797451678; l=12728;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=XdAPmZnBBFDSoD/+D6B+c/rsvg8BmU8eRQ5A2elyXuk=;
 b=BFQXCRMzcS82I9MlFMbgXCGRnwuStf2yjBz4JNJpeB3wrlfRpgcelk/ENapwO+L5Jy8yfdCsA
 53tgw2HrU2eDNEdm4LcgqnlFxXlLcaA/Fuc9ZC9XuTzce9ZSygYuZIA
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

The Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) has no LENOVO_FAN_TEST_DATA
and its per-fan RPM setters are no-ops, so its fans are exposed
read-only. Its LENOVO_CAPABILITY_DATA_00 still advertises the global Fan
Full Speed switch, which toggles all fans between automatic control and
full speed.

When no fan channel is tunable and the switch is advertised with GET and
SET support and an initial read succeeds, expose pwm1_enable without
pwm1. Accept 0 (full speed) and 2 (auto) and return -EINVAL otherwise.
Per-channel control already owns pwmX_enable with 0 simulated through
the RPM setter, so prefer per-channel control whenever it is exposed.

SetFeatureValue() gives no reliable confirmation that a write took
effect (the no-op RPM setters on this laptop return 0), so read the
switch back after each write and return -EIO on a mismatch.

On the tested laptop, the EC retains the switch across platform profile
changes but acts on it only on AC power in the custom profile, where
both fans ramp to 5200 RPM. In other profiles or on battery, pwm1_enable
still reads 0 while the switch is set, even though the fans follow the
automatic curve. Do not gate writes on the GameZone thermal mode: the
HWMON code works without lenovo-wmi-gamezone, and GameZone still reports
custom on battery.

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Based on Rong Zhang's "Improve fan reporting and add simulated PWM
control" series [1]. Unlike the earlier Legion Go RFC [2], this probes
the switch through LENOVO_CAPABILITY_DATA_00 rather than a DMI table and
only exposes it when no fan channel has per-channel control.

Additional checks on AC power: tested all five platform profiles
(low-power, balanced, performance, max-power, custom); writing 2 clears
the switch in all of them, the fans still ramp on the automatic curve
under CPU load in balanced with the switch set, and pwm1_enable works
with lenovo-wmi-gamezone unloaded.

On this model the EC retains the switch in every profile but acts on it
only in custom on AC, so pwm1_enable can read 0 while the fans follow
the automatic curve. Is reporting the stored switch state acceptable, or
should writes be refused outside custom?

AI coding assistants (Gemini, Claude, and Codex) helped with code
drafting, review, and changelog editing; all changes were verified and
hardware-tested on the target laptop by the author.

[1] https://lore.kernel.org/platform-driver-x86/20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe/
[2] https://lore.kernel.org/platform-driver-x86/20260821214728.87773-2-mradityadash@gmail.com/
---
 Documentation/wmi/devices/lenovo-wmi-other.rst |  15 ++-
 drivers/platform/x86/lenovo/wmi-other.c        | 126 +++++++++++++++++++++++++
 2 files changed, 138 insertions(+), 3 deletions(-)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 3e3723b19..cc58440cd 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -48,9 +48,9 @@ The following HWMON attributes are implemented:
  - pwmX: simulated PWM
  - pwmX_enable: fan speed control method
 
-When LENOVO_FAN_TEST_DATA is unavailable, only read-only attributes (fanX_div
-and fanX_input) are exposed by default; other attributes remain hidden unless
-both expose_all_fans and relax_fan_constraint are set.
+When LENOVO_FAN_TEST_DATA is unavailable, fanX_div and fanX_input are exposed
+by default; per-channel tuning attributes remain hidden unless both
+expose_all_fans and relax_fan_constraint are set.
 
 Due to the internal RPM divisor, the current/target RPMs are rounded down to
 its nearest multiple. The divisor itself is not necessary to be a power of two.
@@ -67,6 +67,15 @@ Writing 0 (no fan speed control) to pwmX_enable sets the fan to the maximum
 mapped RPM, but reading back in this case will return 1 (manual) because the
 full speed behavior is simulated using manual control.
 
+If no fan channel is tunable and the firmware advertises a readable and
+writable global Fan Full Speed switch that can be read at registration,
+pwm1_enable is exposed without pwm1 and controls all fans at once. Writing 0
+requests full speed and writing 2 restores automatic control; other values
+return -EINVAL. Reading returns the switch state (0 or 2), which may differ
+from actual fan behavior: on Lenovo LOQ 16IRH8 the EC retains the switch
+across platform profile changes and honors it only on AC power in the custom
+profile.
+
 LENOVO_CAPABILITY_DATA_01
 -------------------------
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index c8e6a46fc..d959113f8 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -86,6 +86,7 @@ enum lwmi_feature_id_psu {
 	LWMI_FEATURE_ID_PSU_CHARGE_BEHAVIOUR =	0x02,
 };
 
+#define LWMI_FEATURE_ID_FAN_FULLSPEED 0x02
 #define LWMI_FEATURE_ID_FAN_RPM 0x03
 
 #define LWMI_TYPE_ID_CROSSLOAD	0x01
@@ -114,6 +115,10 @@ enum lwmi_feature_id_psu {
 #define LWMI_CHARGE_TYPE_STANDARD	0x00
 #define LWMI_CHARGE_TYPE_LONGLIFE	0x01
 
+#define LWMI_ATTR_ID_FAN_FULLSPEED                                      \
+	lwmi_attr_id(LWMI_DEVICE_ID_FAN, LWMI_FEATURE_ID_FAN_FULLSPEED, \
+		     LWMI_GZ_THERMAL_MODE_NONE, LWMI_TYPE_ID_NONE)
+
 #define LWMI_ATTR_ID_FAN_RPM(x)                                   \
 	lwmi_attr_id(LWMI_DEVICE_ID_FAN, LWMI_FEATURE_ID_FAN_RPM, \
 		     LWMI_GZ_THERMAL_MODE_NONE, LWMI_FAN_ID(x))
@@ -215,6 +220,8 @@ struct lwmi_om_priv {
 		bool capdata00_collected : 1;
 		bool capdata_fan_collected : 1;
 		bool has_fan_test_data : 1;
+		bool fullspeed_supported : 1;
+		bool fullspeed_exposed : 1;
 	} fan_flags;
 
 	enum power_supply_charge_behaviour charge_behaviour;
@@ -245,6 +252,10 @@ struct lwmi_om_priv {
  * 4. expose_all_fans skips the probe and keeps channels without a usable constraint;
  *    relax_fan_constraint makes fanX_target tunable, but only for channels kept by
  *    expose_all_fans.
+ * 5. When no fan channel is tunable and capdata00 advertises LWMI_ATTR_ID_FAN_FULLSPEED,
+ *    a single pwm1_enable (0=full speed, 2=auto) is exposed as a device-wide fallback.
+ *    Per-channel tuning (including via expose_all_fans + relax_fan_constraint) takes
+ *    precedence.
  */
 static bool expose_all_fans;
 module_param(expose_all_fans, bool, 0444);
@@ -314,6 +325,64 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 	return (retval == 0 || retval == 1) ? 0 : -EIO;
 }
 
+/**
+ * lwmi_om_fan_fullspeed_get() - Get global fan Full Speed switch state
+ * @priv: Driver private data structure
+ * @enable: Output pointer for the current switch state
+ *
+ * Return: 0 on success, or an error code.
+ */
+static int lwmi_om_fan_fullspeed_get(struct lwmi_om_priv *priv, bool *enable)
+{
+	struct wmi_method_args_32 args = {
+		.arg0 = LWMI_ATTR_ID_FAN_FULLSPEED,
+	};
+	u32 retval;
+	int err;
+
+	err = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_GET,
+				    (unsigned char *)&args, sizeof(args), &retval);
+	if (err)
+		return err;
+
+	if (retval > 1)
+		return -EIO;
+
+	*enable = retval;
+	return 0;
+}
+
+/**
+ * lwmi_om_fan_fullspeed_set() - Set global fan Full Speed switch state
+ * @priv: Driver private data structure
+ * @enable: True to enable Full Speed, false to restore automatic control
+ *
+ * Updates the firmware's global fan Full Speed switch and reads it back to
+ * verify that the firmware latched the switch.
+ *
+ * Return: 0 on success, or an error code.
+ */
+static int lwmi_om_fan_fullspeed_set(struct lwmi_om_priv *priv, bool enable)
+{
+	struct wmi_method_args_32 args = {
+		.arg0 = LWMI_ATTR_ID_FAN_FULLSPEED,
+		.arg1 = enable,
+	};
+	bool readback;
+	int err;
+
+	err = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_SET,
+				    (unsigned char *)&args, sizeof(args), NULL);
+	if (err)
+		return err;
+
+	err = lwmi_om_fan_fullspeed_get(priv, &readback);
+	if (err)
+		return err;
+
+	return readback == enable ? 0 : -EIO;
+}
+
 /**
  * lwmi_om_hwmon_is_visible() - Determine visibility of HWMON attributes
  * @drvdata: Driver private data
@@ -333,6 +402,9 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 	bool visible = false;
 
 	if (type == hwmon_pwm) {
+		if (priv->fan_flags.fullspeed_exposed)
+			return (attr == hwmon_pwm_enable && channel == 0) ? 0644 : 0;
+
 		switch (attr) {
 		case hwmon_pwm_input:
 		case hwmon_pwm_enable:
@@ -416,6 +488,18 @@ static int lwmi_om_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 	u32 retval = 0;
 	int err;
 
+	if (priv->fan_flags.fullspeed_exposed && type == hwmon_pwm &&
+	    attr == hwmon_pwm_enable && channel == 0) {
+		bool fullspeed;
+
+		err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
+		if (err)
+			return err;
+
+		*val = fullspeed ? LWMI_FAN_PWM_ENABLE_FULL : LWMI_FAN_PWM_ENABLE_AUTO;
+		return 0;
+	}
+
 	if (type == hwmon_fan) {
 		switch (attr) {
 		/*
@@ -495,6 +579,24 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 	u32 raw, min_rpm, max_rpm;
 	int err;
 
+	if (priv->fan_flags.fullspeed_exposed && type == hwmon_pwm &&
+	    attr == hwmon_pwm_enable && channel == 0) {
+		bool fullspeed;
+
+		switch (val) {
+		case LWMI_FAN_PWM_ENABLE_FULL:
+			fullspeed = true;
+			break;
+		case LWMI_FAN_PWM_ENABLE_AUTO:
+			fullspeed = false;
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		return lwmi_om_fan_fullspeed_set(priv, fullspeed);
+	}
+
 	lwmi_om_fan_get_constraint(priv, channel, &min_rpm, &max_rpm);
 
 	if (type == hwmon_pwm) {
@@ -632,6 +734,7 @@ static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
  */
 static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 {
+	bool has_tunable = false;
 	int i, valid;
 
 	if (WARN_ON(priv->hwmon_dev))
@@ -658,6 +761,8 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 			continue;
 
 		if (priv->fan_info[i].min_rpm >= 0 && priv->fan_info[i].max_rpm >= 0) {
+			if (priv->fan_info[i].supported & LWMI_SUPP_SET)
+				has_tunable = true;
 			valid++;
 			continue;
 		}
@@ -674,6 +779,8 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 			continue;
 		}
 
+		if (tunable && (priv->fan_info[i].supported & LWMI_SUPP_SET))
+			has_tunable = true;
 		valid++;
 
 		if (!tunable) {
@@ -689,6 +796,17 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 		return;
 	}
 
+	if (priv->fan_flags.fullspeed_supported && !has_tunable) {
+		bool fullspeed;
+		int err;
+
+		err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
+		if (err)
+			dev_dbg(&priv->wdev->dev, "failed to probe fan full speed: %d\n", err);
+		else
+			priv->fan_flags.fullspeed_exposed = true;
+	}
+
 	priv->hwmon_dev = hwmon_device_register_with_info(&priv->wdev->dev,
 							  LWMI_OM_HWMON_NAME, priv,
 							  &lwmi_om_hwmon_chip_info,
@@ -748,6 +866,8 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv *priv)
 	priv->fan_flags.capdata00_collected = false;
 	priv->fan_flags.capdata_fan_collected = false;
 	priv->fan_flags.has_fan_test_data = false;
+	priv->fan_flags.fullspeed_supported = false;
+	priv->fan_flags.fullspeed_exposed = false;
 }
 
 /**
@@ -766,6 +886,12 @@ static void lwmi_om_fan_info_collect_cd00(struct lwmi_om_priv *priv)
 		priv->fan_info[i].supported = err ? 0 : capdata00.supported;
 	}
 
+	err = lwmi_cd00_get_data(priv->cd00_list, LWMI_ATTR_ID_FAN_FULLSPEED, &capdata00);
+	if (!err &&
+	    (capdata00.supported & (LWMI_SUPP_VALID | LWMI_SUPP_GET | LWMI_SUPP_SET)) ==
+	    (LWMI_SUPP_VALID | LWMI_SUPP_GET | LWMI_SUPP_SET))
+		priv->fan_flags.fullspeed_supported = true;
+
 	priv->fan_flags.capdata00_collected = true;
 	lwmi_om_hwmon_add(priv);
 }

---
base-commit: 98cb5733b2254ada642ae2f42d83d790c9625018
change-id: 20261216-feat-lenovo-wmi-other-fullspeed-fd127abd772e
prerequisite-change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v1
prerequisite-patch-id: b951b3f5c2af854d2084e512abd935b10ed3d42e
prerequisite-patch-id: 3954a1fd569a55014f3f56d673e58ed835342cea
prerequisite-patch-id: 8c670d08a1ebfb2820c02a47f0a202f612886335
prerequisite-patch-id: 9d231287725bfa4f588f18061afcd4e33cc914f6
prerequisite-patch-id: 76efe569dc9a5d6f53154c1f9ae9e7fa26efc617
prerequisite-patch-id: 015f5786807a508295f1b38d4b2982995b17f702

Best regards,
--  
Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

