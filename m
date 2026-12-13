Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141274;
	b=xSXsszODq/m/+agND/R5PTn4SbfWGQx2SPT6v7sWKYNwrI29nkXlb+cORVI2QVmA+n3V
	 zaTagfyAXD4S9uQ0Ih1WiCKA8j0eKk6GfT0LrUUdOtgwsn9hRcVEwZwIo7/oG6aCR1Trk
	 ifiRNofHJCQi1rBVx5mmviwsJGKbBY865KW2eJmlisjRmUdlT1FWEtVC/Ic93Z5mf/OFh
	 GYvHXPk0e6dkcVAanIiY5j2CwACZSzAaosnHGOCoumXwxmjaqXp4+n3aQt7uP1Ik//Cin
	 +C9TlNxLmNm4Ihdk6IRP7NxjOIsitdy1nk3eq+wUoAynvExbZ4HfAOFWHNU1s8SP3BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141274;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=JvqtRfh/hWM3/C8VXMEgp/yAw5TMLXyeT6rljy4uuFw=;
	b=n1YNGLuhAp1Ka+mhvuXFp4TTrofIm8hvrT+jKrX5A+RFsaBSSoYLab8OCZVEYjeczoDS
	 YSnEpNNzDnXFm7D+d82pVnZGA6NYPuQj3a43Max4buSjjqzv7GybECKbZJSbwyGMMnJbY
	 egQPxMdLatRct/nfhXhCVfFVJ4nQkz6zxRQehWIKTyE9EKHYb87JpCUrwi1m0PkESDDkj
	 ajRF7uOYisvJMGlh0u3RjTy1Kz2kHjp64XRJXyIZPCfruIR6jr/v2eMakVGAQETP79yfT
	 Z4pNg+Bnb4o6dTWz5CVu9ubo6PdV7ibiaARUxz0zlhtirdzgrT/+MxGPBYt2Ojo4Abw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WaYVlRPH;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18D6606A31D;
	Sun, 13 Dec 2026 05:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WaYVlRPH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=JvqtRfh/hWM3/C8VXMEgp/yAw5TMLXyeT6rljy4uuFw=; b=WaYVlRPHEVtg1WP1P4KPGjpiW2
	thN0qzZWYTR1d66gbb5dFGZUe1kgqbhSMunf85d6Tpwy1CueuoHg3xwPizN7yVN2mwSaA8nK28zC6
	UQGWXEjpr+VQPvPkbxAOV9P4MNpvB3AvyIV+GrKZkbP19pZqEpb7HsoweFBmWApd4CizBJR5e0/h4
	tg6lBr9AB0onAc+BQO5N+WS+pAY0Q2HsRYjEO8D6q+3Qjxh0hbAkKllacH1/PxtHn1r+n1ivMVk09
	IV9xJLCG+zajoARYo4YunrnLtMYDj0d5FegF3JNfrR7i2uIlXiaUcoG6SB4eB1e+35ecuxoStKE65
	rckZwp9Q==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xccXV-002fNr-2E;
	Sun, 13 Dec 2026 05:54:30 +0000
From: Emfox Zhou <emfox@debian.org>
To: Guenter Roeck <linux@roeck-us.net>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
Date: Sun, 13 Dec 2026 13:54:23 +0800
Message-ID: <20261213055423.2066831-1-emfox@debian.org>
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

Tested on a Surface Pro 8: writing 3000 reads back 3000 and fan1_input
stays around 3000; writing 0 clears the request.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/hwmon/surface_fan.rst | 18 +++++-
 drivers/hwmon/surface_fan.c         | 87 +++++++++++++++++++++++++++--
 2 files changed, 99 insertions(+), 6 deletions(-)

diff --git a/Documentation/hwmon/surface_fan.rst b/Documentation/hwmon/surface_fan.rst
index 07942574c..05d5ab6ac 100644
--- a/Documentation/hwmon/surface_fan.rst
+++ b/Documentation/hwmon/surface_fan.rst
@@ -5,7 +5,11 @@ Kernel driver surface_fan
 
 Supported Devices:
 
+  * Microsoft Surface Pro 8
   * Microsoft Surface Pro 9
