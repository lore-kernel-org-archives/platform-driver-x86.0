Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090087;
	b=OMUcb0T/hCokb6N9c0IQNqOYlavmkoo8srODgk3E5ep9+StYIER53YK2Ho4am/BhCdju
	 QZU8HsrpB4Prh5lE/yo5ju3CK5j6zpxa+uwbEA2VZlEO5OOiM59OYe3X3vuWWDCSzXlXF
	 WAXUfaMP6Ok15sUdBvpzBJSfZQIY19YxUbq8JJmNOB6mSjcmx0odN3LnVZ8SY5EDzvw0d
	 q2E0HOFJ5lxwE0RKxvWXf9krVH5+NaYP01O+b1gSxzVWLKw2AMC/iMOVl/54tY1eGXKCW
	 EscrOfzjO5TSl+3l9U9vsqDMUl1KlC1V8UPeNxCSdQ1M2m2KrX4/tCTj26XNAKMwdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CtDEcq6biesaoQcxaf60kKmjU/xqRDlEGdLZyOWPwLs=;
	b=G+yltCFsmQADynJXRof/Y3MaqpTA5q7WOGBxsOBJ+ua7LdmFiPfX8NYYufEWQNyRhGkl
	 kzF6JFcyPA/kinRJmrxqVhUIqj7UlnwjKrtAWiaAQNUJG45BjC1hVxmZ8bvrDiUdnQnmP
	 cNBypp9z8oUzw5KIuNlYhS7eAyHkHQWxQjSmqoASc1+P3RCNKvcE7LZg6wA6FDiE92XmA
	 46WkbaQvAV5hy5bOo0z0E2quQfinJS9O/ET6UJvxHctTs19Gm7lo9TDA+Zl+7Y+J4/SpM
	 +dr0uM/xsOQRCo38B0iQe2BG6lGsZXtQytrjOaLBEnNjGFjtnhaoeeJ3saO13RDuiZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgRFdfjb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE38E606A682
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 15:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE38E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgRFdfjb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so3263045e9.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 07:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090085; x=1797694885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtDEcq6biesaoQcxaf60kKmjU/xqRDlEGdLZyOWPwLs=;
        b=MgRFdfjbYBJz3rP/mn0uQBMBS+4VUTYpbgYr4HOch8yCjUDKQqPWOsr+7ZR2R7u2lt
         RsGRaMHEf1CcJROnTp4dyMG5M3UaIr6jIQ/M+R6wdklkfulAYnNmC1XP9CDufPzQ5USv
         wJ0zPGu9xu2mh5uV0RXzEyyVsni1t2KUk4MWlTraH6gNQ0D4EY2DCOsZl/Qsot0jLSvS
         kzKv5sdJM7yr7pUWwLuBLvmRPtkyqqwDvR61qEj/s/6KpRfWbSw/cIzacPD+9J8DgbmC
         J8SJt2zrBZaijY4z/FhylPJVtkGTiUmMzm+sb9zlPb+FPxRHwkUI5o8famDIC5oGlWHT
         AuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090085; x=1797694885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CtDEcq6biesaoQcxaf60kKmjU/xqRDlEGdLZyOWPwLs=;
        b=CoTzDNViqtKHsKx/37zDsi2GnBMdoFJEl4lsKrlFxOinzDbtPvA3rM1uH9DjGiSN/v
         bSMtU//S3fwQwk2K/Q499rvLHdNKpmD4YeQboq3ytBhmhFl6eIjqbYeT56NgkD5nsx45
         TJgLbR1A2+C0FnuBeE7sMYQpF0u7h8KI9llCoklJi44aJEqYNi+hUeph4gP7MK4V3+MR
         TCGTbAgGcWPT28rlRqh5Ef0pxmSgKTotR/9Aq45FmdKoVMMlbAdYhFQrADpGXcHwBibK
         HvrzEMMmpQyARF6Awv6A0t1z8wCRbe7lkVPF6Y2F1nTjvY5SP9wb9Ul8PIivrHhyL9FO
         kCDw==
X-Forwarded-Encrypted: i=1; AL+hErFMUSacSlIVUHm1RPIb5YUw8bRq6u1y8vQdvsaVV11iMMMyYhMZ0sCCcIHrFy3I8U/AArjTFDHxIIF8EHewgWPgdJOa@vger.kernel.org
X-Gm-Message-State: APuU4Z/kw44DOqvVvHPfaQl366NJL/K//AhCjYMsUbzAnfbHqZOJm6g0
	Gh0fdLLzKBYC4DtkxHv5ajf+KtathXZzDC34kWVUu01+633kl22ri4YN
