Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443730;
	b=sTtFUOXNR0Ljr4XD/5Kk0s4DVd61B46C2V2XfkOhxua48VqD7th/K1iW0gc0K9GCyCI9
	 tL/TZokfjA15WWS/S/uBmgLDo6h2H1+4zbhoBeAlcXBq5STy/aOVMsuNnoJvSX5UggOBA
	 6HIrUnPtNJIZtvGNPRF2IHi/njrYGkHDweN3xEtDK7T4Hx4SorSiT8HVPNo6bF8MsTWl5
	 ZksDMN299L9wWAF4rvYuxqtz3vbuMFDM4q+FdhoM/PRETXwcl7WE2dt80WA7x/ubWICPz
	 tC8ibXkEwwr0KQPAMXikl8WlNOKejZS1GOtoNuG30ihgXR0Rcrcggr0droh6HdPxd9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443730;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=b+dxwvTRgw6HgRj7KxsZA2stGMblYPmo0mPeURaD6Og=;
	b=E2coL9hjmOv5Kvm5UBIuBwzIqKsxM2Mi7zbXDH/dwUsMZ/IxBazw6YA9QYl+FbYd4hwT
	 SaOTaOIb8nliZXg9SpkCOacNXGsmFDA86rZIsAu68Lj+5h6kxWpT2pzK92fW8XSDgmvC8
	 nsdkzQPTCsU8wF04J2VNCwB5FND2L7ox5rx6do2dqv8VY9KknZS7frh6AZmGANAOxcAq8
	 eyHTqDOaUy48lZqmRMsnKivmxJzz/SqY3KF4H2C2dECQ0QqUXReJsVtnIRj+WP+KN/5D7
	 xQvo+mnLKk2/PznSZAdkxSVyNkaIsJN9yTXjwomq+xtR2zWFpVXVkwsELa6cqE4KKnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=KPWG26Dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE8F606A338;
	Wed, 16 Dec 2026 17:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE8F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=KPWG26Dp
ARC-Seal: i=1; a=rsa-sha256; t=1797443672; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nWDfKn40CZPyv1I95M3fHTO/luWKyXTbC3E0LabnGCy9HSXheDh+fbOcbgtbtWZ0D60nKqLdS+8WFfXbcWebCO5YFssaObD+bJJ4Ygv7rUnFg+nblMNCRlFjO88aVgHcWmb9A7UUHDPe017d2u5pNpJ6XUUBXk0WoD4bBFCvMKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797443672; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=b+dxwvTRgw6HgRj7KxsZA2stGMblYPmo0mPeURaD6Og=; 
	b=e4uD58o6c+w7kkKMTjHrJHG5gqhkDYoSyNoObft4b3tG5p2j45FjiVosTrBgh8U0Vfu8sQWCubdeJPUV9XfhuUb231WO/Xi014kKoK5uY7cmt2mGdK6linPxqkWDBc3DK8RqpaJ4nf09qBvU5V8WEFt6fGfsz1uodlbSlQ1uDIE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=KPWG26DpKIMlNx7jpDYTNTffUZjC+Nz4JYhUtZZrLPJ+KEDxjLgR0MgUeO8j90iuD26+plCxDkPhw2h7StNLasKTldXiOdbriMPKvDkFPaL/n+OkXIXdwwF2UKf0Nny07BEPZpNQYQbgZbh3mfich5+Ku4wTL9E7rwo84L8xSfn0OyYd2PEJiEw5a/oO/9hwrVhWhSP10OY+YvVDDYvnWtsiPeDwlD/a73a7IcQRqOFjN+gb3DZWIl5+jNJ7Yl3GSNEz7teWmM6ts6zLP7phXHtTJqiEkEgE3vSmgKzgCiGRR0Zo2kBE52D2sS3lcsbba+W/X5vaq+c9+8+VR/kL+A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=b+dxwvTRgw6HgRj7KxsZA2stGMblYPmo0mPeURaD6Og=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797443670556891.2024718851548;
	Wed, 16 Dec 2026 09:54:30 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 17 Dec 2026 01:53:46 +0800
Subject: [PATCH v2 6/6] platform/x86: ideapad-laptop: Report battery
 manufacture date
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
Message-Id: <20261217-ideapad-battery-temp-v2-6-c7378a8f3574@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
In-Reply-To: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

From: Sourajyoti Basak <wiz28@protonmail.com>

The GSBI buffer also holds the date the battery was manufactured. Expose
it through the manufacture_year, manufacture_month and manufacture_day
power supply properties.

The date is packed into one 16-bit word: the day in bits 4-0, the month
in bits 8-5 and the years since 1980 in bits 15-9. Once extracted,
validate the date with rtc_valid_tm(), which is always available on
CONFIG_X86 builds. Years before 2016 are rejected.

Probe the date word independently of the temperature word and add a
separate date feature descriptor, so unsupported date properties are not
advertised.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Sourajyoti Basak: tested on Lenovo IdeaPad 3 15ALC6 (82KU). The device's
only battery is BAT0.
Rong Zhang: tested on Lenovo ThinkBook 14 G7+ ASP (21Q4). The device's
only battery is BAT1.
---
Changes in v2:
- Take over the patch.
- Probe the GSBI date word independently of the temperature word.
- Return -ENODATA if the word is missing and -EINVAL if the date is not
  plausible.
- Add manufacture date as a feature descriptor to the per-battery power
  supply extension only when supported.
