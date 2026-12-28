Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452772;
	b=k3ou8uJtfJtal06SPPpNLMy8SjxRv2pUpr9pTde3AJijZNXu+hcrgBBNFQ8wrD4HGb9+
	 zxduryV0FfO83vEQj/rFfJBaFa3jdQrqv0pNiXhsgIfR0x0MfAcz0i8/GlMZHSXDJeh2W
	 UNoVsjx6fMRHdwNIoihSEI3vv51DSfbKiM3XxGzey0G4wb52Kkz1EzoK8rfrfdQUOh/w0
	 w3pmzNZ2wEwkXTDzmmuf5e70soSt7ORdZ06Pq1I4VnK1wILYpJZ+3jKeM4TjLntovJzub
	 a1pUmw/XDSKhxPox9udnT9sPToh9x704MRjtHGnDUwvexPKh2CiC9RW/ZJRwH/kDkwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qJvymf2tOjD0GFLn5L6mLTeKc0QxfbxC1VInCJBAGMw=;
	b=jnmXCfWf4GrSJevLmseKmnMETMHLUsySkkx7n9XMNyXlczR4abyVgd/78CXcF92oCl8L
	 oB7WyIrBpaeT11SXzsevpJMrsRrGLuXsdFPBE0jxZZwdGdb9GdukpDxBb1HsaZ+GG8tgW
	 ogfZ9Bsy8SM2CdP6qmzRUUNEKUgyyQicX7/XowSOMSpILijXDBHFKl0Vq1u4mYkHHXEtG
	 V5rRT6SnMCsKm25esgdfpPMppFWg9J4exvpEwPgNKC9eDqIF0yeqZenZTb/zF2HlH8zVd
	 PDGoixpoDN6IB0MH2UcVmRuBXo7xbLnLFbkNDtgRrtu44rzBEw9ZKtqVbT+z7Xp973A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8s2Vvj0;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E69A606A687
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 10:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E69A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8s2Vvj0
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3f051738eso3014701a12.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 02:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798452770; x=1799057570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJvymf2tOjD0GFLn5L6mLTeKc0QxfbxC1VInCJBAGMw=;
        b=q8s2Vvj0sWaKp+Q+UpO+MGEE+lwcNkN8yb0uIwnuuEccPr218pfOC0fjEsIBolntxP
         07DRTEc5EMi6SeEIr8MThYITT6xtWJ7V422sFIkaF99ab/Hb1e9Vu+KU2X0kkwPRdsQh
         ZXKQzKcNQGm/kfxW16tDAD4js2lYC7c/dqN0JwGFh3z/XAf+vJzlKwVgIC1j0JdvgyB7
         eD5h2kztrRHZPwn64OZ2USwxiW6Xx9QS03u0lsG1uBnpbc8VBeOrgrGKkIgQyydhAzDw
         Fj4daaqXPnSVolgxKjnpg5hQa1rukEclCxqC/BiCJ0V584IJ2jxLr+xXYNaZfOFlwLZ1
         vUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452770; x=1799057570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJvymf2tOjD0GFLn5L6mLTeKc0QxfbxC1VInCJBAGMw=;
        b=2X3zg6wTc+A7ywGlt5qGMnyyFWHQhmIkndo0sZqJjWkGIy2Nc1nVKY/C9jiAXIbFOs
         JwJj1APP7j84+PMZY97ev4z29pJCvJbqqIrPcrglrwNHYzLo8cvHJIH/sUC48mlEhw4O
         fBxxaWtpsQPTXonAFdrLarCutNWT7f3kENKWhtDzXyFWHJcEYXsVubJAX8lCrUPP/4t+
         sFbeWV9DIuJORTeu+Bjb+rLFCA6J82uHlPaBpV9uy80xC6rJGIF/RisFsOXud6JYCSN+
         eyAh7L19xOebXQvUm8wPM/W4P7wOydH67uzrhDmBH5O5+jSyScP/mUOaxpZ6ZzzgEh3d
         dH7g==
