Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645402;
	b=sPlxv8y7Ux+VqR5Q4s85y26rL3dfGGCz3xhd+qw5EJ5IxeAM7CRo9eJ5FuuwhMHwBSaw
	 wvQTdGRTmwW4/vOUQrVc+vd3/Sx+mb8QkjZw5Po3KoxPssiYEpnY8bOxLy1jOvI2hdgHK
	 0KRRR5DnfsxD3rrODXeIF8C3jT0VPHKifli7Xe2P3KYSGYcGlSwIt217FV+bEGzLRaBPp
	 oXQi7XAjReG0IfUKGceLz/RLiqNc2o6j7h9NjTOmVPsdNFd+WVbbCcldFFvcQ2mX9AO/0
	 m8OijS2oXeUhyL1fbuCw9pJ+sM3q69bC1lASfGTmbdjgobQzAo4WwgZvt2YuUeGUXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xVpLXGa0ghasOGYA0+5Gq33umRP7EuxrKh/juBT0qTE=;
	b=IAKciEFHACVEPSUR0fTKT6SMuR6WrdmYItwy9c9fgb0Dfo3oSaKGQwjFBuMhOJ3udyAV
	 KHXANFEV99bZ6C9w7lS/XSln7UCgHZftoGZkZ/+dZmOHS9/mriueiV9Ytmk5FhOzC6KJI
	 /aMzATxGAyIjzJrnNqxOTznJPnyXUeJ625L+J99MSkeZh66Qfld5q4oBLIxT1Em8qm0yN
	 FLTT+xAPbVcH8tjhjOUKbkkPpIr5HScTCfDqNOoFMz6fO/6KsHGtwQrTsQLprauTddZYD
	 gLeURwDR/2KBMbr9rcTAf5z+vCwQ99RzGKv20ZtyHQWqYjlAPd5r+sJIvm5yPVRrxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLt7fcjE;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE648606A687
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 15:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE648606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLt7fcjE
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so4848938a91.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 07:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645401; x=1799250201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xVpLXGa0ghasOGYA0+5Gq33umRP7EuxrKh/juBT0qTE=;
        b=GLt7fcjE1+XxFxpQjfp8ixv8NeEWrEvaLoBP2XkA5b3n0JnjYViygoGIf8qrDUXd3T
         xNhucYhOdkfC4rY9DzTzN2T6rfvx2PJnjFcCgh+0PvgfFNEsyju4WMrLVIX0YrBOBbIx
         gr9lh0I82dq4pI8PK56+Z8CDQum3N6QEstS2c41q6Wz0VrkXcFpYGM/7xbAqvHby1BF3
         mTItuupn8DABSmd43vYiuSvlhaa1XKE5tt3+tNtWZhSlrnlbiu6u26ZkfnQHiivYDGSW
         htlancI05HIjJgobpCUvgnhffDr5fyNo+vW/LoZq3LeDiDOjXQMnkqrO+lkcvOf/B17Y
         v9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645401; x=1799250201;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVpLXGa0ghasOGYA0+5Gq33umRP7EuxrKh/juBT0qTE=;
        b=YdDnj4AEcJAYPCbmdAAg6Lx6ZzL2alKhzyt4S/ddvGjPI7Ld/PbDVOb/kCE7njnrHo
         O/u7ng2rXAcb/pSbOMw8lmgLZviqCKp4S+sXsDix4kuexSY8mu0nGoWaRs+fUgbv9aMl
         OHbyNFhhgYHozMbBVYU3ptDyPB80ZlhuD8CbEjkb5+1q2vuWIIw+Q0VMjrXHsK7o8FIY
         OK8gvh6fs7+NUZ9AbT57lWO5pyeBEH4np28Dnj4/YHRZ+oNdXuNsBTP3gYKB7eYmxRPG
         NqtfMhGyU+FvCIYyvSEtu6gvE4R37HL/oeDzcHh+wsZpJyuWzI7ubK25k/ZzQ9/rQ9FW
         z12g==
X-Forwarded-Encrypted: i=1; AL+hErH0wqSwzNYJP6f49jMTIRaN26zlMKlXoli5B448ZiC/wj1a6V0Xzz0wqsvzSJXyRaCiK6mtdgn1wMIAxrNZzn1PgY5Z@vger.kernel.org
X-Gm-Message-State: AB4q+uG+57jttJ5zvStpbkGe28DUFXAeB/YbBfc1luR/uD1UL/EitLBJ
	3U1YQzyMZ6EivIS5qhA2rM7vnKOpfu+lFNFHR+PWzd5ZE6yIZDVEZjYF
