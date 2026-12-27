Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411445;
	b=MZSaA7oJJdcoK+mkncMsqA/efI5l5FkhESTJwk1fVzSoPKsmmPbG+HNMb58WQPcOa1b8
	 kKb0Z7ukNdTbPfLbhwk48KzHA+Nb1gEEFz30U2lfjZewAjzTl1FIqWbRp1ep/iVCvn5pb
	 JyjuB+GEr7chmcGe3Axp6uSQ8genvOTuKhys9we6o2k4xyPAc8EA6Z1CmgkzdN4AE1Dys
	 72zaEyN2hVKOjj4FspxDpIT59EtAoDUg3MnI17DfjWXRN1w8CQnX/s/LodiGY6Znv6Bzp
	 wXx18jNi88VTuHXL9g8YizHkJ7dFheOzSMCWiqOClktPSX2tfJjRqz+US3hr8PwN8pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g3dii6GKlnCXbQVwiSeOwBfiKXTZvWL/IVz22C2wV6Y=;
	b=NIfFMXRktDFA4O7r4oKxZNiQpyme5N08Txy3uypiaEjcyhgtKd96+D2sFpk9JrCqPWvz
	 IgPN7J9vot/BOfWOu/7VbF8YyJed0mpww6odfnNKFS8RpY5WYcV29TiO65eZ7Ph2/pAXo
	 QHZWEemj1z5ZpGx/axCDUL3nBa81RoVRJ31970YA26/R3P+qCfv22HrNCM3rRfO1xbFG9
	 9TLeDC2+7tU9bNSRk1QceBHCYLNQM7g7pK7bXnRUzCXJbhtWHKCFooFtrFhI5FKziln98
	 4AiQxiiNFHkedcLfQi+ryflTGgmEZFbGfSqOYJ762yinE7+mHrjFMpzmyDoPNqNAzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UX7yjOVL;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C05606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 22:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UX7yjOVL
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c646b924so645258966b.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 14:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411443; x=1799016243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3dii6GKlnCXbQVwiSeOwBfiKXTZvWL/IVz22C2wV6Y=;
        b=UX7yjOVLFCYYUfpsDNGGXh6kstdmiF7PmzERyMDHOcwgHKDpMniUQ9mVTJ92/g2qvS
         Y3vOsay84Cg1yyZzlD6u7UISMeyGobZy1ZJ2SBl/gwPaoiin7gHhvAF9rEW1Zw8+m4HV
         rykBhf3VzrlUO1Jl3aJ19AijekKMPIqAaPEPtgFecD8CKQRpBFaFF4LdfikFXxRUBUAV
         diuCPh1R+8WV9OzKgy0ZTL9uxkDtClGd0RlZ4CX6KcoEHj6B79Vfw7cEgrqommPx1NiO
         8s8GSlz4L0/GNGur9KtPifJcWYpk3iMZ9lVXeqNw6M+P+3lXEgJlYrrxX3r/6Usbj9//
         F9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411443; x=1799016243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3dii6GKlnCXbQVwiSeOwBfiKXTZvWL/IVz22C2wV6Y=;
        b=BUSuiPUMZ/wozLFzHTAfD4JUbXLR5HMxURmt0RDYauXy7ExMZZUY0RjmGNJ3wnvPWs
         tmSwoq0vgOudM4TG+3T5AMZlqCwE20sw0EKp1x6yKYPzDbfLlk6GKWaXq2P15RNrhuGN
         lVYqSts14yRBqjYb+AHa+geGCgBpnLgDZQnk+tZhJZBZQOqiEtk2Nu78Vuch2rY8ZWgb
         5dUMJ0bdaqjUC+oS8KsfEsBT6/GhoaOH4X2P/wQJNfmK92vHZ4fVgVZiS90HOhXdKLzq
         NSORwlFY4pBRReTetv4Kgd1bJD2Kz3gUCC8d35jFrvIycRp8MLGKVzeHgzFPMYyQLu8/
         KY5w==
X-Gm-Message-State: AB4q+uGbUmxdbmMfL6WaNE4H7eDCxNA8amzY/NRCn6zQSDe65ehrNRL+
	6DjtJh3W0bUpKxbSWHOvj7bbNfaepIsDVYZU45nWrDM7VYFSpbi2r5a/kO/sTz9gl8ZI6Q==
X-Gm-Gg: AZFdTZfueSsQGFEhbQvkNmVwrFIiVsYuntIVb5E4wE2cmYX12CrCYUb6IIKcYyDE8Ts
	i+UyB0aJueo02jdXwibxLK/QytJ4HXdFtvlDs8hNIe95DVj2g/9MWBsvWF2XiEO6QU1KZIKKfzE
	tqzyWGrn4FJTbCS8QrUbSMdN9cfjUPl+/uQ+uohxaJzxChaGzvU8wpEeZPF7p2S6Agcs+TBagzh
	U/fHvgaDH9OBvaF+f/1AlxAJAt2yCnbOHl5f7oh84DKX+sbWtWJ/GHgEPiBilIHRi2HpWKAbHR+
	vLVtFrij7OdlGpGC19TPW4jD9U8hBsVlE1GsB+v5QPeUQZhS3tFoYm+xT1DrwnXvVZPrIrH+Bge
	crvbRFny+jQ5ehop2ysZmAK4RFqS1NiURPsx34oSZEv/caslY2KOwYczIiemQu5rd9WokjdcDHP
	1Lt76yPIx59V9xV1nRQB7rlBTPceDHJSVp7HAYWQxlCe46qZq+9EuIb8ybW0wUZ5bRoX5bVbgqs
	4Mlq6IAj6b+cgYFHi/W9eltObsitWtSPlDvHCeeagpu/7toFaP2dep8A+W4SEY96AUNCfrpCHOW
	Z+r2YCLhGHCXSg/a0Gjg/iB3dng=
