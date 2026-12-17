Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534884;
	b=y83eiSyOIPv2KjWYtpSc4sdjt/tbkmG3i3rFW6MESx0ZhQlu4sAerlnODUBxDKIBkiiI
	 K7cyn9xKpJ9aRmaxAI5++7Fpdk2T1bLvyAZDQTvLaTJXpbY5WqkAKa7W31qMfKXuGrRKG
	 Z9RR3Ralb+BUSPQ7RC6XjRmS9TF3ZKFUu08ti7d/r5Lqfp+q8HbpNPjsKB6+bVfdbGteh
	 id0mv69sF+VsweMF3zDds4bU01nUZyBs6TI0MPMLCxDfv4gOyW5JG/iJh2coO1CyK4jO2
	 TQxxFYVWNk/H2+zEWd6V3RJVLk9Kwt4hWB+6ql4M78R7yZP6EBLvPB2hU7KQKCC5PzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534884;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=MB3njDuFuPJQWCKfrqcobpZ7PnDtF7j4JL0sjxPPAOw=;
	b=iGBVsR+ELU9m6hkKAFI7yOM1d0+IffJPlzPCSD55ywB+jCqE+EAZE98MgUI8bQrTmXQE
	 bsPzWWY/3G2MrmAp86CEeucff3Qrt0pM5imEHaBIRc0+h66b2JGPDEqw54vdofCQ6VzfU
	 ou2k1k+iE9xjr4BoXKg7VpFHQMwih+Vrnz477JntAPXY5NOhj+HZIoGpUTeVgUgA4tK/d
	 QsiKN1qRhYNLOHHu3oExsdN0uf/QmVSaVPiHEg8FH9wmQTijCD6+ZAOr6wH20eqp8FwfE
	 mOf3w5JF6CxbQw1zULsQg09m/aEFOCLK9SmpgJ+OML1pa9rKcTokh5pgXU5KNw0LHlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=McHnA5Mb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5480E606A68B;
	Thu, 17 Dec 2026 19:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5480E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=McHnA5Mb
ARC-Seal: i=1; a=rsa-sha256; t=1797534744; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RrSeaHk87dD/uqivAAsPYQhwj46shOS64yHlgWm2r400RsnP91XAUtp0dwmymYdqgr+bP4Txm4aAhWpCqSOAUH8/KXHehx42c1UW933dg/TsL6Zox9k6qG6t19X6VgCwZhAXoBFjK0Jphj7Cmely2UhdH2ZZxPXaLYomvbmb9aQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797534744; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MB3njDuFuPJQWCKfrqcobpZ7PnDtF7j4JL0sjxPPAOw=; 
	b=hPJxVTmeqG9SSykc/yn7ow6OhpFLb0D2VUB/j+x5Dumdxs3V4DuosTx0gSqywZEQzxf7tjYbWvp1lCY4YfMyQxNNFZr/DLTP69t2hyiOT4DhqoEaMP//Dl/ZyYo7Fas78PgidnsN+U0DVS1JPo5lBQ55SViqUuX614+V1qsJpjg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=McHnA5Mb9f8H9rtMoOT1BhBsx+e/q6zbRXEGUTGz6QOFoX0msAFuOeSoNS8+lQn2BKTfRaCUn4wNfcRr5AZ2v6uAVJrgLfgcZ7ayL+Rj5JXLN/o0eTMf2vwmvIwQLK0odo5N7oRlCcO6rzmVuvBhFQmIgm2YUjRB1lb0L1L0YGAe0JiEYS7eOG5HNXQK8VS+/wGH/yQV6lX2U8u4TmAeQsHsjdU1658m/kYQQ1CgiugAik0TnzRF7iwVRYBekbVdlTxjvnEEVuLku1yY0muU8/SCMmrG7cM35eIYPebB8nKhtvxFp3QLROQeUKa6O0RyY7TiGDm7JrIYipG/pEwl+w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=MB3njDuFuPJQWCKfrqcobpZ7PnDtF7j4JL0sjxPPAOw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797534743660198.00285257370103;
	Thu, 17 Dec 2026 11:12:23 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 03:11:26 +0800
Subject: [PATCH v2 6/6] platform/x86: lenovo-wmi-other: Simulate HWMON PWM
 channels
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
Message-Id: <20261218-lwmi-fan-pwm-v2-6-f2546bdfa010@rong.moe>
References: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
In-Reply-To: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 Punnay Sharma <punnaysharma805@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Currently we only provide fanX_target channels for fan tuning. It's
rarely supported by existing userspace tools, and the ABI is somewhat
confusing: 0 means auto.

