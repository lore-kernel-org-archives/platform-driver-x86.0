Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044641;
	b=YEABQchmw/hDAfM14Na8GUblt5r+wwNeNYFmTKLU65hw6/2+avsq6nGNXTh8YT7zM0+g
	 zbmhPAm3cc4fuqA5cbJbNQJbq1dPd6No5hxuCkbGyRcNLwIDVyju2qnei3hRSITUhO234
	 ydv52YbgjiH+H7D7iUSc+wBZhD8gEstMdVt3dd7C5loywRzuPcC7ocZ5IWR3h4HEprROq
	 UkBITUUdCy7uMFiGIPAufX7xGEJjndYo9UtymcgkO7Z1HmGR+hJSJiWD/AghOjrq8NVsu
	 EpuYwrAviQSkjLab0QNt7k0cq6k2/32s7xIAAZWCytlg/y5diB203G+dJm+JLaTNwsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6fnAc31j9sF4iD/Xp3bOod3sklqU8MG79xhm4FEaFmM=;
	b=pH/PczqJH2mdhioAvdc6MjzcpkA2MdUBZgz4hG2phdlkMUDyq3YF2IEy0VITWN9EvcGy
	 +We+lptsE2Mi5txXgjl/AYQ8BceFsbjGwVvxvD+q+mSjs6xrEbRyGlGk2Ng+PDgF1jtD6
	 DCeUarmsX9LMkyQEC061tKPetDXL5MRtxtTAaWREz8jTxBgAhJQ+jNu1+a5KaUbXlpvDK
	 EBCiJPE7HiYpCZ28Vu9ZJCokk+s8TWbjTzM1gKaIDfplXMV9v+T0c0/lVbRT8ub4XfBqM
	 Mhiw8LjvGr3QjP/QL21Ts3QIZBs1DM6Uo0Qzwl9BzykL8f9CU1THPWjeYEJ+wmo6Ngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2SUiZqs;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40002606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40002606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2SUiZqs
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so12227356eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044640; x=1796649440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fnAc31j9sF4iD/Xp3bOod3sklqU8MG79xhm4FEaFmM=;
        b=T2SUiZqsgannk6am+Yu6otXMYdtXLuWPAc1TvDC08hdDoYlZVLqCHsuXxFy1SR45NZ
         1MMeM1td3MuTcC6jkvmE3MZMgsZtzWI+CFNt3qAYHgxhYJuq8NGK3p+XYu67mmj58rX7
         IwSkeLMxgClyG6y6UL15qQOrsdG7A8Nc5d4ghYcL9lwWKZv9i64WOxnCsR5zE+UcJKf+
         MvrihkWl0Ya3og71YJyLqPqAXTS/dO0M+0lhTQLToj0Rnwld0OU/MO6LmSDobG1pA2ip
         mIIUnI2ZnP7A/17dA9tm2l/i5f4LrQjg4tC/DScoIJuPoxLQt8BvIkshoS4QHO0kfyPT
         7XtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044640; x=1796649440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fnAc31j9sF4iD/Xp3bOod3sklqU8MG79xhm4FEaFmM=;
        b=saf7Fj97McwnZeDyc7bAHWWquJUZaN2Q0mtjVuoxSnsWd+BQPpk9DncbOYGAkxrGmF
         NtMl/AvyqO+vjHuSgVJcNxeBkrjqha/SeIhNXsDkquvVVb1IQ+X4ZLGkV1klAEefgfdx
         qThG3sTNb+H3HK2OhcQPKx/CZJCW2d003jEL3jtwKiKpVEOqWH5mRw+BBBUCysarA6HQ
         9LKGilzqFgL9ANyx8gbUXvd3JeYTC4EN01O24yrW0dT39R5GthVfKGMwt45TKXWaH8ZA
         M8qfnNOsuKg19soP+1pBbweeiYcnOZEOglJRfw//AxyDt+6D3XmWSfn/SAUFr2jfvr6o
         e45A==
