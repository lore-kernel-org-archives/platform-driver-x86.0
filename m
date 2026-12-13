Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179471;
	b=bkr3V/Q74pVDrqbPZVl9B/NToBxdU+fosWJ311wr4mVySnvmKcrYJ20vHVWBNgAVB0tg
	 149ffQ9dCEqQ9Xm9FZgsxNv0XLlifKdSssIIYqsTQkOgmH4JjsqUTsxEA8RSArQohwFVB
	 ryNP4Raeq/1XYFz0uQAqzc3F4DzuovExgT1EpldXjbJQjEnxQ1NQZEOXS/VFE6Ob/tuWG
	 3ioZ3gtADw5uL5t1MhjGAbr6K6fSZu7ZTT6EBeXQ635zvyHWkQi+mKzFyHpzMhwsventh
	 Ct1p5h9dbrWsdm6BhVH41YCitYgqPdgRNNXNU4IssZU3C/l3U4yoNbmfxeXAIirIfOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179471;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=4fyQ3O7T4QUm+FKZqCekgSQorPo9mPpl0Y4qGRCh4jk=;
	b=I7nnNMrudvPP/OuGh1eZZ+kNADG313KRR9E0n7SzEeZJtasNbZYTlOCIWV/ujyHbODav
	 70QYnDJ/P8+5XSyyHngSE+o/kCvFBmb3VFsC7rjR4ssjCvakKwTv0dfVE0bNNG7nlS8SC
	 8q6jRAaESYqoVwhUIW05olUSRjnNaQ8ajPsjVRo0J8BdyJkHxkYrU8zAPJtJ63JSM0hLo
	 qoCDZL3k5UUkFo3rD6az+bOPhYFVf+kRX0ZgSd1F5Vi18C2wUouq4HMdGn+qU4HwRMslo
	 3jKNqQAGoR3xgTihCtbFXP9BAP89ra2DxyVIpFBOSA5WEnfYh9Ba3oxA/jxckOAnF+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=UkK2wEWM;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C1A606A31D;
	Sun, 13 Dec 2026 16:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=UkK2wEWM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=4fyQ3O7T4QUm+FKZqCekgSQorPo9mPpl0Y4qGRCh4jk=; b=UkK2wEWM1cEzGfliOygNfrMNUM
	x/Ys5+AbHvc8VtduPPMuATsqIKlAw1OpHtc3Zxcq/Qr4Wr8riCGjfGWNV6i8hLGixA3lWSOW1gpSu
	RQexfQUxMPVyOBloGRy8yW1rDpT5CvZE6HudUgGl1q9bB95bF1P1hcwvXLKPu2vtvcib/TeZ/kZOA
	3ChM6Z1RR4YcTFTgMesv8NsN6w8z0Fc2uerysxubuqhQISMiVSyz3HBBIYsabcJ9SDfPgwUE+jPV+
	+TRJFOSrRokBSycOyYpgpQrXemSDzoMD19x8Om55Ykt/mIey/TUpgrbwTEJDfd/96CNIMthnNe4QU
	ecMmIz0g==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcmTb-0032FN-0E;
	Sun, 13 Dec 2026 16:31:07 +0000
From: Emfox Zhou <emfox@debian.org>
To: Guenter Roeck <linux@roeck-us.net>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH v3] hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
Date: Mon, 14 Dec 2026 00:31:00 +0800
Message-ID: <20261213163100.1193405-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

The EC FAN 0x0b command sets a minimum fan speed; 0 restores the
default.  Expose it as fan1_min, gated by the has_fan_min property
added by the platform/surface patch (Message-ID:
<20261213055006.1963587-1-emfox@debian.org>).

The EC keeps its own curve; reads return the last value written.
FAN 0x17 has no response on the tested Surface Pro 8.  Values are
clamped to 0..U16_MAX.

The floor is cleared when the driver is unbound and re-applied after
resume or hibernation restore.

Tested on a Surface Pro 8: writing 3000 reads back 3000; writing 0
clears the request.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---

Changes in v3:
- Clamp fan1_min values instead of rejecting them.
- Drop the redundant has_fan_min check now covered by is_visible().
Link: https://lore.kernel.org/all/20261213155048.306862-1-emfox@debian.org/

 Documentation/hwmon/surface_fan.rst |  19 ++++-
 drivers/hwmon/Kconfig               |   7 +-
 drivers/hwmon/surface_fan.c         | 117 ++++++++++++++++++++++++++--
 3 files changed, 133 insertions(+), 10 deletions(-)

