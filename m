Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797210615;
	b=ZADxXQFB9tFRXDIdIeFDYHjnunurM6l/4xzGTOl/ZMMndiCaba7akjP9Oiqx48Z5IJkR
	 cKOGkCc+IJcTuJ8pEVgzDL7BQt1+aJUlgsfNJEk4XgfaN/0os7ou/dwkSqfnJnAmAFtVK
	 2bNZGDWZaZLxA7x1HgVYL9T8hNJuNiRnxDhQEL5vLEZAL/0BekX+xesGXof7SC0fQ5r4H
	 gPDsl7tZMDb2cVgiG1dzwDKBap/yt7Oh+YUnVZHzIpkdTZhvbXeTlFYVw277xZOMqh0RS
	 5lygtUe+cYPIYG4L6Qq1pJjlnV6WaU36rV3Tl35ird+IDLRkoPyv/ta4zDojRU8G9zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LCyu1O/wBcmIyGcRUXvZMmIzgLdVw+WwmL6/TdVhW94=;
	b=JubMyIWns/+6up0lLBEvgK9bWuXGr+INU8pSCkhMOFmpCo4Bnb8H/HUsBTB0ArW2S9V9
	 JCPp71ArnZCuEprdyLomGX2qQ65f3aqhGAo36fXUb1ruKf8Xkls+ApbmuDfO4fgy2kY/N
	 e77GufybNfe5xSy5w2e9J2RnHKndElOdtmQBh7n+kl36RH/CGIQujDskmCh8fbV357x0I
	 zsnWlNe7DPCTv5K8zAgr38FIOGpMObQfwrzkS4CzPefSUvm6AZCu0In/sJWzfSJwq0TYJ
	 SBShqV+iYaxUecM3KpxRqXbNXXuRGalVCUEMO/obLdS/mWt+oJgqTpstn1HFOlI4vTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WXQsh/Ay";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB08606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 01:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXQsh/Ay
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3462458c88.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 17:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797210614; x=1797815414; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LCyu1O/wBcmIyGcRUXvZMmIzgLdVw+WwmL6/TdVhW94=;
        b=WXQsh/AyT2muh8mLsYb5nR6hbxrJhF9n0T0tKteQSegctR3W+OiqCq75OrwKiqVJxr
         KdWzKvGgQAkdA0rLeL+ADaVXAmF8q/wkS01GIduOw0X1/vFUMehneSwzv4k9dPX+Iab4
         J+LfyQM3/b78rRBgp22Zwpq0HQmeRF4/NStZ+Q6ScGjvVC3iF8Xwui+pYI4Z77SBGKNV
         PrDOb4l8PY84PGsNaVyhla+o34/fy5I/VXLm3GhV6nTRFROiTFFuF4ThkPWJPuvuo7AW
         WgT9jlwh7NDXgJIrdxUyPHfS30w4i8jrhpsPuk1zy9Vl89BTy17l2QGMZN9HZ3f7szeG
         8Eyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797210614; x=1797815414;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LCyu1O/wBcmIyGcRUXvZMmIzgLdVw+WwmL6/TdVhW94=;
        b=vII2xxm5ag0nvlFmwH5spk0B6JUez75LKMH0hWKiibzsayRmrkzR+z2dKbmh8qgzwD
         xJELLBOl4NCNv+R1T2sy7rMP7GXBhITrMpvkZj3jgp3312R/rOf31r22LamhM9Golwjp
         HrrJNqX2vb1+Sa8jQy0lF7pRPYDh7zA7iOncLovOYs6B3d16J11RnUaLMGfoTGyCBzsg
         Imq/fxZNHch/IjdwC0FFuzXjjWiwzxgiojgeb24si7I1O0OLVd9feFyVyRHlb049a1sU
         IokakyqyU4wpvrCBYqoUt50va2bDd85ax32Xucyyc91cPWGzE19Xy8eGr0LSyPRkHmdI
         yo7g==
X-Forwarded-Encrypted: i=1; AL+hErE3PhPSkgRTcycs6tzjx1koS8D7XTIP9iyUYR91oJ8ozuyrQev9bWRXU3NMOwFlq1gwjQSJww75sEFlcq0NNZMQ7knd@vger.kernel.org
X-Gm-Message-State: APuU4Z9JFhERn27sNRz/vzKpJ80U7ibNsdfoRxS2rPDYTospoWG0h/Cs
	bMbEW5WX5c/k0x7NAhs8/pAm47lsll6Q+LDXSl1hnbNASveHIvIz0xOR