X-Received: by 2002:a17:906:c141:b0:c52:55ed:709f with SMTP id a640c23a62f3a-c59ea5fd546mr1041437966b.5.1798411443267;
        Sun, 27 Dec 2026 14:44:03 -0800 (PST)
Received: from aomiki ([2a0c:16c2:500:16f::38b6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm739958366b.10.2026.12.27.14.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:44:02 -0800 (PST)
From: Alexander Afanasenko <aomiki.iki@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: 7z0423arsenova@proton.me,
	Alexander Afanasenko <aomiki.iki@gmail.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH] platform/x86: bitland-mifs-wmi: Support Full Speed Mode on TM2135
Date: Mon, 28 Dec 2026 02:43:39 +0400
Message-ID: <20261227224340.412940-1-aomiki.iki@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Commit 003dccb94a84 ("platform/x86: bitland-mifs-wmi: Add Redmi G
2022 (TM2135) quirk") introduced a three-profile mapping for TM2135.

However, some variants of this board support a fourth profile, called
Full Speed Mode in the BIOS. Selecting this profile using Fn+K causes
reading platform_profile to fail with -EINVAL, as the firmware returns
an unmapped SystemPerMode value of 0x04.

Inspection of the ACPI tables on my Redmi G Pro 2022 Intel edition
(BIOS RMGAD6T0P1313) shows that the firmware distinguishes between
hardware variants using the GPUT ACPI object.

Both the Fn+K handler (_Q0D) and the WMI method (WMAA) implement
Full Speed Mode for GPUT values 1 and 3 when the firmware reports an
AC adapter rated at least 330 W. My laptop has GPUT=3 and comes with
a 330 W AC adapter.

Read GPUT at probe time and select a four-profile mapping for these
variants. Retain the existing three-profile mapping for other GPUT values
or if evaluating GPUT fails.

On battery, the firmware silently ignores requests to enter Full
Speed Mode while reporting success. Mark max-power as ac_only on
TM2135 to reject such requests. Applying this restriction to
max-power unconditionally would also affect the Xiaomi Redmi Book
Pro 16 2024 (TM2309).

Signed-off-by: Alexander Afanasenko <aomiki.iki@gmail.com>
---

The driver object was built against pdx86/for-next with W=1
without compiler warnings.

Runtime testing was performed on Linux 7.3.11 (with minor compatibility adjustments):

- Fn+K cycles through all four profiles.
- Selecting Full Speed generates WMI event 0x16 with value 0x04.
- All four profiles can be selected and read back through sysfs.
- Selecting max-power on battery or USB-C returns -EOPNOTSUPP.
- nvtop shows dGPU power limit changing on different profiles.

Codex (Astra GPT-6.3) helped a lot with analyzing ACPI tables,
understanding the codebase, its history and conventions,
brainstorming ideas and drafting the commit message.

I made the implementation decisions and tested everything manually
on my laptop.

 drivers/platform/x86/bitland-mifs-wmi.c | 31 ++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faadd..ba7845b73926 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -92,6 +92,7 @@ struct bitland_profile_entry {
 	u8 wmi_val;
 	bool no_set;
 	bool battery;	/* Set in place of the AC entry while on battery */
+	bool ac_only;
 };
 
 struct bitland_mifs_quirks {
@@ -139,6 +140,30 @@ static const struct bitland_mifs_quirks tm2135_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static bool tm2135_has_max_power(void)
+{
+	unsigned long long gput;
+	acpi_status status;
+
+	/* Firmware exposes Full Speed Mode only for GPUT values 1 and 3. */
+	status = acpi_evaluate_integer(NULL, "\\GPUT", NULL, &gput);
+
+	return ACPI_SUCCESS(status) && (gput == 1 || gput == 3);
+}
+
+static const struct bitland_profile_entry tm2135_max_power_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,		0x02 },
+	{ PLATFORM_PROFILE_BALANCED,		0x01 },
+	{ PLATFORM_PROFILE_PERFORMANCE,		0x03 },
+	{ PLATFORM_PROFILE_MAX_POWER,		0x04, .ac_only = true },
+};
+
+static const struct bitland_mifs_quirks tm2135_max_power_quirks = {
+	.profile_entries = tm2135_max_power_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(tm2135_max_power_profile_entries),
+	.skip_ac_type_check = true,
+};
+
 /* Xiaomi Redmi Book Pro 16 2024 (TM2309) */
 static const struct bitland_profile_entry tm2309_profile_entries[] = {
 	{ PLATFORM_PROFILE_LOW_POWER, 2 },
@@ -458,7 +483,8 @@ static int bitland_profile_set(struct bitland_mifs_wmi_data *data,
 
 	if (!entry->battery &&
 	    (profile == PLATFORM_PROFILE_PERFORMANCE ||
-	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE)) {
+	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE ||
+	     entry->ac_only)) {
 		ret = bitland_pp_check_capability(data);
 		if (ret)
 			return ret;
@@ -976,6 +1002,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	if (dmi_id)
 		drv_data->quirks = dmi_id->driver_data;
 
+	if (drv_data->quirks == &tm2135_quirks && tm2135_has_max_power())
+		drv_data->quirks = &tm2135_max_power_quirks;
+
 	if (dev_type == BITLAND_WMI_EVENT) {
 		/* Register input device for hotkeys */
 		drv_data->input_dev = devm_input_allocate_device(&wdev->dev);

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0

