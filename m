Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184231;
	b=XxR6QJRlaNOEV09uh41wOWePxyXGDfpZKsgkIlmdNNJieBrrePiLkgM1uWXZ0ylbkez7
	 1rCj8PGP4dX7g8pYMQfcmS2D+yf57gIVEm+p0X2zFYg8FHiaMlReDs/c7Ow5Ox8pFHemE
	 RrzytNoK1dlVnTQYq8TYHqJCbHjawu0cC9fg3ilypOEZ4T3uhC4b2keTuebBUS/sbxb24
	 /tYtccmK+21Fr0Mixco+uW5efxFXPpBzSp9W2sXNo0Q2JXcb87FtHv8/C9HSWExilT0GK
	 /doomPQx4/rSfE4REKXPzT3ciZfA59hXocyRHBRkZEdKPVYGV5QF+/X9ASA9JpeZv4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184231;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mi/cpDrzgGSFn+G/AGYTjLQp8PIUFwnjXhtR31XNRak=;
	b=pVpzW/gcCt/8kbLII1x+RlJ0QZ5Ec0FwACR8j5yPQ0Pa1OVS6LZ6+SYc6Te623eP0dFM
	 3lg7dcVwGT9ZnBfMQGFMYt7EJabDxLA+ylahUrxOEvu/DIA9SHIldiBfkmYR1Tz04R2iw
	 IT8/cW0FqVZHyPWUaovungbHSczIC/AQBBi8o1flSjcbhLxsJJwQPRlrlXgVq3gMLO8rg
	 9eWasoTGxMyR23YjCDnDrV44hmedgIHZ5zqiJJntQwt2SwVmxktZSon8nZMf2ZQGZuDdE
	 ZbLJ/zHiV2zG+XQDu67bedUzo4zmHKc/XBkWDeihkTR6owTsbh/x7f9QJmbkPcy4lCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H7/RY8cF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583C0606A334;
	Sun, 13 Dec 2026 17:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7/RY8cF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184230;
	b=0668Q6KpImKj6fHQDLM+E8QNhrC+2iWURa2bdK/uNkOJIkoSzjoYBa2GRuTJVgbNxvzv
	 bAdmebsYrGIvTC3xEYKwi301kPfkxRM3/1/NjnzleKDDalnUlwKchLDOp4Z1iYA4sNF0f
	 gTe6wzxK6SRpVK4gD248zgS+H6TYM9Kl7Kh+HOfFFiiHfiqtgfdH360w0wigocYqxQtaW
	 UPbAhtGjwThEw53AKSm7UgXMi524l/MxZ7MYg/X8o3Zl/GvfzKdDJj9f+n8qZtwbW1Rr4
	 iECtmmDW0stn9aL7yH3ddjeWqII3g0LL94ExcLX52UJb2gFX6mkJPkEb2PbnV9OqcVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184230;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mi/cpDrzgGSFn+G/AGYTjLQp8PIUFwnjXhtR31XNRak=;
	b=D0JLosTS+smsVTgv5ih8ijdw0wPTpKSUHiqLBrZHT9y4hgP1u+c9ORIfwfJXI8kL+4eu
	 t2/RqUJe6HltbotQZOFTo7xqw2qPsTxOS3l72HHcWEB5X+yKasrkSFOvSLUjFCcLMW9Gx
	 bCKlpO/yfj+OyiXwAtXsugskq4Klz6WlP6ZXvtCoT+mE/uGlJn0D60lLDfqvF3DLSZzSE
	 f+TCMnoC2vfGoIovTCgJ9IqNrACW2NRSCv4RtVCk6bChhVro8KPHXYytcfcnrrazr4JUQ
	 SKr15FfnArN3TiBT/Yvvvd3NIILyz49mudTCwgBHe91ArOj6/uy3FgQt7Lvx9VdO/7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 319ED1F01563;
	Sun, 13 Dec 2026 17:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184230;
	bh=Mi/cpDrzgGSFn+G/AGYTjLQp8PIUFwnjXhtR31XNRak=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H7/RY8cFBa1LS4Mv+XJpYW8c3uIXCgD0+nPJuWugWUv/WZvkvhySApmyajzrlpUq2
	 7MJ4vIAFYhfQMai/IZkPigqb67U27NQd3VRerjVI5etfD0FI99v/9Pa0X/3r0zn6sR
	 nOa1OxLxqfew/ipCVH2V99EbrCdR9tXSSbQXxWMEtVl9qRFgMMGP7cU9SbqzeAbw6O
	 gVfx38OSOJGgA+DllIWLiTOshMH9MnOJ2QK50rHTSFKbqf62S1scR6tGhKFXV2F7to
	 qV6sR0w8bxwwfhdypZDOSKmM/l11CBgCKKXDYFMJAKJ6ciGX9UyiWWLdzhAHXaNWAx
	 aBslqBxxpccFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF7E653617;
	Sun, 13 Dec 2026 17:50:29 +0000 (UTC)
