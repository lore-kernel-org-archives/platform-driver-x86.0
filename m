Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446812;
	b=3vodlv1pyvKO4WplgEA6SWDtxCQNdwYmiEwX6mhPsVMEtY+/NGdNi3tQG0F3thI0hav7
	 +NsqfPujSmpSpr/4cWCwzihVlZ+b+JpChxbczaY9y4EZiagIsREZTXnwWEsFRJPMAtVuX
	 /G6AHC9PKnJ74s79DbGSxGLu1zgP8eWlU6hfttSMAZjk0Ovaqs0zHoDJoJyKOxmqSniWq
	 g2JCLcann+CdjA7lWS4joQqaYZqaEPz+LBK9TKFrerxvywZ510+O1r2ydHRK0W+sVhKGx
	 Of3RVJVHdHFdCEywizi+1eorhNLf1Ll7PBKAamzSrjIq3jRd4XWyREdWgqOK/b3vhpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=poflIgd/nddqI3xr+/1g/iT4/IraTDesStiX/PwOZ1g=;
	b=tcC2UxfcZDLvKM0CXGR/UeAeaQXQnzI4YnMfhYDgo1Fsu99Yo0/W+l2RX3c3sJyv3YS0
	 5xEH0yq9XrZn3yI649iCr3WUizLMX6gKleXOHHCTwUJjmaN9bL+iIrFLbUwtWhcs8CwFd
	 6tju5DCpZd9+IlXtDnej+GL8HqPr8VBcVYzqXaM9Skmo4AO02fTZzb2eWAPcE4EVO0vWk
	 RDfQelHroqOevGDKRoo6w0gDUTgfebndGr4/GR84d864H5sPEb/Sb8Y66F4UxvTgBBoF3
	 qSLU3ayWsfbeL5Y66RvNjAadJd4p+AxXCgRM0nClL5ocpdqQcuRPtNB87ap8gpFu2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0F3651e;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A07606A320
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A07606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j0F3651e
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso20270905e9.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 10:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446810; x=1798051610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=poflIgd/nddqI3xr+/1g/iT4/IraTDesStiX/PwOZ1g=;
        b=j0F3651ePt0shbRIxe5IYxc4aoH3m9eCDq2HuySnoMR5tQaIDSl0DjvI73IXVEPqvb
         Gq88+YhsYmanZEinpywMYic035wr2n+RiPBtV+5XNhThXwoGXWTgv+HeBNGwU1aakOzp
         rm4FOEzc0U9GbhIuWtZFIREtjZNK+RQlAK7TeXnEWDU80Gthv0d52zq09pQwdkHIMxX7
         UH8MeBpmuemwQQQAQ5WR/8eqg56aE5bqBjCOJCWgYpTZ7zo+I59JGgv78BI5Mp6bMksL
         IKRPprx5KM5glHuKUGvGFQvLAY6XtcdmyFxPqrXTSUqPEKe1Hdj/+BUDWbKN/aM0ksO6
         UYhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446810; x=1798051610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=poflIgd/nddqI3xr+/1g/iT4/IraTDesStiX/PwOZ1g=;
        b=esTpBj8c0S7TynsV95JVHPje23kYWgTLfEcTpc08tgMZEKpAirWXAFLrjLwPBPQA/5
         P4JXYrAeSFM8RU0mKCnyjGxWGQ/Q9OU/e8RrdXoyU4kkAGrQJjL0jrUfiqhdBsR7m8an
         6HYLG/t6pxCcb1OXAjymi9UPu/td3CMAF8U/Bpi/KSudvGa8CLVUNbAW08SKqLdu/Cus
         CwuYEThxd6W4PS3OncI1FZX/txPrcZWGElWqzpSSyw/lAWs3qV4Mae+5mIXQuiXo4/TV
         iQqDFW5KKv1HA+BLDVKCnL/1rtg5uPfEhnBZ/g4yBlUkgwe2sWCz6tDwC0Rd0adoE70i
         IhIw==
X-Gm-Message-State: AB4q+uGVD0COvqr8H7O4SjfbIJOoPr+7u9Ygw3CVce5oob0iwYYIOmMZ
	Kf73zATVoKI/0lLRCudAyKJDYerapwh6Mi+gcTpf+XknEPkyvFA1t4Lv
X-Gm-Gg: AZFdTZfO1c6HWtgxcYqu/MIBeBl+kWXgPvS8VsPKZ3Q0yIcqvHk+GsLJvLa2BzLDWPx
	lRtN1//9Si0Z+Ji/j91Ri+D1XOP3qKOOx3uXVqxfE1RiOSYVcQyqOB9MqX683tbdLjEDGurIie0
	eZQBD8UPjBfNET8XiBH0UTWAIEzlCiyvULWa7sJL1cvBxiSoNC9vRDIkkKrw/JPYv2zQaZfP8iG
	ZWp0GvWQAzgBRQ0TDmrKgdDlxg4DDxtdXceVPkWy+T8A+kL/8ZPySUu4B0NkGqwMq+ZWd5EWn+m
	rrUDkb/EIp+Yg4kVILT/e7RKYuABCQ7MrknQOPcYUyPOcKE4/0pBCdHQz73wUD8GrjjOeuFLWsw
	nQ8gE//374wYpcPWRZ1tqsM25CpX3Ogl7Rfr2F5siF7BbwopRFdUFjDMmpygkkcN7uouGWbbzwZ
	2gbsYW3DyEa0MNnNonHdHzVz9XGYQQ4fZ1rIMEVIj16ZhaDsbJFgGIIV8nXQuu3zZ3Ds5bxkc7C
	6VoAa7UmjSKJ7p/+U2srIhvbYZXOuNecA00tgQJKhTDswM/IJacutbLrJtoOPiY16/soU6m6Xbl
	eTzmQc1c5vyHo+QMOkI3/EMjM+iai1tWKUsMANUnGERuI5WDIUZ4LGrUaZ0fvS3ny1kBgYD+9ix
	3Pe1x7qyZUNzc1Oht37nY2L9aoPTZaNSsHMeMHkYMWo2UaVs=
X-Received: by 2002:a05:600c:4454:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bd92e614d6mr77067635e9.25.1797446810385;
        Wed, 16 Dec 2026 10:46:50 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm231966415e9.15.2026.12.16.10.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:46:50 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: intel-hid: Report 5-button array power button releases
Date: Wed, 16 Dec 2026 18:46:32 +0000
Message-ID: <20261216184633.81278-1-mezigore@gmail.com>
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

Tested on the Atlas 8 with 7.3.8, which has the same notify_handler(),
in Steam's Game Mode: a 1.66 s hold opened Steam's power menu, presses
of 0.21 s to 0.51 s suspended the system when the button was let go,
and the presses that woke it reported no key event. Taps so short that
the firmware sent only 0xCF reported nothing, as before.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Steam's power button daemon is steamos-powerbuttond
(https://gitlab.steamos.cloud/holo/powerbuttond). On a KEY_POWER press it
starts a 1 s timer: a release before the timer fires is a short press
(suspend), otherwise it is a long press (power menu). Its first version read
only the i8042 keyboard (platform-i8042-serio-0-event-kbd), which is where
the Steam Deck reports its power button.

The other 5-button array keys are left as they are.

 drivers/platform/x86/intel/hid.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index b48773912..612a5b1de 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -668,6 +668,18 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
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

