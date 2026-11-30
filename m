Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044585;
	b=qfCW7JSRbV5yQeJdlstpwEciLyVXspt83sWplKjdG0mRVkTUb+LiSMeE4KNJyzbq5Vjm
	 GnDYGB0N9F6L/H4Y0aWh7e8T8nnZ8voA+VSKUx1cLNvkYNg7kzRcMpEQIB3eOZE7aYQ5R
	 0snVzDJvnvJoYzOc3TEoJIe40Cb/5iNUKhQkarwYs8n/TMhEWBLIO5Rvax2UQIipbDkfI
	 ZGL8KjGKPY49cyuqT3vz+MjauXxLVNCW2D05e2/gZIhx1OtytbTUZV+8sZuLTTsVAzkbn
	 fB/i7EbvCqMu48E9cYO7yqm9OhpKivfxbpLylME/r1BCySJ/uOmIOP4GbdUEgaGc8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
	b=NcOAkJlh/EpicTzAKWxVPCeSZTe0JsHYgu9cH+PxVvhblXqKluBkgPZIe3I+D8gmi7GC
	 AoOr8iaKU4bzx53RxJAZw89mdg7sM3Lf6PnIE4V99SpybgsQEctDebE50r03fsN7bU3H4
	 JcjlB0titzMRNVxZKchU0RZHFxulTf25a1rZuX88n5P8V2S8FwSa740/QSQWIbkv+yTrJ
	 PnHPTJZ6tn3c/UE4myZHX9BOtAqdjvGDnmIFDBtXhMK2YKwQL1JsezAt7mufrS/SJZdpL
	 7zgYCKn0PWuaGbR4cG2AdALGOvEaIdgrSWoH5WCAvS4M+fq1+qCe0S16P3J+eR0GwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJNuatIo;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCF6606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCF6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJNuatIo
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so2387937eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044584; x=1796649384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
        b=uJNuatIoD8OrbbSjtpl6CBVONOYUWTBuFK4XEo/9lclq7dlKzyAv2byXTqKOaMWI5v
         J+nKTS3R6+q8xA6L2nCcJkCuI+cNWkOvQ0CE8KNp5DIdwOy2OyHvWrEqA4KGQbfC1YAT
         Se7cy7R4vPrV2aaCo+SVj0syOG9x40Qmdy49w6BJcJeUQ0eIGnm7k9QwB8/XRjoETtzy
         swKh9YyyMj21r8d5+SNB9yYPnP3UUkwqO0YzEHRKxPa/b4NDEMPaadiT5HX+nXfCJTJN
         FXL4ZO+85NQVx5uTA3lHue3Dw3+lVIZtgvNpxNgoJpb07ciARzifY3b8/JX7zlU41ZM4
         1nuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044584; x=1796649384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bQWIPYvcxwxXU/7bTQM0ugKYNaOAlQ8S4L1nqjB9hrM=;
        b=V+r7CuB7VdgnK46rtH4u78yz53G6XM29j271mhYnzg+tP9ct644Y33XVGi1YAUe2BU
         pkigPys7W3Ipqpd2tLv0lhU841U3i5z8N7G9QY7sECU9CRsDRlffI3bL8MEn1wV2aHf2
         8lBgZpxRlrH0nIYiG+75Uz/1ybH9QA5MJabVNKfGed1OtsQLF9yPuSFdwXdErY0N3WGz
         Us187EYkIDoldGe9BP42oInBCq+NsLQEeGYK0oZaWdr1uxy7MQ6BDgY0FjCNtv80ZwIv
         Su9JJaVz89wXkTtt9lkkBTIWbvqIQnBPsD683Y9yPWD7YueEYIDbQfQ+C2pfUcsXEz5Y
         JZ6Q==
X-Gm-Message-State: APuU4Z/oRl5F1H48g4um/ucXJljl/icQqjjToTTCRPBtVkY5DQsykD1X
	lM/JkDaYfix2BKb1v6R13sLGINYR2VIVwSyja9aSyLRG7KJTRW4/XQct
