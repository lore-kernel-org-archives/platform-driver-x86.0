Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377027;
	b=HaL6+fD1CV51O0Op2GV8vrvumRvqNSfSLAkhMzQeJzJrYCWldjMO0zy6G0norB5WR7KT
	 TEaUiZwy+00yvfPqCWIhk1+Ey+xzGhc0Wep8p/8zwbuhNIwN2OQZwbb26zmwy4D4t3kYk
	 wvcu0vk9WkXp+bD4vU6vo+KC7HWXcWdbOjUfLTOUyXdYNdY46NhI/q5u2rg8S30aBA1a3
	 mbArRYjCX+n5dcgcZmrp4s5+w098pvpC81K1TMhijkDqhdAyIcQOd6NAzJmK8fJRYPtcD
	 4HSaRlrXZYeZhb6dJPR4g7qPvXonkaRGtxsRV+pQv00j3+I9evSSfg7zwiTFnI1cC/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=94Bj2vCqiROBvmbDjqtWHTwh13708iN2KgftrdbweOU=;
	b=4aKBYgtyw+G0swW4izbicUm8IELEKm1F4I3nZP3UI0Z2rGVX/G9VvHtLicBwn/AdZw8f
	 eL/fabm1KFxPtqWDetv1xrh0kGGAgJXxDqlSw8HryL/it8DRh4l/TC5Qbkkgq2ZUXJ5Dy
	 fehKyf33O7GeJ1ITBZJpbf6qYBD9zow57ggrIPk5f8WW8k6b8bY/iWksetLulZek/qphq
	 6d89nMeyhi2AXItrgISbZnArvAB2H3gYzodKC/PyPD1AjaXFytKUg4tosLothtBcvofNU
	 dDCQwqDqzP5+/grgn4N1i4UpseDOJlwONXvxJPAkMr6FesIJw/QS+XhLMhkYw57A/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOScHYTz;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8936606A326
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8936606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOScHYTz
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11856305e9.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377025; x=1797981825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=94Bj2vCqiROBvmbDjqtWHTwh13708iN2KgftrdbweOU=;
        b=OOScHYTzdwxF0L5eUb5aTto73dK0YQMjpAs2TLY0Rg4h9CRQo7YrHKt8wnLGDyeRnN
         b0BEGg0ab9e96PC6voGMvnXT/8niH6hE9k6yCONHL86uD+/G7+r9T4har8oeqLzmsbtI
         dyiQNep504xi4KWkZVx+8qMVm7lej+0wk/bdRMxY+c7nNYZzhIlgAw8l0JsB8vfyPAvI
         qJOXUcFeXJoiNXyaz8tNgw1rc7HyLguMtnps4499b6DFk5Yg+DwU0btbCTMlgHusSKN0
         s7CB28E/u+81nZkoKfAeCEBzjimyyrb8+SPs4A5S4V6YxlT+k4im9jBvmiicZv0adEft
         X91A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377025; x=1797981825;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94Bj2vCqiROBvmbDjqtWHTwh13708iN2KgftrdbweOU=;
        b=VVpxxUkDThy423WH6zMApPrvw6O7aSEF6coSwUWuKVKwk3JWssyGUK5UqDb9xOPXni
         gOtixi0Po+LXCB+rEcQ+SF6dLAoKWTL3+Zz3ljpxK5JYchPONlkisW8eZvcUrneq5BoI
         /Il44vDtPfjB1qQyPyJbS3rKumFY+LOEAs5/mXXyh35Yg7ioAyP5x7RJacSnrNk8GqYO
         6pviKXie7az7NxwlpCHmGveAXyIVY0dEUxUhUo+vKnLncds8sXcxwb3cz1eetle/T261
         XxokhOPswJdt3ApBzGYFQFqPCWuLVIfnZpSkq7dxmFanxHYO7SZjhb1sim+00qvk+17o
         fzfw==
X-Forwarded-Encrypted: i=1; AL+hErHtRSzXAzPtphj7S7pnN3zI1OojWxxiCHY/PFplLYWzF5kMTR9bzkuA29M4HwRpXiyVd/cEWfc3DS1ao7VS6VL+iWma@vger.kernel.org
X-Gm-Message-State: AB4q+uEh3EETOPyv0TVNlafoKhfTMmhpJBkqKDvkmqi+IFkXE8T9DOyZ
	T91FIqU3Rv1BQEkC6N5WO6RO4E04lskzHeApNlmKJ0AfQkpgza9FLOh7
