Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962834;
	b=NAAdfJegyAIZlPJuy7EwK7LsduTZPRIiDQExAcF0n0LTyEoLnTXDh2hNrCoo3H/VAwAP
	 lAJSXn3hDQqFcMAzGCa3ebBeBjMSh+ierZIifXiPo7dGvC0zkCB6Yy9AhTIPKaA4/PInP
	 ETHGC+Mv0O84SI7M+oM0QX3LChwWoUOb+KCmbpTyJUObguZTSx2ZGa27FzRS4t/i/B0D9
	 O5eBCvi4kkdUq/Qv+mTfkYm6Cvy1/b1G+gyqfT9ht2BNgpIaeVCAegkpnZOb5uExboMZ8
	 9ycSENAIWJKqko9xucvrrM/J2fjGPgff++KsrUAiFGl0Pj/ZDVL4w5Pbkiblur2WWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBBjsJaKj10i6edqWY8eKT/OqRRq0055JovIA9KuqSo=;
	b=2q7NSZj9GRKlX/Sr1p9TFWOR4d8hiQQijbPoqPImih468E0yOOjbOmCm7WOqebrVfesb
	 4+I5ywGBGs+5/nB3+Hu4buANJLXnFBm6LiZEfZtrJ6sPXQ9IJhAVp0VSXrvPLEcEhUvAd
	 hsJSZU2LU04gb52Qo3E6xACaMcQHv+84ICZXBj66GdZPfBV0zeR3MBwXJVTq6Pw/N5FVo
	 /s5R+IWzi8LwpHDH9QoRmKq9bsyKW6uB4N5XIlCZR1/fWGZlFsZLIY+sjUpZgJdct3V2r
	 xv89aX9z7pocbnH6NscUDGFMOrfC3BQb9xKeR3r6FMfXm46OXrU94VD1NOWRRAicpdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfnQ8oo8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0173D606A336
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 18:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0173D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mfnQ8oo8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso665161f8f.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 10:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962832; x=1798567632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBBjsJaKj10i6edqWY8eKT/OqRRq0055JovIA9KuqSo=;
        b=mfnQ8oo8h3ZYgi1uRltbvmClmF87tZ6tJKkarqU4rhFJM6Y8BIz+Ob8uOZLW8hDPTm
         9v0fJJ4SFFmtmFOT+HDKtiuQM/GU167V3oQlfc68m6RyTedBmYL1lgjitdwcvq+/xHPt
         SFL6dN0t+D2FzaDdNPC2tRDgh0Q3wA9BW3UES1DC0/M4j1UUWPXMshA0PZ3UiCSId7oD
         yEwy0/VDcfPd86MLtN/yi4YKCjuqN7mbYqK2T1VIZHNRVX+bORRhjV4PksHJOotae9iv
         GeuLiK0NCfxZkqdUPwoSLxfy1p1wkDVKBtnKImuv72l2aHRwmBmIZDuY/a7e+KQqu2yY
         DMCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962832; x=1798567632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBBjsJaKj10i6edqWY8eKT/OqRRq0055JovIA9KuqSo=;
        b=tTLvUvS6ytM8POWEP9cfQh/WOXrzirveos9Xv5WWLlz2mUZE06syFY7G54pHwtbbfj
         MtOjpiVhRFWnNKbSQ98XkHCTyp/nutMXKnVpwkf9ZiDNVRfjHAbGt3r0UZ4ql4GJMOhT
         kslPcz7aH75GF6BuslX6V9iF8Sf22JxgEyjAojyKlW0CilsOtioX4NSt1iZZtddiA/Iu
         aN2pyeA3H5p12NnOOnoGFyERZYRlNyPGlH4gAC0EKNdzgJ6pOtHjyHZL0ErHs0dqTsUe
         aGr17vR0jpGODsyRNuZydNmJmIxWaILy8zs1Miuk11ljAM7WbGYGO8JDuX+GoKpvQqJA
         q4+Q==
X-Gm-Message-State: AB4q+uEaxPvymIK5npG3+YhTs00IZWdhyv3EUSBamwip67tanfh+yw5V
	aL5C9AKqyOsaK7ns/ZYTKd147/OOoI5Wkb3f3lxcf0fri8n40YFyQfWs