X-Forwarded-Encrypted: i=1; AL+hErG5ozNFoDZEQzu5Zccq2RCGcqRVLi3KVFqipw1h8gplKxSkzJbzNs+IzteO9e9TFduVL0fKLpoWy2fwuoou15TpJQ+r@vger.kernel.org
X-Gm-Message-State: AB4q+uGt5fypM5CODmOS9AKAeCrbmpwXnzHmB3rW5oq5QTgTBRB5l7Z0
	qdDCDGgJA+jvrvB3OSfY4c7fabaxGRX5G3zdE8Zyy9JOoJnD1cZiunVo
X-Gm-Gg: AZFdTZfpEKU64WFtydIDQCp97aqz32v421buPQ8/0C4mRuS/TGfq5OlVQ4ls9BLR0/U
	MQessd+IFWAbok9kkHbNp/X1s6zZseB6ufir/NiWOjdDWO8tC7Vw4fF00UUuis4OaL9klkBcl9r
	8Gt8kqt/j94+UAj9+PkRE/J/DXQvQx2E6GaARclo5kSTErpxg9VH03Gmn8EIDaA48zW9xVWTvof
	kGyE7Vb8JGcgiYPb7I35u+2/Nu0mjyGrJxxERPxVdUm2Q+qArtgqJHF+YhFBNLTyEsLfy1hd+H+
	UfzE+hA/9Cn9f8R91NA6cr/SWU6UI5KLgUpoRjDwS/dJPYGFR1noSp+YnpdsC3XcBlLCcQr5V2m
	tFiV68GjfbQaRdrd968Bme7dSqQ3JcE0h68ht3FKQtUWbjo6C8EOfVNgRPm5rm9cwBW5JxKX6Hu
	ylMxxW8tAXqSlStfoV1TKzQSfJWfBW5xcK0DoI918X8Yr3bR7hy1WzUCtSdKKGkCQk90ACj+zhf
	YN5VwxlG2c4i06UT+8W/PKA8CfZGMVW5SXNhfLZKuSl8EJA2EjQ6ia8x20XnKGJ9I3fCY0GaE73
	px491mf92Fh6E1l9D5vcWhyqq4JdbDJ79xRxosN30gFYDxhnH2WOrzU9nme0KHFIqw==
X-Received: by 2002:a05:6a20:2586:b0:42d:2212:c957 with SMTP id adf61e73a8af0-430dd031ff7mr16976921637.35.1798452770307;
        Mon, 28 Dec 2026 02:12:50 -0800 (PST)