X-Gm-Gg: AZFdTZeVsA82avFMuzsoULhHNqX5LoaEAuuH1bbVnT1n6P8+iVTQozral4rHtnWa4AG
	g9lXMus0uBY5wBm8AEpc2FN5toZflijFEcnJMiB0Ng5aTdfV9xsDP47VTCT7LsugOvklk0GHOnQ
	srIxCVZtFcwFX2kHKM7M1j4pAHkerrA7tZ9KCyXS86RThlhl8h4UwYgvpvSkHs2qUQXzw4N5RbR
	EZWTZUS/2FcmHL4MRpdbCiidV7blRu5L8cYs5xNEFNJs60IyNZXo30OehqxNFjFOydKZfVlCKzo
	BdPf18i9TJW9eHBSynj7booLArwQD+/vHABLfyc+vM188UZmYev551bLlE2QYihZFZrwuSX4yWo
	8APRrfYdwQmHRv5c0J82t9Wg5lHeoE02etWNPEfmd3AblI0++PQYxs/lkyGm/lG59GqUkJJxHoW
	0An2OiMrdP1dKYjx0MctORjFPFWBqGWRgu3VwYxkQ9CSnX1SrAJmFw3/VzkV6x9RiEtXwUs9qr2
	Uoa9DcE75gfDBlMAEx7aql5Rs95BVOp3oudnwiVuBT8TywZ9liBGqh7KI4qQv9Yhyvo9IOoRZ9k
	/96P4aJxBQjZmklfLQUALJMPMAquMASZ0YAsJi3BhtlFwqYHtSrANCmlSWs+OuFsd5DypVsnncL
	g6/n50gjwsdN+zcf/yMYdhymOG8T5MiXa8I4r8g==
X-Received: by 2002:a17:90b:4ad0:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3bbbb6b5d2cmr21508733a91.28.1798645401040;
        Wed, 30 Dec 2026 07:43:21 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm35366255a91.9.2026.12.30.07.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:43:20 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH 2/2] platform/x86: lenovo-wmi-gamezone: Serialize thermal mode updates
Date: Wed, 30 Dec 2026 21:12:57 +0530
Message-ID: <20261230-lwmi-gz-selected-mode-v1-2-e51df87e7bf9@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The driver first reads or sets the thermal mode in the firmware and then
saves it in current_mode. If an event comes in between, the old mode can
overwrite the new one, and then a power limit write is refused or accepted
by mistake.

Hold a mutex over both steps. Keep the spinlock for current_mode, so
lenovo-wmi-other doesn't have to wait for the firmware.

Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
I only hit this in QEMU with an added 10 ms delay. My laptop runs these
WMI calls one at a time, so it's probably very hard to hit there. The
Legion Pro 5 16IRX9 [1] doesn't do that, so maybe it can happen there when
Fn+Q comes within a few ms of a profile write.

Fn+Q while the driver is still loading gets lost, same as before.

[1] https://github.com/hhd-dev/hwinfo/tree/master/devices/Legion_Pro_5_16IRX9

 drivers/platform/x86/lenovo/wmi-gamezone.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/x86/lenovo/wmi-gamezone.c
index 644410ce279a..843faf017090 100644
--- a/drivers/platform/x86/lenovo/wmi-gamezone.c
+++ b/drivers/platform/x86/lenovo/wmi-gamezone.c
@@ -13,6 +13,7 @@
 #include <linux/export.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_profile.h>
 #include <linux/spinlock.h>
@@ -34,6 +35,7 @@ struct lwmi_gz_priv {
 	struct notifier_block event_nb;
 	struct notifier_block mode_nb;
 	spinlock_t gz_mode_lock; /* current_mode lock */
+	struct mutex gz_wmi_lock; /* Keeps a mode call and its current_mode update together */
 	struct wmi_device *wdev;
 	int extreme_supported;
 	struct device *ppdev;
@@ -160,6 +162,8 @@ static int lwmi_gz_profile_get(struct device *dev,
 	enum thermal_mode mode;
 	int ret;
 
+	guard(mutex)(&priv->gz_wmi_lock);
+
 	ret = lwmi_gz_thermal_mode_get(priv->wdev, &mode);
 	if (ret)
 		return ret;
@@ -230,6 +234,8 @@ static int lwmi_gz_profile_set(struct device *dev,
 
 	args.arg0 = mode;
 
+	guard(mutex)(&priv->gz_wmi_lock);
+
 	ret = lwmi_dev_evaluate_int(priv->wdev, 0x0,
 				    LWMI_GZ_METHOD_ID_SMARTFAN_SET,
 				    (u8 *)&args, sizeof(args), NULL);
@@ -370,12 +376,17 @@ static int lwmi_gz_probe(struct wmi_device *wdev, const void *context)
 	dev_set_drvdata(&wdev->dev, priv);
 	spin_lock_init(&priv->gz_mode_lock);
 
+	ret = devm_mutex_init(&wdev->dev, &priv->gz_wmi_lock);
+	if (ret)
+		return ret;
+
 	priv->ppdev = devm_platform_profile_register(&wdev->dev, "lenovo-wmi-gamezone",
 						     priv, &lwmi_gz_platform_profile_ops);
 	if (IS_ERR(priv->ppdev))
 		return -ENODEV;
 
-	ret = lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
+	scoped_guard(mutex, &priv->gz_wmi_lock)
+		ret = lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
 	if (ret)
 		return ret;
 

-- 
2.98.0
