Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545467;
	b=ettb5WXJf63wWDtb0RIlnuxzDjVxePU8P2tBil5dOkX78mfDdeEFtdvMSLuskSTZUmLW
	 OyK/HU1flx21RFjWWRWhXZB06jmfZ/d/G6kVYJvTv1w8C4Y+rWBnrE7R4l1Y8tWw9G0J4
	 GZdz8MnVS1BXBDgD197/Y0wnUUCaIWMZZo0kCUJhpyQZnV59UuqkT9PYDrviY2k6r5P+Z
	 AtmAT4PXkvC3iw8CFtZRJ744Y8eeYO6rOBEz8gtP6+xTyiEJwMfILwB49zPMa9KdQJac2
	 VKc50NK6yTwFWnWkKRCsW9hk0LAtFcdGk+tShC9IaTaIO0mYnvqUMyqMykDwsbqz3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=38LhlMd/TLym55B1vJVvkF8z8t+zSLSBn5O8MmHowVM=;
	b=UnRkgwrlSH1WDDHA8w3ICvTnZ/ewcHKJ53CYfx/BbHlMxapFaeGgRXpKU67aSA+RPhut
	 B+eBu/1dDDRJez5U6/5VD6ejiLgUD1Xnkm/lvU3wGWJI3Tr+e7VoWuRGYMVDMFOry/1cP
	 nkPsGXpZxAoCzv9DKromfpkSuUsMZ0CBOxvM6MsRWfPYBztFSYQwyN1Hu99Zm1UoMJV1f
	 +wapv3OnLkartk77svTNmrsuwRdltV3ZDK3ZxKCRC497kRuwrn7rVx44cjomMwkKX6vCh
	 pYHJZfAdpxXaOZcG7vBJ/g7jqvOLDe+NiCEb9JL1Cd8WHubnE8FJ3LpZ1vKJ6MimDSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ds1K8lQ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B6D606A335
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B6D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ds1K8lQ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso60071045e9.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 03:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545466; x=1799150266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=38LhlMd/TLym55B1vJVvkF8z8t+zSLSBn5O8MmHowVM=;
        b=0Ds1K8lQdINTIYk1DO4XvYPr6orXOFjdnF3xrg3nsZtdrMot7HNX602joGS2XV8A8h
         1SKg7IciRB4Vf2Fj5xLssdg87qGEJd4oSR6z7ZjALT/+Z9TDXUehfKf19lguGf9fYzV5
         IM210OKziVV1xh3102uvlbaPYHimi6S8iIAd69sirfLzomJTXnQqRlOFgA+ymDLibVJ/
         AhNmT4Ju8EKEMwh/RQlfRWLYnM0SY7Q5JEcykDhS2Tiu3eCQ+Gz/8kgja8tMec6tAZGh
         SZ37SfQB623XL/4zeS9kfIOOtlBBNF1kWv8X0seDUQ5lopG28tt4bfHJFjB7SVfpqGlQ
         gz2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545466; x=1799150266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=38LhlMd/TLym55B1vJVvkF8z8t+zSLSBn5O8MmHowVM=;
        b=xo3+oikq3rGkrdwzJRrVGWK7o9G2Njiq7wrPKlBzby6KG01XKgsYnH7B05A5p3l/s8
         Q5tFPXffpeF+tmemg02IJfUL+zwdYdV3fgWFZGXYSuCbHM/MFUzRNkL91Rpd5u1vqwp8
         mSOJ1CWagiN1xJSSLmI0AIHWFg+4qfFqSSUnK75l0wBYGsSuL2WOl+mgYZ5v/DlOI6KS
         wxKjXP9Z2NpZ1W8gJ7ZEy9EwiLsX0AAP17tZU1Q8gUqOzmoR1EEIPH6Bu/LfHmWMSdy5
         p7Orsc5IbJs37psUaje+ppvK9qPNDxYsYkwzY7dkq2FKUzZ2fMpGRqMdUx0OyTnBWpGt
         75Pg==
X-Gm-Message-State: AB4q+uFccYU40WdproKbuzNLlllfa+Ced8zx5ThgyJ4MiBhvkOub65NX
	yr1/UGdmOQvv12/QddtVgKc4Oh8ukUNqriw1O0YDOhRhxhyL/SdTOpdj
X-Gm-Gg: AZFdTZcNP4rjnyUcAgrKi+Os4b2fhPFTqkTFyIX/xgSTq1zSrXZ+Zx8D4sMT2Fxh+EG
	OyiMjGJnnqfZNsOZv+CO1TShMQRwrKsZQT5rA54GY9jtYamA7L2q0tMJvKzH2K0pTBKjaWMJ7yt
	abWH/DCsolySUlb05yeyhObi8RX5Vq2ZYKUzwLA2pSYkMi4I7+bApZRhh3tnotWzjftmWwDbdth
	3U5tMQaFWbGk42C0l/aoMJxeznWoMtFzBFUrkRyo3bgeB6wk2+PgiGSuf539dUrblV4FMXvSBD9
	gIAVT3BtRvtTsMeUIKirN9tdqXt8lYZJ7q+EZHH7XADTy8VLW0SMywFSMHZvn3bQIOnLG+W8JwG
	ivklFDW32xWjYWNV4oEHycIy1pvVmESi8A05v3uYS9Nzz9AZP07bTZT3XBrF6ae3NOywJt6oHEq
	Zq2b2vHwPfBmnhKem2DDOCf/+aCxrGyISuTsMLOHvZxqTwjwWRQ5PEwGq4FWVLCZ2kRUalAevLF
	ahOyj4CV0cyiH1vKMBz7CBB21ZcsbeYZDRVW6uLM2T08/S45sAFolOAhpcX0uLOtOiTIVgyK/Fo
	AhkxxaoXXKYt2YStolpplFH4NOTdPnndjP7bHEUXAci1GwPxIgaJcmhyfo6Q8hVZYeg0NvtWjhv
	TM99u+Z9gT7CyP9kTfBbp7EQRHoRQ+PSssAM=
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdcf8c07b5mr364713205e9.17.1798545465560;
        Tue, 29 Dec 2026 03:57:45 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm659512095e9.6.2026.12.29.03.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:57:45 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com
