Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101817;
	b=rxfJ92OcyT3b08Nc2ZlVaQtxEiGylgBa9K2m43mirSgRbhY8joGcWG46GJeL5PbHWh27
	 N4HMe0zcrhFxW3nIIyF5idvTsUQ9+o/pMCURMFfet1MerXioJb5qkZRT9L6UOcmdc0Z9T
	 L9WzcNkLhg50W2sJ61TM3jwUoq1MPBDXeJAG0OJEEVDSWUuaG67HhFNFrH2J6Pbh3nDdN
	 zpRC/3DSNAVaRGwYcNETVt54U6idDzmrEF+9GFEOkBOIlcnTQouhnz9J7c+PNmKlHnBpf
	 Ju1ezdfU8NEtvF0Rxs0jvZ9K3m3adud74tQllsy6NHOH+92HMb1mqpy7TfHa1uVyp9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7w1r3pESGTxN+D3RpQfQrRiaq1jnEeJ4IAj1TMzC23Y=;
	b=LG9lg9jokERg1nOED7IwwCcI9nQGKEYVquC/BZ2XyTz+HIkAJ4PBsC9pv+vcJO2OiLcY
	 1ZaBAF4EZaniB8r5FJtNfpUfRDTRfuGd0FiYWlY6o/YIHEL3sktuXoCZ17b9bqJWZOfvc
	 U7gDbgcvhuBcrvUo/C/aFMuZlfW0S3WZldGFUXfNFzgatKYljcDymiHsvyL4jmZ0Aj1kA
	 Sw38IWjRYGG6VmTwrRK3bRPMeHIWzvJqkjKabOrddz7AIuWQuPxnuDLNnBloXU7JscF5l
	 gdP6CakDiN60owZCKXao3E/MQrNATSlCI4+o9q+G/ZhHKpQGbrPiKa8oxQJ8tMFCRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTIT6Hea;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A994606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 18:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A994606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTIT6Hea
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1301830e87.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 10:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101816; x=1797706616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7w1r3pESGTxN+D3RpQfQrRiaq1jnEeJ4IAj1TMzC23Y=;
        b=mTIT6Hea6FHrkF9g1RL+nQGvwbFTIHrnpo6d/o1odk12jnKDEPvPt/r3nkwyfLKQLi
         bYYArJVlj5KvVMaKFdy24Gxy6Q+2fb/Luy9iGohYOm0NVxOjwvsPs8+00qekpKKa6Vds
         69C8CQmH6vaXOHXXrKlQmWGmx3o96ObOO1EpeCDA1SO7V4NnykBDcFnScjTqnbna64D7
         XB7J397i8bcQoG/iEwcvhXTXcQrch0xCA4nUSCLwbrULpAshZuWJLe24dqhWAOkm1wd7
         2Yz4WswzY4uP2DdN5OXXdoyVEvBvWxyTA3zV9BzKXIocAGFPMlJsVbi54hF9g7qplaUG
         90hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101816; x=1797706616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7w1r3pESGTxN+D3RpQfQrRiaq1jnEeJ4IAj1TMzC23Y=;
        b=zRNX4j5e8R5Vj88prOcI+FazAytfPGKwBPwRAP0n8goCGE2HcQUID6tm5QgBc3HeRO
         9n0X8iux3B/qoKhvqoFWcr1BGVbBeZ5gbJ4laKrEbme9qB3iFayLfW1uDyGGONviYojw
         xXSIMIZJNb6RhssUnVtyMqIuqcnrZF4yWFeT7QOQtuX7JeqQvB0snneJ22e6Ks0GjUDD
         Jg+pRzMyYj6qgG2mL5OB83QRyygaH0iJbHgKXf3pc/nsTlwLeS6DzUkGf6zcDrtjWrS1
         Jy/q7yXgZX/DfecYWJUx9YOuIEbOCFpPx/tfba3UZRDmawvdgAuaxmpKi8QUkU8F3YMi
         VmxA==
X-Gm-Message-State: AB4q+uFEJTkkxgGnY6SS7lpf3PFhYvQfc2ykxQm4VxsJZUWguMAlKtX1
	ZDA/YhunLb74gRdf3B0RvY+Wn/mATWUgixKQTdteTtaevAKwu2LwwsXM
