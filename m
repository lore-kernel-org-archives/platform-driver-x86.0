Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573077;
	b=CTaTyuh0LFmcBfg7qudAgzyWGVSRrOnBS4YzWUGdxaFbNY8erG8O0yND9K4eihqBjp8x
	 4+AYm7KxdbLnRbw1ROiYj9HX5D146WE8a0fCz+Cr2wEz7RInPrbEkHk7mKahGRfWIdyJT
	 cKy4qyYywbVVupA8YDdxEue/2TNZklNBtxuvY9Tc1KdGP0uZczh20fU3/MsI2tu1+gysW
	 jTyzsrzNZBKDwZWawHpatLWMwxjS69mKhIVyNm04LJ+x58mSzgieECN8gZdj+n1LHta74
	 COJZDuiQLRwhr5T5Mq2qo9tcHko4pBl4FkjlL0QikY/pJWIRz0ig+O5L7iVGGXva3/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7+5AOpPx/HcGIZms4xLoRN6bnZS9wj069BM39EPxXGs=;
	b=1p1bjeZEhQIv9xRrA7bYmZX5wKrDXFsTdDHixaagj5wiUxbR35MEP8Wv/VSoXI4+ngOO
	 AbGRUojTDZryP8mW/L+lWe+oj/2eU9aUEMXfTChmdc941eze1B2pFzQV0Fruso/DlXTmN
	 CsdlzjIhMd6uQ5zr8JrpViIvNXytc3Ejng3NiQ4BWFPFYOkhaD73myNMF+vOqNWWn1+qr
	 bWuLujsZnygag4N4L7559KAHVyb+qYmoAGUeo5YXs4sTITnIHwc3UINgFHjX4RZI+QXEs
	 jNpUmPsdmJ/+XisEwUl/4WBPnRj/lmuxjWWk0aaffdiRQzUfhH6G8C2WzfVqoHv0iSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CfqD7/PH";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B40606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 19:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfqD7/PH
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so7963891a12.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573075; x=1799177875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+5AOpPx/HcGIZms4xLoRN6bnZS9wj069BM39EPxXGs=;
        b=CfqD7/PH/qL0uMJc/NjNrw8ldCSHe+KoImRh8oqLRBnw+9pocaPPOPnncj76KY1cin
         AMN7pWA4gWG47FPBHZOUEU3lw0GSEPy9Z3QOItoKAqeJEPZLkeig5PYG772UYWkHjwsY
         BS2JePoeCUqk47X7hqH1zRxFVm1/N7waI2PfPVcd/1Fvfb9Mdky9XS1L3qTxclLNe/pI
         RzGn/AnTZNlDbQfe5Jp1qtoJcfYFb/vpFHLcsrdmpdQysYachuPt+SlXbIa7DaqqrmRP
         FPcKYKBd27Ed9H1VkwVKRejdX60/MDQvP4E2dk8jsfkdXYNQTFJSeIxf6W7+YxjtEBql
         1eCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573075; x=1799177875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+5AOpPx/HcGIZms4xLoRN6bnZS9wj069BM39EPxXGs=;
        b=OyQUZTcVYIfNPDSNrt5IdSvCg0gPnWE40MUYn2F3luYolCC+izncdnu23unzFwGBmX
         ytybGgRx/RhZLgWE+Nwlz9S8qlPviRYzON5A+GOQgh4ry8APcAqGP1eZh7o2AyTK5wkB
         xD/4rkcoLFvD3RbQWPIhqBkkvnzy+Kmw+Prryva87KT2IZPqsnhsazi1on8hT46PITRh
         E440Hx58Kiu1iEzwlbWWR0w3fSu6zxJIFUY3bJrzbAsbuRYPGV+nn0kOJyzY6tjuHe8Z
         5+NDpC22rdlcLjuMJqMYAXcp8YoErfAFJ1uHieFtBBh2yS/c0TPK+10XYbV7PUEQBVLr
         SqfQ==