Subject: [PATCH v8] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Tue, 29 Dec 2026 12:57:23 +0100
Message-ID: <20261229115722.790952-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Yoga Book YB1-X91F/L firmware lists the headset detector as a
second I2C resource of the RT5677. This leaves the TS3A227E without
an I2C client.

Register it on I2C1 at 0x3b. Although the X91L firmware describes a
falling edge, the switch holds INT low until its interrupt register
is read. Configure GPIO 77 for the level-low IRQ its driver requests.

Match the button reference to the nominal 2.7 V microphone bias. At
2.8 V a Blukar headset produced false volume-down events. Allow one
second for the plug to seat before impedance detection, as a slowly
inserted JBL headset could otherwise be mistaken for headphones.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
Changes since v7
Drop the optional interrupt path and module preload. Specify
level-low explicitly for the existing GPIO IRQ helper. Place the
detector before the gauge so the independent actuator series can
apply in either order. The intended configuration uses built-in
Cherryview pinctrl and modular x86-android-tablets.

On an X91L the switch bound on I2C1, GPIO 77 was level-low, and
the switch identified the JBL microphone at boot. The fuel gauge
remained available. This tests the detector only. The unmodified
machine driver lacks the speaker-enable2 mapping, so the analog
card could not register. On live insertion, the chip signalled
key 1 after about 80 ms with the button untouched. A subsequent
press produced no new interrupt in the diagnostic test. The X91F
has not been tested.

Revision history (platform series)

v8: Drop v7 1/3 and the pinctrl preload per Hans. Split the headset
    and haptics submissions. Use a level-low IRQ and declarative
    actuator clients instead of the notifier.
v7: Track GPIO providers by client identity in the notifier.
    https://lore.kernel.org/r/20261224232935.572695-1-mauriziocasciano7@gmail.com/
v6: Move actuator quirks out of Input and preload Cherryview pinctrl.
    https://lore.kernel.org/r/20261224213413.404893-1-mauriziocasciano7@gmail.com/
v5: Isolate optional IRQ failures and move haptics to a separate
    Input proposal. Drop live codec and actuator node attachment.
    https://lore.kernel.org/r/20261224015911.1697193-1-mauriziocasciano7@gmail.com/
    https://lore.kernel.org/r/20261224022339.1755098-1-mauriziocasciano7@gmail.com/
v4: Set the switch reference to 2.7 V and insertion delay to 1 s.
    https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/
v3: Replace codec GPIO lookups with a software node and reprobe.
    https://lore.kernel.org/r/20260829225729.395270-1-mauriziocasciano7@gmail.com/
v2: Move actuator GPIOs to board data. The revised three-patch set
    dropped the separate GPIO provider change and optional-vbat
    dependency of the first attempt.
    https://lore.kernel.org/r/20260827181627.2427880-1-mauriziocasciano7@gmail.com/
    https://lore.kernel.org/r/cover.platform-v2.1787872237.git.mauriziocasciano7@gmail.com/
v1: Describe haptics, headset detection and codec GPIOs.
    https://lore.kernel.org/r/20260826132233.3342481-1-mauriziocasciano7@gmail.com/

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 .../platform/x86/x86-android-tablets/lenovo.c | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..8635594c30570 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -262,9 +262,38 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+static const struct property_entry lenovo_yb1_ts3a227e_props[] = {
+	/* Match the nominal 2.7 V output of RT5677 MICBIAS1. */
+	PROPERTY_ENTRY_U32("ti,micbias", 6),
+	/* Allow the plug to seat before measuring its impedance. */
+	PROPERTY_ENTRY_U32("ti,debounce-insertion-ms", 1000),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_ts3a227e_node = {
+	.properties = lenovo_yb1_ts3a227e_props,
+};
+
+/* Lenovo Yoga Book X91F/L (Windows) */
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
+		/* The jack-detection IC is described as a secondary RT5677 resource. */
+		.board_info = {
+			.type = "ts3a227e",
+			.addr = 0x3b,
+			.dev_name = "ts3a227e",
+			.swnode = &lenovo_yb1_ts3a227e_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+		.irq_data = {
+			.type = X86_ACPI_IRQ_TYPE_GPIOINT,
+			.chip = "INT33FF:00",
+			.index = 77,
+			.trigger = ACPI_LEVEL_SENSITIVE,
+			.polarity = ACPI_ACTIVE_LOW,
+			.con_id = "ts3a227e_irq",
+		},
+	}, {
 		/* BQ27542 fuel-gauge */
 		.board_info = {
 			.type = "bq27542",

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