diff --git a/Documentation/hwmon/surface_fan.rst b/Documentation/hwmon/surface_fan.rst
index 07942574c..fb2740dbb 100644
--- a/Documentation/hwmon/surface_fan.rst
+++ b/Documentation/hwmon/surface_fan.rst
@@ -5,7 +5,10 @@ Kernel driver surface_fan
 
 Supported Devices:
 
+  * Microsoft Surface Pro 8
   * Microsoft Surface Pro 9
+  * Microsoft Surface Pro 10
+  * Microsoft Surface Pro 11
 
 Author: Ivor Wanders <ivor@iwanders.net>
 
@@ -13,7 +16,9 @@ Description
 -----------
 
 This provides monitoring of the fan found in some Microsoft Surface Pro devices,
-like the Surface Pro 9. The fan is always controlled by the onboard controller.
+like the Surface Pro 9.  The fan is normally controlled by the onboard
+controller; on devices that support it, ``fan1_min`` can request a minimum
+speed floor through the EC.
 
 Sysfs interface
 ---------------
@@ -22,4 +27,16 @@ Sysfs interface
 Name                    Perm    Description
 ======================= ======= =========================================
 ``fan1_input``          RO      Current fan speed in RPM.
+``fan1_min``            RW      Requested minimum RPM floor, 0 = default.
 ======================= ======= =========================================
+
+``fan1_min`` is available only where the fan node advertises support
+for the FAN 0x0b minimum-speed command.  It accepts a 16-bit RPM value; 0
+restores the EC default.  Reading it returns the last value written by
+the driver.  The floor is cleared when the driver is unbound and
+re-applied after resume or hibernation restore; both are best effort.
+No ``fan1_min_alarm`` attribute is provided: this is a control
+setting, not an alarm threshold.
+
+The driver also binds on Surface Laptop 5/6/7 and Laptop Studio 2, where
+only ``fan1_input`` is available.
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a..066cef947 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2326,10 +2326,11 @@ config SENSORS_SURFACE_FAN
 	  have a fan, like the Surface Pro 9.
 
 	  This makes the fan's current speed accessible through the hwmon
-	  system. It does not provide control over the fan, the firmware is
-	  responsible for that, this driver merely provides monitoring.
+	  system.  On devices that support it, fan1_min can request a minimum
+	  fan speed; the firmware still owns the fan curve.
 
-	  Select M or Y here, if you want to be able to read the fan's speed.
+	  Select M or Y here, if you want to be able to read the fan's speed
+	  and, on supported devices, set its minimum speed.
 
 config SENSORS_SURFACE_TEMP
 	tristate "Microsoft Surface Thermal Sensor Driver"
diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
index aafb4ac92..863536cfc 100644
--- a/drivers/hwmon/surface_fan.c
+++ b/drivers/hwmon/surface_fan.c
@@ -9,6 +9,7 @@
 #include <linux/hwmon.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/surface_aggregator/device.h>
 #include <linux/types.h>
 
@@ -18,15 +19,32 @@ SSAM_DEFINE_SYNC_REQUEST_CL_R(__ssam_fan_rpm_get, __le16, {
 	.command_id      = 0x01,
 });
 
