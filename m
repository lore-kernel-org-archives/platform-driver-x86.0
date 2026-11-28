Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795869175;
	b=QKqeOPzw/3TDWypfsAwwfuayE5UntRDlQ4AKdaA0iXXBE4YiEpQFRAqlnUSNyRRlmZ8K
	 G8Bo285+DnqgKJ30p+0HgpFlpZcPSX8bKohoLlFGGXhoUE+nxyhDCaxeDMG1sKOdgYaMR
	 ONE1Rw2iQwXiVAlZwpTyi7yA+Trv4IYpMVwhp58y1Yg7/kuHbb5i7VKeyjs8jEv93xcD1
	 IGiybydCRY+nXtmGZ6QVhADdY+g61aPYXLzzz9xJCFtZrapkV0XWcpy2GUjGfZMZ4FzOU
	 y4tVM/tl3I2TK/ihHFm+avxTeFeGkYoruT2+lszCUPdJtw2V1apl7zQwj1CfbF3J1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795869175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zt+iPZmIeOj5cruHrYUmR20o69ebiE129lft0douzx0=;
	b=fRVZ18hEK9SawDL3iD628+dkSwiXgTgPH+F1S2tMhc7dmYKIidD3iVJURV9IVEqVPdq8
	 16JQSHrxLkYRuK8KPYPoLOQpnGi0DQkp6KU7whT9ADye1mF9skwJNKQmDUksNs4cvu95N
	 ypXxcxoIYeLOAG3cIwcMotbidmHP9Nb8eeXUkjucChMSEzjcl08zGD2DGj3nXePApYe1k
	 77nYhbjPvP4ta+rCTXQYx7BFFhaqdyEVJ5JNiH9rBKPMHp3++Gn8e1I2xcZ3ESVUIHTm4
	 bD3C91gcSOjueA9kAtVQpUiQmHiCa1WYasFcVt+52h5VrX9Et4sa2NW597tvkUfvH/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y+vmI/By";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24C5606A31C
	for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 12:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24C5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+vmI/By
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so18698c88.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 04:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795869174; x=1796473974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zt+iPZmIeOj5cruHrYUmR20o69ebiE129lft0douzx0=;
        b=y+vmI/ByjPM9q09Ze6vRSbIvPsPn/a7rjxxMVkGyfbEfNOOxEjuMPssCPEbZpSLZUf
         0zb2byr9eppAhrcpCKJoj7s1c5AJMs0AXItKMwNfgoUKgL9a4M7VKmlDh1ZF1AAm7cbC
         7jZuWzrlA15Os1OllJc2U58ctzu7nn8wgP5MqBJ7roVAjcPIUnhbBoVC2K5coePnC2ul
         x+S9leEkOl2LGKDrAMQFi64/fc5V6mefS32tZDVj3efZ+lb+vlvHaCGZWGjhuBh9bKeY
         wP4OMpxLvLzI9tO7nYJcTNKRuFk8t9X8xdSHJQGL8sVpHZrRDChX86UgjlNj3iwMv4Hm
         EPkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795869174; x=1796473974;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zt+iPZmIeOj5cruHrYUmR20o69ebiE129lft0douzx0=;
        b=dxJbvknYHDwEx06e8LLg1j0wn+L/FHTexzfKQ2Benc+ZlwvWuQhQgujkUgX9ZiPEPN
         c1zDvJqs7SfkT0Oz/Mii3zW7vsOOQ2kK+7QLAGcwTjHXmmI2Z5dcBzoGN1f3H5gq30U4
         3nWL0MWEnmJ9mvPqn0GPHZR+XfG2SRMr+dY8vNNtGO+8AbxJOYDlNIB6ra8gIaWOMq3S
         0/TZkxopXsL8Ya7k7dHOxz2Fd6wOmI/xGt7sxZDM68tG9+Q8v6VDzMTj1gtw293enJmF
         jd0mzryFjcqhkdcJF2F8c+Yk/9LiBj4Po1+ZMMcBikW0DAAhpTf/FrN7Ucm027ULElqY
         BI9Q==
X-Forwarded-Encrypted: i=1; AL+hErHDzvrgg9eiYv4ZiSPrLUSU1++kOepdAY6+N0KJ3He7WDZ/rKTMXbvTgdI4/xY3TX6hpsE7tPhUiAulRA1HWod+qyNc@vger.kernel.org
X-Gm-Message-State: APuU4Z/lsgBaDE55olLaWaXbfNU39uErFMfOAex9a1Wkh2/KsPoiwnPa
	soRKDmQnWTF22JWFPM0nqLJ3mlPWu4nQJ4c8Nm9XvRNrhxeZjMPxJH/N
