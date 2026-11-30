Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044566;
	b=DFj6TmMgmtwsioBh+1ggcmKqoBacuDfi1nrFqy/ev2Bnwto8blsUQkoh73tu9GJIYYfH
	 gFYh+KsbmUFC5Jm9eDpvLseGvnpahObeq0XSNeX5XjPJmy95n3ip7knD0MvEMespZQq43
	 Ygloo+tuHEGgz+o2qh6tUp8we14yByKD372QnpbsnlaukSD2CV9obBzfDtdvS3vErulaE
	 FxKviCqtTHMqYNKJWLsmj856yhA5oC1e6UzwHJLkTC0j0dhzt0iM7xJ30L4sgYkiSO+Gw
	 He2JFqZXMi0TH8pEc+GIV0YOM1YkWyLcTJvi21mfCwBgpg3NLBqKK+YTfTZfkXFcLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
	b=XJ75DtgXBU2Dkp5/zXK698hwS8DamV/RP6RSVlbND4MbNJLD7C+gQ9eOWsrMaW0ton0G
	 8eGiz4RaD6PkEuy+xsqQs3VAKPRBMBpUVAin13htesgXSY3rrf9G4sNnANibRsL/B5bgq
	 FSwSQpwc5MxZ2T5lhvQhbtxWtnDN/P5ACWjp4oAhX3ZQv9XAKkNpsICOprHytofVS8UR0
	 klRSkCrAN42iLQ+wT/IbdXvRzLHvUpaNxuRKewRFpog9431aJuzCiJMO8sepn0sWeLeSr
	 zboeX+hDIcTXYbdJxgFkQYmfpevbSuGxRdTkfASDDTxalNKlFE7Y0G/HmfvyzdWLhKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXnY06fy;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4FB606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4FB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXnY06fy
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so3783568eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044565; x=1796649365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
        b=wXnY06fya6hVsVx0vzT1zIS2ps8VPavebktJ59jrA3h2qJvqvzw/sQMPFFnhZPU+bW
         iC0CuXGF7N/LEI4DyosqlaPqUXbbnVnE+R2CIf2e7Cg0t51jisg/rR64p/nsBh1ov9US
         SrsnSGGSIF6eMnOduMUaDQbbOG30a1lYK6ezobivOJ5awOebZk9V+EV489ZSareS2AxV
         w49lpI77sa1okE41TpTjBMxJS6Ya/Lf3OCgF/orHbZ9p9+27v+sBSadYTLQ3ow8Loo6W
         g60Wrdb4woe7X1R58utBLisCEB05/7CAyOfLBqQh6eGTLvb6nGK589dEOQQsALxTNoAF
         o1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044565; x=1796649365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XS9SB+t3pm7GH6TgKy6ewWaWTrIdahOUvUWXmsQpS3g=;
        b=RTmlgyd1utyT5SRsI+LgCM34BCL0Cfe+VR1C78gTusOJNSSOV77zmdbsnNDjAauigq
         jVw+MuNyaON5jSFdBz85XuOwibi26UXGDxQKuHmTtrf8Hu7i6oZ+m63AsM+M4+DJySZR
         4G2u1SlcRsxXKvvz3wzZb76VzInQ2FrPw4jXZp++R12Iwp/LLHbxfmJfs//FgQ2vQ2QA
         gM1/lGLzlYIpvF4RtGrIchSvR49VWyPLde2sMZJrvYweXeJqighHBDjGddMuJ14frbJq
         9vZ47Dm2eP45deGoSJd60rxmnSC9RF8/BjbzmA/AUFoJ0T9M5RvvEhNn12l4epREOOCb
         4dGw==
X-Gm-Message-State: APuU4Z+lfUukWYU95FSbuHIhj1FIRGzxn0RIUbe0t782sb+orctPDCYK
	SB+IWOZl2nsas/aD7RvqkfihjDj/bfaoME0apw0Gi8sxBArj9fdgSO4V
X-Gm-Gg: AZFdTZc6tihfiFZhy8vfGp0XWTXL8qjgRrb/0sbwT3le+K+oVwxseHYrfadErqQU3E8
	DsdaUz1mfF0u7yD2bby+z+MPZuQzx7gtsD+4bDE5/P45vlt4bn/EQ4DjJlra1/+Ja3E7vVdzUBR
	nGPSx46vgsmemL5AUeBl7SZYihuPdVvfGJmBSsmBhF40risLY3ZvibWYCFuJsFkwcHHHEs9eGcX
	GixGIAADMHklJJd1PNj8sTG1X+n7AMgZ2rPd0GJsRffXEDF0kTFPixXRLmzLyFwmnJhWjU3l7rl
	GTMUp7smsyVJiHWCCKhpR/Yh/upJsGTkkAFMOopLSqwqWYDVn4v3LT54qVgLsmiC5h9ltCEDCuW
	ANoIjAS0FRNjIdX3nccfg2B+pV+b2+/Nj9JVIp+iWV0aEKq2hpdd+e2XZCGEp4fPlfBixhIOl2g
	u5Ae0l4ZhixUMPqTll/oz9OalMOgK7cV4tvSXoIAtvfsnhITnRTlCZ1/gv0BOY1F6kX8juu5fE2
	xdH/7/bJl2LH21/IyDHYHWHKJrm9CBtj+63MgN6seQkkHWpCs30hquUKKU9LICci6iP2nhLLc/P
	/wHImSX7QemdUygwfKtBcdwv2cJO