X-Gm-Gg: AZFdTZdh4S6N2v3wMPraaLGM7Q335Qv2ya8O2LXwRta6Mz805pa66LTBzzC3MSwv+F3
	dB3D2YFolTi2Tsod7BcvUtxNtVgzxnl9bdAQDk7KYUohyBr+3qdsaolzqFNAcTHirJ0Sbd+O7qq
	zgOX67hQ7cEPOGPRvrldNgt57U+wsd8cYLaJ8u5O4oeU5RoSsTprXmGcqL7O5IhSAoEXnNbCKF1
	buf4cKER8tyaACI5lZ0ujOILnEi+a1y0An1snuHB3b2AYJE/kF7znRBP0P56eMzXAral1pT5zrr
	6OA8yjZ50bHG0TzUE90S3pbyHe9zZgfQog3qa2FKkhBYFMyAYs5O557+mUmkhiBZwPi5mfTOjWb
	Vqy1DwlAPNVLq6zOf/93TfqzTE5DwVpEx1BMIw6NmlGQETQfcFEH+zw8Y4iJTNdHsErvMnpNEzo
	QfFvEtMGHbJ3rY9H0nlX/HJUhYIDWXVgAl2Je15LAqPLPkPTfip2XHqH0oBDY02OswKerChtd5i
	ROea4Znap82/PKKQbvQ1pGYbWGn2Pm5iY+nI04qUCbGny4OwG7ROXnwF09OPXoNzc2bvwGogRwB
	QnZZEP+QucNZEYOg6VB37/PdhIQmgbyuBhNnZk0Wx5nf8088UMMMOT+P2G3RaTUr6tz3pswiHGA
	W147tRHoHtT6XltAJ/OyIB5dCuDgv3/1MYdgOuKUT0AkinFHdy9a5v2qLJQl7sDEYyi3TCtX1Pd
	0=
X-Received: by 2002:a05:600c:4453:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bc34d2ef71mr36782375e9.13.1797090085317;
        Sat, 12 Dec 2026 07:41:25 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm170466585e9.1.2026.12.12.07.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Sat, 12 Dec 2026 16:41:24 +0100
Subject: [PATCH v2 2/2] platform/x86: lenovo-wmi-other: Expose fan sensors
 without Fan Test Data
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-fix-lenovo-wmi-other-ro-fans-v2-2-99106e414897@gmail.com>
References: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
In-Reply-To: <20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090082; l=7788;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=iOH57hj3OBR4I4cZL5Yv69P7n/F7jPz19GqmalWxwMM=;
 b=f0ECcClh3mzoE6PaLf3r64VlCWoiIRiixKIS8TkJlm+mmAmQGfuoaDTUN/f6MRFjvPx0Cto0O
 izbbcvZBMXcB7cnjRDm0bjzG3Maj+B6bVWni93PuA04//58HUTTD9gZ
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

Currently lwmi_om_hwmon_add() hides every fan channel that lacks
min_rpm/max_rpm from LENOVO_FAN_TEST_DATA unless expose_all_fans=1 is
passed. This avoids exposing dummy or broken fan channels when Fan Test
Data is missing or incomplete, but it also hides working read-only fan
RPM telemetry on laptops where LENOVO_FAN_TEST_DATA is unavailable.

On Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), LENOVO_CAPABILITY_DATA_00
advertises fan RPM attributes 0x04030001 and 0x04030002 with capability
0x07 (VALID|GET|SET), and GetFeatureValue() returns live RPM values.
However, capdata00 does not advertise Fan Test (0x04050000), the
LENOVO_FAN_TEST_DATA GUID is absent, and SetFeatureValue() for those
attributes is a no-op returning 0. As a result, fan monitoring is
hidden by default and the driver logs:

  fan reporting/tuning is unsupported on this device

Track whether a non-NULL Fan Test Data list (cd_fan_list) was delivered.
When it is present, keep hiding channels absent from it so dummy fans
stay hidden. When cd_fan_list is NULL and expose_all_fans is not set,
probe readable channels via GetFeatureValue():
- If the probe fails (WMI/ACPI error or LWMI_FAN_RPM_INVALID), hide the
  channel as before.
- If the probe succeeds, clear LWMI_SUPP_SET and expose the channel
  read-only (fanX_input and fanX_div only). Clearing LWMI_SUPP_SET
  keeps relax_fan_constraint=1 alone from exposing an unverified or
  stubbed fanX_target without expose_all_fans=1.

The GetFeatureValue() probe cannot distinguish a firmware returning 0 as
a stub from a stopped fan, so this relies on capdata00 GET capability
when Fan Test Data is unavailable.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
 Documentation/wmi/devices/lenovo-wmi-other.rst |  5 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 64 ++++++++++++++++++++++----
 2 files changed, 60 insertions(+), 9 deletions(-)

diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
index 011054d64..d39bfae3d 100644
--- a/Documentation/wmi/devices/lenovo-wmi-other.rst
+++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
@@ -46,6 +46,11 @@ The following HWMON attributes are implemented:
  - fanX_input: current RPM
  - fanX_target: target RPM (tunable, 0=auto)
 