X-Gm-Gg: AZFdTZe1CGBJtYbUxEY6Sr49V5tLd1g7ivJylQ4VLnUiJwDuepQeXUYx3+j2cLYdmss
	IbOigdf3esikp5Xl0NoucutsKQf3IS20FvxsQFqi9+dxbP6v9JY+5k8PuJ7Hj17MpDIxgc0L2Ow
	gaBpxutM4IN1Zf0wYFXpvaPvryxOlt+aVfl5ThqCStMI1DujXOLrmKgOguCihnUqznlxK9jRnKu
	a6mGV0BDAW2HcqWN4Vg6m+HTiqODVi9vFSKk84R0JiOhG7a/TREMyAcRT8PGKzoAKnMO9wGxA5y
	AGLSUlOp+3Lzsk3pIvSkJmQdnEejLQOV/fXp8Kki9j0D4VeaYd44BeDURu/h9yESYXpbx7GwuqW
	5hAjTKRF8wr0k0/Spt6RpZLOUcyUR2kioz3ZQkxAO3cbSmy710bKqi8Ebg1QzI0snxClMmZ7FSt
	qFKCJNZSdTPN/Y0/qcNyoNiPYpxB96R70qIhfc3ww85fgZDchloWsk5a7iTvdc5JZSnMTgn2aXy
	J3iqCOAsZB80neyn62tuZdao4BqqF/arqhCEIuVeycZL8BkgrgHWNrN/owGXpT/w2r/fk4N35JW
	M8qgXRRWmd4EGjO5EU4ltA==
X-Received: by 2002:a05:7022:b0c4:b0:1b3:b455:93db with SMTP id a92af1059eb24-1b5568eec9fmr25825993c88.24.1795869173642;
        Sat, 28 Nov 2026 04:32:53 -0800 (PST)
Received: from fedora ([61.85.117.77])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm64500579c88.12.2026.11.28.04.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 04:32:53 -0800 (PST)
From: Do Yun Kim <dykim04162q@gmail.com>
X-Google-Original-From: Do Yun Kim <dykim04162Q@gmail.com>
To: matan@svgalib.org
Cc: Do Yun Kim <dykim04162Q@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Subject: [PATCH] platform/x86: lg-laptop: Advertise platform_profile interface
Date: Sat, 28 Nov 2026 21:32:29 +0900
Message-ID: <20261128123235.77998-1-dykim04162Q@gmail.com>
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

Create a platform_profile device and wire it to the ACPI calls used by
/sys/devices/platform/lg-laptop/fan_mode.

Also call platform_profile_notify() when fan_mode is written to.

Manage the device's lifetime manually instead of using devres. The
device's parent needs to be the synthetic 'lg-laptop' device to match
other drivers. Using devres here would remove the platform_profile device
when the driver is unbound, and writing into fan_mode afterwards would
trigger a use-after-free. (Or require extra tracking code)

Signed-off-by: Do Yun Kim <dykim04162Q@gmail.com>
---
 .../admin-guide/laptops/lg-laptop.rst         |   8 ++
 drivers/platform/x86/Kconfig                  |   1 +
 drivers/platform/x86/lg-laptop.c              | 118 +++++++++++++++++-
 3 files changed, 122 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/laptops/lg-laptop.rst b/Documentation/admin-guide/laptops/lg-laptop.rst
index c4dd534f91ed..554e2164209d 100644
--- a/Documentation/admin-guide/laptops/lg-laptop.rst
+++ b/Documentation/admin-guide/laptops/lg-laptop.rst
@@ -51,6 +51,14 @@ Fan mode
 Writing 0/1/2 to /sys/devices/platform/lg-laptop/fan_mode sets fan mode to
 Optimal/Silent/Performance respectively.
 
+Fan mode is also exposed via the
+Documentation/userspace-api/sysfs-platform_profile.rst interface at
+/sys/devices/platform/lg-laptop/platform-profile:
+
+- "Optimal" maps to ``balanced``
+- "Silent" maps to ``quiet``
+- "Performance" maps to ``performance``
+
 
 USB charge
 ----------
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475e..a81bd0b3e25d 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -806,6 +806,7 @@ config LG_LAPTOP
 	select INPUT_SPARSEKMAP
 	select NEW_LEDS
 	select LEDS_CLASS
+	select ACPI_PLATFORM_PROFILE
 	help
 	 This driver adds support for hotkeys as well as control of keyboard
 	 backlight, battery maximum charge level and various other ACPI
diff --git a/drivers/platform/x86/lg-laptop.c b/drivers/platform/x86/lg-laptop.c
index 36ad1e269443..8b3a9a42ed1f 100644
--- a/drivers/platform/x86/lg-laptop.c
+++ b/drivers/platform/x86/lg-laptop.c
@@ -23,6 +23,7 @@
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/platform_profile.h>
 #include <linux/string_choices.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
@@ -75,6 +76,10 @@ MODULE_PARM_DESC(fw_debug, "Enable printing of firmware debug messages");
 #define LG_OREP_INTERCEPT_WMI_EVENTS	4
 #define LG_OREP_WAKE_ON_LAN		6
 
+#define LG_FAN_MODE_OPTIMAL     0
+#define LG_FAN_MODE_SILENT      1
+#define LG_FAN_MODE_PERFORMANCE 2
+
 #define SB_GGOV_METHOD  "\\_SB.GGOV"
 #define GOV_TLED        0x2020008
 #define WM_GET          1
@@ -111,6 +116,7 @@ struct lg_wmab_buffer_result {
 } __packed;
 
 static struct platform_device *pf_device;