X-Gm-Message-State: AB4q+uHiNAras+Kz6Oga2lAKx5mEHkiXcXM+5vTdGnWcprFc4WWElHfS
	RCfD4v2lHwvZm/j/bkMy9bnkrv2rdlOnlfv5QYyUBBqfIebOWepcApNNAsV+stz7Q0jOUA==
X-Gm-Gg: AZFdTZcFqzE4vZaaykBfavcLMENUNh6YpMwSGg7PormW7qfZiIxLS+Bx18VJYkhfOOP
	fYTnnM2qCdHVyRhy1rrFz/O/0jgDeL7jg4bttK8/DFtm2a+xGlPU3CB4QXYP1I8CRckXqEgFZ4l
	aEt/U5nKuQbUf9rYml0Qw+uvrGj3xxz9IJ+w/tZ66Xqwlml9ghr5+O1iMtY/6kyQKA/DSCs4QNw
	1YsEmR22/2gkIR5BwXo1ZM441oksNAlhzYX8/c0aJlllUK+kkyy9oKwzLwhnxboCPu2j9Jl4e7X
	6mm3v3V82iOafc0G+qtWS9HIsanzupRNAQ66xTgcwEpOTCkRJQG5pXQVw9StUUCQuWTEgnemzyJ
	46DiDtOrDHS63wEMSVT5+nNFaqpsUx01dWGLGauK0eOKEjfcsROhmSg+z41ZkQgh0r7J5tZhxNp
	DzVYGa95q3uLL7H/996+mDbkz2+dmea67yFUAHQkzJuARglWkRrJpG5Lb+vlmHGu84DFQBW/ptW
	G5RagkUq0ekc+4x90hBbITrzCmBfet5xqY1TlCG+SuWkG2RF+cCQfBdRipNS1mTFc5+bBv5as91
	b8rNG9hFYWRJJypoUyasRoGCrQ==
X-Received: by 2002:a05:6402:280d:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6d2fcc61975mr12390804a12.5.1798573074536;
        Tue, 29 Dec 2026 11:37:54 -0800 (PST)
