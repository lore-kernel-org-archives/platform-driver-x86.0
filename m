Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848952;
	b=kY5KHBh6PWGBPZSY1sutAd06Iw6X1fbU/m9REUwVKmqU56KKjom8uKIJhmTLDbMO1Zdh
	 AN7AA/T0qqXV5y666N3Uwm8+macXqcKeUponKNwvMxkGh17XAhwjD2Yh1g13tbX1cYTWM
	 JUgzpALZ8uY/WK0Q0m47GpXzNk05nbSitoCbyq6AEiluZ9HpB7CNVxK4qNyTlsoOOV0qD
	 ujthHF77eP3efMK/JeSG3hTRUQpqHCEml36jXu8MG8jeV911ufvijCY3jw2bvYHt3yivw
	 ptFxG1SZakuTqsKPbcfR1wPvA0Ke2gQVAVm///5LZVXrdWvCt5bDISVJgLcwHoRZsaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mBp0q51txvG2t4cVjOyuLovPPuqaxj+QFU+0FP0WYno=;
	b=ksnZEdmszKyq6GSXkHN/FaByfeJfXoWxIR/i5zv1suFTPYGumMcxf/ed99d/6wyKQFph
	 O3Y/YIvtpvi//1Ldsh9SJma21/0HX4fUxX/6HhBeeTuDpBKQHXEQ51JqFz3eiqHtg/R81
	 OuqdUZhzXwFhZ1WFmutJo31+clwAjrkUONnRz7lHOV/Utx5vBw4y7EdLkNIzQrCziZuPT
	 mRsBpyeunr8+/3Zm1I6VXUEKWHeLc+t8B/agHOY1/Ff82CUTguTPUrojHNAVtoh5lTdUn
	 WwnchyZEaa48B+pJ/6yTkrjzK9OG8gv4go8LL6dN1pkAxROWPheuHPjp5vrqG6HFMfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxKoWlvp;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24A2606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat,  2 Jan 2027 00:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxKoWlvp
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so2949156f8f.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 16:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798848950; x=1799453750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBp0q51txvG2t4cVjOyuLovPPuqaxj+QFU+0FP0WYno=;
        b=gxKoWlvpBUjoEkR9znpopvBITU1wKomtvjqgSnR+S0+Diw7WE4WxTaPXIKG53/YLmy
         ZJ/QwJ2ktLIcHAfpThHOUzahYZF7+lAaw4XpkwseVXaQB9bYpnRkIOxWwPMeSlANo2rb
         ngi+9jiVIIewPz1tie9BocUGMj+ChVfxdpG3BOz4oz+044ZFgD/k/NGmlXkeEJqt8VCu
         U7F96qqWbvB3diBpaqZXd1LHdNJfCLGAda75PO6NxDRp0f0uA/+kUUUmRWZe7c1u94hs
         lgu7BV7LSXj0hzsqoAHNb5JPd6T3xAcGlFWws+5jOiidSVRMMnqKiegjIr/0Ytd1xtPK
         O+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798848950; x=1799453750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mBp0q51txvG2t4cVjOyuLovPPuqaxj+QFU+0FP0WYno=;
        b=yeMIWxhV57ENYiBAVCzpwj5XUx0p+vordEdPdpepuw/mYRJ/+ySbk0IkwZeiWRBMEE
         4hljqjmAT0Ya0I2gdnkrd+cIUnPKSFVeK2fz8B5SV4W2AqC8pHcKDpJCVIU/EzuP+1bQ
         spHK7QizuToL+btWyc9zyjtwGuUVzwg7ERhlJ3cRZslgEZ+388HXIn/pFgYHCpeoY+HO
         SpsVMt9nNBpaDVizWrYgoVJGlYuUe4Voc7wm3TCl8P6jFi8PUJ3sk+kfS8IrzDJrzejA
         M/+ZKJkc75urBoofXX00HdaokRLj+WbNk6jEgfGzOye7SP5U05qVoGbzEn9u/iHj/+8G
         tbUA==
X-Gm-Message-State: AB4q+uFnjPRuu2R+99WkIzFmL1vJH4zTQRIBVdz1wElMcpCU1rmmeJeW
	CpC8xrc3CNcx6T5v/rVkWz9iksoqsu3u+KV6xSXd+a3mfDUv51+PlaZu
