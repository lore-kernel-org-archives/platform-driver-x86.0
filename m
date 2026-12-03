Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299859;
	b=sntDKTBMB7Tr6f6mA/zOc04ZZi9otPN2bYqHBPh9zILCTvUsNHJTgbk2s2Z07GGD2B7q
	 +7kL9ZZ0N9nsL7OSR/Scf9W+hL8+S1PLWZ5ljlrVFJGd7+cC3TK9hhwnDZ1OHok88LpEg
	 5H5hEyITIGfGQF85vs25QKYwFxIfJKQo9vEcT6fxt2OUJbzwRb/M0lTuoe5Xoo1y5fYPY
	 uqKc5aUG8eFQfc+yGflwmfuNvV/tVc/XVkBPRkCbCigNAlQFmiA/kZgsUdr8KLLuvSIYl
	 6HBInorSM4+dxymYcJ0w3QKZOjOLuQaoBLHPQH/2DFyoCE/nacoOLfDFlIhxgkD81lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
	b=kg7WPd02JkWkVkZH5yPN0FgOLC7BDMGJy9+8ukhFCqk7sQsg7jHlIOxxVgvmg73hk1A/
	 3jZP3l+ynDHM23BvtQblh+46yyN6cVUOB19ZLLH7PrJB0rXgIZOcD8pBXgekz0clg8kqT
	 O8VHXH6djg9JGQVd7xVEXQ26i6cv7ofLR3xAWVooERRBhmvzZNSCxipkyjrADwclhML+K
	 tOiztxxoXmIzf8wI/HqFadBPgwe1b16aCCgZFehs83n2MCxk2eYAGPjwZChrTgryraTF4
	 6Ma5P70OFsOSV29eTs6IFd7RVeSUr1AUegAFJ4J6S94pUUs/m/Bt9qEU5kyMNE9doFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwINBkYk;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B23606BCE9
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 12:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B23606BCE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwINBkYk
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so240293eec.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 04:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299858; x=1796904658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=UwINBkYkOEuGL3THIXuK7KHWhs6r5aJycEExVL1TWmSkPgfqof/Xfvmh2lx8iwWCUS
         4X/Y56/RbpXCdilU8ayHs8vSL8k01i62l2762sjBnz730jt82J/4CBHPd/i/724Z5HFl
         wpFP4YmIX1DwTWBCOHj+4B4NDndi4zqS7zXYSWgwvN6j0jNxoAaGdhjHElu+9baiGAGl
         xah61GLwppllMbMCPhToxx19SaZ/yNRrpUu3vRJ8tiJ1ovLZk9adWQD084ibd6rSDeQ6
         Y4jOylT0mxrMZ++fqMZvIhwSj6n6Sjd+HgxKLqE3cqLH/1Lkbjjn11yXOzW/9n2cDz1h
         rN8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299858; x=1796904658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=DI1us5kB/UbPs3bUt1fB7qR2Z0Yed2B/ae5pXfvK9pmTgvWZLfB10qja31nMrffmKs
         XuCY7uFrKkHoPVhcQJf9c4HGdAS1ZXto5MlEpgeVP0trmW/jE2NKKwqEtOtXVo2YJs7A
         eryLbRrA4LJeHOmhbgtUPa1jg29bwEv5ix0insu+78eDM1a8MqoFoEyhHor/XNrv5WvH
         5Y65zbQM960B1ipH5N8e5iPT/nHsy2s/mde8PtjqIom78dPpAOH85u7uGv0bgidAWCGW
         1uFAqumiNYOPpUfd7Pm3i22g+HZlheyh8Id2C/cp5TmJv9VikvqtCMZDORyp9XyuUM5d
         3w9g==
X-Gm-Message-State: APuU4Z+dblhJxzkeI6BuO5OJ3p0X800ne9Wbng/B/U42GEFyXs7zWWZu
	LZI67BiN+RzXzbVjzF9d1bAnK6OB3yf0172jJuGUIAu7mPNlP2U7rOQw
