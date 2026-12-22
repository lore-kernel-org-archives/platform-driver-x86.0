Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962833;
	b=3YH1+Mwe48pQoPMWnQmRoqFEr1xnhEHDaRxaDpkeUcis9R3kcKtWUehAQDVjApJLCyDZ
	 0Vl+mRvEEV5dAB5/2jRdXCpYIs75oDYWJ1hwevv5LlN4m9DldABQO4QlNBw2SdcteMpjr
	 csse0kXIM0X2PS+vL5PSMspMfH+bpWLM/wBUcSxt2kdf4EKnvNEf/Wt6U/WeR5Zf2rvDe
	 kYehAf2MnhFKqI83ECW2EAVkAKC2xr7ptAKnV19RZoUoJoca3SZ7b1XKpMa12+sacX/XH
	 RCyGzr7VAp70LHCrVzk8MFYTEUwf0nF/jHHE22T3nfY56E/QTNSlXL3s89juSth6epg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/DFeHfVT5JEoCv2Rx6gPRkMnqXRcQZlJQxX0CR9DMfM=;
	b=zKdzfffTLLUIb+L8VJgA0waQaYbrhzKY2oPmde9jiSk9SGwGh/AxDVLhIqJyXVRnsVDx
	 ShQR9IOurb/aXZmGR0bzzt7OvMWMhcLwgol/F5R+4xZvQ9Np4tKxGp1Le18MCCwYlaD8w
	 tmhafwEREZxhMd850HMW0bVnxYZmUzrVaPUzJByPNiDRVCzilYSkrdcVTDCdsmUGGft/N
	 uefwnMuAHt+ifW+apJ/1W77290FLPiCB5doDVnAz/SyQnX+eDNvzCvANce86Ru5puwPpp
	 p6GUr+5FBjRKfPm/eK/VpdUhRTU06jY9zvBur+REVkONKlIL+Yxw1kPkJprsD+4E+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpwcF7JA;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850E0606A333
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 18:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850E0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpwcF7JA
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so764228f8f.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 10:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962832; x=1798567632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DFeHfVT5JEoCv2Rx6gPRkMnqXRcQZlJQxX0CR9DMfM=;
        b=hpwcF7JAAQscS6fvgxBfH69bOzod9sMGHpo50yLEzh9PmI8CRotnsmSXhAx+Ygpcp9
         WJ0XBBmSjJRUBLhHf0LxeCstOuXAZdsHU2gILTgzKdyH9m7Ak4HMNo6B9VCbHv6dzXEq
         7IwxEik110iDE4ellof2DDBfweeGpY4+vfeoQiAp454qVfrci3NK7EnRVGqw+lSlblJT
         svSmLvO18TYSKGeQ8HYEvojsFJpk0eTojy254H04WCSTw+4JJDjclLxkkOJYu+4IoMWJ
         b8YhPkiSl5QAN82vd/HIouREF3nt+vOK+hhszyCczd46qZeqecZxN3mQlPrMttbdIlAq
         bKag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962832; x=1798567632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DFeHfVT5JEoCv2Rx6gPRkMnqXRcQZlJQxX0CR9DMfM=;
        b=TnoFBZl6pkJenFhuZK8Yr+b5et5tEbXSaLO+DZwT/WQ6csnAw/XJan910vvVvgAtoq
         /BzYBeCn1bTl7m+QcVtcyMoBKrQeavTz6240XWGr03wknfxBJljisjiMV24wgkAx38PC
         vmFfTkDE+CQpDdmn05ETWrv3XQRuIhlz4+08Tn0oKXW/zRRNrYJqshbJ8dqCZe3qjHrL
         CZUHrEQc/jBV4xjjxWySLhEdJP21vsxSNOJEnQ2AUQu8V9aL7GAjiyFZMqRtZujS6M4q
         0SJLLHyZ9IgC7HK6nWuBPVOTk2sSaUrI86bsO8t+qygXegdnvWr0qVNED8CK6A5JZT3t
         IJyw==
X-Gm-Message-State: AB4q+uF5s+VW0XMQ7LotjkliZcrMbY7LkTrpju0WOvNc4wLaPkHA4V9Y
	bVszZE4XVtgej9EWIQKKi+YicCQotlYeucXDQCusGZSY+a6u/9zUjMDp