X-Gm-Gg: AZFdTZfiGF7HC3trJzRkmbezIPxrVyWtoNaw6uM4EPjqwpz10fr64tq5i49yeU3fUTg
	zzCAyujFIc46MB+wZMZCVErMqyxhNB/X8ZgZK8Hd28BuXO1TcHEmydhwcpe+rSxYCzAC8ZnO/pf
	F7mpkqS6sZwHMUpRzIncg+jxkeAjRm1eHcE1Xdqtx2dA7u2Z5fIV/65O8tT/0TEqJcok5vTinLF
	C+kE7f5D7Iivvtw+R+hlUyXvijknBJca5tmG7ttZNzhNWa89YwFgtoDh6LTX2AJYZQGQnL4+Kfs
	a2Az0+xaYI16J4WS9L9ggFGxW1ZyBYUnA/ZKaeWM93mJ2dKXvHZ9nuNeQ1iW7Moz8u+zF9GVy+S
	ZaaS7wsfjXBsShS2NycdqkaSM00IdZG3PABUrLaJyJjOS2ZhII1Kx8CYlnDynwKoWS5BCGkxAGm
	oic2jom0WrgnoGTg0/4VZmYq9+tHLa76L7r1hBjdWgkSZDZQyk5kOGqNkOe9uIhEZ+NjGcRdQ3H
	lkObCaoNpGYSvgoi7dqW3mdMfAPkehMT110eWFTIn8uAOSLH5ES1/1db0nL4y16hJcvKstqCTra
	hRck1q2vcAfiL0o/mZAlROxzH2OCouFOIujqKAGQUn6QFx9l
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr39808326f8f.11.1798848949894;
        Fri, 01 Jan 2027 16:15:49 -0800 (PST)
