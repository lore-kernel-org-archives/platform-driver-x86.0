Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295671;
	b=DpBhqQ+igIdzW9w5YX21hFqL/U6mJxB72H+xlGV0QjBdfNP31v/c6tQQjNVOjz73g1uB
	 7UkUWYs1UHEfA4veELlNydLA4oIAndFd/sXYsLLEUAVKqam0W8rxfgtphC/Z/DRT917be
	 jVfywtiXkd5rTBkgl06APWbfKrVOGABCNG1wR93QMvF9IlESj79DWZRwMuztL/zyymJ7p
	 uDrKXQiETc0AokJdj1jr6GQy3yK9hXebd8noAbgg5C0BPm7t2ZqvjmZ/0rHJhQ7OKlyS6
	 OAwW/DTjsMM8/i8/TlMvM/22pcJgjV6oAJ2THeN6FMJxj1qFj1zYGJmuf07sZGtWu+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=f/i4V8om4mcDrCcpphlnfFyiVZ/kuleJcbl9e1zxjmE=;
	b=jsVYWHG4YNBDyrPlZZPy0uddixMxwvVqa9YRQuTvL4VXeQL18YrMRPsWnIf6vSNm9V+J
	 /LdN0fc4/hQsTdUGi8j9cayxUHpS8dmnL/x6rlWYFoGjC3RcrWZRJ1RrGAnyxXIHFX3Vq
	 vkZmpZ1eoKN95xZz67yNVb+S6dj2nYbRv3NH4Tjzt9lFvfQevMoromj/YV/KmJf77Zljq
	 JC613unGIEn35M9zmGRmdmjkmasB/2rGbJKi2xsZ03/cVQPg1kBg+4QK8ltcPHXMBDl1u
	 H27opjdcmFr3/WnchbAjmTpvWqrADNKxuXfFTtMshAJCcaVmnEkb0QU8mK+5JGXdzgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVaBNw0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DB9606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 11:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVaBNw0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0915A1F00896;
	Thu,  3 Dec 2026 11:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295671;
	bh=f/i4V8om4mcDrCcpphlnfFyiVZ/kuleJcbl9e1zxjmE=;
	h=From:To:Cc:Subject:Date;
	b=JVaBNw0A2FQFIO2izUEm+hdd7vlD0Dm37VMTJo+xudV2HuzxNuNwzYyBVZY+iOwpk
	 kmBu7ijnqJPfq+QUApkSoZv9/aLCyB3ZeWmvxBAntnNBj9lhyywE9x8PN1NsJgXv29
	 hMnpxsW770BQALf+myvzrUjCLOis+PyUyxQkJaPzRDMK2/vZTtjOnt0+SCtIQUiS1H
	 HalpBTAw2Xe6wL077+Nx6CT7fCBk/3FGmdltDRD3igUlx+06p7kwuqVAs1FiWZM5vJ
	 IrdCbdx+BKjKrAEAHdNMAYmtTMALh12uXvoL4UHplQsp0kvsLX/2fDgGZ/cBQaog9a
	 qEHxFyX4xAzuA==
From: Thorsten Blum <blum@kernel.org>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Thorsten Blum <blum@kernel.org>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: nvidia-wmi-ec-backlight: Bound brightness values
Date: Thu,  3 Dec 2026 12:00:52 +0100
Message-ID: <20261203110051.2078319-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3254; i=blum@kernel.org; h=from:subject; bh=lRzmERozLuk6cQDiXvi5S8mMx9+pZ517CKbb1YRX/Cs=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmC3o/Phqjybb5++mRVuNG+z5w6zzUaROcIr/ns9u1Zk 3TKrbNZHaUsDGJcDLJiiiwPZv2Y4VtaU7nJJGInzBxWJpAhDFycAjCRpYWMDF+S5ky1CFtvw/tv /q+ktSsWBxtr6ci9TV4/XY3heo4F8wyGf4YPz4QdsFi+RFBXcncQ9+QUpeKdptu7j9iHtatw922 r5AUA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

wmi_brightness_notify() reads both the maximum and current brightness as
u32 directly into the signed int fields of struct backlight_properties.
Values above INT_MAX are interpreted as negative, which could cause the
driver to register a backlight with an invalid brightness range.

Read both values into temporary u32 variables, validate the maximum and
cap the current brightness before assigning them to the signed
max_brightness and brightness fields.

Maximum brightness values above INT_MAX now cause probe to fail with
-EINVAL instead of registering a backlight with a negative maximum
brightness.

In nvidia_wmi_ec_backlight_get_brightness(), also cap the brightness
at the registered maximum, since a u32 above INT_MAX would otherwise be
returned as a negative value.

Fixes: ad62cd93198b ("platform/x86: Add driver for ACPI WMAA EC-based backlight control")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Found by code inspection and compile-tested only.

 drivers/platform/x86/nvidia-wmi-ec-backlight.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
index b4eebfb96fe5..b1cc0b00fa4b 100644
--- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c
+++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
@@ -5,6 +5,8 @@
 
 #include <linux/acpi.h>
 #include <linux/backlight.h>
+#include <linux/limits.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>
 #include <linux/types.h>
@@ -79,7 +81,7 @@ static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
 	if (ret < 0)
 		return ret;
 
-	return level;
+	return min_t(u32, level, bd->props.max_brightness);
 }
 
 static const struct backlight_ops nvidia_wmi_ec_backlight_ops = {
@@ -91,6 +93,8 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 {
 	struct backlight_properties props = {};
 	struct backlight_device *bdev;
+	u32 max_brightness;
+	u32 brightness;
 	int ret;
 
 	/* drivers/acpi/video_detect.c also checks that SOURCE == EC */
@@ -104,16 +108,22 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 	props.type = BACKLIGHT_FIRMWARE;
 
 	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
-	                           WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL,
-	                           &props.max_brightness);
+				    WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL, &max_brightness);
 	if (ret)
 		return ret;
 
+	if (max_brightness > INT_MAX)
+		return dev_err_probe(&wdev->dev, -EINVAL, "Invalid maximum brightness: %u\n",
+				     max_brightness);
+
 	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
-	                           WMI_BRIGHTNESS_MODE_GET, &props.brightness);
+				    WMI_BRIGHTNESS_MODE_GET, &brightness);
 	if (ret)
 		return ret;
 
+	props.max_brightness = max_brightness;
+	props.brightness = min(brightness, max_brightness);
+
 	bdev = devm_backlight_device_register(&wdev->dev,
 	                                      "nvidia_wmi_ec_backlight",
 					      &wdev->dev, wdev,
