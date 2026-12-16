Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446813;
	b=vb/mZDJkeIEZxSjNo07dFZfJw6rgP06c7a8rmqaWePZap6SCzHW6J1/3xDR5By7L0wYr
	 1m0LpYoPBerZqBZfCMkbR3ppucGAmjni2qvgQmm6IIFoX8j3uJmE7U4QwIldVGavYba84
	 lmjk+V/QiGx5ZrHt0mrzqvq5XQiRBYlYDJ33UHFeR6KoxuEGoTcgpXrpv51ibdsRVwlq0
	 l0d4wlbHCeklahxMPSPwuovOjqUH+3UOroHIRVmDzrb4Bfr9znvMFO+yArPCg54MPX4fs
	 p2gxVQRBrwbvSEVR6C2VMUsPIJIpHm5P57tb7FqKyzlsjappAoPOgC7P7t3lAo0ZE7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UDtAbFrMJZzA9r3R31rwc21TRPejyPjaqq1b07Ct4tg=;
	b=L0tF9hT90TlY6P+t/cxfh7FzEFik/mNdCeHxyXmUqo3yXBQIikO3vePtpOrB7VIXwSW8
	 qt4iK+g9xRtKTxXYaZJuZKMzT7U6mvXn1hyI4PNzmiemnL5AWqyN46DfZBzQ61XJ1WZ4+
	 YWS4JJO0ZlQ6cHQvrCLOY8+loTkfJGd0AhtlZSG3Ex6wJczxm9SX0ljgB8lilt0ukyZ+T
	 LzepyhhLGEIbqM2qpJ4HuIHxm5D11mmVz+eqygMF1eaakr9z/CoqZqYQXZ/S0ISRvVaha
	 MjXbIsDHBm9oa2sxVP2kAbxZLY4st2+9qQ+ZuHmM3Vv9Bz9ELCVSYA0g+unTv/npkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfdDHOrx;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75612606A326
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75612606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfdDHOrx
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16846935e9.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 10:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446811; x=1798051611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDtAbFrMJZzA9r3R31rwc21TRPejyPjaqq1b07Ct4tg=;
        b=MfdDHOrxn+p4aXHAHaU78HFSu9nuD0ZhLdVUYKQUgFfoK1Ak1GaiMf+jeQZdjxrPti
         LWJQmKnQANzrO8MrNR9jkgujopYt8UTucRPDoLzgt8L1+i7KcJ3htGF0zSMa4daGG9hy
         9hPVAwwxkUlOtBFqPqQJTk29Atirl0Qkdk+UuG3NutN3XbEeYSmk30fPF4IltPPGoqli
         L0O6H/ex6tkWUhuI8K+Av8SopgbKRhzaVhXoBkC5Mr3zveTKIpg/Wgj81GOqxVVA07mb
         5IfdirfxIAlDxk561WJdNkTUVYNKydsJn3+ddYQZc/iJbmdCt35ve39TNtZ8pLibdPI0
         chHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446811; x=1798051611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDtAbFrMJZzA9r3R31rwc21TRPejyPjaqq1b07Ct4tg=;
        b=uLiY0bUMNni4H2C5jFFau9/N3ospq2gvQvXyTgknnmqBGTh0HgPb+Blzd6/+AwSEod
         jp/vYPN3EVQ9IhD9kkkDj6jCymcbwhG7iKODm6E5PG9PG1Sb76o1hsuVfMtqkBbRLgQg
         Cs1aJM0dUT8+byo0VWGlxGw8/hqzzsgAiC1Xblpo0W2RMA1YtYfe0Yrqt8Q/G9RsHF6E
         gJjbUooMg3MLA1e3zDogedke7JtZHpYLr9n/jXeh1szrAyCEmKxEZpLhQfCiKw/DEv2N
         NdKq07aJp9taUK/ZBSE1AamGV+OWJvCgSHG2o4UHPPt8js6ritPkx66/X/zjh4o95ElG
         mwFQ==