X-Gm-Gg: AZFdTZfZLlNSfdPwSOwYQK81OdPmIkwj8+gbu/U7hLXAWS8Tjx4y8XST1yBsHAwLXhu
	Ep6jQ0kKv2ecEKQzoUym4ueMxtIU3j0JtJBhEQWBxARsln9MT9s/34i3QAzknmRL4D0FFcnXluk
	WpUl5aUay9zZ9soPN7bGk8OhMfp6jFAAXWCKDMtBiouOmlNX0koMyVnZoKJNIWqha4JoW6TlTM8
	mLbl05h0xOeJJPkGDqrJvU9EQ3GVJmFDYiFKhz+h5N67LMKxFxyXkg3hTIf5N8fZ0ToKgs0o+xN
	piRm5BYdPPCFKmaJ/A/+4xPM0DmQ7ZU7bfcq3ML1Zb03K5TDun2gAQnX7FNmUhxxR9EZdQ07YoB
	JYG6GqccugN99Xiey7Uun5F6ZPc1uQFSxXe5tdQNkB+Nw+DJS6UyWLM6OPY9haDAnLfasGNx0Qh
	u/vY0IJ9rHWAwuaE21+Le9a7C67eD/lDMzFW3JWerd0lHSgLqT4ggpKl3H1sGXLWs5u9ewAQhTH
	dj9htVg9yETAK7rJuIQdsAT7j7lYIyYwBVR1ltT+Dxu4yI3WvzzxHcRwnTomUUNjw0j5lgb0ogU
	BMlvKW4xjLWVbXqcRYLD+AobUAEu/hdG2/S5iIN3FwL1yBjg+8bfNNVXwoH8IEYxirKHjXIpps1
	RaszLSN4UpByXX4Xa
X-Received: by 2002:a05:7023:a4c:b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1b62693a184mr3253151c88.29.1797210614253;
        Sun, 13 Dec 2026 17:10:14 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm20997027c88.2.2026.12.13.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:10:13 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sun, 13 Dec 2026 17:09:44 -0800
Subject: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close under
 HOTKEY_POLL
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
X-B4-Tracking: v=1; b=H4sIANdBH2sC/yXMQQ6CMBBA0auQWTsJHRogXsW4qGW0I6Rt2mIwh
 Ltbdfn+4u+QOQlnODc7JH5JluAr1KkB64x/MMpUDdRSr0gRFid+jmZCY6OgC2XmN8awLHiXDUn
 roRsHanU/Qn3ExDX//pfr33m9PdmW7xSO4wNmvDn+gQAAAA==
X-Change-ID: 20261212-thinkpad-acpi-hotkey-poll-fix-244738720468
To: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: ibm-acpi-devel@lists.sourceforge.net, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel test robot <lkp@intel.com>
X-Mailer: b4 0.17-dev

When CONFIG_THINKPAD_ACPI_HOTKEY_POLL is disabled, hotkey_poll_setup()
is an empty stub, so hotkey_input_enabled is written in
hotkey_inputdev_open() and hotkey_inputdev_close() without ever being
read. With Clang and W=1 this triggers a -Wunused-but-set-global
warning.

Because the open and close callbacks only exist to toggle NVRAM hotkey
polling, move hotkey_input_enabled, hotkey_inputdev_open(), and
hotkey_inputdev_close() under CONFIG_THINKPAD_ACPI_HOTKEY_POLL and
define the callbacks as NULL when polling is disabled.

Fixes: 81cdaedb9719 ("platform/x86: thinkpad_acpi: fix deadlock in hotkey input open/close")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261212214329.udUV9n8h-lkp@intel.com/
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 32 ++++++++++++++++-------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index e51e00153efb..0af86a9e6018 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -1813,6 +1813,8 @@ struct tp_nvram_state {
 /* kthread for the hotkey poller */
 static struct task_struct *tpacpi_hotkey_task;
 
+static bool hotkey_input_enabled;
+
 /*
  * Acquire spinlock to write poller control variables as an
  * atomic block.
@@ -1854,7 +1856,6 @@ static u32 hotkey_reserved_mask;	/* events better left disabled */
 static u32 hotkey_driver_mask;		/* events needed by the driver */
 static u32 hotkey_user_mask;		/* events visible to userspace */
 static u32 hotkey_acpi_mask;		/* events enabled in firmware */
-static bool hotkey_input_enabled;
 
 static bool tpacpi_driver_event(const unsigned int hkey_event);
 static void hotkey_poll_setup(const bool may_warn);
@@ -2545,17 +2546,6 @@ static void hotkey_poll_set_freq(unsigned int freq)
 	hotkey_poll_freq = freq;
 }
 
-#else /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
-
-static void hotkey_poll_setup(const bool __unused)
-{
-}
-
-static void hotkey_poll_stop_sync(void)
-{
-}
-#endif /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
-
 static int hotkey_inputdev_open(struct input_dev *dev)
 {
 	guard(mutex)(&hotkey_mutex);
@@ -2574,6 +2564,20 @@ static void hotkey_inputdev_close(struct input_dev *dev)
 	hotkey_poll_setup(false);
 }
 
+#else /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
+
+static void hotkey_poll_setup(const bool __unused)
+{
+}
+
+static void hotkey_poll_stop_sync(void)
+{
+}
+
+#define hotkey_inputdev_open	NULL
+#define hotkey_inputdev_close	NULL
+#endif /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
+
 /* sysfs hotkey enable ------------------------------------------------- */
 static ssize_t hotkey_enable_show(struct device *dev,
 			   struct device_attribute *attr,
@@ -3544,8 +3548,8 @@ static int __init hotkey_init(struct ibm_init_struct *iibm)
 		return res;
 	}
 
-	tpacpi_inputdev->open = &hotkey_inputdev_open;
-	tpacpi_inputdev->close = &hotkey_inputdev_close;
+	tpacpi_inputdev->open = hotkey_inputdev_open;
+	tpacpi_inputdev->close = hotkey_inputdev_close;
 
 	/* Enable TrackPoint doubletap event reporting by default. */
 	tp_features.trackpoint_doubletap_enable = 1;

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261212-thinkpad-acpi-hotkey-poll-fix-244738720468

Thanks.

-- 
Dmitry