X-Gm-Gg: AZFdTZcE3mFabB1hNnVfG6rnj5YCExeRrjISLFddU8medA0I3GCRnxeUJxZJCI9ejAV
	4cBp0QANzlGfqa0EoE5whsyp5a+QPuULZn9Xw4Dwte//bD1B1kxMe5dGBdV17RaLioQIpH+oXdq
	auntINJQ/NuEKNBmmy6QjoQpag7qEor37Zb63m7mHt1bG0V9e5DE5+PnQwxVH0eA+oO2yK8IEPF
	sZ/aK/vd3GdW0IFZwDdNPoCX4S4sHQd51zrdXvjJhGjs0fA+eE3wfOGlj+fE6uO/bAyAziytsdw
	zz9XWbXJL8JPUQApRRGogp1t1mrDV0Ss442joHhvQKfz1K0TVFN/UnYjQ3O2drhjBDmLg9+u8g/
	8ZGh8Ow699VkJaNmEHfH2hIVCAxy60Iy7NYQzwF8zh0O9Dt7GEos8ZWHesGPpc/WPoLKlTJi/I6
	wdWGqFfJlayjUWMYET99FlD3RfdCPqH5rtterTtIqRVzZh885tZ0G+w9obsTtIdafhfw3Ih6LR6
	y0SwHAeIW0ecqwIuQNXrL5dXiIg2IoCAWYWUsPNgy3tUBxgXS2McU6uK7GWqGS4ABAn0X3WJxiR
	oYDj2hhAcHZiNXm71AUO98HA0Dc=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:a37d:8d8a with SMTP id 2adb3069b0e04-5c5160fbbe0mr493512e87.60.1797101815370;
        Sat, 12 Dec 2026 10:56:55 -0800 (PST)
Received: from omarchy ([85.143.146.216])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b012e79sm235718e87.84.2026.12.12.10.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:56:54 -0800 (PST)
From: Fedor Rodichev <fedorrodicev@gmail.com>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fedor Rodichev <fedorrodicev@gmail.com>
Subject: [PATCH] platform/x86: nvidia-wmi-ec-backlight: Restore brightness on resume
Date: Sat, 12 Dec 2026 21:56:35 +0300
Message-ID: <20261212185635.909590-1-fedorrodicev@gmail.com>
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

On systems using nvidia-wmi-ec-backlight, the Embedded Controller can
reset the panel backlight level across hibernation (S4) or suspend.
For example, on an ASUS TUF Gaming F17 FX707VV (BIOS FX707VV.332),
resuming from hibernation leaves the EC backlight reset to 35 while
the backlight device still reports the pre-hibernation cached brightness
(e.g. 90) in sysfs.

Store the backlight_device pointer in driver data and implement a PM
resume callback via DEFINE_SIMPLE_DEV_PM_OPS() that calls
backlight_update_status() to re-apply the cached brightness level to
the EC on resume/restore.

Tested on an ASUS TUF Gaming F17 FX707VV across hibernation (S4): the
EC backlight is restored from 35 back to the pre-hibernation level (90)
automatically on resume.

The issue was diagnosed and this patch was drafted with the help of an
AI coding assistant (Gemini); I reviewed and tested the result on
hardware.

Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
---
 .../platform/x86/nvidia-wmi-ec-backlight.c    | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
index 674839657..66b5a23fa 100644
--- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c
+++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
@@ -8,6 +8,7 @@
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>
+#include <linux/pm.h>
 #include <linux/types.h>
 #include <linux/wmi.h>
 #include <acpi/video.h>
@@ -136,9 +137,24 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 					      &wdev->dev, wdev,
 					      &nvidia_wmi_ec_backlight_ops,
 					      &props);
-	return PTR_ERR_OR_ZERO(bdev);
+	if (IS_ERR(bdev))
+		return PTR_ERR(bdev);
+
+	dev_set_drvdata(&wdev->dev, bdev);
+
+	return 0;
 }
 
+static int nvidia_wmi_ec_backlight_resume(struct device *dev)
+{
+	struct backlight_device *bdev = dev_get_drvdata(dev);
+
+	return backlight_update_status(bdev);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(nvidia_wmi_ec_backlight_pm_ops,
+				NULL, nvidia_wmi_ec_backlight_resume);
+
 static const struct wmi_device_id nvidia_wmi_ec_backlight_id_table[] = {
 	{ .guid_string = WMI_BRIGHTNESS_GUID },
 	{ }
@@ -148,6 +164,7 @@ MODULE_DEVICE_TABLE(wmi, nvidia_wmi_ec_backlight_id_table);
 static struct wmi_driver nvidia_wmi_ec_backlight_driver = {
 	.driver = {
 		.name = "nvidia-wmi-ec-backlight",
+		.pm = pm_sleep_ptr(&nvidia_wmi_ec_backlight_pm_ops),
 	},
 	.probe = nvidia_wmi_ec_backlight_probe,
 	.id_table = nvidia_wmi_ec_backlight_id_table,
-- 
2.56.1