+static struct device *platform_profile_device;
 
 static int battery_limit_use_wmbb;
 static bool kbd_backlight_available;
@@ -341,6 +347,100 @@ static union acpi_object *lg_wmbb(struct device *dev, u32 method_id, u32 arg1, u
 	return (union acpi_object *)buffer.pointer;
 }
 
+static int fan_mode_set(struct device *dev, u32 mode)
+{
+	return lg_wmab_set(dev, WM_FAN_MODE, FIELD_PREP(FAN_MODE_LOWER, mode) |
+			   FIELD_PREP(FAN_MODE_UPPER, mode));
+}
+
+static int fan_mode_get(struct device *dev, u32 *mode)
+{
+	u32 raw_mode;
+	int ret;
+
+	ret = lg_wmab_get(dev, WM_FAN_MODE, &raw_mode);
+
+	if (ret < 0)
+		return ret;
+
+	*mode = FIELD_GET(FAN_MODE_LOWER, raw_mode);
+	return 0;
+}
+
+static int lg_laptop_platform_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static int lg_laptop_platform_profile_get(struct device *dev,
+					  enum platform_profile_option *profile)
+{
+	u32 fan_mode;
+	int ret;
+
+	ret = fan_mode_get(dev->parent, &fan_mode);
+	if (ret < 0)
+		return ret;
+
+	switch (fan_mode) {
+	case LG_FAN_MODE_OPTIMAL:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case LG_FAN_MODE_SILENT:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case LG_FAN_MODE_PERFORMANCE:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	default:
+		dev_warn(dev, "unrecognized fan mode 0x%x\n", fan_mode);
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static int lg_laptop_platform_profile_set(struct device *dev,
+					  enum platform_profile_option profile)
+{
+	u32 fan_mode;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		fan_mode = LG_FAN_MODE_OPTIMAL;
+		break;
+	case PLATFORM_PROFILE_QUIET:
+		fan_mode = LG_FAN_MODE_SILENT;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		fan_mode = LG_FAN_MODE_PERFORMANCE;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	return fan_mode_set(dev->parent, fan_mode);
+}
+
+static const struct platform_profile_ops lg_laptop_platform_profile_ops = {
+	.probe = lg_laptop_platform_profile_probe,
+	.profile_get = lg_laptop_platform_profile_get,
+	.profile_set = lg_laptop_platform_profile_set,
+};
+
+static int lg_laptop_platform_profile_init(struct device *dev)
+{
+	platform_profile_device = platform_profile_register(dev,
+			PLATFORM_NAME, NULL, &lg_laptop_platform_profile_ops);
+
+	return PTR_ERR_OR_ZERO(platform_profile_device);
+}
+
+
 static ssize_t fan_mode_store(struct device *dev,
 			      struct device_attribute *attr,
 			      const char *buffer, size_t count)
@@ -354,11 +454,12 @@ static ssize_t fan_mode_store(struct device *dev,
 	if (value >= 3)
 		return -EINVAL;
 
-	ret = lg_wmab_set(dev, WM_FAN_MODE, FIELD_PREP(FAN_MODE_LOWER, value) |
-			  FIELD_PREP(FAN_MODE_UPPER, value));
+	ret = fan_mode_set(dev, value);
 	if (ret < 0)
 		return ret;
 
+	platform_profile_notify(platform_profile_device);
+
 	return count;
 }
 
@@ -368,11 +469,11 @@ static ssize_t fan_mode_show(struct device *dev,
 	u32 mode;
 	int ret;
 
-	ret = lg_wmab_get(dev, WM_FAN_MODE, &mode);
+	ret = fan_mode_get(dev, &mode);
 	if (ret < 0)
 		return ret;
 
-	return sysfs_emit(buffer, "%lu\n", FIELD_GET(FAN_MODE_LOWER, mode));
+	return sysfs_emit(buffer, "%u\n", mode);
 }
 
 static ssize_t usb_charge_store(struct device *dev,
@@ -1049,14 +1150,20 @@ static int acpi_probe(struct platform_device *pdev)
 	if (ret < 0)
 		goto out_platform_device;
 
+	ret = lg_laptop_platform_profile_init(&pf_device->dev);
+	if (ret < 0)
+		goto out_platform_device;
+
 	ret = sysfs_create_group(&pf_device->dev.kobj, &dev_attribute_group);
 	if (ret)
-		goto out_platform_device;
+		goto out_platform_profile_device;
 
 	battery_hook_register(&battery_hook);
 
 	return 0;
 
+out_platform_profile_device:
+	platform_profile_remove(platform_profile_device);
 out_platform_device:
 	platform_device_unregister(pf_device);
 out_platform_registered:
@@ -1069,6 +1176,7 @@ static void acpi_remove(struct platform_device *pdev)
 	sysfs_remove_group(&pf_device->dev.kobj, &dev_attribute_group);
 
 	battery_hook_unregister(&battery_hook);
+	platform_profile_remove(platform_profile_device);
 	platform_device_unregister(pf_device);
 	pf_device = NULL;
 	platform_driver_unregister(&pf_driver);

base-commit: c339f4010dea8b0d754f84ace70cd1b089878ef8
-- 
2.56.1

