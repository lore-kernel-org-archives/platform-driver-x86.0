Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300100;
	b=SO+N/T7AvsXIe3Cd3TQVkC7rRFId7Nzd3Ex7jcdeVq5i4KcklmDaR+9HgOquezjIy3z1
	 Jpi+lAcL53ZlcsF9VOmGa50DCBxIY0bG7HTJ3mEd46TBgJjLqh0WJXv+GIlqAJO22ksd1
	 g+Uo/vAVsW+aFYeDjSv6T97/aBthfjN7Tg+TamNEmwyRGWEuGqGdRhVRYh0J5GbtXcFs5
	 gKWWJFiSp9MO8Gw7eKIJYnw/Peic9e7y2Etmn+XGRe53UT92g0PIwKnL2dE/VBYGjGhLC
	 6dTxB2Ew+y43OpP4pQunNvnQclDgKmtmfX8ZI8Gihu/1Wiq/QjaKZokS2d+69HUBPLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GIeOqNb1dnPWzKbl6qkoDHF/aLIucnglGQVeXbD3xh4=;
	b=B6/5Pha4XHQim2PK/XASemLWkTOOA/BZaIS8HPNMIBpSfXxHBDywrHIDPJ6KIS6/9XSO
	 OYH5LwDSSGf9Mqhr7Nrzf0CzPX5u74IjgSyQbjgwi9rdqWKP+g18d202ypxL8iVCO5HGv
	 lKQzuUGXI76lDPRPkvJO2a5c/DWAcfFRFbVjxPWkUDy5kveK/yVZleyrMShp0Hhal4lZr
	 IEuq4LCuAa2vtNkAYcnuujwVJ84/nGlPsCxhfRz6IaRYHUOvt+Y6jW0D/UJtPbHJ48ev9
	 La/5EBk/JKQw1fQm2NBrGmDvhp096HCFsPD2rLWgUdtNZYcKLf78i9U12ecLn4CuAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0H4a5+J;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339E5606A332
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 12:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339E5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0H4a5+J
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-384caecc2a3so1115666eec.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 04:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796300097; x=1796904897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIeOqNb1dnPWzKbl6qkoDHF/aLIucnglGQVeXbD3xh4=;
        b=h0H4a5+JhwLdX06E3ntu6zfRIUROBafxJRss2X7eTBMeOXPiWo9mpQvKWcNhgRinOQ
         ygb6EfZZxwRLQJAPyigIefGlzFUdsj+r3IrKk03hAz5zNJnaksqF+ORa0srkJ+QJyGNF
         s73dW+0cEtWEw2akiF76D0cNikvJ2B9v7bwLoH6/95hK5DdzXEAftRWCWbx115LkAm4E
         ml53Z/gdqizZv1Ss0mzaTPtEkJMXwkJc6XI2ATjy4pzloPx7hEJCTqqKSOpZRPLlmEWb
         uCyc18Qnggt4Fu+xKBrYr2u+3fL84TZXjnaQUjnreseisdzV9W6FHiS5+x6dCcjpfuSv
         BEVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300097; x=1796904897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GIeOqNb1dnPWzKbl6qkoDHF/aLIucnglGQVeXbD3xh4=;
        b=nHXqPgkLQvdMCSyWz1ZIgq/NKVwArLHZtXc1GAei4UcDw04LUNNm/Uawas7g/0SQ/5
         2p1bC6zqo7g/fIW8Mh/Jy/3kZD23FJzUuMeB5/JFzX6+VKRSDi0MF2y9KcI4ZIQkgQ9h
         hGcnzKphBxPQJ4fhMMur8XfK7Bc1DdxzuuBhIUJV+DDKUVqD3efMosDlcxql/zTEU2WZ
         51lu3Q+Ll8vsOJ8U7/rCjxWzo4Qy+LJ910i2NLjszGo24xOuW2XVsFXmnhpfA+ROOnq0
         dIxAU5eiwpZUHRsUPc0l19RGFU86pqD0CM+DPwtI7iLnKb6PPn03TzjA3IOpUFyAIEfv
         YdfQ==
X-Gm-Message-State: APuU4Z9myd36ndpisdAuTYuZsJVdBh0My+yUNPypEOLnX7R2ZG4+E+UT
	abJAtgmpXNb/XpjQxENgSgfCqXp2kxWurE2ZFl0n/0meW52gKiKj+BZz
X-Gm-Gg: AZFdTZe+F7kt/dxWcEKEpIysRStxD9QyEr6hI/gKhLLyJCPiSllsVEKGpezJZXQWFlv
	Vw65VoT16xgPDG5YUbpup+UpXB0dBt/H5oIVnyqPAvtARNAFRIBIFinDPIYU964yxk4qeyvZc4A
	FOcLhvx3FWUt+qVcIIHYB2YFYb6TJwFD3nmVyIsbWRKadGbknehqwNIjsIWYjXhuRPFyIKknD2P
	3ui9pRcAZMHoAaqq++Pl9OKb+KvzH3baFqKf7876GP4U+b+10mhjA886WNoGxxqfui5LULpem6w
	+Frs5g9eQ+2XUrGQugNYjVgk6YtJURVcYqsnBRbRT4+dShR2w1bXuhbOmwqKnJqxJLYktlyC79Y
	IXSf45LEVxxWwK+RS961lKRBzP+fITGWP8qJe2KUD1xlTSMDUPAKfXSw6IEX3wLgWfQvekMIFT0
	lWNqLIH2sAOVKWhKLh3ZxhainM14uaEOkCnYzz+MtbduBKV1M4/lO9UJDXK7sgaQaYPI15qlZDm
	1/GdqSAbCY5R6h28hwTLidw7S58+JkyshfZftqTPKbOKFs2dRJY6lX50oC/4XJOIBCHJLBMNccR
	C3io6M7suJiPW21j3M3nifUZnZvPym2Xomy6MdkJ/qquYlZ6uw==
X-Received: by 2002:a05:701a:c972:b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1b5cec9404dmr1411539c88.9.1796300097249;
        Thu, 03 Dec 2026 04:14:57 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm101600588c88.12.2026.12.03.04.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:14:57 -0800 (PST)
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
Subject: [PATCH v6 6/6] platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode trigger
Date: Thu,  3 Dec 2026 20:07:04 +0800
Message-ID: <20261203120704.41431-7-kmatzkaczor244@gmail.com>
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
index 8f73f87e9..af53117d5 100644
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