+SSAM_DEFINE_SYNC_REQUEST_CL_W(__ssam_fan_min_rpm_set, __le16, {
+	.target_category = SSAM_SSH_TC_FAN,
+	.command_id      = 0x0b,
+});
+
+struct surface_fan {
+	struct ssam_device *sdev;
+	struct device *hdev;
+	u16 min_rpm;
+	bool has_fan_min;
+};
+
 static int surface_fan_hwmon_read(struct device *dev,
 				  enum hwmon_sensor_types type, u32 attr,
 				  int channel, long *val)
 {
-	struct ssam_device *sdev = dev_get_drvdata(dev);
+	struct surface_fan *fan = dev_get_drvdata(dev);
 	int ret;
 	__le16 value;
 
-	ret = __ssam_fan_rpm_get(sdev, &value);
+	if (attr == hwmon_fan_min) {
+		*val = fan->min_rpm;
+		return 0;
+	}
+
+	ret = __ssam_fan_rpm_get(fan->sdev, &value);
 	if (ret)
 		return ret;
 
@@ -35,14 +53,46 @@ static int surface_fan_hwmon_read(struct device *dev,
 	return 0;
 }
 
+static int surface_fan_hwmon_write(struct device *dev,
+				   enum hwmon_sensor_types type, u32 attr,
+				   int channel, long val)
+{
+	struct surface_fan *fan = dev_get_drvdata(dev);
+	__le16 value;
+	int ret;
+
+	val = clamp_val(val, 0, U16_MAX);
+	value = cpu_to_le16((u16)val);
+	ret = __ssam_fan_min_rpm_set(fan->sdev, &value);
+	if (!ret)
+		fan->min_rpm = (u16)val;
+	return ret;
+}
+
+static umode_t surface_fan_hwmon_is_visible(const void *drvdata,
+					    enum hwmon_sensor_types type,
+					    u32 attr, int channel)
+{
+	const struct surface_fan *fan = drvdata;
+
+	if (type != hwmon_fan || channel != 0)
+		return 0;
+
+	if (attr == hwmon_fan_min)
+		return fan->has_fan_min ? 0644 : 0;
+
+	return attr == hwmon_fan_input ? 0444 : 0;
+}
+
 static const struct hwmon_channel_info *const surface_fan_info[] = {
-	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT),
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MIN),
 	NULL
 };
 
 static const struct hwmon_ops surface_fan_hwmon_ops = {
-	.visible = 0444,
+	.is_visible = surface_fan_hwmon_is_visible,
 	.read = surface_fan_hwmon_read,
+	.write = surface_fan_hwmon_write,
 };
 
 static const struct hwmon_chip_info surface_fan_chip_info = {
@@ -50,18 +100,72 @@ static const struct hwmon_chip_info surface_fan_chip_info = {
 	.info = surface_fan_info,
 };
 
+static void surface_fan_clear_floor(void *data)
+{
+	struct surface_fan *fan = data;
+	__le16 zero = 0;
+
+	if (fan->min_rpm) {
+		int ret = __ssam_fan_min_rpm_set(fan->sdev, &zero);
+
+		if (ret)
+			dev_warn(&fan->sdev->dev, "failed to clear fan floor: %d\n", ret);
+	}
+}
+
 static int surface_fan_probe(struct ssam_device *sdev)
 {
+	struct surface_fan *fan;
 	struct device *hdev;
+	int ret;
+
+	fan = devm_kzalloc(&sdev->dev, sizeof(*fan), GFP_KERNEL);
+	if (!fan)
+		return -ENOMEM;
+
+	fan->sdev = sdev;
+	fan->has_fan_min = device_property_read_bool(&sdev->dev, "has_fan_min");
+	ssam_device_set_drvdata(sdev, fan);
+
+	/*
+	 * Register before the hwmon device so that devres runs this after
+	 * hwmon_device_unregister(): no sysfs write can re-arm the floor.
+	 */
+	ret = devm_add_action_or_reset(&sdev->dev, surface_fan_clear_floor, fan);
+	if (ret)
+		return ret;
 
 	hdev = devm_hwmon_device_register_with_info(&sdev->dev,
-						    "surface_fan", sdev,
+						    "surface_fan", fan,
 						    &surface_fan_chip_info,
 						    NULL);
+	if (IS_ERR(hdev))
+		return PTR_ERR(hdev);
 
-	return PTR_ERR_OR_ZERO(hdev);
+	fan->hdev = hdev;
+	return 0;
 }
 
+static int surface_fan_resume(struct device *dev)
+{
+	struct surface_fan *fan = dev_get_drvdata(dev);
+	__le16 value;
+	int ret;
+
+	guard(hwmon_lock)(fan->hdev);
+	if (!fan->min_rpm)
+		return 0;
+
+	value = cpu_to_le16(fan->min_rpm);
+	ret = __ssam_fan_min_rpm_set(fan->sdev, &value);
+	if (ret)
+		dev_warn(dev, "failed to restore fan floor: %d\n", ret);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(surface_fan_pm_ops, NULL, surface_fan_resume);
+
 static const struct ssam_device_id ssam_fan_match[] = {
 	{ SSAM_SDEV(FAN, SAM, 0x01, 0x01) },
 	{},
@@ -74,6 +178,7 @@ static struct ssam_device_driver surface_fan = {
 	.driver = {
 		.name = "surface_fan",
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+		.pm = pm_sleep_ptr(&surface_fan_pm_ops),
 	},
 };
 module_ssam_device_driver(surface_fan);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