X-Gm-Gg: AZFdTZdoCuuCL7IhW2bc8mFKAw/2ePh/Xu3kV1OSt8EEnIVZgBFXE7mIdpeU8BplZUR
	OVsgoGon0nsU6JKbGKx2WGb1JZLA/RnDnGcib5o/H/mLKXBXaSm6WnN9wKwhcyl+uQ/el5uf3nL
	OmQB1EzavQLjCwfK8I0fXLxvQmA2fSxR2ZBlZWXSVQFy/nN1TWgdGYNWDggRy6DhFg5/f4Ag9s6
	uFo2fpn0fIKZROA5plWQ+z3nlldGBalLSbGJMiPzf2R0u8LkNIOYgOeEWRZ/krLyjNq0fcLj+hC
	hisQNgaMSykZmFMJ7IJsPjrWuR/F+HRuTBxSGI2YaDpnWR9IkFzC6KfvHsLM2Aj84R8inOMxfcc
	krFpvaVJg3MC+7RXirTFXi1NJQqdj5LuPUqAzOygqA/M5mN6Yfg0SWFXK0keJTBsbk7Vat1QW/q
	pjveVXDTNJUOG11P3+NftMhgz64tbFc6PQb8t8pDKyF5j3G+9QUdZlsGPH7iaMuB0U1NidncZRy
	M8TzyNB8QXnHG39JOwXzjKYdNaK+X4+OE5pZRqS9Nd5lraCHhLd4HtL581VuPoqAVLJ2Qmj7yeJ
	s3SJmgeetB1Ne+Vfol/WuDK554+AGN9GAgat3XijFvkmaXMxn/OfZ5yvGqZtEQUUom4J53vIV6e
	b/s4P1L0ZwwYHfa8I7wCXdZFhDTbZ2DQcgDj5B8CnMua2Ds8=
X-Received: by 2002:adf:e198:0:b0:4ef:f951:bb22 with SMTP id ffacd0b85a97d-4f00dc0aefbmr6188532f8f.16.1797962831732;
        Tue, 22 Dec 2026 10:07:11 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm24134810f8f.30.2026.12.22.10.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:07:11 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] platform/x86: intel-hid: Report 5-button array power button releases
Date: Tue, 22 Dec 2026 18:07:00 +0000
Message-ID: <20261222180701.46903-1-mezigore@gmail.com>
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

On platforms with the 5-button array, intel-hid reports KEY_POWER as a
press immediately followed by a release when the firmware sends 0xCE,
and ignores the 0xCF that the firmware sends when the button is let go.
User space cannot tell how long the button was held, so a long press
never happens: systemd-logind's HandlePowerKeyLongPress= does not
trigger, and Steam's power button daemon, which asks Steam for its
power menu when the button is held for a second, always sees a short
press, so the system suspends instead.

The firmware sends the release with the real timing. On an Acer
Predator Atlas 8 (PA08-I51, BIOS V1.05) a kprobe on notify_handler()
showed 0xCF 0.20 s and 1.17 s after 0xCE for two presses while awake,
and 0.55 s and 1.94 s after it for two presses that woke the system
from s2idle.

Report the power button as pressed on 0xCE and released on 0xCF, as
the driver already does on platforms without the 5-button array. The
other buttons of the array keep their automatic release. A key still
pressed when the system suspends is released by the input core, 0xCE
in wakeup mode still only wakes the system, and 0xCF in wakeup mode is
still ignored.

The firmware's release (0xCF) is dropped in wakeup mode, which is set
while the system prepares to suspend, and the input core releases the
keys only when the input device suspends. If the suspend is aborted in
between, or the press comes in after the freeze of a hibernation,
nothing would release the key, so release it, through the keymap, when
the resume handler or the complete callback ends wakeup mode, which
covers resume, thaw and an aborted suspend.

Tested on the Atlas 8 with 7.3.9, which has the same notify_handler(),
in Steam's Game Mode together with the next patch: four holds of 1.8 s
to 2.0 s were reported as a press and a release that far apart, and none
suspended the system; the presses that woke the system reported no key
event; and after six suspend/resume cycles, two of them RTC wakes, no
key was left pressed on the 5 button array (EVIOCGKEY). An earlier
version of this patch alone, on 7.3.8: presses of 0.21 s to 0.51 s
suspended the system when the button was let go, and taps so short that
the firmware sent only 0xCF reported nothing, as before.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v3:
- Release the power button only when wakeup mode ends. The .complete
  callback released it a second time after the resume handler, which
  ended a press that came in between. (Sashiko)
