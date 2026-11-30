Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045623;
	b=gPE+X+xrTO/YxrV3ggRl9ROkXrdrkOdXVtrOuLa4zUFey1vShRQ3AQs8B2wkvv38H+QV
	 9Yomg+6zH08JtfRDg6Zl1iR8uE3vOCzu/2q1RpD32yi9LFHPXKNQmh5tbxNJm4Loo6dWO
	 3N5iVB5A1e1d2/H6srFYRb7cLrDXcVdSufwIZGCq5y7wzlRoesSPjhW6SFaMlj1wSUVFX
	 SM2EyZlfJPIO3gOqGgTs3f61KeGug07EQfDyw/eZCIRaycV7FME9ShzjkDAlQgWWF2cvP
	 qPpIeGgj5WSMZEcEEWYk5W+HNHH4LtZ6WinmxnkTxEBhyKX75PWzUBVOveyiAZ2654g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VIyQd8CfCe8tELvhRwxnHYHTS8ioFzJtf/+gkuuGMVU=;
	b=LR2HZj8DgmFkxLkni7K9I5JrHBc2FG+TXEff0D8Of/0wBTHDDc+4r2TDOsTwowsT5jQ0
	 l9EMoWje2wXT436DSb+MKqrcYTZfchhx+AHU29N2yyFWdyKpKb88HGtrSlmKfdY34WMY4
	 7uFYZJKyHjvyzALgfuc7qfm4FmwRisQlxaX1CVoHkz5ZmlAFknZ+6RwByJxEXkXzhwX3n
	 Fegqdp2H2DJBTgk4pV+myFaCC1Zk8SLJddTvT4BnYgissTfLurcCx42fSmxQHgq46wtMP
	 4QYHH5GfrWChu3eNOoxk1Y0jXQjlpV19XgQ2eB6kCRB22/wT33BxEENH8x1xj5FHWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1NEj8mC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A96606A32A
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 13:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A96606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1NEj8mC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6669667f8f.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 05:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045621; x=1796650421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VIyQd8CfCe8tELvhRwxnHYHTS8ioFzJtf/+gkuuGMVU=;
        b=A1NEj8mCDxGiZsAfmC7EdmMUY2YTGbOgCx89yHTEhriR1aIevTC990Ia1fP5y/Wu3k
         RDNn12yW3yQHMurl6WsBhi3nYQJXtpFcsYuX95v2rj68i/R6DG9WABiRgu93wnefHvqI
         4kisG+7OXPKCLmF03Sd54IE8fK4ud1XzsgAdrFelGn+6DfmXK3fsFl29DmwIrUyUrf5T
         GLDww/OS4KpfaZ8NKvrztA5eYt846cPabzo/hHMKQ8kxMKyF+9IgwlNreUjo+J4aEdjg
         /vBCu8L+eoK6b2YDWGvkkzSKMPMoxBfdiZVo8IjuZnlZR3f/iuZiHvHqjVAqWA9qLzUd
         CtJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045621; x=1796650421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VIyQd8CfCe8tELvhRwxnHYHTS8ioFzJtf/+gkuuGMVU=;
        b=u3w+WkKYyuk3cHHNdBPCkQvRW1GCNTtqmUeGwpxQcXlmuqD0g6qQe+DQoQ6n+3X/KF
         Ha9O4xP0Stdn1qaD7dVbcW/Mt6wYNrmW9rJfvbpXtVa969PGK9AklBvaN1lGzLIvWiL9
         fCy0X3UtufbSkTOP96UBQWhKK9VN49Sb10P/imnKSwsvUxX/ylQqOLkookt3aiY8TmI7
         zKlBeGEvtKc/R8sR05+ilrfV8f9k+n7ZdLPvWxmxdtp8JrPpQBezb/HljVKFrr+LTdNo
         QdnWCse4Z0v43tv0hcGsq5AvnCpXFZKi3u1prbR3nuSqI109/flCifGCXQL84uOiP4Nj
         Sw4Q==
