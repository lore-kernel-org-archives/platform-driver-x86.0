Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963997;
	b=NJCh2I4c3Su6ylbyRYBcv9vNPf3bacS63D+O3NY6PG71l+VfdspWOXb0gX+8Thsmt0gV
	 CF65jHkkb8n9dSCV9MH6EH+5bMf4EJFzkzJDQNQ3gOp60xdL3l+DmEn1EIbKvPpNguuoC
	 F0jiay2kPxprdP8ftl8/m1PoKsoRRd4uKXGG/H7oVca/2q+K7zA5fEoCXONzvZH8T6/dx
	 qTweGPDeFB9Hg8bdZNO1+SieuV93AS/6LOq9XGy7OPR+5PEiXkLbp7/axTpjXyse0Hnml
	 L4I/dZJr9YBHJU+wnw0MZNtlcyxvdD+5SGcxiHnSb9thTp1fLCJygfxEyiz6/oRKzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zHTikKJuf/kAGTJ9i+q9zchcNMehZcAqR0Ji+buzMNs=;
	b=onLslPzeHpXHxtpt6kmTDkH8iqWFSCuhYvPZvdFGmw5DoAJA2V1ndLK1lncwA2oAymWe
	 TaUKuTBdrP+evHgtZOsM7lrXavB4o1mhnNNmFTPeoWjX7BkSKY9hPb/043gIEM55VJxCW
	 qlF1uHzagVyXQ+pOMN2eGLRvWWmDalsAccuXvWzsqPK1wM6oUO2VHeX/kgiDlIfH31RWZ
	 f76Fbqqa9hst+Jhh/1fFrhPMkWQVqVx9bF6zXsKD0VbmGs8daQ+pGsmfq4XrCIfi8gO+p
	 4ldCnsEywOQ8s3qnreRhvgOhP6ZAeMVptgMJsAUGK/dqaLzhLZ090/EHNdtujdwMGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cyi+Pb7f;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04FD606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 18:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cyi+Pb7f
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f738ca2b60so6024645ad.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 10:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963996; x=1798568796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHTikKJuf/kAGTJ9i+q9zchcNMehZcAqR0Ji+buzMNs=;
        b=Cyi+Pb7fxU+txP97GVBzB2L7CVhe+skJcE8gmNQCfmUDBDFnd/dvgt5AwG2ZyAyDIT
         WO0oy6PzwhyFpATYaLkaBp0ECHZn5cYgInAK+zMaDFWNHd8rhpEE3CvANLTa8Y5yvkIS
         3rMdekJG70mrDmo/d+z3GLvUCUjte8wpAz3szTr1UXjoUWJlKCRs+BJa0U6uky+UOY5f
         qiNQDou2cVeurHhonWeOg4GuH+BPSJoYYUq7Y3YiUvqHL8jV/FxCs6nBtxFwJFVUcbwF
         j/IMD6qL05KaCQuKmxtEdxmWjs5YyXZVrTaHpRXgrosWmJKT01BADQVkpbU9GWL7pdth
         0p+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963996; x=1798568796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHTikKJuf/kAGTJ9i+q9zchcNMehZcAqR0Ji+buzMNs=;
        b=YMunnFQ+E+KcSwwUlRz0ZWQpzks8chlnLOFw1jwjRfHxU5WR236J3LHZZpgjhEJ1s9
         Jp0BgLHssYJ4GNrApFuAJwaa5RRW1yriVYoA5vvzqfwKM44+kWiRfZXwwcWXMzAPYmgF
         QLiDnVV2NaJD3sZ/ls5LxomPI7yKPPZb2cvLOlKR+c24sEhdDmkoXMjWdBfa8PMAQ/lm
         QoKT797V9olj8V76JDEI1kwVtkLqf2PHnAnCulgXTfWSPCfldoZ725H/lbSJZ2hanShF
         t3Yu3F6mW5RzoeIcSCyrwmvp7avNEyrCnkRFvF8dPccJmCrd3uQt+fR7pB7nsYcqf6fF
         p1rQ==
X-Forwarded-Encrypted: i=1; AL+hErECAjLzc01WnMdCUpteKu9UtbCUAnHWOgliI1Nx6WFB8kG5LZ06ehenopFwa3QMgJ3cRbrX0zh06FIdw8j8zavYqSjM@vger.kernel.org
X-Gm-Message-State: AB4q+uHe2V9RU3NCSwPSHMIxTrOnT8QuC2EQJzJJcRjE8w0xIsu2UFE8
	yizqQc5DQZJbagkQhJVAAzirouCnLZechX49Mak56u26cWim0RgT71uf
