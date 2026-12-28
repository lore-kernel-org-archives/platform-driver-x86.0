Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417316;
	b=35MJD0icHgj+zYVIpu5upCjMh7bfJkusOR2/xMpg3+hTP7aEeQREawJwSsRaspAb/MkI
	 Wf3jZM9c8KnQmX9feL09Qen06SsQqJUcDEFR0EsecrrM78YMoSfJ4qoFxuHVAFBTYNGbW
	 lC9mf2+VtYEnrRFepm3UPiUJbnTWt2lbNmfUJ/G2ln/cJ/9/TSNZHPTwfMwFjS1id5kh6
	 NshzS6va8A1aSXhxsDN9uvP6sy8sf+AQxVM0S7WMUSUSyBRwFd4fKqAPnvV2lGSvPDNvl
	 wf9IX2SbaJa74dUpFgV56zQhOr4AIZccQiQneoXCKo5gtLpRQyh4qzTYh+b3GlzNLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FvnLOqT+nADUiLSuGOHAF2ZXcO1PAkonpYZCpo6iaRk=;
	b=1yNBwhfcIpbpPVYcl0OzoXTNLe5kOmMgMgf11zQ82fnikINi67LulpwHWi12CbkWgeKr
	 uy/DJjSz6TSCOUqVjxBWlGfgEgj0K4xZPjF87Tlw1YxhlgSlDF28+kwiTQ3I4j0UZdF/z
	 V0489JHQExiNAGHFxxE04S3MzDeiS9n0rVb3hmxrEXvlH4TlEJ4MMMdLF1/rezPSBIc4L
	 KOrlJCDGEG4DcIvMUGvMag3msNS2Yy1hDOiCbkTmVZfAFYU14WvcndFwOgeDuragibcFV
	 s9MV/vV1Z28lIkgHH/JuRj3XVMb22FUzBZfk30P4vNcVDnrnRoYC3CryrxI/t8/EvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGsb3n5p;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777DA606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 00:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGsb3n5p
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so43398455e9.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 16:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798417314; x=1799022114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvnLOqT+nADUiLSuGOHAF2ZXcO1PAkonpYZCpo6iaRk=;
        b=bGsb3n5pzlzkZRbeKAqlaXUPHHlFKVevdrg+uN9SoPs/2NpcRXhDPcckn1v+931SqR
         UdFXopjPpB/OsIGOHUu53/GFRnJYW+0laQSy6psW9ZwnTJlM7KwYQzr0AFDquci9lhq9
         3oA7ND20Bz5AyAsJto6K7YK9+NZN9u1+qlTV43Ztd2j5MuVlcI3oeA+4ZMWrDLkqgBOj
         4+f8MJOiIYoUlwibUMBFVHOoLLTiO3Y+oR8wISKDVJPZUcd8W68Xe2kZ/i6JuII7gzoh
         KDlU5gJZJhwsuVPtTQNMDv8oefaAw62vewzbO4GHQy7QmZvjd16LKTyP1uTTHywAXu7N
         p5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798417314; x=1799022114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvnLOqT+nADUiLSuGOHAF2ZXcO1PAkonpYZCpo6iaRk=;
        b=bxzMyWjfYuOBVKxFRiUxtVnm0aZcqk1tXh1aTlyN5I2gOpYbEOqZs2to3NvJK/9Gvu
         Q0Sm5F2PJAt68AcDEFVRtwnNSBSjHh9Qy/XJtkxHtjhZpnVVmHz3KwYvg7GJC4ZKY8NM
         x2aT/JHMqgE3+GtELd87IlkLNnjxDezk/pbFlCpP9M4CKxTZ/F4OUShGcpP4wxi0/Wjk
         BrT64oZOZSpwf1hvR5ZtsrHRPzBHmJWlSfhEVhTKhqVB40BuMAZUeudZG3wcBBv+8Thk
         VACz6Cn9HNV+/ofXMWzQKQOvyFVMdpaaqeFpkHo6xLlPQ6rx+rDC97IwwjimPGK/Fi7X
         0FNQ==
X-Gm-Message-State: AB4q+uFeDiAH+yj4xFw/sAQu+IjsgskxzDlkooQzjlmx66UZrjPVM90f
	gewMq0y4It0qmCHMKvLKY7/9ltg5M2BKcFyCsx0PSgq9fn/FPqI1Ad0W