X-Forwarded-Encrypted: i=1; AL+hErGh9AMT2Z0XalQR8na2473OOg98gYAIcjH1Bf1Ndt9Md4Z2W7ZUFuqK5A2ui6np4Hc8KgyoFZ+Bb/gn2sBiH7NY/92m@vger.kernel.org
X-Gm-Message-State: APuU4Z+dB7eG9IfxSrp770va4Lw1Wk7+BqpHfAOIZoBxILwRHpbAVEdZ
	Lruj63w7mR2sxLfEbo6qAIRWBkRYnOTN/iIxv+BDWJ8dEBGFhWvWjOrP
X-Gm-Gg: AZFdTZeThuSA+8l3I7Ta0mCdB/yJpVxH4iCivkgHL0IOLUkliwH2JXmHcBsMnH3f6mM
	lD3aTUbYcC8HagDeyo/4BYUts6eBPKR6/W06lAxEmnUZfiOaMhgXRzr6FI7wHOPAGIu1USEZIf/
	f9BUunybUfBUBLBYw6RFU965fWbY9s+9yXvr2qxfiBXaAUAH1h5X/2M0NYbBG4783NBPCqg2dYe
	NXIpuEn83NXoTJmzKNQwhc6NFGam6KlLT3+3MAeH2eQU4srAqxSaE0FLQSFeQy5ZelvSlHzvldn
	blzCS7QVc8xndWxt9bWpa/DCLwrpVrcRfurLWc83gd8I/Ti/CwGaIs7NqaoXiNiyHGuPQ/CYIgq
	OLsWaE0VGMsZVdFNqe8fN7dagMGEsw7Rg0w8uKOW6O5jyjeC7oFSDXGewK60Jcfrg2ya67tffai
	l97isS6D7e/mWlsjJLk5PHLfYnEtHIKC1975lrms5gsUqwZqN+34wpAIlbDcAb7sHOmUnR5QJqz
	iHR/O1DgqINXWru+OcJjoy6H5VMsq/k7LfzbOiwfJoXYWcGB9Y0rxtCcSHODaqbL4/DupRBX1lp
	VCclJU5AHOMsrzvslkRikDuvmfjznL5dzvmm79GUFwnpqw==
X-Received: by 2002:a05:6000:2997:10b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4abb47b2244mr48923875f8f.23.1796045620511;
        Mon, 30 Nov 2026 05:33:40 -0800 (PST)
Received: from localhost.localdomain ([194.154.195.114])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6a680355sm53284511f8f.27.2026.11.30.05.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:33:39 -0800 (PST)
From: Oleg Keri <okerixx@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: bryan.odonoghue@linaro.org,
	platform-driver-x86@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Oleg Keri <okerixx@gmail.com>
Subject: [PATCH] platform/arm64: lenovo-yoga-slim7x-gen11-ec: add the mic mute LED
Date: Mon, 30 Nov 2026 14:33:27 +0100
Message-ID: <20261130133327.3015-1-okerixx@gmail.com>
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

The mic mute key of the Yoga Slim 7x Gen 11 has an indicator LED which
the EC does not drive on its own. The key press is only reported as an
event and the LED stays dark.

The vendor ACPI tables implement the SetFeature method of the Lenovo
hotkey utility WMI interface (CE6C0974-0407-4F50-88BA-4FC3B6559AD8) for
this LED by setting or clearing bit 6 of the KBLT byte in the EC RAM,
the same byte that holds the keyboard backlight level in bits 1:0.

Expose that bit as the platform::micmute LED with the audio-micmute
default trigger, and select SND_CTL_LED so that the trigger is available,
as the ThinkPad T14s EC driver does. The LED is turned off across system
suspend by the LED core and restored on resume.

Signed-off-by: Oleg Keri <okerixx@gmail.com>
---
 drivers/platform/arm64/Kconfig                |  5 +-
 .../arm64/lenovo-yoga-slim7x-gen11-ec.c       | 46 +++++++++++++++++++
 2 files changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/arm64/Kconfig b/drivers/platform/arm64/Kconfig
index 3f879410b311..0a7054c66705 100644
--- a/drivers/platform/arm64/Kconfig
+++ b/drivers/platform/arm64/Kconfig
@@ -113,12 +113,13 @@ config EC_LENOVO_YOGA_SLIM7X_GEN11
 	depends on HWMON
 	select NEW_LEDS
 	select LEDS_CLASS