X-Gm-Gg: AZFdTZcPpfB0G3TBKzPq4bJxEUCBQPCgGxHr5rVPO5bNxf6cmx0C+URn1NpvgvH+gEj
	FGn1xWKNtQflpSBfuVjlgK+gZy9yrPzWaB1eQC0v8zaSjBSn6klQac0qYm3m6UGcy6UHtGfHuNi
	5zsdYr1MQbsPUO4rHJ9U+v7lLV6nqoItK6JzCFuMV7MnY+Gh5dzISq0HX4RmV86AOgu6vt2ssW7
	Fbjn/NJCR8svu81j7MU5/vj+DI4Ih87gryjasjxAWQvmkUz4FOdclBmgo5dGD17tohxpCZr/Pb/
	HlND3XTyDzvr3srb1pzL9V7goTCZIECFkmAquSBXuzJnH+4ko2rTK9PJzzzAlpbm32kfH4UM0WF
	LGgcnCi9wwKzOeNeUr7KpqQHoiqVJqHwH8JIef0NrjlDW+nrKEoeEt4oDV4JyDFNkFXvPxu3snd
	AV9NH87hk1qFtZVovbMQDdJNOdWgmJMYFBUHkUKyrar1U+3fMmucz+BXRjBAXUi6sz2QaZpsvpq
	krvWRblj+lENkCbO7Xhw+fKfrPT/M47CzxaZHcVYKKS2En0shybNxRbwpfH7EbUtVjviCRQIWK2
	Bh4fH3uAbZX2FnEGGc/vFaqQduATgfAfjQXgnGbhWp1rJ6TCGWf/zqoF5i2W2cKZZEnIk6SWZNn
	uJmrKdDrGcDcDMwRKI1DnEaCs0uNTwUt0194E1O7vy09jGKM=
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5065777f8f.48.1797962832307;
        Tue, 22 Dec 2026 10:07:12 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm24134810f8f.30.2026.12.22.10.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:07:12 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] platform/x86: intel-hid: Report power button taps on Acer Predator Atlas 8
Date: Tue, 22 Dec 2026 18:07:01 +0000
Message-ID: <20261222180701.46903-2-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222180701.46903-1-mezigore@gmail.com>
References: <20261222180701.46903-1-mezigore@gmail.com>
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

On the Acer Predator Atlas 8 the firmware sends no power button press
(0xCE) when the button is only tapped, just the release (0xCF): five
quick taps in a row gave five 0xCF and no 0xCE, and a tap while
suspended gives a lone 0xCF too. Such a release is ignored, so a quick
tap neither suspends nor wakes the system; the button has to be held
for a moment instead.

On this machine, report a release that follows no press as a tap, a
press immediately followed by a release, and wake the system on it in
suspend-to-idle. The release of a press that began before the system
suspended, or of the press that woke it, is not a tap, so the system
does not wake up or suspend again on its own. On other platforms the
key events and wakeups stay as they are.

A release lost while the notifications were off (S3, hibernation) would
leave a press pending after resume and swallow the next tap, so forget
the pending press when resuming from such a suspend. The press that
woke the system stays remembered, as its release can still come after
the resume. A new press in wakeup mode ends an older one.

Tested on the Atlas 8 with 7.3.9 in Steam's Game Mode: four quick taps
each suspended the system, and four quick taps each woke it after 1.3 s
to 4.4 s of sleep, after which it stayed awake each time; holds of 1.8 s
to 2.0 s were still reported as long presses. The previous version also
woke on one tap after 24 min and 2 h 20 min of sleep. An earlier version
on 7.3.8: three quick taps each suspended the system and three quick
taps each woke it, a 0.12 s press suspended the system when the button
was let go, and touching the fingerprint reader in the power button
without pressing it sent no event.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v3:
- Clear wakeup mode and the pending press in one critical section in
  the resume handler; a press that came in between was wiped. The
  .complete callback no longer releases a second time, which left
  the press state inconsistent. (Sashiko)
- Do not forget the press that woke the system when resuming. On a
  platform that suspends to RAM its release could be taken for a tap.
  (Sashiko)
- Not changed: out-of-order 0xCE and 0xCF, see 1/2.

v2: https://lore.kernel.org/r/20261219174024.240430-2-mezigore@gmail.com
v1: https://lore.kernel.org/r/20261216184633.81278-2-mezigore@gmail.com