X-Gm-Message-State: AB4q+uFhC6jfJYLOEFXzhkfxtbgnsqjF7Zuboyrmwgg5PHKp/YMGcxjw
	0SRRqCshjxopagwubq15BdOPfOdcfLV2c5m7O7EyvmGP+4TiOZShXmOEq9WPhip0xd4=
X-Gm-Gg: AZFdTZeaWppIU9ifqA5Gyu1GGep6rZ9QQCmZhbT9DwHO9qdLscTgIAseSCpffCXHGfv
	HxuS1doromw7u2S5BJMufiN7Uj6tyVZBzgoXfFuS9i7bibrwokNlGI1SgpzQA7sD7btdS4Jl6kb
	7a1zM+4zql44fl6kgEZ1KIKcpdaPF8xoNVxe/N0R8QLXB4WGpd+CdL9jeGQJcGoCBDQ2bLYlfMm
	8CtQjjqNodGQDIuu4JChH8GJEiaEhDFRM3f5hWZjPd12mX6jeARX+QpjUk/71Vjsx0WP/+gr4vA
	REl+TZ5qetvHk8ZqKCNtQNbbKViX5Z9Roy9zLejq+ORAyohheiTZuzWZ3v2ynBJ0k+nDh4XIP7F
	EKAFQaWH22ktrvut1c+c/Yv+2bSM0uCwSJLWAf9lx/J8v6ToqFFGGzQNutbEwRgjr7+nVrfQNEk
	jqQ0PSjhXEYVQfscBcL//kMtg8otiflr81w2i6YoitxkkDNMfB64eRYr3rfu0RIkCZG5UgYaiKa
	5nhhfe7i3H1AY/8TwsNSc9Ie+rZPgryfVqutQ53XaSCNYKoJqyelbZoEOpzptCNv55bk/x9ucNl
	nTTbiU9+c5SpMWsczNgUYweT/uKhY10HOSq4vTudUhSG1dTjl8S0S3tvrcNQ50Jpi+3M+1I7K1k
	pwKP136TJM9dcTjza6dftpg2INoDgV7pdAXf+7Z3qHpvd+Cs=
X-Received: by 2002:a05:600c:64c7:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd936c0edfmr56774175e9.34.1797446810948;
        Wed, 16 Dec 2026 10:46:50 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm231966415e9.15.2026.12.16.10.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:46:50 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] platform/x86: intel-hid: Report power button taps on Acer Predator Atlas 8
Date: Wed, 16 Dec 2026 18:46:33 +0000
Message-ID: <20261216184633.81278-2-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184633.81278-1-mezigore@gmail.com>
References: <20261216184633.81278-1-mezigore@gmail.com>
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

Tested on the Atlas 8 with 7.3.8 in Steam's Game Mode: three quick taps
each suspended the system and three quick taps each woke it, after
which it stayed awake; a 2.06 s hold still opened Steam's power menu,
and a 0.12 s press still suspended the system when the button was let
go. Touching the fingerprint reader in the power button without
pressing it sent no event.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Only the Atlas 8 is listed, as it is the only machine I could test.

 drivers/platform/x86/intel/hid.c | 58 +++++++++++++++++++++++++++++---
 1 file changed, 54 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index 612a5b1de..db1e8ca2c 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -175,6 +175,21 @@ static const struct dmi_system_id button_array_table[] = {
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
@@ -257,6 +272,9 @@ struct intel_hid_priv {
 	struct input_dev *array;
 	struct input_dev *switches;
 	bool wakeup_mode;
+	bool power_tap;
+	bool power_down;
+	bool power_woke;
 };
 
 #define HID_EVENT_FILTER_UUID	"eeec56b3-4442-408f-a792-4edd4d758054"
@@ -610,8 +628,22 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 		 * send notifies with the power button event code to this
 		 * device object on power button actions while suspended.
 		 */
-		if (event == 0xce)
+		if (event == 0xce) {
+			/* Its release (0xCF) is not a tap */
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
@@ -674,9 +706,24 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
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
 
@@ -785,6 +832,9 @@ static int intel_hid_probe(struct platform_device *device)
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