+	select SND_CTL_LED if SND
 	help
 	  Say Y here to enable the EC driver for the (Snapdragon X2 Elite,
 	  glymur-based) Lenovo Yoga Slim 7x Gen 11 laptop. The EC provides
 	  thermistors and CPU fan speed as hwmon channels, the keyboard
-	  backlight as an LED, Fn-lock as a sysfs attribute, and the mic-mute
-	  and airplane-mode keys.
+	  backlight and the mic-mute indicator as LEDs, Fn-lock as a sysfs
+	  attribute, and the mic-mute and airplane-mode keys.
 
 	  This is the Gen 11 (glymur) machine specifically. Its EC is a Compal
 	  design at i2c address 0x70 and speaks a different protocol from the
diff --git a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
index 36dcbff58755..2db46fbf1f75 100644
--- a/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
+++ b/drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c
@@ -49,6 +49,7 @@
 #define SLIM7X11_EC_KBLT_LEVEL	GENMASK(1, 0)
 #define SLIM7X11_EC_KBLT_AUTO	3
 #define SLIM7X11_EC_KBLT_MAX	2
+#define SLIM7X11_EC_KBLT_MIC_MUTE	BIT(6)
 
 #define SLIM7X11_EC_TEMP_FIRST	0x12
 #define SLIM7X11_EC_NUM_TEMP	6
@@ -60,6 +61,7 @@ struct slim7x11_ec {
 	struct mutex lock;
 	unsigned long temp_present;
 	struct led_classdev kbd_led;
+	struct led_classdev mic_led;
 	u8 kblt_level;
 	bool kblt_restore;
 	struct input_dev *keys;
@@ -234,6 +236,39 @@ static int slim7x11_ec_kbd_led_set(struct led_classdev *led, enum led_brightness
 	return slim7x11_ec_kbd_led_level(ec, brightness, NULL);
 }
 
+static enum led_brightness slim7x11_ec_mic_led_get(struct led_classdev *led)
+{
+	struct slim7x11_ec *ec = container_of(led, struct slim7x11_ec, mic_led);
+	u8 raw;
+
+	guard(mutex)(&ec->lock);
+
+	if (slim7x11_ec_ram_read(ec, SLIM7X11_EC_KBLT, &raw))
+		return 0;
+
+	return !!(raw & SLIM7X11_EC_KBLT_MIC_MUTE);
+}
+
+static int slim7x11_ec_mic_led_set(struct led_classdev *led, enum led_brightness brightness)
+{
+	struct slim7x11_ec *ec = container_of(led, struct slim7x11_ec, mic_led);
+	u8 raw;
+	int ret;
+
+	guard(mutex)(&ec->lock);
+
+	ret = slim7x11_ec_ram_read(ec, SLIM7X11_EC_KBLT, &raw);
+	if (ret)
+		return ret;
+
+	if (brightness)
+		raw |= SLIM7X11_EC_KBLT_MIC_MUTE;
+	else
+		raw &= ~SLIM7X11_EC_KBLT_MIC_MUTE;
+
+	return slim7x11_ec_ram_write(ec, SLIM7X11_EC_KBLT, raw);
+}
+
 static const struct hwmon_ops slim7x11_ec_hwmon_ops = {
 	.is_visible = slim7x11_ec_is_visible,
 	.read = slim7x11_ec_read,
@@ -453,6 +488,17 @@ static int slim7x11_ec_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register keyboard backlight\n");
 
+	ec->mic_led.name = "platform::micmute";
+	ec->mic_led.max_brightness = 1;
+	ec->mic_led.default_trigger = "audio-micmute";
+	ec->mic_led.flags = LED_CORE_SUSPENDRESUME;
+	ec->mic_led.brightness_get = slim7x11_ec_mic_led_get;
+	ec->mic_led.brightness_set_blocking = slim7x11_ec_mic_led_set;
+
+	ret = devm_led_classdev_register(dev, &ec->mic_led);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register the mic mute LED\n");
+
 	if (client->irq) {
 		slim7x11_ec_register_keys(ec);
 
-- 
2.56.1

