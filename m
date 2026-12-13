Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182173;
	b=Lq2+DZgvSHLl7hDYXt0vYtpdwj9jZ8+DfEqu3FTYeBTUAoxU/bfLC4K72/ns0kF4uwTv
	 fpDls97cHyDLz7KC+KNz1wFL48mhT5CxQJzOHdNhs4ARb5MX3ul9g1167gQpV188bACIb
	 A2y9T7pMnbRhitM1oL6GeJlqZyThfEMZFpCdip14nMcOq/ywx/5g6e9fiHcQw1wVHOKc9
	 mvweP4TFH3RBZ8kywk+6ZqAtATHOKnr2NJfQLX0wtVmEIYs3Af0Nf/e2cz21vQM0nuXJP
	 WoJNd7tsThqT2b1110ZbzOVPT0ZvGe1OUwyTD3pixAM1BLFQBGjbMsgJCYDM2SsCDgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182173;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ezVRTv5qep/YQQLqgE1YxChX/dzr0qRB+6MmlqJXFdE=;
	b=xcwqKC61odbYUmSlYZ6dUMOyLLH7zCdWosCU8hdjdtvNHpA6zR922troFQNpHhak8g3G
	 Vyg5kfQm3NYyXR6SBz//Ub1H0evEvoTAf/KNFsWycpHSU/YzFqZYr+3wJbJDFn9Fk8uH4
	 vnXDGQrS8kZiuHscHxIszEwCmHibGYdBpG75jR2rIslPlHekfl36rGaSztkBHdr7KJE5T
	 V5FCaQD/0gcbZkxSumDYaVEV3qwGTDb9ntptbDBHJhupJz+jd5kAK/rRk+HvMoPr1YSIA
	 0kXWpDcG+xCoFZbiqTH5oewjfwBQavB0zeENTvIYW8t4lk68T8ySA00sUwnAJNMKdGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=nvQRSHJM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B44606A6A4;
	Sun, 13 Dec 2026 17:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B44606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=nvQRSHJM
ARC-Seal: i=1; a=rsa-sha256; t=1797182037; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nXWB0rPF7m/HDY5Hpaq4sRAABUj20qEsaCsn2gknlwQgxPIpG3UWLRhKb+gW/9UrrpD7dO2DT5CtcYh3HqYMDJXonFgy9BV5MjCfiYUZD+VfI/7nQ11rlGGW+qXSKnzaB7ZH/d0fdefbANJsCm5WTfbcIh0igI1iCGV6GJ5yTFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797182037; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ezVRTv5qep/YQQLqgE1YxChX/dzr0qRB+6MmlqJXFdE=; 
	b=nZtUf0EYdyrFABo5aa8Gpkc6ZuywavW3d2zVTKexP3uhrJFRYIsrOzjToZ1/aOwS655Z4BiI6qOywFs53p2V3odTM6w2CA/dOmgX0yeoTXhFftiraukkpcYNAwNZTTeuoiG6nqHN3SKrDp1qBOQP0iUWCiQ1D8l+l6sOEBSD/vk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=nvQRSHJM53HinYlr5IzJbSQMuOu9Gw2cfTgJ4eHQbL759qr442gIOZFjO5JTrMjErGvg7vvsRb/9wws+efHSuxiCQ2Nmv2SRxCy8o4pKAEfnM023VXFcomFoUC3wEQ2yI8z9/TyMNjU1eG2AjIJrn9gBZOiN4FRfdMRNZGvyJm5dWxzDUEk4MeYtIbQ7sATTHm0W3mYFtotZs0Ow+apySM6sbI1dTR2qPctZXy6sEi0w+Sc9FQIa1MocW7i/lKwRFGP3l3Y6kRbo6WvRNG/T7VWUIsVjQ9hZOXpu61201SEz93Gg5X8aQlqaOKbhdcDNE2Chh+WkeO/FviqPuQcKSQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=ezVRTv5qep/YQQLqgE1YxChX/dzr0qRB+6MmlqJXFdE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797182035594102.47877511170384;
	Sun, 13 Dec 2026 09:13:55 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 14 Dec 2026 01:12:56 +0800
Subject: [PATCH 6/6] platform/x86: lenovo-wmi-other: Simulate HWMON PWM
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
Message-Id: <20261214-lwmi-fan-pwm-v1-6-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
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
Signed-off-by: Rong Zhang <i@rong.moe>
---
 Documentation/wmi/devices/lenovo-wmi-other.rst | 14 ++++
 drivers/platform/x86/lenovo/wmi-other.c        | 89 ++++++++++++++++++++++++++
 2 files changed, 103 insertions(+)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index beb2a0bacad4..3e3723b19b4b 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -45,6 +45,8 @@ The following HWMON attributes are implemented:
  - fanX_div: internal RPM divisor
  - fanX_input: current RPM
  - fanX_target: target RPM (tunable, 0=auto)
+ - pwmX: simulated PWM
+ - pwmX_enable: fan speed control method
 
 When LENOVO_FAN_TEST_DATA is unavailable, only read-only attributes (fanX_div
 and fanX_input) are exposed by default; other attributes remain hidden unless
@@ -53,6 +55,18 @@ both expose_all_fans and relax_fan_constraint are set.
 Due to the internal RPM divisor, the current/target RPMs are rounded down to
 its nearest multiple. The divisor itself is not necessary to be a power of two.
 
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
index 9f0fb9f84618..c8e6a46fc267 100644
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

