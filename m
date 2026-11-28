Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904107;
	b=4rlveP3Y5FcwdkLOMmVpKexg1ccdH3/B4kKQuN7pWflyHmI4nc3idWqqQPgtysAD94p7
	 63Wy2krgpEh39Choq/4nDfueW/94oHnz45Agbo/RTXV0SXjz7IQrXylxREQL+8Hmt39R5
	 oAB1JJjuP46OfJ5gEpul0K6u+4Da5JQHHH4BVRY1gJlDcOMfqCwmAO2ukA64Cb3DAXy5+
	 2d/GA9gCnDfwXMaM5o2rczHgPszO8npvtjP5Ir54SX7Vnzj0prw78Hly2hUY7BNZOax+/
	 uspFoPVud/gRcIp43VC4vyzfYAakuF0/PXAu2y5NRdN31aNiDBS+7tRlg+czO5+4kFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fU61ZuiJv+/Uf6knSUcA2raf9yLyCc22wclfwCJ8+Nc=;
	b=OGNs43oFNM0PwGl5pEYdMnZPQmB6Rm9BoTCraS+8v1vYcjJHuD8ORKiFxrllqoOOWyLU
	 6t3BJdqIXir5QgdZNx7035ykqAGjGqZdUi8VElupw4pFEb4mk04YHOywEBLCePk1q1zf6
	 3Pc0ZGZmcRyBmOtbaUn8fcNoj+vE3cgQtyFtpG52CjMD5HcKEaG3Xzu4XtdrQaHR0IoXK
	 FL+sTm9E8+XNu1yWtvLX9/RzAv8kVfL/JCjNwz4q9vbYwX6Ysvq9WxpbGOcALpYopOtud
	 avvrJmqwbrePPmKOSXhmqEHOEdgLCMQcaBDJ92h+L4+fbwyJxeqzXgpd9NY1nKTRMxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K++oZIOb;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3608F606A321
	for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 22:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3608F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K++oZIOb
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so13223602eec.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 14:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795904106; x=1796508906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fU61ZuiJv+/Uf6knSUcA2raf9yLyCc22wclfwCJ8+Nc=;
        b=K++oZIObkM8u279aSumHrmH2SFQvQ/7ISlybPuQbKfhX1MRsk0M/UL0WV5SUplV7jm
         6/7IVrYYmh+8v+4bsfB9RNvA/UE8VKHMsqVgPxoyktZGsa9SK7PzXGNoRs6NG4vTFLHz
         KfECXz6llqX9HmTLZ1swo6LqjHSLHXn7mrFi+fSyF0Bq15qRUINraRYjQYk7ojEqifmI
         4jGhLQcGoqYqI+Wm8B545naAy8FKLLzHzr9uc4EmHkE0mcVGQKsnJ1HVk1nPYLKLxJUy
         8XX3zbaIF4ObBXSXfaZb5DI3u+b5HAifxaZq+PRwZN1iL0abGlr5+XwRTgwA46zmTpqG
         mySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795904106; x=1796508906;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fU61ZuiJv+/Uf6knSUcA2raf9yLyCc22wclfwCJ8+Nc=;
        b=HrmJG/Xqe0NjsOOIO27TRVN3d5RNmiD48TX9dIjZK8GcTdT2uoMYcUBL9YSmHtjJXi
         Aev9PnaIxjJrPQ05lN2syEEWAYB0twrxaEjl6dyPGEKxw8e6kB/Xab9CsTNIeGdsXc2C
         noxyT9VYdenF8I1VTTJkfJM7fXQpgiYR9HmTiGGg48zWH0afbv6kwhnzaYhwguUnugOF
         1xM2I42qTaRv8NU73UmhGyQBuj4hD/NlU4dIdp333USbJt/QS0Fv5fPAwXclBJ3RHfJb
         /Y/BmEn0BcxoIdkPjBlxtJSX3iVlzWXKtDz20X4yCgMwTWqYAV2NMA0PexPuwCGYJugC
         uYhQ==
X-Gm-Message-State: APuU4Z81ZFWRhrWbv3U0W8YL8TrTqjkKUm4/zNEcfKG7BJ60gMhEjePL
	YTNEJBTX9AbbFMspnYhq3EViv8QOJqvjsnxcNXaGqnnXXzQ4qr7azL2s
X-Gm-Gg: AZFdTZdcK6M5QlGqa+axUvmBGYRyRfhWfl9AwKYeeSbke5Glxk6uSIBLeUZMKDXkUiZ
	x8tKjSzrb0kZ3vAAizhUiPTjz5Ydc05u8iw4Ewg2yYLq5GouLCkd+FJ1nzqlj1spDNpxFxsVJyR
	aybWUzBJRJ9t0VNa1FKe25jhePEy6XmbgCzr9RMIFUOTQaK4Ivm4F5fSWgc3H/lOB8HqxiiVKrQ
	kzFKAMist6o7Cd1ualeApU/5DJSn0gxH1cmKep7HvGLhUlFxk8mucBf9OsQ5FdHOSwanLtyU5ta
	UJlr5io3V8r7lw3hfXYiOp3ji4brGZlSi9fPOJXuKxvIEfqmoo/CU5De+zwNPgj42VRF92L3Zkv
	gARLrgvtmLhHBChfcvaRIBS4y+4sPw3/J5x3lkilb3aCZfF19s0mc7HYT82fl8neejjMfYvSEnF
	WhgWmUbTMHUTBuzgs4BRGv4NS+Y0rw2Ant4Zo0bV1k+510Pp3SkcBadZ9lwMa1lrZIsBUibNO2l
	WwbMEQsX1MdL60kM6B7F94QTOpJwNtTM+32ESwgn4rhv+JNCflFBS7nSg/MLXMU1etov7lPLDIA
	FvlApqqSHcpOvfe6QP2CmIPZOcEK