From: Sourajyoti Basak via B4 Relay <devnull+wiz28.protonmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:20:25 +0530
Subject: [PATCH 2/2] platform/x86: ideapad-laptop: Add battery manufacture
 date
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
Message-Id: <20261213-ideapad-battery-temp-v1-2-af629d1e50ba@protonmail.com>
References: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
In-Reply-To: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sourajyoti Basak <wiz28@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3401;
 i=wiz28@protonmail.com; h=from:subject:message-id;
 bh=vnOnQFmyaUeUx6KEjXDVevtC2ffXzxshmqz5SI4v5cw=;
 b=owEBbQKS/ZANAwAKAVFIHiywO/RaAcsmYgBrHtrkrKLbrY/z20Bdx1JxLOtJbYnRWZ+JFVKC/
 mSa4/e0lK+JAjMEAAEKAB0WIQQgHAwNVCJBw6uKChlRSB4ssDv0WgUCax7a5AAKCRBRSB4ssDv0
 Wr5JEACL2+RdWKLIB1m+oXnRhTy9ylz8dBiLQa3BbLuNx7k8AuxGzFMciY9I4WmknvnCtAOBKee
 +d6/ysSTylNU/fthbSSsdt57atpnAjYKFiy7R5NTPm1hUQJzqxyhPNIuGmWSqMZ7Et6/ufeTQst
 S64XNytCIg3SZmGNKALEex63oZMa+QfIF2kQaeuwHesYHjU0I/DVQjN+Vo16dtm1qfQUH6+5IrR
 JkTVUTzkyxVdx/yeZWFeqICNYnyHy7kwzbzEBFyHuLkljYhad3ZRIRufwvNr3PEymNMBdGGr+Q/
 o2tOS0hoBqQeSSh1aV5EtvDQv9aGLQoyKQt8zaS1Y4rKXWecIIA38Qrah7sXHb1iEwd0pPPCuLR
 B7JIZY6ljFVqosXsFP7kYhGdJnxOO/7TkfVuNs0F9C9R++r1znChbP5pcsJT4Och53esVJGS9wa
 XxkyHZ8OzbRRcbGP3ZycZM5oRV/rq1zferxL2aDW8oHf564QoUT8Z+Ajl/42wO5gjlHgGFMjeyN
 krmkNS27xUpYqXAKblOdU1QHhL9//ich9160JMvb401GMdkeViOxgZ9f7LLL9jJ9xW009xyAriR
 7DdrHhBsApQ4sXyIZIhRmW54w4hd9Apmtae6HmHMCGkty3adFnk3+m5B6w2CDzYJkA0OqqAag9Z
 y3odKMzjGZPdF3A==
X-Developer-Key: i=wiz28@protonmail.com; a=openpgp;
 fpr=201C0C0D542241C3AB8A0A1951481E2CB03BF45A
X-Endpoint-Received: by B4 Relay for wiz28@protonmail.com/default with
 auth_id=1862
X-Original-From: Sourajyoti Basak <wiz28@protonmail.com>
Reply-To: wiz28@protonmail.com
Content-Transfer-Encoding: 7bit