Thankfully, we can make our fan tuning capabilities more useful by
simulating pwmX channels with interpolate. Meanwhile, auto mode can be
demultiplexed by providing pwmX_enable.

By default, pwmX maps 0-255 to fanX_min-fanX_max using fanX_input. When
relax_fan_constraint is set, it maps to 1-25500 RPM. If fanX_input is
unavailable, it uses fanX_target as long as it's not in auto mode.

It is not required to configure pwmX_enable before using pwmX. Writing
to pwmX automatically switches pwmX_enable to 1 (manual). Writing 1 to
pwmX_enable pins the current fanX_input (or 50% mapped RPM when it's
unavailable) if it's not currently in manual mode. Writing 2 to
pwmX_enable resets the fan to auto mode. Writing 0 (no fan speed
control) to pwmX_enable sets the fan to the maximum mapped RPM, but
reading back in this case will return 1 (manual) because the full speed
behavior is simulated using manual control.

Reported-by: Gabriele <rocchiagabriele@proton.me>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221347
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Signed-off-by: Rong Zhang <i@rong.moe>
---
 Documentation/wmi/devices/lenovo-wmi-other.rst | 14 ++++
 drivers/platform/x86/lenovo/wmi-other.c        | 89 ++++++++++++++++++++++++++
 2 files changed, 103 insertions(+)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 37345c62c9e6..78475ce49234 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -45,6 +45,8 @@ The following HWMON attributes are implemented:
  - fanX_div: internal RPM divisor
  - fanX_input: current RPM
  - fanX_target: target RPM (tunable, 0=auto)
+ - pwmX: simulated PWM (tunable, 0-255)
+ - pwmX_enable: fan speed control method (tunable, 0-2)
 
 When LENOVO_FAN_TEST_DATA is unavailable, fanX_div and fanX_input are exposed
 by default; per-channel tuning attributes remain hidden unless both
@@ -56,6 +58,18 @@ When fanX_min is 0 and the target value is below fanX_div, the target value is
 written without rounding. In this case, writing a non-auto slow RPM stops the
 fan. Setting relax_fan_constraint bypasses the rounding completely.
 
