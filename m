Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567345;
	b=umT7c0INb4UKdc5RDcWSwJL+WQUhwVtVTfVhoA0Ntnc2lzXBrrj7rKqLChDPFZD/uQf4
	 rtFc6fFuSoLYCPU5pa0+4iwFFo0kYnPWc0ISOSLrbXcqGlYrTwAg8Ek5gVQTpKrH08bwG
	 JuHbPxuPVYp7VU6voEkiuvwicyx37j7VobwhtEo8ZAKN/bbLULR5CCxmRigQHJcWpwkv1
	 rR5+zulIGRjLQnN27rLBTvYZYFjAQnmlZwSejM8BCGyPQRmxwvqQU8K+CrUC01nyidIN5
	 PtAaatAmyD3j/gs/6FOjAXYjW0nN0uwEezTXrM1ZmH+vDFaWv4i3k3gjMdEldx+Xd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=3m4mhANQMW3XF+eaajWHBxpHV7AznHUlv8mgyO5UWqc=;
	b=tx677pjP5beShsJXJOgw9m9e/z3/eiody+WrD7agmQNl4fumDch56EPa6se7uqzHY2m3
	 SkcFX9VNTdMXPW/2Egcjk4Is14/pUkxA/0FEpTL17ahK4V7f4OZUZopB0sEKy/Lv/0oZ7
	 UcGpnWLsro0mRk3RcCuZpfCBtUAA1Hp4TSNKt6KSRYIQOwmrjnpcJCZmIewSpa2JGkm8V
	 IaSZZxzljbwxhaqsGVh9vMHAzuHrY8SNmTGhUOHjOktteWm95o6VF9AHlM36xkvr8PkhJ
	 Nk9FBDo12B+0DNG7EqySZoXt0cmOuAvXa0OpwaW1N3fNMEPkZoihCJ96D+OF59En6Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiSheb0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79532606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 14:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiSheb0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90AB21F0092B;
	Sun,  6 Dec 2026 14:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567345;
	bh=3m4mhANQMW3XF+eaajWHBxpHV7AznHUlv8mgyO5UWqc=;
	h=From:To:Cc:Subject:Date;
	b=ZiSheb0bLdx7SF9MUo5rJlRrtYhHNnA0Bpm1/driK+2K6PzSUmo1Jxj99234s0n04
	 oLDUKi7Oo69a6vYWSxjhUnVhc/JqlUz2VDabd8vGbNMs2/yaaiE9GCDEXyzxwUWjgE
	 3IpFSWnXugXUDEy10qBPE0zexqja8OaEPApveW4NmJn+PogfLcFsRiFGWnhAgFa/1T
	 G1XvvJ4w1+UdmXNdRwSajptB+S3RbvX7m6stXi694LSpnvkHUvfmxbYJR9yJkGAwdN
	 pDOFs6b5aY3yBlJJ4hwWev+hg7JsjzSwNkCF9qMEvSe67Tv3Rm2C1zQPuXQN6lWR2Y
	 6dRwgwMWeRN8g==
From: Thorsten Blum <blum@kernel.org>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Thorsten Blum <blum@kernel.org>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2] platform/x86: nvidia-wmi-ec-backlight: Bound brightness values
Date: Sun,  6 Dec 2026 15:28:34 +0100
Message-ID: <20261206142832.184620-3-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4176; i=blum@kernel.org; h=from:subject; bh=3nMsYLVvUr0G83Xf4jsKl0aQxyQeCJSyuf2UirVYfSY=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmihQJVp/YffZp85lHCoT/xnGllD2d0Zsun7WZ4VDBxU lrnztg/HaUsDGJcDLJiiiwPZv2Y4VtaU7nJJGInzBxWJpAhDFycAjCRCRcYGR4+CCkpWvs+e9ur M3XzLt379ywsP8Ll7YG41x9S1lzoOXyd4X/gzZLOCrf3V0N3mdwUDD8WUsWsufjSO/F1t88E2l/ n9eQGAA==
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