+  * Microsoft Surface Pro 10
+  * Microsoft Surface Pro 11
+  * Microsoft Surface Pro 12 (Intel; same SSAM group, untested)
 
 Author: Ivor Wanders <ivor@iwanders.net>
 
@@ -13,7 +17,9 @@ Description
 -----------
 
 This provides monitoring of the fan found in some Microsoft Surface Pro devices,
-like the Surface Pro 9. The fan is always controlled by the onboard controller.
+like the Surface Pro 9.  The fan is normally controlled by the onboard
+controller; on devices that support it, ``fan1_min`` can request a minimum
+speed floor through the EC.
 
 Sysfs interface
 ---------------
@@ -22,4 +28,14 @@ Sysfs interface
 Name                    Perm    Description
 ======================= ======= =========================================
 ``fan1_input``          RO      Current fan speed in RPM.
+``fan1_min``            RW      Requested minimum RPM floor, 0 = default.
 ======================= ======= =========================================
+
+``fan1_min`` is available only where the fan node advertises support
+for the FAN 0x0b minimum-speed command.  It accepts a 16-bit RPM value; 0
+restores the EC default.  Reading it returns the last value written by
+the driver.  No ``fan1_min_alarm`` attribute is provided: this is a
+control setting, not an alarm threshold.
+
+The driver also binds on Surface Laptop 5/6/7 and Laptop Studio 2, where
+only ``fan1_input`` is available.
diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
index aafb4ac92..82fbbdc9e 100644
--- a/drivers/hwmon/surface_fan.c
+++ b/drivers/hwmon/surface_fan.c
@@ -18,15 +18,40 @@ SSAM_DEFINE_SYNC_REQUEST_CL_R(__ssam_fan_rpm_get, __le16, {
 	.command_id      = 0x01,
 });
 
+SSAM_DEFINE_SYNC_REQUEST_CL_W(__ssam_fan_min_rpm_set, __le16, {
+	.target_category = SSAM_SSH_TC_FAN,
+	.command_id      = 0x0b,
+});
+
+struct surface_fan {
+	struct ssam_device *sdev;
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
+	if (type != hwmon_fan)
+		return -EOPNOTSUPP;
+
+	if (channel != 0)
+		return -EOPNOTSUPP;
+
+	if (attr != hwmon_fan_input && attr != hwmon_fan_min)
+		return -EOPNOTSUPP;
+
+	if (attr == hwmon_fan_min) {
+		*val = fan->min_rpm;
+		return 0;
+	}
+
+	ret = __ssam_fan_rpm_get(fan->sdev, &value);
 	if (ret)
 		return ret;
 
@@ -35,14 +60,58 @@ static int surface_fan_hwmon_read(struct device *dev,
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
+	if (type != hwmon_fan || channel != 0 || attr != hwmon_fan_min)
+		return -EOPNOTSUPP;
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
+		fan->min_rpm = val;
+	return ret;
+}
+
+static umode_t surface_fan_hwmon_is_visible(const void *drvdata,
+					    enum hwmon_sensor_types type,
+					    u32 attr, int channel)
+{
+	if (channel != 0)
+		return 0;
+
+	if (type != hwmon_fan)
+		return 0;
+
+	if (attr == hwmon_fan_min) {
+		const struct surface_fan *fan = drvdata;
+
+		return fan->has_fan_min ? 0644 : 0;
+	}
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
@@ -52,10 +121,18 @@ static const struct hwmon_chip_info surface_fan_chip_info = {
 
 static int surface_fan_probe(struct ssam_device *sdev)
 {
+	struct surface_fan *fan;
 	struct device *hdev;
 
+	fan = devm_kzalloc(&sdev->dev, sizeof(*fan), GFP_KERNEL);
+	if (!fan)
+		return -ENOMEM;
+
+	fan->sdev = sdev;
+	fan->has_fan_min = device_property_read_bool(&sdev->dev, "has_fan_min");
+
 	hdev = devm_hwmon_device_register_with_info(&sdev->dev,
-						    "surface_fan", sdev,
+						    "surface_fan", fan,
 						    &surface_fan_chip_info,
 						    NULL);
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