+By default, pwmX maps 0-255 to fanX_min-fanX_max (see LENOVO_FAN_TEST_DATA)
+using fanX_input. When relax_fan_constraint is set, it maps to 1-25500 RPM. If
+fanX_input is unavailable, it uses fanX_target as long as it's not in auto mode.
+
+It is not required to configure pwmX_enable before using pwmX. Writing to pwmX
+automatically switches pwmX_enable to 1 (manual). Writing 1 to pwmX_enable pins
+the current fanX_input (or 50% mapped RPM when it's unavailable) if it's not
+currently in manual mode. Writing 2 to pwmX_enable resets the fan to auto mode.
+Writing 0 (no fan speed control) to pwmX_enable sets the fan to the maximum
+mapped RPM, but reading back in this case will return 1 (manual) because the
+full speed behavior is simulated using manual control.
+
 LENOVO_CAPABILITY_DATA_01
 -------------------------
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index dc5f38a6645f..c25cd969a82a 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -34,6 +34,7 @@
 #include <linux/device.h>
 #include <linux/export.h>
 #include <linux/firmware_attributes.h>
+#include <linux/fixp-arith.h>
 #include <linux/gfp_types.h>
 #include <linux/hwmon.h>
 #include <linux/idr.h>
@@ -101,6 +102,13 @@ enum lwmi_feature_id_psu {
 #define LWMI_FAN_RPM_MAX (U8_MAX * LWMI_FAN_DIV) /* 25500 */
 #define LWMI_FAN_RPM_AUTO 0
 
+#define LWMI_FAN_PWM_MIN		0
+#define LWMI_FAN_PWM_MAX		U8_MAX
+
+#define LWMI_FAN_PWM_ENABLE_FULL	0
+#define LWMI_FAN_PWM_ENABLE_MANUAL	1
+#define LWMI_FAN_PWM_ENABLE_AUTO	2
+
 #define LWMI_CHARGE_BEHAVIOR_DISCHARGE	0x00
 #define LWMI_CHARGE_BEHAVIOR_AUTO	0x01
 #define LWMI_CHARGE_TYPE_STANDARD	0x00
@@ -324,6 +332,16 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 	struct lwmi_om_priv *priv = (struct lwmi_om_priv *)drvdata;
 	bool visible = false;
 
+	if (type == hwmon_pwm) {
+		switch (attr) {
+		case hwmon_pwm_input:
+		case hwmon_pwm_enable:
+			type = hwmon_fan;
+			attr = hwmon_fan_target;
+			break;
+		}
+	}
+
 	if (type == hwmon_fan) {
 		if (!(priv->fan_info[channel].supported & LWMI_SUPP_VALID))
 			return 0;
@@ -394,6 +412,7 @@ static int lwmi_om_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			      u32 attr, int channel, long *val)
 {
 	struct lwmi_om_priv *priv = dev_get_drvdata(dev);
+	u32 min_rpm, max_rpm;
 	u32 retval = 0;
 	int err;
 
@@ -428,6 +447,30 @@ static int lwmi_om_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			*val = priv->fan_info[channel].max_rpm;
 			return 0;
 		}
+	} else if (type == hwmon_pwm) {
+		switch (attr) {
+		case hwmon_pwm_input:
+			if (priv->fan_info[channel].supported & LWMI_SUPP_GET)
+				err = lwmi_om_fan_get_set(priv, channel, &retval, false);
+			else
+				err = -ENODATA;
+			if (err) {
+				retval = priv->fan_info[channel].last_target;
+				if (retval == LWMI_FAN_RPM_AUTO)
+					return err;
+			}
+
+			lwmi_om_fan_get_constraint(priv, channel, &min_rpm, &max_rpm);
+
+			*val = fixp_linear_interpolate(min_rpm, LWMI_FAN_PWM_MIN,
+						       max_rpm, LWMI_FAN_PWM_MAX,
+						       clamp_val(retval, min_rpm, max_rpm));
+			return 0;
+		case hwmon_pwm_enable:
+			*val = priv->fan_info[channel].last_target == LWMI_FAN_RPM_AUTO
+				? LWMI_FAN_PWM_ENABLE_AUTO : LWMI_FAN_PWM_ENABLE_MANUAL;
+			return 0;
+		}
 	}
 
 	return -EOPNOTSUPP;
@@ -454,6 +497,50 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 
 	lwmi_om_fan_get_constraint(priv, channel, &min_rpm, &max_rpm);
 
+	if (type == hwmon_pwm) {
+		switch (attr) {
+		case hwmon_pwm_input:
+			if (val < LWMI_FAN_PWM_MIN || val > LWMI_FAN_PWM_MAX)
+				return -EINVAL;
+
+			val = fixp_linear_interpolate(LWMI_FAN_PWM_MIN, min_rpm,
+						      LWMI_FAN_PWM_MAX, max_rpm,
+						      val);
+			break;
+		case hwmon_pwm_enable:
+			switch (val) {
+			case LWMI_FAN_PWM_ENABLE_FULL:
+				val = max_rpm;
+				break;
+			case LWMI_FAN_PWM_ENABLE_MANUAL:
+				if (priv->fan_info[channel].last_target != LWMI_FAN_RPM_AUTO)
+					return 0;
+
+				if (priv->fan_info[channel].supported & LWMI_SUPP_GET)
+					err = lwmi_om_fan_get_set(priv, channel, &raw, false);
+				else
+					err = -ENODATA;
+
+				if (err)
+					val = (min_rpm + max_rpm) / 2;
+				else
+					val = clamp_val(raw, min_rpm, max_rpm);
+				break;
+			case LWMI_FAN_PWM_ENABLE_AUTO:
+				val = LWMI_FAN_RPM_AUTO;
+				break;
+			default:
+				return -EINVAL;
+			}
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+
+		type = hwmon_fan;
+		attr = hwmon_fan_target;
+	}
+
 	if (type == hwmon_fan) {
 		switch (attr) {
 		case hwmon_fan_target:
@@ -495,6 +582,8 @@ static const struct hwmon_channel_info * const lwmi_om_hwmon_info[] = {
 	LWMI_FAN_CHANNEL_INFO(fan,
 			      HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
 			      HWMON_F_MIN | HWMON_F_MAX),
+	LWMI_FAN_CHANNEL_INFO(pwm,
+			      HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
 	NULL
 };
 

-- 
2.55.0