Received: from arch-portable ([2a0c:16c2:500:c50::b4a9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm61864786f8f.45.2027.01.01.16.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:15:49 -0800 (PST)
From: future_undefined <evgenijantonenkov456@gmail.com>
To: Nikita Kravets <teackot@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	future_undefined <evgenijantonenkov456@gmail.com>
Subject: [PATCH 2/2] platform/x86: msi-ec: Add mute and micmute LED support
Date: Sat,  2 Jan 2027 03:14:21 +0300
Message-ID: <20270102001421.78855-3-evgenijantonenkov456@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102001421.78855-1-evgenijantonenkov456@gmail.com>
References: <20270102001421.78855-1-evgenijantonenkov456@gmail.com>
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

Register "platform::mute" and "platform::micmute" LED class devices
with the audio-mute and audio-micmute default triggers so userspace
(e.g. the ALSA control LED layer) can drive the EC-controlled indicator
LEDs.

The LED bits share EC registers with other functions, so the EC byte is
read and modified with a read-modify-write cycle to preserve the other
bits. The reported LED brightness is read back from the EC so it
reflects the actual state, which the firmware may change on its own.

The LEDs are registered independently, so a failure to register one of
them is non-fatal: the other LED and the rest of the driver still work.

Tested on MSI Katana GF76 12UC (board MS-17L4): both LEDs are toggled
by EC writes and follow the audio-mute/audio-micmute triggers.

Signed-off-by: future_undefined <evgenijantonenkov456@gmail.com>
---
 drivers/platform/x86/Kconfig  |   5 +-
 drivers/platform/x86/msi-ec.c | 118 ++++++++++++++++++++++++++++++++++
 2 files changed, 122 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 8097f51be..913e894d2 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -405,9 +405,12 @@ config MSI_EC
 	tristate "MSI EC Extras"
 	depends on ACPI_EC
 	depends on ACPI_BATTERY
+	select NEW_LEDS
+	select LEDS_CLASS
 	help
 	  This driver allows various MSI laptops' functionalities to be
-	  controlled from userspace, including battery charge threshold.
+	  controlled from userspace, including battery charge thresholds
+	  and mute LEDs.
 
 config MSI_LAPTOP
 	tristate "MSI Laptop Extras"
diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 6d402ee6b..2b2dee258 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -22,6 +22,7 @@
 #include <linux/acpi.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/device-id/dmi.h>
 #include <linux/platform_device.h>
@@ -1268,6 +1269,120 @@ static int ec_get_firmware_version(u8 buf[MSI_EC_FW_VERSION_LENGTH + 1])
 	return MSI_EC_FW_VERSION_LENGTH + 1;
 }
 
+/*
+ * LEDs
+ *
+ * The LED bits share EC registers with other functions, so a
+ * read-modify-write cycle is used to preserve the remaining bits of the
+ * EC byte.
+ */
+
+static bool micmute_led_registered;
+static bool mute_led_registered;
+
+static enum led_brightness msi_ec_led_get(int address)
+{
+	u8 value;
+
+	if (ec_read(address, &value) < 0)
+		return LED_OFF;
+
+	return !!(value & BIT(conf.leds.bit));
+}
+
+static int msi_ec_led_set(int address, enum led_brightness brightness)
+{
+	u8 value;
+	int result;
+
+	result = ec_read(address, &value);
+	if (result < 0)
+		return result;
+
+	if (brightness)
+		value |= BIT(conf.leds.bit);
+	else
+		value &= ~BIT(conf.leds.bit);
+
+	return ec_write(address, value);
+}
+
+static int micmute_led_set(struct led_classdev *led_cdev,
+			   enum led_brightness brightness)
+{
+	return msi_ec_led_set(conf.leds.micmute_led_address, brightness);
+}
+
+static enum led_brightness micmute_led_get(struct led_classdev *led_cdev)
+{
+	return msi_ec_led_get(conf.leds.micmute_led_address);
+}
+
+static int mute_led_set(struct led_classdev *led_cdev,
+			enum led_brightness brightness)
+{
+	return msi_ec_led_set(conf.leds.mute_led_address, brightness);
+}
+
+static enum led_brightness mute_led_get(struct led_classdev *led_cdev)
+{
+	return msi_ec_led_get(conf.leds.mute_led_address);
+}
+
+static struct led_classdev micmute_led = {
+	.name = "platform::micmute",
+	.max_brightness = 1,
+	.brightness_set_blocking = micmute_led_set,
+	.brightness_get = micmute_led_get,
+	.default_trigger = "audio-micmute",
+};
+
+static struct led_classdev mute_led = {
+	.name = "platform::mute",
+	.max_brightness = 1,
+	.brightness_set_blocking = mute_led_set,
+	.brightness_get = mute_led_get,
+	.default_trigger = "audio-mute",
+};
+
+/*
+ * Register the LEDs independently: a failure to register one LED must not
+ * prevent the other one from being available.
+ */
+static void __init msi_ec_leds_register(void)
+{
+	int result;
+
+	if (conf.leds.micmute_led_address != MSI_EC_ADDR_UNSUPP) {
+		result = led_classdev_register(NULL, &micmute_led);
+		if (result < 0)
+			pr_warn("Failed to register micmute LED: %d\n", result);
+		else
+			micmute_led_registered = true;
+	}
+
+	if (conf.leds.mute_led_address != MSI_EC_ADDR_UNSUPP) {
+		result = led_classdev_register(NULL, &mute_led);
+		if (result < 0)
+			pr_warn("Failed to register mute LED: %d\n", result);
+		else
+			mute_led_registered = true;
+	}
+}
+
+static void __exit msi_ec_leds_unregister(void)
+{
+	if (mute_led_registered) {
+		led_classdev_unregister(&mute_led);
+		mute_led_registered = false;
+	}
+
+	if (micmute_led_registered) {
+		led_classdev_unregister(&micmute_led);
+		micmute_led_registered = false;
+	}
+}
+
 /*
  * Sysfs power_supply subsystem
  */
@@ -1442,6 +1557,8 @@ static int __init msi_ec_init(void)
 	if (result < 0)
 		return result;
 
+	msi_ec_leds_register();
+
 	acpi_battery_hook_register(&battery_hook);
 	return 0;
 }
@@ -1449,6 +1566,7 @@ static int __init msi_ec_init(void)
 static void __exit msi_ec_exit(void)
 {
 	acpi_battery_hook_unregister(&battery_hook);
+	msi_ec_leds_unregister();
 }
 
 MODULE_LICENSE("GPL");
-- 
2.98.0