Received: from fedora ([103.157.48.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a1aa88fsm3508351a12.9.2026.12.28.02.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:12:49 -0800 (PST)
From: Mulky Fauzan <qapkyy3@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	Jelle van der Waa <jelle@vdwaa.nl>,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Mulky Fauzan <qapkyy3@gmail.com>
Subject: [PATCH v2] platform/x86: acer-wmi-battery: Add battery calibration and ANV16-71 support
Date: Mon, 28 Dec 2026 17:11:36 +0700
Message-ID: <20261228101136.44877-1-qapkyy3@gmail.com>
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

Expose POWER_SUPPLY_PROP_CALIBRATE on health mode devices whose firmware
reports calibration support, and document it in sysfs-class-power.

Calibration needs a full charge, so Long_Life is turned off when it
starts and cannot be selected while it is active. External power is
required.

Revision typo (typing mistake) issue from v1 commit message:
From POWER_SUPPLY_CHARGE_FULL_DESIGN=15400000 to
POWER_SUPPLY_CHARGE_FULL_DESIGN=3815000

Thanks,
Mulky Fauzan

Signed-off-by: Mulky Fauzan <qapkyy3@gmail.com>

---
Changes in v2, fixing problems found in v1:

- v1 queried WMI method 20 on every laptop. Now only health mode
  devices are queried, as not all laptops implement it.
- The calibration_supported module parameter could be forced on at load
  time. It is now per-device state.
- A failed calibration start left Long_Life off. It is now restored.
- Long_Life could be enabled during calibration, and concurrent writes
  could enable both modes. This now returns -EBUSY and is serialized
  by a mutex.
- Any non-zero value started calibration. Only 0 and 1 are accepted.
- The battery status check did not prove that AC was connected.
- Reading charge_types returns -EINVAL again if health mode is missing
  from function_list.
- Add ABI documentation for calibrate.

Compatibility: devices without health mode keep temperature reporting
only. Note that sc27xx_fuel_gauge interprets "calibrate" differently;
the ABI text mentions this.

v1: https://lore.kernel.org/all/20261222182506.56790-1-qapkyy3@gmail.com/

Tested v2 on Acer Nitro ANV16-71 (BIOS V1.09):
 - calibrate=1 without AC returns -EBUSY
 - calibrate=2 returns -EINVAL
 - selecting Long_Life during calibration returns -EBUSY
 - Long_Life can be selected again after calibrate=0
---
 Documentation/ABI/testing/sysfs-class-power |  19 ++++
 drivers/platform/x86/acer-wmi-battery.c     | 100 +++++++++++++-------
 2 files changed, 86 insertions(+), 33 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-power b/Documentation/ABI/testing/sysfs-class-power
index fdc6cd543c22..2470806bd755 100644
--- a/Documentation/ABI/testing/sysfs-class-power
+++ b/Documentation/ABI/testing/sysfs-class-power
@@ -376,6 +376,25 @@ Description:
 
 		Valid values: 0 - 100 (percent)
 
+What:		/sys/class/power_supply/<supply_name>/calibrate
+Date:		December 2026
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		Start or cancel a firmware battery calibration cycle. Writing
+		1 starts calibration and 0 cancels it. Reading returns whether
+		calibration is active. This describes acer-wmi-battery; other
+		drivers (e.g. sc27xx_fuel_gauge) interpret this attribute
+		differently.
+
+		On acer-wmi-battery, starting calibration requires external
+		power and turns off the "Long Life" charge type, which is not
+		restored automatically. Selecting "Long Life" while calibration
+		is active fails with EBUSY.
+
+		Access: Read, Write
+
+		Valid values: 0, 1
+
 What:		/sys/class/power_supply/<supply_name>/charge_type
 Date:		July 2009
 Contact:	linux-pm@vger.kernel.org
diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index 07a594f5c945..fbc2dd5a21b0 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -18,11 +18,13 @@
 #include <linux/byteorder/generic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler_attributes.h>
+#include <linux/device.h>
 #include <linux/dmi.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/types.h>
@@ -45,13 +47,8 @@
 #define ACER_BATTERY_INDEX	0x1
 
 static bool force;
-static bool calibration_supported;
-
 module_param_unsafe(force, bool, 0);
-module_param(calibration_supported, bool, 0444);
-
 MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices\n");
-MODULE_PARM_DESC(calibration_supported, "Shows whether battery calibration is supported by the device\n");
 
 struct get_battery_health_control_status_input {
 	u8 battery_no;
@@ -86,6 +83,9 @@ struct acer_wmi_battery_data {
 	struct acpi_battery_hook hook;
 	struct wmi_device *wdev;
 	const struct power_supply_ext *battery_ext;
+	/* Serializes health and calibration mode changes */
+	struct mutex lock;
+	bool calibration_supported;
 };
 
 static bool health_mode __ro_after_init;
@@ -141,24 +141,19 @@ static int acer_wmi_battery_get_health_control(struct acer_wmi_battery_data *dat
 }
 
 static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
-					   bool *state, u8 state_mode)
+						      bool *state, u8 mode)
 {
-	struct get_battery_health_control_status_output battery;
+	struct get_battery_health_control_status_output status;
 	int ret;
 
-	ret = acer_wmi_battery_get_health_control(data, &battery);
+	ret = acer_wmi_battery_get_health_control(data, &status);
 	if (ret)
 		return ret;
 
-	/* A mode that is not listed as supported is simply reported as off.
-	 * Since, HEALTH_MODE and CALIBRATION_MODE are alwyas 1 and 2, respectively.
-	 * So they can be used both as bit masks and as indices.
-	 */
-	if (state_mode != HEALTH_MODE && state_mode != CALIBRATION_MODE)
+	if (!(status.function_list & mode))
 		return -EINVAL;
 
-	*state = (battery.function_list & state_mode) &&
-		battery.function_status[state_mode - 1] > 0;
+	*state = status.function_status[mode - 1] > 0;
 
 	return 0;
 }
@@ -193,27 +188,60 @@ static int acer_wmi_battery_set_calibration(struct power_supply *psy,
 					    struct acer_wmi_battery_data *data,
 					    bool enable)
 {
+	struct get_battery_health_control_status_output status;
+	bool disable_health;
+	bool tmp;
 	int ret;
 
-	if (enable) {
-		union power_supply_propval status;
+	if (enable && power_supply_is_system_supplied() <= 0)
+		return -EBUSY;
 
-		/* _direct: the set path already hold psy->extensions_sem */
-		ret = power_supply_get_property_direct(psy, POWER_SUPPLY_PROP_STATUS,
-						       &status);
+	guard(mutex)(&data->lock);
 
-		if (ret)
-			return ret;
+	ret = acer_wmi_battery_get_health_control(data, &status);
+	if (ret)
+		return ret;
 
-		if (status.intval == POWER_SUPPLY_STATUS_DISCHARGING)
-			return -EBUSY;
+	/* The charge limit would keep the battery from reaching 100% */
+	disable_health = enable && (status.function_list & HEALTH_MODE) &&
+			 status.function_status[HEALTH_MODE - 1] > 0;
 
+	if (disable_health) {
 		ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, false);
 		if (ret)
 			return ret;
 	}
 
 	ret = acer_wmi_battery_set_health_control(data, CALIBRATION_MODE, enable);
+	tmp = ret && disable_health;
+	if (tmp && acer_wmi_battery_set_health_control(data, HEALTH_MODE, true))
+		dev_warn(&data->wdev->dev, "Failed to restore health mode\n");
+
+	power_supply_changed(psy);
+
+	return ret;
+}
+
+static int acer_wmi_battery_set_health_mode(struct power_supply *psy,
+					    struct acer_wmi_battery_data *data,
+					    bool enable)
+{
+	bool calibrating;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	if (enable && data->calibration_supported) {
+		ret = acer_wmi_battery_get_health_control_status(data, &calibrating,
+								 CALIBRATION_MODE);
+		if (ret)
+			return ret;
+
+		if (calibrating)
+			return -EBUSY;
+	}
+
+	ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, enable);
 	if (ret)
 		return ret;
 
@@ -278,11 +306,13 @@ static int acer_battery_ext_property_set(struct power_supply *psy,
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
-		return acer_wmi_battery_set_health_control(data, HEALTH_MODE,
+		return acer_wmi_battery_set_health_mode(psy, data,
 				val->intval == POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
 	case POWER_SUPPLY_PROP_CALIBRATE:
-		return acer_wmi_battery_set_calibration(psy, data,
-				val->intval != 0);
+		if (val->intval != 0 && val->intval != 1)
+			return -EINVAL;
+
+		return acer_wmi_battery_set_calibration(psy, data, val->intval);
 	default:
 		return -EINVAL;
 	}
@@ -377,15 +407,19 @@ static int acer_wmi_battery_probe(struct wmi_device *wdev, const void *context)
 	dev_set_drvdata(&wdev->dev, data);
 	data->wdev = wdev;
 
-	ret = acer_wmi_battery_get_health_control(data, &status);
-	if (!ret && (status.function_list & CALIBRATION_MODE))
-		calibration_supported = true;
+	ret = devm_mutex_init(&wdev->dev, &data->lock);
+	if (ret)
+		return ret;
+
+	if (health_mode && !acer_wmi_battery_get_health_control(data, &status))
+		data->calibration_supported = status.function_list & CALIBRATION_MODE;
 
-	if (health_mode && calibration_supported)
+	if (data->calibration_supported)
 		data->battery_ext = &acer_wmi_battery_extension_v3;
+	else if (health_mode)
+		data->battery_ext = &acer_wmi_battery_extension_v2;
 	else
-		data->battery_ext = health_mode ? &acer_wmi_battery_extension_v2
-						: &acer_wmi_battery_extension_v1;
+		data->battery_ext = &acer_wmi_battery_extension_v1;
 
 	data->hook.name = "Acer Battery Extension";
 	data->hook.add_battery = acer_battery_add;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: eaae157b22d57d7158b79ca9f55ab7cbba4891a9
-- 
2.98.0