Changes in v2:
- A press (0xCE) in wakeup mode also ends a pending press, so the
  release of the waking press is not mistaken for a tap after a missed
  release. (Sashiko)
- Forget the pending press and wake when the system resumes from a
  suspend that turned the notifications off (S3, hibernation): a release
  sent meanwhile is lost, and the next tap would have been swallowed.
  (Sashiko)
- A power button stuck pressed after an aborted suspend is released by
  1/2 now. (Sashiko)

Only the Atlas 8 is listed, as it is the only machine I could test.

 drivers/platform/x86/intel/hid.c | 63 ++++++++++++++++++++++++++++++--
 1 file changed, 59 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index bad41bdf1..63f353091 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -182,6 +182,21 @@ static const struct dmi_system_id button_array_table[] = {
 	{ }
 };
 
+/*
+ * On these platforms the firmware sends no power button press (0xCE) for a
+ * short tap, only the release (0xCF).
+ */
+static const struct dmi_system_id power_button_tap_table[] = {
+	{
+		.ident = "Acer Predator Atlas 8",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+	},
+	{ }
+};
+
 /*
  * Some convertible use the intel-hid ACPI interface to report SW_TABLET_MODE,
  * these need to be compared via a DMI based authorization list because some
@@ -264,6 +279,9 @@ struct intel_hid_priv {
 	struct input_dev *array;
 	struct input_dev *switches;
 	bool wakeup_mode;
+	bool power_tap;
+	bool power_down;
+	bool power_woke;
 };
 
 #define HID_EVENT_FILTER_UUID	"eeec56b3-4442-408f-a792-4edd4d758054"
@@ -510,6 +528,10 @@ static int intel_hid_pl_resume_handler(struct device *device)
 	scoped_guard(mutex, &priv->mutex) {
 		priv->wakeup_mode = false;
 		intel_hid_release_power_button(priv);
+
+		/* A release sent while the notifications were off was lost */
+		if (!pm_suspend_no_platform())
+			priv->power_down = false;
 	}
 
 	if (!pm_suspend_no_platform())
@@ -649,8 +671,23 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 		 * send notifies with the power button event code to this
 		 * device object on power button actions while suspended.
 		 */
-		if (event == 0xce)
+		if (event == 0xce) {
+			/* A new press; its release (0xCF) is not a tap */
+			priv->power_down = false;
+			priv->power_woke = true;
 			goto wakeup;
+		}
+
+		if (event == 0xcf) {
+			/* A tap too short for the firmware to send 0xCE */
+			bool tap = priv->power_tap && !priv->power_down &&
+				   !priv->power_woke;
+
+			priv->power_down = false;
+			priv->power_woke = false;
+			if (tap)
+				goto wakeup;
+		}
 
 		/*
 		 * Some devices send (duplicate) tablet-mode events when moved
@@ -713,9 +750,24 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 	 * press (0xCE), so that user space can tell a long press from a short
 	 * one.
 	 */
-	if (priv->array && (event == 0xce || event == 0xcf)) {
-		sparse_keymap_report_event(priv->array, 0xce, event == 0xce,
-					   false);
+	if (priv->array && event == 0xce) {
+		priv->power_down = true;
+		priv->power_woke = false;
+		sparse_keymap_report_event(priv->array, 0xce, 1, false);
+		return;
+	}
+
+	if (priv->array && event == 0xcf) {
+		if (priv->power_down) {
+			priv->power_down = false;
+			sparse_keymap_report_event(priv->array, 0xce, 0, false);
+		} else if (priv->power_woke) {
+			/* The release of the press that woke the system */
+			priv->power_woke = false;
+		} else if (priv->power_tap) {
+			/* A tap too short for the firmware to send 0xCE */
+			sparse_keymap_report_event(priv->array, 0xce, 1, true);
+		}
 		return;
 	}
 
@@ -824,6 +876,9 @@ static int intel_hid_probe(struct platform_device *device)
 			pr_err("Failed to setup Intel 5 button array hotkeys\n");
 	}
 
+	priv->power_tap = priv->array &&
+			  dmi_check_system(power_button_tap_table);
+
 	/* Setup switches for devices that we know VGBS return correctly */
 	if (enable_sw_tablet_mode == TABLET_SW_AT_PROBE) {
 		dev_info(&device->dev, "platform supports switches\n");
-- 
2.56.1