- Validate dates with rtc_valid_tm() instead of open-coded checks.
- Reject years before 2016.
- Massage the commit message.
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 64 ++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 297131de403a..bc10b56b1611 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -14,6 +14,7 @@
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
+#include <linux/bits.h>
 #include <linux/bug.h>
 #include <linux/byteorder/generic.h>
 #include <linux/cleanup.h>
@@ -42,6 +43,7 @@
 #include <linux/power_supply.h>
 #include <linux/printk.h>
 #include <linux/rfkill.h>
+#include <linux/rtc.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -212,6 +214,12 @@ struct ideapad_gsbi_data {
 
 /* Word indexes in the GSBI buffer */
 #define IDEAPAD_GSBI_TEMP_INDEX 7
+#define IDEAPAD_GSBI_DATE_INDEX 8
+
+/* Manufacture date word in the GSBI buffer: day, month, year since 1980 */
+#define IDEAPAD_GSBI_DATE_YEAR GENMASK(15, 9)
+#define IDEAPAD_GSBI_DATE_MONTH GENMASK(8, 5)
+#define IDEAPAD_GSBI_DATE_DAY GENMASK(4, 0)
 
 struct ideapad_dytc_priv {
 	enum platform_profile_option current_profile;
@@ -493,6 +501,46 @@ static int eval_gsbi_word(acpi_handle handle, u8 index, unsigned int word_index,
 	return 0;
 }
 
+static int ideapad_gsbi_get_date(struct ideapad_private *priv, u8 index,
+				 int *year, int *month, int *day)
+{
+	struct rtc_time tm = {};
+	int err, y, m, d;
+	u16 word;
+
+	err = eval_gsbi_word(priv->adev->handle, index, IDEAPAD_GSBI_DATE_INDEX, &word);
+	if (err)
+		return err;
+
+	y = FIELD_GET(IDEAPAD_GSBI_DATE_YEAR, word) + 1980;
+	m = FIELD_GET(IDEAPAD_GSBI_DATE_MONTH, word);
+	d = FIELD_GET(IDEAPAD_GSBI_DATE_DAY, word);
+
+	/*
+	 * No rechargeable battery still working could be that old, and at that
+	 * time the GSBI method hasn't emerged.
+	 */
+	if (y < 2016)
+		return -EINVAL;
+
+	tm.tm_year = y - 1900;
+	tm.tm_mon = m - 1;
+	tm.tm_mday = d;
+
+	err = rtc_valid_tm(&tm);
+	if (err)
+		return err;
+
+	if (year)
+		*year = y;
+	if (month)
+		*month = m;
+	if (day)
+		*day = d;
+
+	return 0;
+}
+
 static int eval_vpcw(acpi_handle handle, unsigned long cmd, unsigned long data)
 {
 	union acpi_object in_obj[] = {
@@ -2628,6 +2676,12 @@ static int ideapad_psy_ext_get_prop(struct power_supply *psy, const struct power
 		/* Deci-kelvin with a 273 offset to deci-degrees Celsius */
 		val->intval = word - 2730;
 		return 0;
+	case POWER_SUPPLY_PROP_MANUFACTURE_YEAR:
+		return ideapad_gsbi_get_date(priv, data->index, &val->intval, NULL, NULL);
+	case POWER_SUPPLY_PROP_MANUFACTURE_MONTH:
+		return ideapad_gsbi_get_date(priv, data->index, NULL, &val->intval, NULL);
+	case POWER_SUPPLY_PROP_MANUFACTURE_DAY:
+		return ideapad_gsbi_get_date(priv, data->index, NULL, NULL, &val->intval);
 	default:
 		return -EINVAL;
 	}
@@ -2650,6 +2704,7 @@ enum ideapad_battery_ext_feat {
 	IDEAPAD_BAT_EXT_FEAT_CHARGE,
 	IDEAPAD_BAT_EXT_FEAT_RAPID,
 	IDEAPAD_BAT_EXT_FEAT_TEMP,
+	IDEAPAD_BAT_EXT_FEAT_DATE,
 
 	NR_IDEAPAD_BAT_EXT_FEATURES,
 };
@@ -2679,6 +2734,11 @@ static const struct ideapad_battery_ext_desc ideapad_battery_ext_descs[] = {
 	[IDEAPAD_BAT_EXT_FEAT_TEMP] = {
 		IDEAPAD_BAT_EXT_PROPS(POWER_SUPPLY_PROP_TEMP),
 	},
+	[IDEAPAD_BAT_EXT_FEAT_DATE] = {
+		IDEAPAD_BAT_EXT_PROPS(POWER_SUPPLY_PROP_MANUFACTURE_YEAR,
+				      POWER_SUPPLY_PROP_MANUFACTURE_MONTH,
+				      POWER_SUPPLY_PROP_MANUFACTURE_DAY),
+	},
 };
 
 static int ideapad_battery_check(struct ideapad_private *priv)
@@ -2768,6 +2828,10 @@ static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery
 		if (index != U8_MAX &&
 		    !eval_gsbi_word(priv->adev->handle, index, IDEAPAD_GSBI_TEMP_INDEX, &word))
 			__set_bit(IDEAPAD_BAT_EXT_FEAT_TEMP, battery_features);
+
+		if (index != U8_MAX &&
+		    !ideapad_gsbi_get_date(priv, index, NULL, NULL, NULL))
+			__set_bit(IDEAPAD_BAT_EXT_FEAT_DATE, battery_features);
 	}
 
 	/* None of our business. */

-- 
2.55.0