+When LENOVO_FAN_TEST_DATA is unavailable or provides no usable data,
+readable fan channels are exposed read-only (fanX_div and fanX_input)
+by default; fanX_target remains hidden unless both expose_all_fans and
+relax_fan_constraint are set.
+
 Due to the internal RPM divisor, the current/target RPMs are rounded down to
 its nearest multiple. The divisor itself is not necessary to be a power of two.
 
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 612b13e16..108b8a955 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -203,6 +203,7 @@ struct lwmi_om_priv {
 	struct {
 		bool capdata00_collected : 1;
 		bool capdata_fan_collected : 1;
+		bool has_fan_test_data : 1;
 	} fan_flags;
 
 	enum power_supply_charge_behaviour charge_behaviour;
@@ -212,19 +213,25 @@ struct lwmi_om_priv {
 };
 
 /*
- * Visibility of fan channels:
+ * Visibility of fan channels (assuming required GET/SET capability bits):
  *
- * +-------------------+---------+------------------+-----------------------+------------+
- * |                   | default | +expose_all_fans | +relax_fan_constraint | +both      |
- * +-------------------+---------+------------------+-----------------------+------------+
- * | canonical         | RW      | RW               | RW+relaxed            | RW+relaxed |
- * +-------------------+---------+------------------+-----------------------+------------+
- * | -capdata_fan[idx] | N       | RO               | N                     | RW+relaxed |
- * +-------------------+---------+------------------+-----------------------+------------+
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * |                         | default | +expose_all_fans | +relax_fan_constraint | +both      |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | canonical               | RW      | RW               | RW+relaxed            | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | -capdata_fan            | RO      | RO               | RO                    | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
+ * | -capdata_fan[idx] / err | N       | RO               | N                     | RW+relaxed |
+ * +-------------------------+---------+------------------+-----------------------+------------+
  *
  * Note:
  * 1. LWMI_ATTR_ID_FAN_RPM[idx].supported is always checked before exposing a channel.
- * 2. -capdata_fan implies -capdata_fan[idx].
+ * 2. When no usable Fan Test Data list is delivered, readable channels that pass a
+ *    GetFeatureValue() probe are exposed read-only by default (LWMI_SUPP_SET cleared).
+ * 3. When a Fan Test Data list is delivered, channels absent from it are treated as
+ *    dummy fans and hidden unless expose_all_fans is set.
+ * 4. expose_all_fans bypasses the GetFeatureValue() probe.
  */
 static bool expose_all_fans;
 module_param(expose_all_fans, bool, 0444);
@@ -491,6 +498,36 @@ static const struct hwmon_chip_info lwmi_om_hwmon_chip_info = {
 	.info = lwmi_om_hwmon_info,
 };
 
+/**
+ * lwmi_om_fan_probe_ro() - Probe a fan channel for read-only reporting
+ * @priv: Driver private data
+ * @channel: Fan channel index (0-based)
+ *
+ * Verify that reading @channel via GetFeatureValue() succeeds before exposing
+ * it read-only when Fan Test Data is unavailable.
+ *
+ * Return: true if the channel can be exposed read-only, false otherwise.
+ */
+static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
+{
+	u32 rpm;
+	int err;
+
+	if (!(priv->fan_info[channel].supported & LWMI_SUPP_GET))
+		return false;
+
+	err = lwmi_om_fan_get_set(priv, channel, &rpm, false);
+	if (err) {
+		dev_dbg(&priv->wdev->dev, "fan%d read probe failed: %d\n",
+			LWMI_FAN_ID(channel), err);
+		return false;
+	}
+
+	dev_dbg(&priv->wdev->dev, "fan%d read probe succeeded (%u RPM), exposing read-only\n",
+		LWMI_FAN_ID(channel), rpm);
+	return true;
+}
+
 /**
  * lwmi_om_hwmon_add() - Register HWMON device if all info is collected
  * @priv: Driver private data
@@ -524,6 +561,12 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 
 		if (!expose_all_fans &&
 		    (priv->fan_info[i].min_rpm < 0 || priv->fan_info[i].max_rpm < 0)) {
+			if (!priv->fan_flags.has_fan_test_data &&
+			    lwmi_om_fan_probe_ro(priv, i)) {
+				priv->fan_info[i].supported &= ~LWMI_SUPP_SET;
+				continue;
+			}
+
 			dev_dbg(&priv->wdev->dev, "missing RPM constraint for fan%d, hiding\n",
 				LWMI_FAN_ID(i));
 			priv->fan_info[i].supported = 0;
@@ -595,6 +638,7 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv *priv)
 
 	priv->fan_flags.capdata00_collected = false;
 	priv->fan_flags.capdata_fan_collected = false;
+	priv->fan_flags.has_fan_test_data = false;
 }
 
 /**
@@ -633,6 +677,8 @@ static void lwmi_om_fan_info_collect_cd_fan(struct device *dev, struct cd_list *
 	if (!cd_fan_list)
 		goto out;
 
+	priv->fan_flags.has_fan_test_data = true;
+
 	for (i = 0; i < LWMI_FAN_NR; i++) {
 		err = lwmi_cd_fan_get_data(cd_fan_list, LWMI_FAN_ID(i), &capdata_fan);
 		if (err)

-- 
2.56.1