X-Gm-Message-State: APuU4Z+R0Zyt34nI/IrISPksxy99pPy3Slk0R8wrtaHvoeFZ7IH1gjZ7
	WZRTFhfX0uIHywy+1ou8FpjG3b9MeBcT1uqhFMKVYznvJgtt0ljRYaX1
X-Gm-Gg: AZFdTZeXhdpO7FWmFY9AmZulqxrYVF41vINlOBuKHLLS1og55KsB1YEXVH+as42vC5J
	Xjw4f9XIcjQg+lYWYjri6IIZnT0V+hH1dZeI5tzQ+r49i8OSA6IvHvsuXjOoqhium3BIt9sKI83
	NsOAqp9lN2IekXlBbfOy517I6kLp/bnjt57vOhuvCcaV5Kf8BKJg/1fdgLtltOFKCamt4AOaXaM
	Ja2y2H+VrSsoyIkBxcNUcSk2Rqz8Wq5VnyeVdCpTY5w638moMuVa4Td9EXoBRh5U5FQVlJYFcze
	JM8Xi6WdcKte+L03gslrehsJjIuBQdeqzkBEoMj4O9/O+MnpacryVZMrbH3XgnMQx8ecNs0JeHj
	xu6L03JNSuf30SLlxTOXqug+oM5+jaKaUfEb0v74+zISpr8So+r0jBZqWcPPEKF2KcbxlX/CkXU
	3HXV1pTknA7UPsmTBq97rYII4ITsueKT/fVw2r/gRsRHq9kRxcI282M7rYfvUTtH5lrPo1X64k3
	4/IsSxWs6SB4tzt51C/eJw/IDEluyb/sFrTaImiYjQZi5AE+7t/4RpwKck/vpbxO3vlNVp1+0qD
	EqaImdxF0bYAOOYNwKGPkILFcOWB
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr29724963eec.7.1796044640297;
        Mon, 30 Nov 2026 05:17:20 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:17:19 -0800 (PST)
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
Subject: [PATCH v5 6/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
Date: Mon, 30 Nov 2026 21:12:52 +0800
Message-ID: <20261130131252.80436-7-kmatzkaczor244@gmail.com>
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

On ThinkPads that advertise the auto mode in MLCG bit 20, expose EC
level 3 as a private LED trigger named "tpacpi-kbd-auto".  Select
LEDS_TRIGGERS so that the trigger is available in stripped-down
configurations.  If registering the trigger fails, register the
keyboard backlight LED as before.

Activating the trigger writes EC level 3 and records it in the cached
level; whether the LED is hardware-controlled is derived from that
cached level, so reading brightness returns -ENODATA while the trigger
is active and the EC is in auto mode.  If the EC is already in auto
mode when the driver loads, make the trigger the default one, to
reflect a selection made before the driver was loaded.

A sysfs brightness write leaves auto mode through the LED core's own
trigger removal.  With CONFIG_LEDS_TRIGGERS_HW_CHANGED enabled, the LED
core also switches between "none" and the trigger in response to
Fn+Space, or to a procfs write that leaves auto mode.

Deliberately unchanged: max_brightness stays 2.

Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/Kconfig         |  1 +
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 60 +++++++++++++++++++++
 2 files changed, 61 insertions(+)

diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
index 516594993..77d159a3a 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/x86/lenovo/Kconfig
@@ -83,6 +83,7 @@ config THINKPAD_ACPI
 	select NVRAM
 	select NEW_LEDS
 	select LEDS_CLASS
+	select LEDS_TRIGGERS
 	select INPUT_SPARSEKMAP
 	help
 	  This is a driver for the IBM and Lenovo ThinkPad laptops. It adds
diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index c81f36775..f8d2f2eb6 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -5218,6 +5218,27 @@ static bool kbdlight_is_supported(void)
 	return status & BIT(9);
 }
 