- Release it through the keymap, so that a remapped 0xCE is released
  too. (Sashiko)
- Not changed: Sashiko notes that 0xCF could be handled before 0xCE,
  as the ACPI notifications are queued on an unordered workqueue. The
  firmware sends them as the button goes down and up, at least 0.12 s
  apart in all my recordings, so I did not add handling for it.

v2: https://lore.kernel.org/r/20261219174024.240430-1-mezigore@gmail.com
v1: https://lore.kernel.org/r/20261216184633.81278-1-mezigore@gmail.com

Changes in v2:
- Release KEY_POWER in intel_hid_pm_complete(), which runs on resume,
  thaw and when a suspend is aborted. A release (0xCF) that arrives in
  wakeup mode is dropped, so a suspend aborted after intel_hid_pm_prepare(),
  or a press after the freeze of a hibernation, left the key pressed.
  (Sashiko, whose review was not mailed to the list:
  https://sashiko.dev/#/patchset/20261216184633.81278-1-mezigore@gmail.com)
- Not changed: out-of-order 0xCE and 0xCF, see the v3 changes above.

Steam's power button daemon is steamos-powerbuttond
(https://gitlab.steamos.cloud/holo/powerbuttond). On a KEY_POWER press it
starts a 1 s timer: a release before the timer fires is a short press
(suspend), otherwise it is a long press (power menu). Its first version read
only the i8042 keyboard (platform-i8042-serio-0-event-kbd), which is where
the Steam Deck reports its power button.

The other 5-button array keys are left as they are.

 drivers/platform/x86/intel/hid.c | 46 +++++++++++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index 38f5ef0a9..bad41bdf1 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -451,11 +451,38 @@ static int intel_hid_pm_prepare(struct device *device)
 	return 0;
 }
 
+/*
+ * The release of the power button (0xCF) is dropped in wakeup mode, and the
+ * input core releases the keys only when the input device suspends. Release
+ * the key when wakeup mode ends, so that it does not stay pressed when the
+ * system did not suspend after all.
+ */
+static void intel_hid_release_power_button(struct intel_hid_priv *priv)
+{
+	struct key_entry *ke;
+
+	if (!priv->array)
+		return;
+
+	ke = sparse_keymap_entry_from_scancode(priv->array, 0xce);
+	if (ke) {
+		input_report_key(priv->array, ke->keycode, 0);
+		input_sync(priv->array);
+	}
+}
+
 static void intel_hid_pm_complete(struct device *device)
 {
 	struct intel_hid_priv *priv = dev_get_drvdata(device);
 
+	guard(mutex)(&priv->mutex);
+
+	/* The resume handler ends wakeup mode too, a new press stays */
+	if (!priv->wakeup_mode)
+		return;
+
 	priv->wakeup_mode = false;
+	intel_hid_release_power_button(priv);
 }
 
 static int intel_hid_pl_suspend_handler(struct device *device)
@@ -478,7 +505,12 @@ static int intel_hid_pl_freeze_handler(struct device *device)
 
 static int intel_hid_pl_resume_handler(struct device *device)
 {
-	intel_hid_pm_complete(device);
+	struct intel_hid_priv *priv = dev_get_drvdata(device);
+
+	scoped_guard(mutex, &priv->mutex) {
+		priv->wakeup_mode = false;
+		intel_hid_release_power_button(priv);
+	}
 
 	if (!pm_suspend_no_platform())
 		intel_hid_set_enable(device, true);
@@ -675,6 +707,18 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 	if (report_tablet_mode_event(priv->switches, event))
 		return;
 
+	/*
+	 * The firmware sends the power button release (0xCF) when the button
+	 * is let go. Report it, instead of releasing the key right after the
+	 * press (0xCE), so that user space can tell a long press from a short
+	 * one.
+	 */
+	if (priv->array && (event == 0xce || event == 0xcf)) {
+		sparse_keymap_report_event(priv->array, 0xce, event == 0xce,
+					   false);
+		return;
+	}
+
 	/* 0xC0 is for HID events, other values are for 5 button array */
 	if (event != 0xc0) {
 		if (!priv->array ||
-- 
2.56.1