X-Gm-Gg: AZFdTZc1wdA3NNaGBE+0AFPBJy2uFL7MG1QHtosSInQ0O6FisyvKss56cynmWcIza5j
	lpeSMQaCzX+QQv4kT8QAYMAcDCsuFfyqmXScThIWwdwJkoCj2XUZZ81pHVbEr8eTPBLb6fgOjxQ
	klUIjhzn0a3zT7HZ4yFp2WAd6M8xPtisEp31rDfuUZOmBHv2TeLU4w7hxnARoUpybK/LSMAGP7c
	R/+ZjIQUwEOMLdxgv8y3rtSvegYDMGrg2I4sx8J748+UVSoTHsPkFXWktnhhqxXgUsK1ZdL9WAO
	94LryMIml5h3J5q+Qo/fPbiTgdqrH3CAAuVrDdw8COKeEKolDtaEgkBF1DI3Aa5dyPTMhvJMKRn
	KS7fHpaQWh9ZR1C3f0jyyozGHU9hOE0RbBrbnirlQNU8jpkoc78Dt7lbJ5Wpvvdyz9IG0KTdIB0
	wdLAVEDY0sJt7zd+7DsxgPhhs50HPpjq5KKmDjPWR7bfeINPVK0GjzQXTiFoSLdVI/xoPQkwleR
	Pu1X30fi3az6gxtkFk+U7srzRbk7t0KteWEJs64JGX4LRtqZ4fwpOw3QoHFt6cHJyUG5C9FEAOn
	91SCPGLnJM9ltUzXW/uuUen11p9bLApoeDpLgrPodF1k
X-Received: by 2002:a17:903:3d10:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f7723a5118mr26821155ad.45.1797963995914;
        Tue, 22 Dec 2026 10:26:35 -0800 (PST)