X-Gm-Gg: AZFdTZckFEsLoJfDKSg6iEVXqvx7od0nOhULoLQel/qS+1uLNmF/oE6dwtZihbbMTxt
	vvcDrfxwdoTkxhy0tVHMiBkiftfbyoZtdqwDj5b05n07sj38Kr9TKdGT6bmZ9/UnJEf7Q1pI8z/
	8I1n8nywT6fm5vYSP65AHf/Xml9eYrJ6PC5lNTH86Dvc5pBbzdrk5C72bq0qDtBN7Sf42+ffMdQ
	urGIcErhWhE+2oRAlH8OqKZNyiciHzIY3NTzgDAhc9wiVa0fYuzV/ErjB5/5QhOVUfkjHXS/0SH
	YZ+yaAZ8BIVaMqr6DdjHXj86ckS0VdBCtDWBlbmj7eeSwUbvbr1cOYvZCutRxykHfPWwKABZtm5
	S+ViGMIYbdKSkj5dE5XVWrdY/2XK5VvYIDKxYCLGM68zOmOwHZSpiEutl/wSJjRBU5O9ivGkkA4
	I7ThNscTPx0HMXzbzgwAAUd0buP6VQ8cL/HmZbturb2LB7GHXsRdzkzkE7t4xDKyB5d/hxC7pgg
	mwlN95f54Y0PEKQVqhPnAhPNM9Uig1LdcXC8GWm8nZQEwq2OFniFzMevOLRfC2zWp8CEsDnshS1
	mjEBRayxnnqXfVolN7VMnRmE1PFWlNX9Bb/WTGiAM0iIYxuBLWFiSEcH8hxBO1OQ/OLS2XqHjiB
	Hxxa0WPrSudvrlO71qetgtE9RwEur7Pn8lt+ZdTGC5OoN2ppWNnrtjLdALJoj5HzlVAIV/DBu3V
	PWygAnebK9nJuN/HCZnuz/MvrXWrTk7mrAsXEsu6piKXG3VY1l1T4s
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr30769465f8f.48.1798417313634;
        Sun, 27 Dec 2026 16:21:53 -0800 (PST)
Received: from localhost (host-79-0-11-79.business.telecomitalia.it. [79.0.11.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm49067640f8f.6.2026.12.27.16.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:21:53 -0800 (PST)
From: Luis Di Vittorio <divittorioluis@gmail.com>
To: jlee@suse.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: acer-wmi: fix rfkill use-after-free after probe failure
Date: Mon, 28 Dec 2026 01:21:52 +0100
Message-ID: <20261228002152.150536-1-divittorioluis@gmail.com>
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

acer_platform_probe() calls acer_rfkill_exit() when initialization fails
after acer_rfkill_init(), for example when hwmon registration fails.
acer_rfkill_exit() destroys the rfkill devices without clearing the global
pointers, while the WMI hotkey notifier installed by acer_wmi_init() stays
active. A later WMI hotkey event passes the stale pointer to
rfkill_set_sw_state(). The same stale pointer is reachable after unbinding
the platform device.

Clear the rfkill pointers after destroying them in the teardown and
partial-initialization error paths, and check them in acer_wmi_notify()
before calling rfkill_set_sw_state(). Protect the pointers with a mutex so
the notifier cannot race with teardown or initialization.

The probe-failure path reproduced here was introduced in v6.8 by
6bb5153dfbaf; the unbind and partial-initialization cleanup paths are older
(verified unchanged in v5.15, v6.1, and v6.6; the earliest affected release
was not bisected).

Fixes: 6bb5153dfbaf ("platform/x86: acer-wmi: Add platform profile and mode key support for Predator PHN16-71")
Assisted-by: LLM
Signed-off-by: Luis Di Vittorio <divittorioluis@gmail.com>
---
 drivers/platform/x86/acer-wmi.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/platform/x86/acer-wmi.c b/drivers/platform/x86/acer-wmi.c
index 59badc0..c351058 100644
--- a/drivers/platform/x86/acer-wmi.c
+++ b/drivers/platform/x86/acer-wmi.c
@@ -36,6 +36,7 @@
 #include <linux/unaligned.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
+#include <linux/mutex.h>
 
 MODULE_AUTHOR("Carlos Corbacho");
 MODULE_DESCRIPTION("Acer Laptop WMI Extras Driver");
@@ -370,6 +371,7 @@ static struct rfkill *wireless_rfkill;
 static struct rfkill *bluetooth_rfkill;
 static struct rfkill *threeg_rfkill;
 static bool rfkill_inited;
+static DEFINE_MUTEX(acer_rfkill_lock);
 
 /* Each low-level interface must define at least some of the following */
 struct wmi_interface {
@@ -2503,11 +2505,13 @@ static int acer_rfkill_init(struct device *dev)
 {
 	int err;
 
+	mutex_lock(&acer_rfkill_lock);
 	if (has_cap(ACER_CAP_WIRELESS)) {
 		wireless_rfkill = acer_rfkill_register(dev, RFKILL_TYPE_WLAN,
 			"acer-wireless", ACER_CAP_WIRELESS);
 		if (IS_ERR(wireless_rfkill)) {
 			err = PTR_ERR(wireless_rfkill);
+			wireless_rfkill = NULL;
 			goto error_wireless;
 		}
 	}
@@ -2518,6 +2522,7 @@ static int acer_rfkill_init(struct device *dev)
 			ACER_CAP_BLUETOOTH);
 		if (IS_ERR(bluetooth_rfkill)) {
 			err = PTR_ERR(bluetooth_rfkill);
+			bluetooth_rfkill = NULL;
 			goto error_bluetooth;
 		}
 	}
@@ -2528,6 +2533,7 @@ static int acer_rfkill_init(struct device *dev)
 			ACER_CAP_THREEG);
 		if (IS_ERR(threeg_rfkill)) {
 			err = PTR_ERR(threeg_rfkill);
+			threeg_rfkill = NULL;
 			goto error_threeg;
 		}
 	}
