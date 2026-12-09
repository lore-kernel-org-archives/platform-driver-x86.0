Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821879;
	b=G33DB0hUmo6LYcEldKcJDmpHfTsAunPotH22Q2YO/tRtOK7YS6nbRKoI/yfehRz62ZVo
	 jaApOLG/42oMXdMFZNwTXmuDVk7LnNagSHn9L4DAB4MCr1ArpdNDFo3iS9ea0uDOSo56z
	 3WjRF8d1sx4NaQdh1LpYwndzp84i9cOSBB8Yq0fPIRXJ6OB4sn1qpsLaLvjuIxLfP53dv
	 gpfiSYg5j5MnREkkGcYCkewx6Pgqwnw08hMChsmKCmn8pQAUw+158BTA2IgXMcB6pDmon
	 OUULTHImQj+v3XPqulLUtIdmrk3r/R5Nc+GBwdF6SWUJfebq3SUigCnWs7ogICZCqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=I5UQOwoI9xwRmWKXLNjq43FyGDhk9L74Vb9cNC8qLjY=;
	b=MKZXTimEpGpdK0XV5uJnbkwg7KttJdr3YQhHZRbAPVe3GGe6kPyGAxve7KEjWx1aJ1d6
	 e518j1iIiRugAqtBK8MutBVSRv1L+Y8voscrxUt7rho0w7YjFme1Vmc2eka7HyIDMKgLX
	 vSnFHlYKKerK2dbh8A3LyKYBRaYMU/2T/L5hgBpVieZr/MzpK6rhEgBLTHnQf+GDVhYW6
	 ikbHm2gs+BMTAbQnHcnw8Dy3rUmp0cq/g3ZmLQjppxjdl6BqqY3PlvL5d0v3Fn7zSVrK2
	 PlpeD5DM65B+DBUmkSh2imOoG7dPR5mw/oLyDcsfTPYaP1rOQ4yGIXZReOxHR3yZZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULTn5J10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDC9606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 13:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULTn5J10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AB61F00936;
	Wed,  9 Dec 2026 13:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821878;
	bh=I5UQOwoI9xwRmWKXLNjq43FyGDhk9L74Vb9cNC8qLjY=;
	h=From:To:Cc:Subject:Date;
	b=ULTn5J10xr9nmlOoomrshbPYjug5gaVrkTvnV3UGj1xYHQpy2b5GwauyRR74TCgjV
	 DQi+ssqxssvxAIu4uRdzIuyeOvouBKWc3nWklUnraY3cTFP65gxYMoTnryTMMkb18G
	 Csldk2d8d3qG5edKuRRvNy/zqXHy9A+kBYfBHleXOFmvmNNy+oLVB0Cdg3GE8S95/I
	 k67+C8yfYYLjfYL4pQgJK+DlerEQiUG//YCdKBSHGntoUH4CqDY/DpipdHR0Ld/8Vp
	 lZiqozfoc2szGrljcWZY2sAlwmxP/xWWyoDkLqGQVvnyspeQIcSclGWuTE7QqGRBZZ
	 TvxH6neEH+5yw==
From: Thorsten Blum <blum@kernel.org>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Thorsten Blum <blum@kernel.org>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3] platform/x86: nvidia-wmi-ec-backlight: Bound brightness values
Date: Wed,  9 Dec 2026 14:10:07 +0100
Message-ID: <20261209131007.141395-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4746; i=blum@kernel.org; h=from:subject; bh=xVDjTwjvXv3C0+IGCbjnSWh8evoKEjja0vHNxngugkk=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmSwfpbbdm2hPbt1Dvqfbooz1f8xXXpKy7a7+dsbXBt2 Sz6M0aqo5SFQYyLQVZMkeXBrB8zfEtrKjeZROyEmcPKBDKEgYtTACay6hHD/0KZa66aer2T7+RL P3diqLLyNZruaaCtrhJ1qnLKhqSH1Qz/fd1/L8jqZVjhr2i0g+dAlqiZs6nnzZWure/rUyruMyz hAQA=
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
Reviewed-by: Daniel Dadap <ddadap@nvidia.com>
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
Changes in v3:
- Rename the helper to read_brightness() (Daniel)
- Use a separate brightness variable in probe for clarity (Daniel)
- v2: https://lore.kernel.org/r/20261206142832.184620-3-blum@kernel.org/

Changes in v2:
- Validate brightness in wmi_brightness_notify() and return -ERANGE for
  values above INT_MAX instead of clamping them (Daniel)
- Add a read_brightness() helper used by get_brightness() and probe()
  that warns when clamping to max_brightness (Daniel)
- v1: https://lore.kernel.org/r/20261203110051.2078319-2-blum@kernel.org/

 .../platform/x86/nvidia-wmi-ec-backlight.c    | 39 +++++++++++++------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
index b4eebfb96fe5..6748396579fb 100644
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
+static int read_brightness(struct wmi_device *wdev, int max_brightness)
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
+	return read_brightness(wdev, bd->props.max_brightness);
+}
+
 static const struct backlight_ops nvidia_wmi_ec_backlight_ops = {
 	.update_status = nvidia_wmi_ec_backlight_update_status,
 	.get_brightness = nvidia_wmi_ec_backlight_get_brightness,
@@ -91,7 +107,7 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 {
 	struct backlight_properties props = {};
 	struct backlight_device *bdev;
-	int ret;
+	int brightness, ret;
 
 	/* drivers/acpi/video_detect.c also checks that SOURCE == EC */
 	if (!force && acpi_video_get_backlight_type() != acpi_backlight_nvidia_wmi_ec)
@@ -109,10 +125,11 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 	if (ret)
 		return ret;
 
-	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
-	                           WMI_BRIGHTNESS_MODE_GET, &props.brightness);
-	if (ret)
-		return ret;
+	brightness = read_brightness(wdev, props.max_brightness);
+	if (brightness < 0)
+		return brightness;
+
+	props.brightness = brightness;
 
 	bdev = devm_backlight_device_register(&wdev->dev,
 	                                      "nvidia_wmi_ec_backlight",
