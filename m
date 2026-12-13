Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177076;
	b=RqxT+jzgNgwgWp0fGBzXlIvVqZq1j7kIaR6Z6Yrle68BxW0AoZhh3nx0wV3lwch7gILa
	 0vMfiH0iiP4aCAutV7SK+Q5SYaJPDzZKGjItSUQSKq6FoCzP5z5swpWH7C2RVK77krUCD
	 KO+Q/3sQfXMHhNwhAqdumGA+RuaoFKUgTBrHcXQzIcEAFgSjIMnbMGZeGile9C8u1r/ny
	 63bVQq0EuX/Flhj8an4vyF/1wCqX4+olyUO0HK2nlJmmhxBXYSB7vrG2OUjL38zstDpzi
	 2F6gFkP1qEV+1Qy4U4KMPfHW1RpH+m6QHsZIFrAMWbBPlDxvcuFxRw8O6zH7pml9fAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177076;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=cBhOpGrsg8qUnLn7HSBBsjtLjGk9W3Y2rymhfQXbAAg=;
	b=s/kpCFg+gJJbLzTfybpk/HFPBPwioYp2pOyonHbFD2pu44ZxzMQou0Q2ahVyIGP6nHoS
	 lxIuD3UBu//2uX0a5oLOvjXIaL9O3GZZwpdasIarcP4KSluyNs/DMurohUkHSgK86FV5I
	 dbmWMMGUMnatP1WsQYBTCSdSqT9xBkG8DhrYYTSmvZhj5GiTVHm4Es/2vRedAyTOl1vaC
	 jGJUEwbhWgFhL/xaxqn8R1Hlivue/YGDks933JZJVVQHFLnn7GVu5bnXny89oy5xUJKqv
	 T0zbYBd3JKnWi7FRS0U3EtAzSIBj38wHwO0uhXXIXlPKHtf8njUlB8UJr5/kO7EWP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="LGKKW/mV";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE13C606A31D;
	Sun, 13 Dec 2026 15:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE13C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=LGKKW/mV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=cBhOpGrsg8qUnLn7HSBBsjtLjGk9W3Y2rymhfQXbAAg=; b=LGKKW/mVB0CtyKJCVB+lEtTOAP
	Y7z1YlLsQGG6E9x2DsPdh7TZtepCGRxqj+Ck6Uo353+ebuzFkIPCLm9/Vk4+mBBl0ehINi7n+O1Ef
	2TcCqDBEB9zyARhC9jT94pzI18+1pqXB/fYrqKOxeba2H01ob0zo7G88pvt51Dyfxmbd91WHmzRB7
	CIR3VQ+/8Zuq/nfz+2r956qV0y7lqKBvjefOGulC2bnJRul1OuIwXywGKr6saL6bEJnisR+zYyL+y
	jkf6mBjzqRybHHqpy/u8u2m+MALTMFlv2fwM8V2p1V3u9r6gV/ISTgDke/GzjcsPRYYBThOYGF/WC
	OyPg68cQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xclqw-0030LZ-2d;
	Sun, 13 Dec 2026 15:51:11 +0000
From: Emfox Zhou <emfox@debian.org>
To: Guenter Roeck <linux@roeck-us.net>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH v2] hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
Date: Sun, 13 Dec 2026 23:50:48 +0800
Message-ID: <20261213155048.306862-1-emfox@debian.org>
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

This is a floor, not a target: the EC keeps its own curve.  Reads
return the last value written; FAN 0x17 has no response on the tested
Surface Pro 8.  The payload is __le16; values outside 0..U16_MAX are
rejected.

The floor is cleared when the driver is unbound and re-applied after
resume or hibernation restore.  The Kconfig help now mentions the
control.

Tested on a Surface Pro 8: writing 3000 reads back 3000 and fan1_input
stays around 3000; writing 0 clears the request.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---

Changes in v2:
- Re-apply the requested floor after resume or hibernation restore.
- Clear the floor through a devm action after the hwmon device is unregistered.
- Keep no suspend or shutdown callbacks.
- Serialize the resume restore with hwmon_lock().
- Simplify attribute validation and visibility.
- Update the Kconfig help and documentation.
Link: https://lore.kernel.org/all/20261213055423.2066831-1-emfox@debian.org/
Link: https://lore.kernel.org/all/sashiko-outbox-266333@kernel.org/

 Documentation/hwmon/surface_fan.rst |  19 ++++-
 drivers/hwmon/Kconfig               |   7 +-
 drivers/hwmon/surface_fan.c         | 122 ++++++++++++++++++++++++++--
 3 files changed, 138 insertions(+), 10 deletions(-)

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
index aafb4ac92..96df9e901 100644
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
 
@@ -35,14 +53,51 @@ static int surface_fan_hwmon_read(struct device *dev,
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
+	if (!fan->has_fan_min)
+		return -EOPNOTSUPP;
+
+	if (val < 0 || val > U16_MAX)
+		return -EINVAL;
+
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
@@ -50,18 +105,72 @@ static const struct hwmon_chip_info surface_fan_chip_info = {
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
+
+	fan->hdev = hdev;
+	return 0;
+}
+
+static int surface_fan_resume(struct device *dev)
+{
+	struct surface_fan *fan = dev_get_drvdata(dev);
+	__le16 value;
+	int ret;
 
-	return PTR_ERR_OR_ZERO(hdev);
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
 }
 
+static DEFINE_SIMPLE_DEV_PM_OPS(surface_fan_pm_ops, NULL, surface_fan_resume);
+
 static const struct ssam_device_id ssam_fan_match[] = {
 	{ SSAM_SDEV(FAN, SAM, 0x01, 0x01) },
 	{},
@@ -74,6 +183,7 @@ static struct ssam_device_driver surface_fan = {
 	.driver = {
 		.name = "surface_fan",
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+		.pm = pm_sleep_ptr(&surface_fan_pm_ops),
 	},
 };
 module_ssam_device_driver(surface_fan);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