+static struct led_hw_trigger_type kbdlight_auto_trigger_type;
+
+static int kbdlight_auto_trigger_activate(struct led_classdev *led_cdev)
+{
+	return kbdlight_set_level_and_update(TPACPI_KBD_LIGHT_AUTO_LEVEL);
+}
+
+static bool kbdlight_auto_trigger_hw_offloaded(struct led_classdev *led_cdev)
+{
+	guard(mutex)(&kbdlight_mutex);
+
+	return kbdlight_brightness == TPACPI_KBD_LIGHT_AUTO_LEVEL;
+}
+
+static struct led_trigger kbdlight_auto_trigger = {
+	.name		= "tpacpi-kbd-auto",
+	.trigger_type	= &kbdlight_auto_trigger_type,
+	.activate	= kbdlight_auto_trigger_activate,
+	.hw_offloaded	= kbdlight_auto_trigger_hw_offloaded,
+};
+
 static int kbdlight_sysfs_set(struct led_classdev *led_cdev,
 			enum led_brightness brightness)
 {
@@ -5245,6 +5266,35 @@ static struct tpacpi_led_classdev tpacpi_led_kbdlight = {
 	}
 };
 
+static void __init kbdlight_init_auto_trigger(void)
+{
+	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
+	int rc;
+
+	rc = devm_led_trigger_register(&tpacpi_pdev->dev, &kbdlight_auto_trigger);
+	if (rc) {
+		/*
+		 * Auto-mode trigger unavailable; basic backlight
+		 * control keeps working.
+		 */
+		dev_warn(&tpacpi_pdev->dev, "auto-mode trigger unavailable\n");
+		return;
+	}
+
+	led_cdev->flags |= LED_TRIG_HW_CHANGED;
+	led_cdev->trigger_type = &kbdlight_auto_trigger_type;
+	led_cdev->hw_control_trigger = kbdlight_auto_trigger.name;
+
+	/*
+	 * The EC does not keep the level across boots, but it may already
+	 * be in auto mode when the driver loads: Fn+Space works at the
+	 * BIOS or disk-encryption prompt, and while the module is
+	 * unloaded.  Sync the initial trigger state with the EC then.
+	 */
+	if (kbdlight_brightness == TPACPI_KBD_LIGHT_AUTO_LEVEL)
+		led_cdev->default_trigger = kbdlight_auto_trigger.name;
+}
+
 static int __init kbdlight_init(struct ibm_init_struct *iibm)
 {
 	int rc;
@@ -5265,6 +5315,9 @@ static int __init kbdlight_init(struct ibm_init_struct *iibm)
 
 	tp_features.kbdlight = 1;
 
+	if (tp_features.kbdlight_auto)
+		kbdlight_init_auto_trigger();
+
 	rc = led_classdev_register(&tpacpi_pdev->dev,
 				   &tpacpi_led_kbdlight.led_classdev);
 	if (rc < 0) {
@@ -5285,6 +5338,7 @@ static void kbdlight_exit(void)
 static void kbdlight_notify_level(int level)
 {
 	struct led_classdev *led_cdev = &tpacpi_led_kbdlight.led_classdev;
+	bool was_auto, is_auto;
 
 	lockdep_assert_held(&kbdlight_mutex);
 
@@ -5295,6 +5349,12 @@ static void kbdlight_notify_level(int level)
 	if (level == kbdlight_brightness)
 		return;
 
+	was_auto = kbdlight_brightness == TPACPI_KBD_LIGHT_AUTO_LEVEL;
+	is_auto = level == TPACPI_KBD_LIGHT_AUTO_LEVEL;
+
+	if (is_auto != was_auto && led_cdev->hw_control_trigger)
+		led_trigger_notify_hw_control_changed(led_cdev, is_auto);
+
 	kbdlight_brightness = level;
 	led_classdev_notify_brightness_hw_changed(led_cdev, kbdlight_level_to_brightness(level));
 }
-- 
2.56.1