X-Gm-Gg: AZFdTZcP4+dY/YUGkmqbE0M6yb64ecedZDG2eB0+kYFlwG8NPU40w3xP4PYXwxUsS18
	e6rSm+KW+OnWAMhNve3fcgFKaXus+CNPuToMc52weaAhZayRHqCC3ixcbUYhLdwU43u8+0W6rtt
	kijuirk7Y3QmWaplHte9PHosLCupd2LopzOvXFp61rzINB88O8HFDOgQucILNvcBMyszx1E4/Uh
	2AE2WS7L4HCCGhEp9RrgfA8WdO5sASHlLz/6fR7Pu4xcpgkxbYYCNorUaGPu7oi9j1yH1mhl9d3
	qi3yd+bs6tFBxVQA3vCuYMMcx+sXJDqu9my13r+LGlLDxJdceqNS2JsnB5NVjUtbeYS+4vkKo1N
	nPT0UJdJqn5COiecCKrnad2kzMtCglHGOlIbfVQ9UrVEL1ELNSr6YK0p8jKrjF/AVI8uuTg3SOf
	vmfiWgNYE4FSz051vIIIXZX5V3iOqRUvWEMvu1mfkTts19vPZlFsOJUjYqdKLCntogA30hQgzom
	ncrZLRMwQN3xdsh/cyfF7fA5w4K0NNlLCKnwgXbJizDzoFTYWBXhjsuc9aj2dzr4kvAbulPiM0Z
	+j+Jg3iqK9UunJ9y/+2mqBx16k19
X-Received: by 2002:a05:7300:1c17:b0:386:a105:fa66 with SMTP id 5a478bee46e88-386a105fd17mr27173391eec.7.1796044584177;
        Mon, 30 Nov 2026 05:16:24 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:16:23 -0800 (PST)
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
Subject: [PATCH v5 4/6] platform/x86: thinkpad_acpi: Restore keyboard backlight level ourselves
Date: Mon, 30 Nov 2026 21:12:50 +0800
Message-ID: <20261130131252.80436-5-kmatzkaczor244@gmail.com>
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

kbdlight_suspend() and kbdlight_resume() leave the keyboard backlight to
the LED core across sleep: the LED core caches the current brightness
and turns the backlight off on suspend, and writes that brightness back
on resume.

On a ThinkPad X1 Carbon Gen 14 with thinkpad_acpi unloaded, the firmware
turned the backlight off when entering both s2idle and hibernation.
After waking from s2idle the EC was back at its previous level, for each
of the four levels tested; after waking from hibernation it was at 0.

Drop kbdlight_suspend() and leave turning the backlight off to the
firmware.  On resume, write the cached level back to the EC on all
models, instead of relying on the LED core: this brings the backlight
back where the firmware came up with it off, and changes nothing
where the EC already has that level.  For this to hold for every
mode, have kbdlight_brightness track the EC level itself, 0 to 3,
rather than the brightness reported to the LED core, in which the auto
mode (level 3) shows up as 0.  kbdlight_init() accordingly reads the
level from the EC instead of the brightness; the notify helpers already
work in terms of EC levels.

Only s2idle and S4 were available on the test machine; S3-capable
models were not tested.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 28 +++++++++------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 80601ed2c..764b1efa6 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5105,7 +5105,12 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
-static enum led_brightness kbdlight_brightness;
+/*
+ * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
+ * tracking compares EC levels; the auto mode is translated to a
+ * brightness value only when reporting to the LED core.
+ */
+static int kbdlight_brightness;
 static DEFINE_MUTEX(kbdlight_mutex);
 
 static int kbdlight_set_level(int level)
@@ -5247,7 +5252,10 @@ static int __init kbdlight_init(struct ibm_init_struct *iibm)
 		return -ENODEV;
 	}
 
-	kbdlight_brightness = kbdlight_sysfs_get(NULL);
+	kbdlight_brightness = kbdlight_get_level();
+	if (kbdlight_brightness < 0)
+		kbdlight_brightness = 0;
+
 	tp_features.kbdlight = 1;
 
 	rc = led_classdev_register(&tpacpi_pdev->dev,
@@ -5343,31 +5351,19 @@ static int kbdlight_write(char *buf)
 	return 0;
 }
 
-static void kbdlight_suspend(void)
-{
-	struct led_classdev *led_cdev;
-
-	if (!tp_features.kbdlight)
-		return;
-
-	led_cdev = &tpacpi_led_kbdlight.led_classdev;
-	led_update_brightness(led_cdev);
-	led_classdev_suspend(led_cdev);
-}
-
 static void kbdlight_resume(void)
 {
 	if (!tp_features.kbdlight)
 		return;
 
-	led_classdev_resume(&tpacpi_led_kbdlight.led_classdev);
+	guard(mutex)(&kbdlight_mutex);
+	kbdlight_set_level(kbdlight_brightness);
 }
 
 static struct ibm_struct kbdlight_driver_data = {
 	.name = "kbdlight",
 	.read = kbdlight_read,
 	.write = kbdlight_write,
-	.suspend = kbdlight_suspend,
 	.resume = kbdlight_resume,
 	.exit = kbdlight_exit,
 };
-- 
2.56.1

