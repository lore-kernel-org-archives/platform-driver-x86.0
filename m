Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702435;
	b=tBj/DCvWrmcWgu+rnRuN3UfvQy+JQiX8wEtgYQtL/NJM4mXDCHhn04KPgnSj7wtPEBVw
	 vIUTO0rFYCPpPXyKgWIlOieqsKjC5hSAdjwROX/2G57QXJy18qv9mq43mQLFyDiRgpa0v
	 6VG1c2hUV/hokZRmY63JARI9nz4ax8zHDMcGwWpkVI/1c/cFZXZ0EFW5e3eDW1ewZ78ZY
	 pRbPbOkyr5fm/eR4YEq05xXQr8EOrKAgpbQsR5NN+wx3WzUfZw9G24vYL2HzunCVlJBmi
	 RkZm/co7r4AhvEEMKjyQqh+wLKwMaJwS9WBPXqy+H0O4Es9m8GpojohdakOV/oozy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+HrAsyVtSOYl5TeU7O4eiT6kZond2THof5I3l1g0+C8=;
	b=CODeXFFHv1LEIx5LWiAT3eYjBHK8/gtuDblLFhulp3WGnsbF6O0iAUVXC+sD4RUFCqyn
	 HN+4RZGSpQ8qiPdcmb1tVB/X7q29Nx9gyyk6xdxUTKodv0SXtUyJxMOcodnQJy1Faia6S
	 T9iDCNahS3LI/mEgO7st2bHHwzBBckaucDeUIFeWXcr5lv0LnB6V40elbuxHMAeSGGPtn
	 YhBfpZPy3mNXeMl9HSb4IJzysvZuJ9z0Sy+HlKK/hPf3BUuhd+nnPymsTzaLbL/btGFqT
	 k5smbVb2krpWJTtWijHUCm0H3thjgLZIPfuF81/02l5Gmn5Y2xUCITnIdfaQ4yYLbCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9zK9IJ3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78670606A681
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 04:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78670606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9zK9IJ3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4803434c88.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 20:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702435; x=1797307235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+HrAsyVtSOYl5TeU7O4eiT6kZond2THof5I3l1g0+C8=;
        b=B9zK9IJ37VdXdK/Z+04YlKSPH1NXbssxfNYpq+fxYVQyqo8Pv8M5WBRJjnY5rRZ5rK
         VeQ2SAPRAW81pm1zUzCbvWFHBZWgbDDBJlGqDaXS42zKY8werY9uL07nT4mvX2HKsq9/
         tEEWVmJT6k+4meqy+nYaFf/ZR0e8pxRgcvsCi9IABqgeEn2Jpx3djxvl7GzoM9z0HvHG
         sTDYugOiklYEoTRJuXUL4o/0AMXqpts6ndJ1lLYjGidNsdUf8ER2dbm4qziIfbTqScBK
         fJ8u0Z08mFcMYwpYMKwq+IHUc+1FPu64du2DWmWXyQgy6oJbdkBYSPwLYW+IefGPg6fj
         QKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702435; x=1797307235;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HrAsyVtSOYl5TeU7O4eiT6kZond2THof5I3l1g0+C8=;
        b=nhZXfQXhHKpZJW82GL1Jqc1E7G+/kCFIJVIyyhvacvEAnG+bl8dlze44F6uyCYlcYA
         I89fBr9vTAtvFal9zqcveQDAlOcbuho1O5Lq0j7rYuXVoDyYEP+gAEfsydGf113xVS+t
         tU07f4AOUigbtA6xkHbdaveh0s+Akuce92LxPmBpibRMGuN95yOPZA0bR/81RYXfT9rQ
         39GWKXb/1CbgY8+9qAi+yVQkb1bK2gGUL3YIva+NKaxAOfZEfqXki/P+uap00fcafhxc
         PrTFXiSVElaUN5+i1VqXW/SjITpXrNTi/s4BBIJwt4xYA1hjOt7/k7yFfemLN8rb5LmK
         dEzg==