X-Gm-Gg: AZFdTZczZAS9jyoI35FbLDOykS+mdgxGXbh2+c/eyQcQXcdZtxiLSHx2VGmjLsVPgU/
	/OSEP2YOcren+PrS1g5vSGrBYl6OvsNACAd/BmyN7szB3QO9POe6QXvn4CQtynYhLi6lpTRfZNJ
	FNyz2KDJ8Ey1gbYTokSEXzFIM+tyTEDP+wYEmORkPRU6B2rdjwcTveYXS2PUspFsv2djYC/oIHw
	bfAxLRQKP1qQVQn4s0p+cOZRadMopwuxaeKvVYDz7PC7bhqPWDWjMr+hFabZVjvIdf9ezKeI7wj
	5RZidRS7/m0TFTXVYuS3CYwOJ/ILx8mz3ePUyYiN49FWWaqT1NnWZSPnzVFIFMHZYxRtEW9C2HK
	fNkUVDS63qcxY259YdMMQsFcSDsgA0+MmZAhbQppiFZXZW6LqOFHkioOhhWPPbjvMUqcVJ5sK6Q
	Bk0exZGYWBch8yIQDLYphTZ+umxTrjd3qx0jqzplkH0T1ItQA9A+T10UGQ5BcEPtRCWpMuCgpSl
	oECMvc4fIxZ1gzaWOjCz2bBf1uD6PSfPwvrTvwmxipqzIvvPjPkt0yhkMUIPI+Fp5WSmcH+EQKO
	JMMi0LVQOcwi/hz0z0h46eyjX2bs
X-Received: by 2002:a05:7022:130d:b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5568a15b7mr37331762c88.6.1796299858124;
        Thu, 03 Dec 2026 04:10:58 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:10:57 -0800 (PST)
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
Subject: [PATCH v6 2/6] platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
Date: Thu,  3 Dec 2026 20:07:00 +0800
Message-ID: <20261203120704.41431-3-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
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

TP_HKEY_EV_KBD_LIGHT handling in tpacpi_driver_event() reads back the
brightness, compares it with the cached value and notifies the LED core
inline.  Extract this block into two helpers: kbdlight_notify_level()
takes an EC level, compares it with the cached value, updates the cache
and notifies the LED core, translating the level to a brightness on the
way, as kbdlight_sysfs_get() does; kbdlight_notify_change() reads the
level back and calls the former under kbdlight_mutex.

kbdlight_notify_level() expects the caller to hold kbdlight_mutex, so
that the proc write path can reuse it with the level it has just
written in a subsequent change.

The helpers work in EC levels rather than brightness values, as the
rest of the series builds on that.  This differs from the original code
in two situations: a change from off to the auto mode or back, which
reads back as the same brightness, now produces a notification
reporting 0 when the cached value holds the EC level, where the
original code sent none; and a failed read of the level now sends no
notification and leaves the cached value alone, where the original code
went on with a brightness of 0.

kbdlight_brightness is still an enum led_brightness at this point, and
kbdlight_init() still fills it in from the reported brightness; a later
change in this series makes it an int that tracks the EC level from
init on.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 48 ++++++++++++++-------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 31d3721bb..3ef857542 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5267,6 +5267,36 @@ static int kbdlight_set_level_and_update(int level)
 	return ret;
 }
 
+static void kbdlight_notify_level(int level)
+{
+	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
+
+	lockdep_assert_held(&kbdlight_mutex);
+
+	/*
+	 * Check the level actually changed, setting the level
+	 * through kbdlight_set_level() also triggers this event.
+	 */
+	if (level == kbdlight_brightness)
+		return;
+
+	kbdlight_brightness = level;
+	led_classdev_notify_brightness_hw_changed(led_cdev, kbdlight_level_to_brightness(level));
+}
+
+static void kbdlight_notify_change(void)
+{
+	int level;
+
+	guard(mutex)(&kbdlight_mutex);
+
+	level = kbdlight_get_level();
+	if (level < 0)
+		return;
+
+	kbdlight_notify_level(level);
+}
+
 static int kbdlight_read(struct seq_file *m)
 {
 	int level;
@@ -11593,22 +11623,8 @@ static bool tpacpi_driver_event(const unsigned int hkey_event)
 		/* Key events are suppressed by default hotkey_user_mask */
 		return false;
 	case TP_HKEY_EV_KBD_LIGHT:
-		if (tp_features.kbdlight) {
-			enum led_brightness brightness;
-
-			guard(mutex)(&kbdlight_mutex);
-
-			/*
-			 * Check the brightness actually changed, setting the brightness
-			 * through kbdlight_set_level() also triggers this event.
-			 */
-			brightness = kbdlight_sysfs_get(NULL);
-			if (kbdlight_brightness != brightness) {
-				kbdlight_brightness = brightness;
-				led_classdev_notify_brightness_hw_changed(
-					&tpacpi_led_kbdlight.led_classdev, brightness);
-			}
-		}
+		if (tp_features.kbdlight)
+			kbdlight_notify_change();
 		/* Key events are suppressed by default hotkey_user_mask */
 		return false;
 	case TP_HKEY_EV_DFR_CHANGE_ROW:
-- 
2.56.1