From: Sourajyoti Basak <wiz28@protonmail.com>

The GSBI buffer also holds the date the battery was manufactured. Expose
it through the manufacture_year, manufacture_month and manufacture_day
power supply properties.

The date is packed into one 16-bit word: the day in bits 4-0, the month
in bits 8-5 and the years since 1980 in bits 15-9. The firmware of the
machine below decodes it the same way in its WQAD method. Return -ENODATA
if the word does not hold a plausible date.

Tested on a Lenovo IdeaPad 3 15ALC6 (82KU) running the pdx86 for-next
branch: the battery reported 2021-12-13, and the module could be removed
and loaded again without warnings.

An AI assistant (Claude) helped write and review this code. I reviewed
it and tested it on the hardware.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 99e74fded..0f6ea4c1f 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -12,6 +12,7 @@
 #include <linux/backlight.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/bits.h>
 #include <linux/bug.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
@@ -57,6 +58,12 @@
 /* Offset of the temperature word in the GSBI buffer */
 #define IDEAPAD_GSBI_TEMP_OFFSET 0x0e
 
+/* Manufacture date word in the GSBI buffer: day, month, year since 1980 */
+#define IDEAPAD_GSBI_DATE_OFFSET 0x10
+#define IDEAPAD_GSBI_DATE_YEAR GENMASK(15, 9)
+#define IDEAPAD_GSBI_DATE_MONTH GENMASK(8, 5)
+#define IDEAPAD_GSBI_DATE_DAY GENMASK(4, 0)
+
 enum {
 	CFG_CAP_BT_BIT       = 16,
 	CFG_CAP_3G_BIT       = 17,
@@ -2660,6 +2667,9 @@ static int ideapad_battery_check(struct ideapad_private *priv)
 
 static const enum power_supply_property ideapad_power_supply_gsbi_props[] = {
 	POWER_SUPPLY_PROP_TEMP,
+	POWER_SUPPLY_PROP_MANUFACTURE_YEAR,
+	POWER_SUPPLY_PROP_MANUFACTURE_MONTH,
+	POWER_SUPPLY_PROP_MANUFACTURE_DAY,
 };
 
 static int ideapad_gsbi_get_property(struct power_supply *psy,
@@ -2669,6 +2679,7 @@ static int ideapad_gsbi_get_property(struct power_supply *psy,
 				     union power_supply_propval *val)
 {
 	struct ideapad_private *priv = ext_data;
+	unsigned int year, month, day;
 	u16 word;
 	int err;
 
@@ -2682,6 +2693,29 @@ static int ideapad_gsbi_get_property(struct power_supply *psy,
 		/* Deci-kelvin with a 273 offset to deci-degrees Celsius */
 		val->intval = word - 2730;
 		return 0;
+
+	case POWER_SUPPLY_PROP_MANUFACTURE_YEAR:
+	case POWER_SUPPLY_PROP_MANUFACTURE_MONTH:
+	case POWER_SUPPLY_PROP_MANUFACTURE_DAY:
+		err = eval_gsbi_word(priv->adev->handle,
+				     IDEAPAD_GSBI_DATE_OFFSET, &word);
+		if (err)
+			return err;
+
+		year = FIELD_GET(IDEAPAD_GSBI_DATE_YEAR, word) + 1980;
+		month = FIELD_GET(IDEAPAD_GSBI_DATE_MONTH, word);
+		day = FIELD_GET(IDEAPAD_GSBI_DATE_DAY, word);
+
+		if (month < 1 || month > 12 || day < 1)
+			return -ENODATA;
+
+		if (psp == POWER_SUPPLY_PROP_MANUFACTURE_YEAR)
+			val->intval = year;
+		else if (psp == POWER_SUPPLY_PROP_MANUFACTURE_MONTH)
+			val->intval = month;
+		else
+			val->intval = day;
+		return 0;
 	default:
 		return -EINVAL;
 	}

-- 
2.56.1


