Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184076;
	b=QTsLYVFf96OAzfidweR4doyENo2fk55QNbnCti+lEEfIJA/ENtu8uU5mkoyDzspUZDso
	 zutRU2hFvgLRojZG/HM7OwBHMPsCv0OzH5O01/a2vSWs401nHLZr0B2VXevNAIEZvsdjR
	 0SA06XtdEfONIsraOFh8RVfr8MeCJUN9dBYdF8/kiTStsTUblVanzFFzX/hqxQB5DYyWS
	 lRg04vjLzqWFZ+XHG3LLftCJ6M4FJ3XOpZuHzZ1eyc5ZPXlGNoBOnBOOBqf5dnnEumSmJ
	 gcNZaJqKxGI1opd2OSnNjMa8FbZHH7pNrPGWOamPc5sPB+3oR2tg5QlahG5/XaWuYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pfyaKZjFtWNMA+ftiRQFrsIT8P7QxLe1MMjitDhttCA=;
	b=RzwliHEXxNU1wIava9Ng85U6ZtgMmZfbsOrdFUSfbNM5uyzXnHaHDRetgwc81AWkkmZH
	 7rXQXnSbcurdWlg9eLRcZayeESse3dMnBqHOlj6OxYeRgLgUikNm5oMtVuruY5/oir7PZ
	 mKRnoh7kV9mmmUuY8N3NfxOy++HiBgW+316etAIL5evMjNcYqmeK9rBQXkwSSzj97i78y
	 pLFyl3BRCZJtvYG1js9HzT4h5QmZYVu+uoGuj/41hajMJyudEeXByGZCl9T2UON0tISgc
	 KaHResmB0j4AZevjdjbeCwnlLu73OTD85zl0ica4UO7DFH3Gj5ogZDNV3/8Eqms1XsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEfSDxwf;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFDE606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 04:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tEfSDxwf
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so880261eec.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 20:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184075; x=1796788875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfyaKZjFtWNMA+ftiRQFrsIT8P7QxLe1MMjitDhttCA=;
        b=tEfSDxwfFFQSStP0uR9HOcOLyfsHd4JQoJ6s0aWWkBDfoCRC27NrEvwunuuBxa30bZ
         8yeMl6sdhHkVjAav++LV0AyXfkzG8L+MxAPRUAgZQc8032dPrMe0FszXymkVrS8H/KtK
         iT7jIAYmXFktDkcHvaxAFV0EUt6jAx4vE2R9vm8x5MqJpfkQGZcaKkJ1L5qi0pF9lgxG
         rzfJrh3Ij05Uz4gsd8Uzm705Xw0PSMrij/4PflCPuMwQUX7s2g7K3l0ULWVvkZ/YfEzK
         5NaQrTKy8+hWki3eZsDHaU4Cw8MyG4FFx8tvWPTGmK8T6LdvwWY1TiIVdiCzAyILsrew
         Fhxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184075; x=1796788875;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfyaKZjFtWNMA+ftiRQFrsIT8P7QxLe1MMjitDhttCA=;
        b=a89jduU+pILznWFwApL1b4qc/CSH4kii17oOY0sK0y7pYlgNVw9wumhz+P2ZLSBS/H
         lz7eIuRpUnyEgN+iRfxNfgvuGIpx8D87gceTJSXmU+1yZREyx5zs9iqMoSoyDe3wsvTW
         nsvED1TfAWe8GesBQVQKfPuHhfLnJ8YkArRoe0EiROyM2doofqgMNq70CcQVaPd5cf+D
         xSAuvPinEDSMHoGpg51KxhCtKk3/yJcNwEhWSZG/OtJ4gsgqXEZioqRHiIGdp/fNODWI
         gwOOUvEjD+KraJY0SHlWhh54D8FS2gXpuMw5wTSen105hpnx5PvkgwBGNaj10nJ5D8Dy
         gQgA==
X-Forwarded-Encrypted: i=1; AL+hErFDiHvc+ir+vJ+nnupoJ+pRFke4gBEz8YVYRhu2yZA80r9EGjVn74ZbOmZFhQLK9Sy8xR2SLiYTWHSYeYIAhGr9JzJV@vger.kernel.org
X-Gm-Message-State: APuU4Z9IWdwaeBqrxaRHIpZLFwQ9UhcrxgRQfiVN1mxdWzvam74KpH9F
	J5A3G18tcbc2noOlAmz3VHpOMy5rw0xxyhQ6Po4v+HbTj5dR1kHKJKsu