Received: from fedora ([103.156.164.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f66asm75412955ad.45.2026.12.22.10.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:26:35 -0800 (PST)
From: Mulky Fauzan <qapkyy3@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	qapkyy3@gmail.com
Subject: [PATCH] platform/x86: acer-wmi-battery: Add calibration battery and ANV16-71 support
Date: Wed, 23 Dec 2026 01:25:06 +0700
Message-ID: <20261222182506.56790-1-qapkyy3@gmail.com>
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

Expose POWER_SUPPLY_PROP_CALIBRATE when health mode control is enabled
and the firmware reports calibration support.

The firmware accepts a calibration request while charge_types is set to
Long_Life, but it does not switch to Standard by itself. This leaves the
two settings in conflict: calibration needs the battery to charge to 100%,
while Long_Life holds it at about 80% (81% observed). Switch
charge_types to Standard before enabling calibration.

Based on experience, according to the user manual and acer community, the
battery must be charging during calibration. I have therefore added
a check in acer_wmi_battery_set_calibration() that rejects the calibration
request if the battery is not charging.

Also add the Acer Nitro ANV16-71 to the health mode DMI table, so that
the existing battery health control is enabled on it.

$ cat /sys/class/dmi/id/{bios_version,product_name}
V1.09
Nitro ANV16-71

1. Tested Health Mode

$ cat uevent
POWER_SUPPLY_STATUS=Not charging
POWER_SUPPLY_CHARGE_TYPES=Long Life
POWER_SUPPLY_CURRENT_NOW=0
POWER_SUPPLY_CAPACITY=80
POWER_SUPPLY_TEMP=269

2. Tested Calibration Mode

$ cat uevent
DEVTYPE=power_supply
POWER_SUPPLY_STATUS=Not charging
POWER_SUPPLY_CHARGE_TYPES=Long Life
POWER_SUPPLY_CALIBRATE=0

$ echo 1 | sudo tee calibrate > /dev/null
$ cat uevent
POWER_SUPPLY_STATUS=Charging
POWER_SUPPLY_CHARGE_TYPES=Standard
POWER_SUPPLY_VOLTAGE_NOW=17496000
POWER_SUPPLY_CHARGE_FULL_DESIGN=15400000
POWER_SUPPLY_CHARGE_FULL=3214000
POWER_SUPPLY_CAPACITY=80
POWER_SUPPLY_TEMP=279
POWER_SUPPLY_CALIBRATE=1

The time scale depends on the load that occurs; in this context,
it is one hour later.

$ cat uevent
POWER_SUPPLY_STATUS=Full
POWER_SUPPLY_CHARGE_TYPES=Standard
POWER_SUPPLY_VOLTAGE_NOW=17476000
POWER_SUPPLY_CHARGE_FULL_DESIGN=3815000
POWER_SUPPLY_CHARGE_FULL=3277000
POWER_SUPPLY_CAPACITY=100
POWER_SUPPLY_TEMP=299
POWER_SUPPLY_CALIBRATE=0

Thanks,
Mulky Fauzan

Signed-off-by: Mulky Fauzan <qapkyy3@gmail.com>
---
 drivers/platform/x86/Kconfig            |   2 +-
 drivers/platform/x86/acer-wmi-battery.c | 138 +++++++++++++++++++++---
 2 files changed, 127 insertions(+), 13 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475e..5858c306bcec 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -184,7 +184,7 @@ config ACER_WMI_BATTERY
 	depends on DMI
 	help
 	  This is a driver for Acer laptops with battery health control. It
-	  adds charge limit control and battery temperature reporting.
+	  adds charge limit control, calibrating battery and temprature reporting.
 
 	  If you have an ACPI-WMI Battery compatible Acer laptop, say Y or M
 	  here.
diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index 431f1bdc669e..7eb94bdbd048 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -1,10 +1,11 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * acer-wmi-battery.c: Acer battery health control driver
+ * acer-wmi-battery.c: Acer battery calibration and health control driver
  *
  * This is a driver for the WMI battery health control interface found
  * on some Acer laptops.  This interface allows to enable/disable a
- * battery charge limit ("health mode") and exposes the battery temperature.
+ * battery charge limit ("health mode"), exposes the battery temperature and
+ * battery calibration mode.
  *
  * Based on acer-wmi-battery https://github.com/frederik-h/acer-wmi-battery/
  *
@@ -44,8 +45,13 @@
 #define ACER_BATTERY_INDEX	0x1
 
 static bool force;
+static bool calibration_supported;
+
 module_param_unsafe(force, bool, 0);
+module_param(calibration_supported, bool, 0444);
+
 MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices\n");
+MODULE_PARM_DESC(calibration_supported, "Shows whether battery calibration is supported by the device\n");
 
 struct get_battery_health_control_status_input {
 	u8 battery_no;
@@ -103,8 +109,9 @@ static int acer_wmi_battery_get_information(struct acer_wmi_battery_data *data,
 	return 0;
 }
 
-static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
-						      bool *health_mode)
+static int
+acer_wmi_battery_get_health_control(struct acer_wmi_battery_data *data,
+				    struct get_battery_health_control_status_output *status)
 {
 	/*
 	 * Acer Care Center seems to always call the WMI method
@@ -129,10 +136,31 @@ static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_da
 
 	struct get_battery_health_control_status_output *status_output __free(kfree) = output.data;
 
-	if (!(status_output->function_list & HEALTH_MODE))
+	*status = *status_output;
+
+	return 0;
+}
+
+static int
+acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
+					   bool *state, u8 state_mode)
+{
+	struct get_battery_health_control_status_output battery;
+	int ret;
+
+	ret = acer_wmi_battery_get_health_control(data, &battery);
+	if (ret)
+		return ret;
+
+	/* A mode that is not listed as supported is simply reported as off.
+	 * Since, HEALTH_MODE and CALIBRATION_MODE are alwyas 1 and 2, respectively.
+	 * So they can be used both as bit masks and as indices.
+	 */
+	if (state_mode != HEALTH_MODE && state_mode != CALIBRATION_MODE)
 		return -EINVAL;
 
-	*health_mode = status_output->function_status[0] > 0;
+	*state = (battery.function_list & state_mode) &&
+		battery.function_status[state_mode - 1] > 0;
 
 	return 0;
 }
@@ -156,12 +184,46 @@ static int acer_wmi_battery_set_health_control(struct acer_wmi_battery_data *dat
 		return ret;
 
 	struct set_battery_health_control_output *status_output __free(kfree) = output.data;
+
 	if (le16_to_cpu(status_output->ret) != 0)
 		return -EIO;
 
 	return 0;
 }
 
+static int acer_wmi_battery_set_calibration(struct power_supply *psy,
+					    struct acer_wmi_battery_data *data,
+					    bool enable)
+{
+	int ret;
+
+	if (enable) {
+		union power_supply_propval status;
+
+		/* _direct: the set path already hold psy->extensions_sem */
+		ret = power_supply_get_property_direct(psy, POWER_SUPPLY_PROP_STATUS,
+						       &status);
+
+		if (ret)
+			return ret;
+
+		if (status.intval == POWER_SUPPLY_STATUS_DISCHARGING)
+			return -EBUSY;
+
+		ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, false);
+		if (ret)
+			return ret;
+	}
+
+	ret = acer_wmi_battery_set_health_control(data, CALIBRATION_MODE, enable);
+	if (ret)
+		return ret;
+
+	power_supply_changed(psy);
+
+	return 0;
+}
+
 static int acer_battery_ext_property_get(struct power_supply *psy,
 					 const struct power_supply_ext *ext,
 					 void *ext_data,
@@ -169,18 +231,19 @@ static int acer_battery_ext_property_get(struct power_supply *psy,
 					 union power_supply_propval *val)
 {
 	struct acer_wmi_battery_data *data = ext_data;
-	bool health_mode;
+	bool state_condition;
 	u32 value;
 	int ret;
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
-		ret = acer_wmi_battery_get_health_control_status(data, &health_mode);
+		ret = acer_wmi_battery_get_health_control_status(data, &state_condition,
+								 HEALTH_MODE);
 		if (ret)
 			return ret;
 
-		val->intval = health_mode ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
-					  : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
+		val->intval = state_condition ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
+						: POWER_SUPPLY_CHARGE_TYPE_STANDARD;
 		break;
 	case POWER_SUPPLY_PROP_TEMP:
 		ret = acer_wmi_battery_get_information(data, 0x8, ACER_BATTERY_INDEX, &value);
@@ -192,6 +255,14 @@ static int acer_battery_ext_property_get(struct power_supply *psy,
 
 		val->intval = value + ABSOLUTE_ZERO_MILLICELSIUS / MILLIDEGREE_PER_DECIDEGREE;
 		break;
+	case POWER_SUPPLY_PROP_CALIBRATE:
+		ret = acer_wmi_battery_get_health_control_status(data, &state_condition,
+								 CALIBRATION_MODE);
+		if (ret)
+			return ret;
+
+		val->intval = state_condition;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -211,6 +282,9 @@ static int acer_battery_ext_property_set(struct power_supply *psy,
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
 		return acer_wmi_battery_set_health_control(data, HEALTH_MODE,
 				val->intval == POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
+	case POWER_SUPPLY_PROP_CALIBRATE:
+		return acer_wmi_battery_set_calibration(psy, data,
+				val->intval != 0);
 	default:
 		return -EINVAL;
 	}
@@ -222,6 +296,8 @@ static int acer_battery_ext_property_is_writeable(struct power_supply *psy,
 						  enum power_supply_property psp)
 {
 	switch (psp) {
+	case POWER_SUPPLY_PROP_CALIBRATE:
+		return true;
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
 		return true;
 	default:
@@ -238,6 +314,12 @@ static const enum power_supply_property acer_battery_properties_v2[] = {
 	POWER_SUPPLY_PROP_CHARGE_TYPES,
 };
 
+static const enum power_supply_property acer_battery_properties_v3[] = {
+	POWER_SUPPLY_PROP_TEMP,
+	POWER_SUPPLY_PROP_CHARGE_TYPES,
+	POWER_SUPPLY_PROP_CALIBRATE,
+};
+
 static const struct power_supply_ext acer_wmi_battery_extension_v1 = {
 	.name			= DRIVER_NAME,
 	.properties		= acer_battery_properties_v1,
@@ -256,6 +338,17 @@ static const struct power_supply_ext acer_wmi_battery_extension_v2 = {
 	.property_is_writeable	= acer_battery_ext_property_is_writeable,
 };
 
+static const struct power_supply_ext acer_wmi_battery_extension_v3 = {
+	.name			= DRIVER_NAME,
+	.properties		= acer_battery_properties_v3,
+	.num_properties		= ARRAY_SIZE(acer_battery_properties_v3),
+	.charge_types		= BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
+				  BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE),
+	.get_property		= acer_battery_ext_property_get,
+	.set_property		= acer_battery_ext_property_set,
+	.property_is_writeable	= acer_battery_ext_property_is_writeable,
+};
+
 static int acer_battery_add(struct power_supply *battery, struct acpi_battery_hook *hook)
 {
 	struct acer_wmi_battery_data *data = container_of(hook, struct acer_wmi_battery_data, hook);
@@ -276,6 +369,8 @@ static int acer_battery_remove(struct power_supply *battery, struct acpi_battery
 static int acer_wmi_battery_probe(struct wmi_device *wdev, const void *context)
 {
 	struct acer_wmi_battery_data *data;
+	struct get_battery_health_control_status_output status;
+	int ret;
 
 	data = devm_kzalloc_obj(&wdev->dev, *data);
 	if (!data)
@@ -283,8 +378,21 @@ static int acer_wmi_battery_probe(struct wmi_device *wdev, const void *context)
 
 	dev_set_drvdata(&wdev->dev, data);
 	data->wdev = wdev;
-	data->battery_ext = health_mode ? &acer_wmi_battery_extension_v2
-					: &acer_wmi_battery_extension_v1;
+
+	ret = acer_wmi_battery_get_health_control(data, &status);
+
+	if (ret < 0)
+		return -EINVAL;
+
+	if (!ret && (status.function_list & CALIBRATION_MODE))
+		calibration_supported = true;
+
+	if (health_mode && calibration_supported)
+		data->battery_ext = &acer_wmi_battery_extension_v3;
+	else
+		data->battery_ext = health_mode ? &acer_wmi_battery_extension_v2
+						: &acer_wmi_battery_extension_v1;
+
 	data->hook.name = "Acer Battery Extension";
 	data->hook.add_battery = acer_battery_add;
 	data->hook.remove_battery = acer_battery_remove;
@@ -357,6 +465,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-51"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV16-71"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-- 
2.56.1