X-Forwarded-Encrypted: i=1; AL+hErH4T1x0JSaYh6Xf4FV/4+mxSL3st5bE1OCUYOTujVEsI27/szkK4Kin5MQ+4KJ5V1qoZJdTwz35VGZPKtYFg/dRtOYi@vger.kernel.org
X-Gm-Message-State: AB4q+uEEDx10G4ut0AxrF+TuzjIfE00zUO8zD+kPr9sjh10xMOISUloN
	2NLZiOVCBS1CHUjJkNdXy3mIF0DJgV5xxaLsQAz663G7Vqg9myxwNhPe
X-Gm-Gg: AZFdTZchRzMbFNdfTIIci/LcdtR65vJ0Fi4gvwgaD2sIs6rzAFQ+mIig03KMIGG1o2K
	w9Cd9zEDRGyxpYX1lEu9Yf1iRdrgXpAUvde4xobWYIj95ddl/RXkcEl6yvByg5LAQfbT328SFdV
	bZlbjzxuWHfvVHhIku/bsmmKleQ0JdAQ8Z3AmsqHr6w16kosy0iQuY3M4Xrttt8EgzneM2sbiJO
	geBgL70bmKBZrG47AwSIm7qkR1auD1gkqIWla48FV89bMswU635DdpVjEZYr3iyoP1CGJpscp+p
	AGZy9RC/ZxIrRdBjlNm0Z6Ak4KW+nqF0tw7ykDlsYb0KVkd4x9ArAuDi7HI+Nb91nAZPmOAA40L
	fbWtqJz0orAqp5X4HttlAjLm+bX7/NrlLsrPDXuYf3p+V57XjqIhBgfIiakd2sI2iN96bJ1E8wK
	6/wWuO7XAYu+UMvUNNxKYzKJOfTj1Pe1R+Imn5DKkE5eF5ExSETNAhnN7ADccg2N2CNHRnvpWQL
	FwWToVErhnjKbv8hy3MFjMQgGeHZif1OKtmlRQSGzAClfPh8nnEYYf1/VG7eVhhAK+Quw+9Q82G
	0bOY+gvnJ00vWN94lCiwvBAEUmPAgQsVlSxYYVHD99uNkfdYORRkq4n/p/qb8lJo0VvkF7dflYz
	OyGZ/n9w82XGsWGAgIV405DXMLV+z1Q==
X-Received: by 2002:a05:7301:fc8a:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-387521b3c56mr12596798eec.23.1796702434490;
        Mon, 07 Dec 2026 20:00:34 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:34 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
Date: Mon,  7 Dec 2026 20:00:30 -0800
Message-ID: <179667650885.19611.6286126262243327996.wujie-hpt-v6-1@gmail.com>
In-Reply-To: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO HPT has two fans and no CPU temperature reading.
I moved the hwmon layout and fan labels into a per-model configuration
so I can describe its sensors separately. Existing models keep their
current sensor layout.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 43 +++++++++++++++++++------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faadd10c52e21cc4e19d362c2c2c0aa41..2194eaa1268219e56c47d9fb1ffb7cc475b3ce39 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -94,9 +94,18 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+struct bitland_hwmon_config {
+	const struct hwmon_chip_info *chip_info;
+	const char *const *fan_labels;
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
@@ -596,12 +605,18 @@ static const struct platform_profile_ops laptop_profile_ops = {
 	.profile_set = laptop_profile_set,
 };
 
-static const char *const fan_labels[] = {
+static const char *const default_fan_labels[] = {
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
@@ -647,13 +662,15 @@ static int laptop_hwmon_read_string(struct device *dev,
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
@@ -675,6 +692,12 @@ static const struct hwmon_chip_info laptop_chip_info = {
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
@@ -944,6 +967,7 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
 static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 {
+	const struct bitland_hwmon_config *hwmon;
 	struct bitland_mifs_wmi_data *drv_data;
 	enum bitland_wmi_device_type dev_type =
 		(enum bitland_wmi_device_type)(unsigned long)context;
@@ -1015,10 +1039,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