The driver reads maximum and current brightness as u32, but the
backlight API uses int values and reserves negative values for errors.
Validate the values in wmi_brightness_notify() before converting them to
int and return -ERANGE if they exceed INT_MAX.

Use a common read_brightness() helper to read the current brightness
during probe and via the .get_brightness callback. If the brightness
level fits in an int but exceeds the reported maximum, warn once and
clamp it to the maximum.

Fixes: ad62cd93198b ("platform/x86: Add driver for ACPI WMAA EC-based backlight control")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Changes in v2:
- Validate brightness in wmi_brightness_notify() and return -ERANGE for
  values above INT_MAX instead of clamping them (Daniel)
- Add a read_brightness() helper used by get_brightness() and probe()
  that warns when clamping to max_brightness (Daniel)
- v1: https://lore.kernel.org/r/20261203110051.2078319-2-blum@kernel.org/

 .../platform/x86/nvidia-wmi-ec-backlight.c    | 35 ++++++++++++++-----
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
index b4eebfb96fe5..25db14dc3b58 100644
--- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c
+++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
@@ -5,6 +5,7 @@
 
 #include <linux/acpi.h>
 #include <linux/backlight.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>
 #include <linux/types.h>
@@ -28,7 +29,8 @@ MODULE_PARM_DESC(force, "Force loading (disable acpi_backlight=xxx checks");
  *
  * Returns 0 on success, or a negative error number on failure.
  */
-static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_method id, enum wmi_brightness_mode mode, u32 *val)
+static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_method id,
+				 enum wmi_brightness_mode mode, int *val)
 {
 	struct wmi_brightness_args args = {
 		.mode = mode,
@@ -53,8 +55,11 @@ static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_metho
 		return -EIO;
 	}
 
-	if (mode != WMI_BRIGHTNESS_MODE_SET)
+	if (mode != WMI_BRIGHTNESS_MODE_SET) {
+		if (args.ret > INT_MAX)
+			return -ERANGE;
 		*val = args.ret;
+	}
 
 	return 0;
 }
@@ -68,20 +73,31 @@ static int nvidia_wmi_ec_backlight_update_status(struct backlight_device *bd)
 			             &bd->props.brightness);
 }
 
-static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
+static int nvidia_wmi_ec_backlight_read_brightness(struct wmi_device *wdev, int max_brightness)
 {
-	struct wmi_device *wdev = bl_get_data(bd);
-	u32 level;
+	int level;
 	int ret;
 
 	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
 	                            WMI_BRIGHTNESS_MODE_GET, &level);
-	if (ret < 0)
+	if (ret)
 		return ret;
 
+	if (level > max_brightness) {
+		dev_warn_once(&wdev->dev, "Clamping brightness %d to %d\n", level, max_brightness);
+		return max_brightness;
+	}
+
 	return level;
 }
 
+static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
+{
+	struct wmi_device *wdev = bl_get_data(bd);
+
+	return nvidia_wmi_ec_backlight_read_brightness(wdev, bd->props.max_brightness);
+}
+
 static const struct backlight_ops nvidia_wmi_ec_backlight_ops = {
 	.update_status = nvidia_wmi_ec_backlight_update_status,
 	.get_brightness = nvidia_wmi_ec_backlight_get_brightness,
@@ -109,11 +125,12 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 	if (ret)
 		return ret;
 
-	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
-	                           WMI_BRIGHTNESS_MODE_GET, &props.brightness);
-	if (ret)
+	ret = nvidia_wmi_ec_backlight_read_brightness(wdev, props.max_brightness);
+	if (ret < 0)
 		return ret;
 
+	props.brightness = ret;
+
 	bdev = devm_backlight_device_register(&wdev->dev,
 	                                      "nvidia_wmi_ec_backlight",
 					      &wdev->dev, wdev,