X-Received: by 2002:a05:693c:88ce:10b0:387:13e7:d0bf with SMTP id 5a478bee46e88-38713e7d611mr1361809eec.12.1796044564841;
        Mon, 30 Nov 2026 05:16:04 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:16:04 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 3/6] platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core brightness
Date: Mon, 30 Nov 2026 21:12:49 +0800
Message-ID: <20261130131252.80436-4-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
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

A write to /proc/acpi/ibm/kbdlight writes the EC level and updates the
cached level under kbdlight_mutex, but then assigns led_cdev->brightness
directly after releasing the lock, without telling the LED core.
Commit 06da5325d02e ("platform/x86: thinkpad_acpi: Stop setting
led_classdev brightness directly") already removed this pattern from the
sysfs path but had to keep it for the proc interface, which has no LED
core path of its own.

Stop writing to that cache.  kbdlight_set_level_and_update() now only
writes the EC level and updates the cached level, under kbdlight_mutex;
the sysfs path uses it, as a write that already goes through the LED core
does not need to be reported back to it.  The proc write path instead
calls kbdlight_notify_level(), which updates the cached level and reports
the new one through brightness_hw_changed, like commit 07f48f668fac
("platform/x86: ideapad-laptop: add FnLock LED class device") did for
the ideapad FnLock LED.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>

---
After a procfs write, led_cdev->brightness can retain its previous
value.  This is acceptable:

- Reading the brightness attribute calls brightness_get(), which reads
  the level back from the EC and refreshes the cache.
- At this point in the series, kbdlight_suspend() also refreshes the
  cache before suspend, so led_classdev_resume() does not write a stale
  value back.
- Software blinking may pick up the old value as its "on" level, as it
  can after a Fn+Space change.
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 44 ++++++++++++---------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 3ef857542..80601ed2c 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5113,12 +5113,11 @@ static int kbdlight_set_level(int level)
 	if (!hkey_handle)
 		return -ENXIO;
 
-	guard(mutex)(&kbdlight_mutex);
+	lockdep_assert_held(&kbdlight_mutex);
 
 	if (!acpi_evalf(hkey_handle, NULL, "MLCS", "dd", level))
 		return -EIO;
 
-	kbdlight_brightness = level;
 	return 0;
 }
 
@@ -5147,6 +5146,21 @@ static int kbdlight_level_to_brightness(int level)
 	return level;
 }
 
+static int kbdlight_set_level_and_update(int level)
+{
+	int ret;
+
+	guard(mutex)(&kbdlight_mutex);
+
+	ret = kbdlight_set_level(level);
+	if (ret)
+		return ret;
+
+	kbdlight_brightness = level;
+
+	return 0;
+}
+
 static bool kbdlight_is_supported(void)
 {
 	int status = 0;
@@ -5195,7 +5209,7 @@ static bool kbdlight_is_supported(void)
 static int kbdlight_sysfs_set(struct led_classdev *led_cdev,
 			enum led_brightness brightness)
 {
-	return kbdlight_set_level(brightness);
+	return kbdlight_set_level_and_update(brightness);
 }
 
 static enum led_brightness kbdlight_sysfs_get(struct led_classdev *led_cdev)
@@ -5253,20 +5267,6 @@ static void kbdlight_exit(void)
 	led_classdev_unregister(&tpacpi_led_kbdlight.led_classdev);
 }
 
-static int kbdlight_set_level_and_update(int level)
-{
-	int ret;
-	struct led_classdev *led_cdev;
-
-	ret = kbdlight_set_level(level);
-	led_cdev = &tpacpi_led_kbdlight.led_classdev;
-
-	if (ret == 0 && !(led_cdev->flags & LED_SUSPENDED))
-		led_cdev->brightness = level;
-
-	return ret;
-}
-
 static void kbdlight_notify_level(int level)
 {
 	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
@@ -5332,7 +5332,15 @@ static int kbdlight_write(char *buf)
 	if (level >= 3 || level < 0)
 		return -EINVAL;
 
-	return kbdlight_set_level_and_update(level);
+	guard(mutex)(&kbdlight_mutex);
+
+	res = kbdlight_set_level(level);
+	if (res)
+		return res;
+
+	kbdlight_notify_level(level);
+
+	return 0;
 }
 
 static void kbdlight_suspend(void)
-- 
2.56.1