@@ -2539,19 +2545,23 @@ static int acer_rfkill_init(struct device *dev)
 		schedule_delayed_work(&acer_rfkill_work,
 			round_jiffies_relative(HZ));
 
+	mutex_unlock(&acer_rfkill_lock);
 	return 0;
 
 error_threeg:
 	if (has_cap(ACER_CAP_BLUETOOTH)) {
 		rfkill_unregister(bluetooth_rfkill);
 		rfkill_destroy(bluetooth_rfkill);
+		bluetooth_rfkill = NULL;
 	}
 error_bluetooth:
 	if (has_cap(ACER_CAP_WIRELESS)) {
 		rfkill_unregister(wireless_rfkill);
 		rfkill_destroy(wireless_rfkill);
+		wireless_rfkill = NULL;
 	}
 error_wireless:
+	mutex_unlock(&acer_rfkill_lock);
 	return err;
 }
 
@@ -2561,20 +2571,25 @@ static void acer_rfkill_exit(void)
 	    has_cap(ACER_CAP_WIRELESS | ACER_CAP_BLUETOOTH | ACER_CAP_THREEG))
 		cancel_delayed_work_sync(&acer_rfkill_work);
 
-	if (has_cap(ACER_CAP_WIRELESS)) {
+	mutex_lock(&acer_rfkill_lock);
+	if (has_cap(ACER_CAP_WIRELESS) && wireless_rfkill) {
 		rfkill_unregister(wireless_rfkill);
 		rfkill_destroy(wireless_rfkill);
+		wireless_rfkill = NULL;
 	}
 
-	if (has_cap(ACER_CAP_BLUETOOTH)) {
+	if (has_cap(ACER_CAP_BLUETOOTH) && bluetooth_rfkill) {
 		rfkill_unregister(bluetooth_rfkill);
 		rfkill_destroy(bluetooth_rfkill);
+		bluetooth_rfkill = NULL;
 	}
 
-	if (has_cap(ACER_CAP_THREEG)) {
+	if (has_cap(ACER_CAP_THREEG) && threeg_rfkill) {
 		rfkill_unregister(threeg_rfkill);
 		rfkill_destroy(threeg_rfkill);
+		threeg_rfkill = NULL;
 	}
+	mutex_unlock(&acer_rfkill_lock);
 }
 
 static void acer_wmi_notify(union acpi_object *obj, void *context)
@@ -2612,15 +2627,17 @@ static void acer_wmi_notify(union acpi_object *obj, void *context)
 			switch (key->keycode) {
 			case KEY_WLAN:
 			case KEY_BLUETOOTH:
-				if (has_cap(ACER_CAP_WIRELESS))
+				mutex_lock(&acer_rfkill_lock);
+				if (has_cap(ACER_CAP_WIRELESS) && wireless_rfkill)
 					rfkill_set_sw_state(wireless_rfkill,
 						!(device_state & ACER_WMID3_GDS_WIRELESS));
-				if (has_cap(ACER_CAP_THREEG))
+				if (has_cap(ACER_CAP_THREEG) && threeg_rfkill)
 					rfkill_set_sw_state(threeg_rfkill,
 						!(device_state & ACER_WMID3_GDS_THREEG));
-				if (has_cap(ACER_CAP_BLUETOOTH))
+				if (has_cap(ACER_CAP_BLUETOOTH) && bluetooth_rfkill)
 					rfkill_set_sw_state(bluetooth_rfkill,
 						!(device_state & ACER_WMID3_GDS_BLUETOOTH));
+				mutex_unlock(&acer_rfkill_lock);
 				break;
 			case KEY_TOUCHPAD_TOGGLE:
 				scancode = (device_state & ACER_WMID3_GDS_TOUCHPAD) ?
-- 
2.56.1