X-Gm-Gg: AZFdTZeil7qctRulElxv0gAUKBJi3cSWieN2urz8pNqG3zBWCTz4WfdJtut/7Old7hm
	gV+VcOuj1QTBevXAykzkwcm+2y0lLSg7cZFd4jQw5iBIokLJzv5udw3ktlgpYY8mVXGVX7gO+l7
	F39RtGu0w+1/El2n6bdIE8TJcjbsy45Ud3UxN8beJIZAhYXOo/mzOm2/6wyNem+ZEcItVoPpoIg
	aseskAfj3VwKGtzSl+R3PlqQt8hOQ4Yg8Tgt57rdmL0hN0wmAogPGKXQdUiHAC5h73n2EAWouXU
	L7l93lqsqkBE4+meK1zPmFPRqJPkFFbPv7ya5q4W4rHqrF3MTC9BsxEPdF4amncDf4hJoUFOptP
	wG/ywvs4PhYpf7HrDnLOzVQHyUuF58CC1haE4laZfyFE8e6UHD4YjGEDbdcL4uF6hiZc6zoUClZ
	MFmxs6t5R2f0QmBY3NbHI3UgCc3JwPAb7NxkZQiKl1oQTROdM3dXJ9IBHwl3TtwcjMC15Cl00zR
	IXMDxg6Wpbiv2vmyGVpzoD9Nl/Mt0S9LVes56MTViGiXz7dKyBnbhWrSytw3gv1FhJM8xp/+TJY
	8135GwxDkmYwqa0XXEI2E3fQcb84aXc3/TubsdNVquxnnK1JRNWj8AEvyucoiPx20H4pnRQ2aIq
	OV8+4izIHzxD0JyMsSuRWge37SQ1PCIfXWy5d5jIt0F3aHg4HyX/OA6bUWkFf3yKOkYLEuleonq
	9nN3reUM2Uaq4CMy1MYaxBAXAf
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr1956975e9.25.1797377025197;
        Tue, 15 Dec 2026 15:23:45 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:44 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 1/5] platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
Date: Wed, 16 Dec 2026 00:23:37 +0100
Message-ID: <20261215232341.2420890-2-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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
Content-Transfer-Encoding: 8bit

On the Huawei MateBook 16s (CREF-XX), setting the charge thresholds to
0-100 turns off the battery protection, but the firmware keeps returning
the previous values. So user space sees charge thresholds that are not in
effect. E.g. UPower picks up the stale end threshold on startup and uses
it the next time the battery protection is enabled.

This is what the battery_reset quirk is for, but that one doesn't help
here, as the firmware silently ignores setting the thresholds to 0-0.

The values 0-99 are stored, so set these before turning off the battery
protection, and report 0-99 as 0-100. This means that 0-99 can't be used
as a limit any more, so treat it as "off", too. Also report 0-0 as 0-100,
as this is returned when the thresholds have never been set.

Thresholds that became stale before this change can't be detected. They
are reported until the battery protection is turned off again.

Fixes: 355a070b09ab ("platform/x86: huawei-wmi: Add battery charging thresholds")
Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/huawei-wmi.c | 46 +++++++++++++++++++++++++++----
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c9b8..8cf99cc4dfb4 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -50,6 +50,7 @@ struct quirk_entry {
 	bool battery_reset;
 	bool ec_micmute;
 	bool report_brightness;
+	bool battery_off_stale;
 };
 
 static struct quirk_entry *quirks;
@@ -126,6 +127,10 @@ static struct quirk_entry quirk_matebook_x = {
 	.report_brightness = true,
 };
 
+static struct quirk_entry quirk_matebook_16s = {
+	.battery_off_stale = true,
+};
+
 static const struct dmi_system_id huawei_quirks[] = {
 	{
 		.callback = dmi_matched,
@@ -145,6 +150,15 @@ static const struct dmi_system_id huawei_quirks[] = {
 		},
 		.driver_data = &quirk_matebook_x
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "Huawei MateBook 16s",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
+		},
+		.driver_data = &quirk_matebook_16s
+	},
 	{  }
 };
 
@@ -327,7 +341,7 @@ static void huawei_wmi_leds_setup(struct device *dev)
 static int huawei_wmi_battery_get(int *start, int *end)
 {
 	u8 ret[0x100];
-	int err, i;
+	int err, i, s, e;
 
 	err = huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
 	if (err)
@@ -336,12 +350,19 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	/* Find the last two non-zero values. Return status is ignored. */
 	i = ARRAY_SIZE(ret) - 1;
 	do {
-		if (start)
-			*start = ret[i-1];
-		if (end)
-			*end = ret[i];
+		s = ret[i - 1];
+		e = ret[i];
 	} while (i > 2 && !ret[i--]);
 
+	/* 0-99 means "off", see huawei_wmi_battery_set(). 0-0 means never set. */
+	if (quirks && quirks->battery_off_stale && s == 0 && (e == 99 || e == 0))
+		e = 100;
+
+	if (start)
+		*start = s;
+	if (end)
+		*end = e;
+
 	return 0;
 }
 
@@ -370,6 +391,21 @@ static int huawei_wmi_battery_set(int start, int end)
 		msleep(1000);
 	}
 
+	/*
+	 * Other models silently ignore 0-0, but store 0-99. So set 0-99 before
+	 * turning battery protection off; huawei_wmi_battery_get() reports it
+	 * as 0-100. This means that 0-99 can't be used as a limit, so it turns
+	 * battery protection off, too.
+	 */
+	if (quirks && quirks->battery_off_stale && start == 0 && end >= 99) {
+		arg.args[3] = 99;
+		err = huawei_wmi_cmd(arg.cmd, NULL, 0);
+		if (err)
+			return err;
+
+		arg.args[3] = 100;
+	}
+
 	err = huawei_wmi_cmd(arg.cmd, NULL, 0);
 
 	return err;
-- 
2.56.1

