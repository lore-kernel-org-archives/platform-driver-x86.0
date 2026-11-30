Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044550;
	b=TfPBbYggv5QZsC/FLHXjVFWAv/NOB/eycLrdPMf1dTBrWOi1/u3kWUVTF3F/k91DmGpC
	 qe1GQIvyc8Ia31qxL9xoYz+iGFDaaU4D5DNCjWOErFH4LB4CtfD3wrAIUL6mXH6eO8lyb
	 cMuVb4Q+qPN6Bt9il0J1LhSqyVH59rhY/ZOt/DbuN9i9Ikwhzsbkpn64DofzknrxlvbVp
	 3dgA1EExL6B2HHOpUltN7zHTYAeDexUXY9FM7d+fsu8FjsPBEG+WmgAU8vjC6VWFmgmXs
	 8XZh84pmEOZkfLBUlsFWez/vjM7zZ5ukIKlWgk+BojMCR/ZwiRnrLFN93DXhd3+sfLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
	b=GnClS9+J8QOKLWeiLvDU4OuWzou9zwTciXkFpY8B2xfwca6Hd0a5YTArvcJjQPD8I71o
	 jZJgThi7i6zp3hTzP4r+dUsyP4OFWlQlEdnL+wDGajK+IDW/MaNkJR0Ej1lGE7Z5N2+Gy
	 T3uPnT+ElPVNkJc9iCweLkPJI/0rWhbUzs4jqeXoUC8RwEZJyYolzN+wTTexSAnpNldKi
	 yY/twtFOowlHH7/J5UWk7egDxm7afxiyO4Ng1q6QvWCsKagNc73w9zXpnJLKOXfXxEfPL
	 B3eAlESR+TH1vWDaZt4QwSHecFW9LI5lfAnZTXaDCVgiiEjcqPXkh7LySBA8SyAztJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loGPpvxe;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25672606A32A
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25672606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loGPpvxe
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so3783414eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044549; x=1796649349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=loGPpvxe6xytxCNnpvSEfOWHaQa2CqVPXxvqAhZQ5c3F5IDGTkuw9HW67XsMSq8IAd
         OZmWXo2YNPMwxACTXzg3jjdNbrwF2VkPgtw9E5c8sAGljtD3yLfe/JQxutHgIjXQ56id
         172firUSBJa33P/VLq5qAoDr0HIgTvIQeh7B3gniavvjHcAOSe5tI9I//5VOIVFt8NbI
         7gDTObkq9vbMA7P6zv/5Mknl1gYgVuCweMkWb9+85vzZhmQiquNUQeloizxcmRPAhvF6
         7Ck7C4oEYq99FOeh4S3TsC1aL5GBZWQw8i3+cSfr8jM4OP0oGuQrWZFHgemiYvJCbOrw
         A6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044549; x=1796649349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjZwV3tRBuKKJYpDfpBM/jjxmBDFzflFQE+E+NZ8pkY=;
        b=ijY/7PaXZBiBZYd8pTNJ/bBUjt1CVClzcBYnSjnay8z3a9y0o24wCG6PbRJsXrFXjl
         7LUYvR0P1Kj/c+PAqlMoAgSWiZW2MJP6PbdOuT1lY0EL6vSVKLN6+pjdzZOvI4YAnT26
         YAmqx/cCgdn6nYqRy+LaVkr82Qcnmj9idlXwxE0CRFtQDBkG6/66TPx68yKM0kLx+IDu
         0LXYAxJvHc1xlycR/S19kMwp3EA2YABUl5/DoR95qwwNC117Jf4l9iCbJpu41e0HcFDG
         R6UoWAtj1Yv4hAakdw+DOlbV0hia+ubF0G3EK0xnuFVAW0QATQCULX+59i7rjLFruYis
         bCeg==
X-Gm-Message-State: APuU4Z9k/WD2p6lZqDlZ4sJMKdIxcmf06LmxPY83z5JxgrGlp8AxX3xr
	x27LglFpbH9aW6jvYsjuW08H1wA+0DtrhZoId2O3Rx312OsVQYD5QW9A
X-Gm-Gg: AZFdTZejW7ukx3OopUu3IiyMPK2B6kAtEkqIRQvK6EKCI/vW9vHK9OIwSjsvUgSw+Gk
	X390gFTcunLGbPEqZE51wjUMWGQia9wh3NBqvImlbez3nxMxcc3UlT7jN0Ub1uYyZyEfKGh4c2a
	5c96C9fU8DDuRfQpe620MxftCbltcZU0Q2oYvLQJW3TK12+f9SP5o+76nYML56ag6sPPg+5zJXW
	mpkckPWBO3B06bNQN9Xm173FkEyIXZLF9mMs5u0R43eMYfVrCi1rYIHWjLtwcdG3Wq6R3ZubTBp
	TurL17rZ2J35mlr39KHKMXffMB3kHkHSXlcfPmY2uSbymnFrHeMeJnQLQHJcyUkdiXPwhet+Mvh
	9y6erEBhPmLlwItQ8p/5k1/SDl46HDPDyjHGW8bcDStFPCwmrt27y53v+W0CBQlgJJNZoyNT2pN
	J5u84K/ybAFL9SPLNIgHIMagfiVCD3XBgWF/5At45FJhboOFixByopG0/1qxwwdWZJwXSQecRH7
	JAUiKc+6JfoguTUp/G9gffEiOPHXsHeUqV/8yx6x8TxvrQyUOfBks54Y/xJdOhlVSrRa5vY549W
	EcCMBEJJeMpc1kdMsQZ022ZnlbtH
X-Received: by 2002:a05:7301:5f84:b0:385:f410:fe74 with SMTP id 5a478bee46e88-385f4110110mr44467464eec.26.1796044548496;
        Mon, 30 Nov 2026 05:15:48 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:15:48 -0800 (PST)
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
Subject: [PATCH v5 2/6] platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
Date: Mon, 30 Nov 2026 21:12:48 +0800
Message-ID: <20261130131252.80436-3-kmatzkaczor244@gmail.com>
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