X-Received: by 2002:a05:7300:de44:b0:375:c5e1:931d with SMTP id 5a478bee46e88-3857073ebabmr28398767eec.25.1795904106200;
        Sat, 28 Nov 2026 14:15:06 -0800 (PST)
Received: from Machine ([2601:204:cd80:e00::ff4c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm77572011eec.20.2026.11.28.14.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:15:05 -0800 (PST)
From: Cymirk <cymirk874@gmail.com>
To: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH v2] platform/asus: asus-nb-wmi: Ignore GX651AR event 0x5e
Date: Sat, 28 Nov 2026 14:14:54 -0800
Message-ID: <20261128221454.6749-1-cymirk874@gmail.com>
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

The ASUS ROG Zephyrus Duo GX651AR reports WMI event 0x5e when
the detachable keyboard is attached or detached. The asus-nb-wmi
driver also handles this event as a wireless-console enable event,
where it can be interpreted as a wireless key event.

Add a model-specific quirk to ignore event 0x5e on the GX651AR.
Keep handling of events 0x5d and 0x5f unchanged and leave other
ASUS models unaffected.

Signed-off-by: Cymirk <cymirk874@gmail.com>
---

Changes in v2:
- Rebase onto pdx86/platform-drivers-x86 review-ilpo-next.
- Adapt to the ASUS driver relocation into drivers/platform/asus/.
- Use matching lowercase Gmail addresses for From and Signed-off-by.

Testing:
- checkpatch.pl: zero errors, zero warnings, zero checks.
- Build-tested both asus-nb-wmi.o and asus-wmi.o.
- Hardware testing (v1): ASUS ROG Zephyrus Duo GX651AR, Fedora 44,
  kernel 7.2.11-200.fc44.x86_64, using a temporary out-of-tree module
  built from the v7.2.11 driver source with the KEYBOARD_KEY_5e hwdb
  override disabled. Keyboard detach/reattach and typing worked;
  Wi-Fi remained enabled, and evtest no longer reported scan code 0x5e.

 drivers/platform/asus/asus-nb-wmi.c | 18 +++++++++++++++++-
 drivers/platform/asus/asus-wmi.h    |  3 +++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index 9b2a4b829885..24c25cad03c9 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -158,6 +158,10 @@ static struct quirk_entry quirk_asus_zenbook_duo_kbd = {
 	.key_wlan_event = ASUS_WMI_KEY_IGNORE,
 };
 
+static struct quirk_entry quirk_asus_gx651ar = {
+	.ignore_wlan_enable_event = true,
+};
+
 static struct quirk_entry quirk_asus_z13 = {
 	.key_wlan_event = ASUS_WMI_KEY_ARMOURY,
 	.tablet_switch_mode = asus_wmi_kbd_dock_devid,
@@ -598,6 +602,15 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_proart_px13,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ROG Zephyrus Duo GX651AR",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUS"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "ROG Zephyrus Duo GX651AR"),
+		},
+		.driver_data = &quirk_asus_gx651ar,
+	},
 	{},
 };
 
@@ -723,7 +736,10 @@ static void asus_nb_wmi_key_filter(struct asus_wmi_driver *asus_wmi, int *code,
 	case 0x5D: /* Wireless console Toggle */
 	case 0x5E: /* Wireless console Enable / Keyboard Attach, Detach */
 	case 0x5F: /* Wireless console Disable / Special Key */
-		if (quirks->key_wlan_event)
+		/* The GX651AR reports event 0x5e on keyboard attach/detach. */
+		if (*code == 0x5E && quirks->ignore_wlan_enable_event)
+			*code = ASUS_WMI_KEY_IGNORE;
+		else if (quirks->key_wlan_event)
 			*code = quirks->key_wlan_event;
 		break;
 	}
diff --git a/drivers/platform/asus/asus-wmi.h b/drivers/platform/asus/asus-wmi.h
index e53c6b3fc619..2391b9d30e27 100644
--- a/drivers/platform/asus/asus-wmi.h
+++ b/drivers/platform/asus/asus-wmi.h
@@ -53,6 +53,9 @@ struct quirk_entry {
 	 */
 	int no_display_toggle;
 	u32 xusb2pr;
+
+	/* Ignore event 0x5e when it represents keyboard attach/detach. */
+	bool ignore_wlan_enable_event;
 };
 
 struct asus_wmi_driver {

base-commit: 6fc627bda235ac5b6f43b5f784b81d6c2450ae5a