X-Gm-Gg: AZFdTZd85vADsmO+dyPhXkSH8Ua5SYLSCs0ohNSmmjwCgoUHIJ8D2ElTEbQIMN0QIdW
	4dTX0KZEHzqXocwkatLTKFw1b6Qz6v+sPDoBAxbxcw7YJY42dGDMwgx8Y5362KEpADR9icvVoMB
	Pouj5VcVlPZp1ABLqiIsEoRmcds9y8GYBWf8cAr+qSQiyNYpxpuonxxRXJIvW9JpFLX7v39ZdAj
	gLDxD8iWyzNs8ZWoCBpcb2e7jOCo5l2QcBZGqTzu3TDfUi/DDpzMZQ5dIpH/wrsIGdVjuZY6LdF
	sfUh+o4Oo1PFa6XNaoIkbjw3lzhin1au2LNgjWKrhO4zqQyslnuTuJoPLyqyZ5A2IZyu3ysNI73
	951GvddC4A8jf8CyBMkxmizfSYcqbC2zu2YyMl1EBftq5fE/UFHtmzGAD27fWVmnAZ/HHhk7lCO
	nuO92R+crPPuhIUQAnYjXtASfvbmNPCrh3sWjLox+lw9sQB48sD8X7ZsJ6ePg919ttdbvj4TNuU
	o3gImUs/68/iqbXb11vwriBR/dDIEa6YKl9sKhoZObs9XjWvYIrOe35ziKVEM8cMXHegamZ65Oy
	WycFKTFkT8w8m7SGuC9BkLgsl79QXpRwbGImppDZU1U/UgOPJTAi/s3+0IZRDJ55LrRdw9S6NxF
	bb/D22p7j
X-Received: by 2002:a05:7301:dd86:b0:351:2958:1740 with SMTP id 5a478bee46e88-3856fb641famr38207120eec.37.1796184075360;
        Tue, 01 Dec 2026 20:01:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm140112726eec.10.2026.12.01.20.01.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:01:15 -0800 (PST)
Message-ID: <e6e0fe1e-4375-4857-89bd-6527b55fab5b@gmail.com>
Date: Tue, 1 Dec 2026 20:01:13 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v4 1/4] platform/x86: bitland-mifs-wmi: Allow per-model hwmon
 configuration
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Language: en-US
In-Reply-To: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The WUJIE15 PRO HPT has two fans and no CPU temperature reading.
Move the hwmon chip info and fan labels into a per-model configuration
so its sensor layout can be added separately. Keep the current layout
as the default.

No functional change intended.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 43 +++++++++++++++++++------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 7bad8942249d43bd378d7adf8da26261fd684df7..04125c602f3bde13426fa463415cdafe0b0d07fe 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -94,9 +94,18 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+struct bitland_hwmon_config {
+	const struct hwmon_chip_info *chip_info;
+	const char * const *fan_labels;
+	size_t num_fans;
+};
+
+static const struct bitland_hwmon_config default_hwmon_config;
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
@@ -552,12 +561,18 @@ static const struct platform_profile_ops laptop_profile_ops = {
 	.profile_set = laptop_profile_set,
 };
 
-static const char *const fan_labels[] = {
+static const char * const default_fan_labels[] = {
 	"CPU", /* 0 */
 	"GPU", /* 1 */
 	"SYS", /* 2 */
 };
 
+static const struct bitland_hwmon_config *
+bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
+{
+	return data->quirks->hwmon ?: &default_hwmon_config;
+}
+
 static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			     u32 attr, int channel, long *val)
 {
@@ -603,13 +618,15 @@ static int laptop_hwmon_read_string(struct device *dev,
 				    enum hwmon_sensor_types type, u32 attr,
 				    int channel, const char **str)
 {
-	if (type == hwmon_fan && attr == hwmon_fan_label) {
-		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
-			*str = fan_labels[channel];
-			return 0;
-		}
-	}
-	return -EINVAL;
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
+
+	if (type != hwmon_fan || attr != hwmon_fan_label ||
+	    channel < 0 || channel >= config->num_fans)
+		return -EINVAL;
+
+	*str = config->fan_labels[channel];
+	return 0;
 }
 
 static const struct hwmon_channel_info *laptop_hwmon_info[] = {
@@ -631,6 +648,12 @@ static const struct hwmon_chip_info laptop_chip_info = {
 	.info = laptop_hwmon_info,
 };
 
+static const struct bitland_hwmon_config default_hwmon_config = {
+	.chip_info = &laptop_chip_info,
+	.fan_labels = default_fan_labels,
+	.num_fans = ARRAY_SIZE(default_fan_labels),
+};
+
 static int laptop_kbd_led_set(struct led_classdev *led_cdev,
 			      enum led_brightness value)
 {
@@ -900,6 +923,7 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
 static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 {
+	const struct bitland_hwmon_config *hwmon;
 	struct bitland_mifs_wmi_data *drv_data;
 	enum bitland_wmi_device_type dev_type =
 		(enum bitland_wmi_device_type)(unsigned long)context;
@@ -971,10 +995,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	}
 
 	/* Register hwmon */
+	hwmon = bitland_hwmon_config(drv_data);
 	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
 								   "bitland_mifs",
 								   drv_data,
-								   &laptop_chip_info,
+								   hwmon->chip_info,
 								   NULL);
 	if (IS_ERR(drv_data->hwmon_dev))
 		return PTR_ERR(drv_data->hwmon_dev);