Received: from aomiki ([2a0c:16c2:500:16f::38b6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf01f800ddsm8493126a12.37.2026.12.29.11.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:37:54 -0800 (PST)
From: Alexander Afanasenko <aomiki.iki@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: 7z0423arsenova@proton.me,
	Alexander Afanasenko <aomiki.iki@gmail.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v2] platform/x86: bitland-mifs-wmi: Support Full Speed Mode on TM2135
Date: Tue, 29 Dec 2026 23:36:53 +0400
Message-ID: <20261229193653.618288-1-aomiki.iki@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227224340.412940-1-aomiki.iki@gmail.com>
References: <20261227224340.412940-1-aomiki.iki@gmail.com>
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

Add a get_caps() quirk callback to detect static hardware capabilities
at probe time and a caps_required field to bitland_profile_entry to
specify the capabilities required by each profile entry.

Skip profile entries whose capability requirements are not met when
registering, reading or setting platform profiles, and when checking
for battery-specific entries.

On TM2135, evaluate GPUT and enable the Full Speed Mode capability
for values 1 and 3. Retain the existing three profiles for other
values or if evaluating GPUT fails.

On battery, the firmware silently ignores requests to enter Full
Speed Mode while reporting success. Extend the existing AC power
check to max-power to reject such requests.

Add a battery-specific max-power entry for TM2309, which supports
this mode on battery, preserving its existing battery behavior.

Link: https://lore.kernel.org/all/OT2JfRLDi6yHShYvywRZoFBYdW-TUgdKqKtahRM5b0cZxNo6eGZHnO5dKf4oYFaEtZhEsqU-Q-2OFe0D-qToJMVUrS5_d2aa2Q5LD50ISIc=@proton.me/
Link: https://lore.kernel.org/all/20260930015058.3076905-1-uselessfire@gmail.com/
Signed-off-by: Alexander Afanasenko <aomiki.iki@gmail.com>
---

Changes in v2:
- Remove the separate TM2135 max-power quirks and profile table.
- Add a capability mask to record hardware capabilities at probe time.
- Extend the existing AC power check to max-power.
- Add a battery-specific max-power entry for TM2309 to preserve
  its existing behavior.

v1: https://lore.kernel.org/r/20261227224340.412940-1-aomiki.iki@gmail.com

Built against pdx86/for-next with W=1 without compiler warnings.

Tested on the same hardware as v1.

Codex assisted with implementation design, review and testing.

 drivers/platform/x86/bitland-mifs-wmi.c | 65 +++++++++++++++++++++----
 1 file changed, 55 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faadd..7a25f9cfc4ae 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -85,6 +85,8 @@ enum bitland_mifs_power_profile {
 	WMI_PP_FULL_SPEED	= 3,
 };
 
+#define BITLAND_CAP_FULL_SPEED BIT(0)
+
 struct bitland_mifs_wmi_data;
 
 struct bitland_profile_entry {
@@ -92,12 +94,15 @@ struct bitland_profile_entry {
 	u8 wmi_val;
 	bool no_set;
 	bool battery;	/* Set in place of the AC entry while on battery */
+	unsigned long caps_required;
 };
 
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
 
+	unsigned long (*get_caps)(void);
+
 	bool return_code_at_end;
 	bool skip_ac_type_check;
 };
@@ -127,16 +132,34 @@ static const struct bitland_mifs_quirks tm2107_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static unsigned long tm2135_get_caps(void)
+{
+	unsigned long caps = 0;
+	unsigned long long gput;
+	acpi_status status;
+
+	/* Firmware exposes Full Speed Mode only for GPUT values 1 and 3. */
+	status = acpi_evaluate_integer(NULL, "\\GPUT", NULL, &gput);
+
+	if (ACPI_SUCCESS(status) && (gput == 1 || gput == 3))
+		caps |= BITLAND_CAP_FULL_SPEED;
+
+	return caps;
+}
+
 static const struct bitland_profile_entry tm2135_profile_entries[] = {
 	{ PLATFORM_PROFILE_LOW_POWER,		0x02 },
 	{ PLATFORM_PROFILE_BALANCED,		0x01 },
 	{ PLATFORM_PROFILE_PERFORMANCE,		0x03 },
+	{ PLATFORM_PROFILE_MAX_POWER,		0x04,
+		.caps_required = BITLAND_CAP_FULL_SPEED },
 };
 
 static const struct bitland_mifs_quirks tm2135_quirks = {
 	.profile_entries = tm2135_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
 	.skip_ac_type_check = true,
+	.get_caps = tm2135_get_caps,
 };
 
 /* Xiaomi Redmi Book Pro 16 2024 (TM2309) */
@@ -147,6 +170,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 	{ PLATFORM_PROFILE_PERFORMANCE, 3 },
 	{ PLATFORM_PROFILE_PERFORMANCE, 3, .battery = true },
 	{ PLATFORM_PROFILE_MAX_POWER, 4 },
+	{ PLATFORM_PROFILE_MAX_POWER, 4, .battery = true },
 };
 
 static const struct bitland_mifs_quirks tm2309_quirks = {
@@ -301,6 +325,7 @@ struct bitland_mifs_wmi_data {
 	struct device *hwmon_dev;
 	struct device *pp_dev;
 	const struct bitland_mifs_quirks *quirks;
+	unsigned long caps;	/* Static hardware capabilities detected at probe */
 	enum platform_profile_option saved_profile;
 	bool profile_saved;
 };
@@ -379,8 +404,13 @@ static int laptop_profile_get(struct device *dev,
 		return ret;
 
 	for (i = 0; i < quirks->num_profile_entries; i++) {
-		if (quirks->profile_entries[i].wmi_val == result.data[0]) {
-			*profile = quirks->profile_entries[i].profile;
+		const struct bitland_profile_entry *e = &quirks->profile_entries[i];
+
+		if (e->caps_required & ~data->caps)
+			continue;
+
+		if (e->wmi_val == result.data[0]) {
+			*profile = e->profile;
 			return 0;
 		}
 	}
@@ -420,7 +450,9 @@ static int bitland_pp_check_capability(struct bitland_mifs_wmi_data *data)
 
 static const struct bitland_profile_entry *
 bitland_profile_set_entry(const struct bitland_mifs_quirks *quirks,
-			  enum platform_profile_option profile, bool on_battery)
+			  enum platform_profile_option profile,
+			  bool on_battery,
+			  unsigned long caps)
 {
 	const struct bitland_profile_entry *entry = NULL;
 	size_t i;
@@ -428,7 +460,7 @@ bitland_profile_set_entry(const struct bitland_mifs_quirks *quirks,
 	for (i = 0; i < quirks->num_profile_entries; i++) {
 		const struct bitland_profile_entry *e = &quirks->profile_entries[i];
 
-		if (e->profile != profile || e->no_set)
+		if (e->profile != profile || e->no_set || e->caps_required & ~caps)
 			continue;
 
 		if (e->battery && on_battery)
@@ -452,13 +484,14 @@ static int bitland_profile_set(struct bitland_mifs_wmi_data *data,
 	const struct bitland_profile_entry *entry;
 	int ret;
 
-	entry = bitland_profile_set_entry(data->quirks, profile, on_battery);
+	entry = bitland_profile_set_entry(data->quirks, profile, on_battery, data->caps);
 	if (!entry)
 		return -EOPNOTSUPP;
 
 	if (!entry->battery &&
 	    (profile == PLATFORM_PROFILE_PERFORMANCE ||
-	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE)) {
+	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE ||
+	     profile == PLATFORM_PROFILE_MAX_POWER)) {
 		ret = bitland_pp_check_capability(data);
 		if (ret)
 			return ret;
@@ -510,11 +543,15 @@ static void bitland_ac_notifier_unregister(void *data)
 	unregister_acpi_notifier(data);
 }
 
-static bool bitland_has_battery_entries(const struct bitland_mifs_quirks *quirks)
+static bool bitland_has_battery_entries(const struct bitland_mifs_quirks *quirks,
+					unsigned long caps)
 {
 	size_t i;
 
 	for (i = 0; i < quirks->num_profile_entries; i++) {
+		if (quirks->profile_entries[i].caps_required & ~caps)
+			continue;
+
 		if (quirks->profile_entries[i].battery)
 			return true;
 	}
@@ -529,8 +566,13 @@ static int platform_profile_probe(void *drvdata, unsigned long *choices)
 	size_t i;
 
 	for (i = 0; i < quirks->num_profile_entries; i++) {
-		if (!quirks->profile_entries[i].no_set)
-			set_bit(quirks->profile_entries[i].profile, choices);
+		const struct bitland_profile_entry *e = &quirks->profile_entries[i];
+
+		if (e->caps_required & ~data->caps)
+			continue;
+
+		if (!e->no_set)
+			set_bit(e->profile, choices);
 	}
 
 	return 0;
@@ -995,13 +1037,16 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 		return input_register_device(drv_data->input_dev);
 	}
 
+	if (drv_data->quirks->get_caps)
+		drv_data->caps = drv_data->quirks->get_caps();
+
 	/* Register platform profile */
 	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
 							  &laptop_profile_ops);
 	if (IS_ERR(drv_data->pp_dev))
 		return PTR_ERR(drv_data->pp_dev);
 
-	if (bitland_has_battery_entries(drv_data->quirks)) {
+	if (bitland_has_battery_entries(drv_data->quirks, drv_data->caps)) {
 		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
 		ret = register_acpi_notifier(&drv_data->ac_notifier);
 		if (ret)

base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
-- 
2.98.0

