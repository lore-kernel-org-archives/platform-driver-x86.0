Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090086;
	b=EhlV0tVbVz1dR74FP1BbXgMKYSXPX8u97fCHXPGyjpXGE81Ylb5Buz5FYewnVCFLiE9f
	 Qv6lpHr/YyFjCAzBxPTxETiif3Wy9LA2DyfhA1Zfn/5S002R4KMUxkUGs08KgFLmzDY1a
	 apfkTOYLpgAo1DGN7Rb4fHoQftpAW2L+5i6LZU69y49Mr4ablUgfe1n7W4sL/VLM95ctu
	 ZLLtK2yt0dIES1nhJilx7+EuN2zDFDPMAshXCAsufC+hiQI+8Dnz6bsqM8XiGh1WPOc5z
	 lnNt5oZB0tuoEF+HN31r+7sovN8RMyXoWa5zUAi0JZ0bAchJNJgWmMO2+M7jgV4YdNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
	b=XCprbWbDuaYc9120T9nz395tktn9nxlVfsvko93EPYdb4IBy65K2RcudM7hzQeVxDSgA
	 D23QsFuQ2tCJbttSc1Jp6dfLdg7CD9Ue9JexdHyNuxuVcL1fxEGpD3nLK67hXaz3hSYi1
	 99cfaD4lzBs+APZ+XZ13TmKMYgHu6l3NsIcqTmcQpkafoSg9DwwFK9hDFxQSdXRSew4WN
	 3cqEJNSvdypD7I3fcCV9gOi0XsLcdUBGe49M2RRk0ef8l5jRuhWngxIHYP4hVP5pqZQdO
	 VKMBKvDD6p2a8bAhdoJ4Wy6QQ/PPhz5zWJzGtG630KtMs3s2I7gK9FUdQggUYuyl9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDs+bLYW;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B05606A330
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 15:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDs+bLYW
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso1961755e9.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 07:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090084; x=1797694884; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
        b=vDs+bLYWc5dUvJ6bki2APunlkyCDQy0XAH0BKQ6lBG1DdVYRtYPBg/yF6sHF//t/q9
         DI23LdVND2uJR5AeBxPwsp1jPH8HGFt40wWz4Ml64oXeorWpu7+OfRgwaSpV2PKCRFAX
         cbSEowOgW6g9yq++fMTWjiOMCfgtkNpBsc5mCdKxOKcpUciFjUhOQZRZLf3tSfVve5Hh
         jpKCBwMykVe2JFQWG0v3oKS2+0oYhbudoD1H/BBO3aNOouE6Fai0eQgyoMR4pz4V8Hl2
         0S8dSFwj/FKg5MJlM2b/ebF1qhzJxN/CKdt91T+lFQhvXKtlAkjwggKwD3WxLItHTkX4
         4DDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090084; x=1797694884;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4GvEf3cjvx7IXGJ1ywXfd4iYRY1y7V+5z1ddc2E2tM=;
        b=WtSWwjhOmyeKHUNOpCu5HyClk/QFc22nsFOCnxyEM4z9QBcoifhv4JLpz+SkDLx+W6
         M5dOUNw7K8XHbTp6tWK1CzC+Jw+JS4enHGWm29j4Y62eWPB+2dk4TSmhvo+fff+UIVQ4
         0Ic9Ko+EeUzU5EXL8U+AJ4isXc8oQchjZXwAp+Oz51+Az8oNG8glxae6LBS5u0hoLV4Y
         IdBmecwSfCJPn4ZhoA7D3yBOB4idggnZZlzq3wzu30eqi4sJeFlwGk1j/UkMg437rAlr
         lz7jkcKL+4PBSHPEF8dTk4GDfAYRwW0RIbRjZa01C7N28yLjYaIZ4CeSPCYXIQ/qgJob
         VhSQ==
X-Forwarded-Encrypted: i=1; AL+hErHYE99TIaEG+3BLhQqp12Qwnr+PE+QqJmFNQjf4d+Qmn48EXOiFQcJZWVHIlVuUz/npGBc4UKlCemN8x4zzqE+zpCVC@vger.kernel.org
X-Gm-Message-State: APuU4Z+64jzZyXBGf5+R1g1Vh3w79twwuIp9n4XXloD8n2GSGJkyWihM
	PFSc6P1SkzlpIXoNiTeKxTQtY+HMdMBj3F/OR0fxSlbOIaFYXzaIY6js
X-Gm-Gg: AZFdTZdErM6m7xDT+Uyi888T9MEAk0FmVfovCoO2JoqX3C/OOgzt7V5kVZgUzTceGC0
	+DXXCTK5Njk3xH5WlQLbatI5yFEXNElEY0clG9+U3kp7cFhj+Gf5Ma4B/zyFk2MHHTz4ky6KqEy
	MZR8q9wzwlpA+VdszoMF0y/OI6Nkp1aYzH7YRQzRvibkOCi80t4gXL0lmBl2MGlC3krAPjyzwte
	VqAXmc8M6PKeHY2VdFoA628hHycG4/MFiVUQesUe0AN3dpd5+GPZ1Qk2cRRV6sgtvSOBbGPnt4s
	q/9lvp/lyA2N2sd2sv2bCtz/AC7EJa4CkA6s8qgZiLUux/cSir5H5qjola2wdTNYbWE8RfiTJ0O
	gbnJIE/YvUEdUFu0GvvXajkM09jYAmJ62WxYWzJpLHTMqymQGjwUt+m4AQ4RFt5/FcC4w6t36x2
	9crjTWHFZVlDSbJvMfcb3Zdz8G5Da1QopsKHMUh+HJB668RgDvy4ENeky3ofjM1I0KSCg9icXv7
	HaQkeXd1ChIZmuVKc4J8RINjg70t4HWbLabGItl6Zqt7WYhPO0nt4nFLXFdYwkQzvkcho4eUk9V
	Fyhu7dbSGNZU1WfJWSP8avoo75Grcf5qvr8CMl/9hMGOUbz09crSTmDjk9L5I6dWAIASozHCkNa
	tVyyd6AHvKHiFw2z9lrYD437a8LDlXRlUAXbCCzZ4GkdJKEYByKJC8nyV/2QriNLRiNmURPZFXz
	8=
X-Received: by 2002:a05:600c:3e0e:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bc3477cb23mr38883725e9.0.1797090084476;
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
Received: from [192.168.31.84] ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm170466585e9.1.2026.12.12.07.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:24 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Date: Sat, 12 Dec 2026 16:41:23 +0100
Subject: [PATCH v2 1/2] platform/x86: lenovo-wmi-other: Return -EIO on
 invalid fan RPM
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
Message-Id: <20261212-fix-lenovo-wmi-other-ro-fans-v2-1-99106e414897@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797090082; l=1375;
 i=karpenkovladyslav227@gmail.com; h=from:subject:message-id;
 bh=PpJ79z3p9msUTrGsJIrxjAh+YYbJBWVrYmmnvyc3Tmc=;
 b=3LUo6PdqH+K7AqFwkmyCSYW8IvZYpVXG/A0ybXkFK57udipM7G/6GHu65EKjx+SDU5c1ngADn
 B14xpMaK6gOBM/pBWY1jpltA/W1i2/Td6rUX5jm7zAyqAoU//BSbBl/
X-Developer-Key: i=karpenkovladyslav227@gmail.com; a=ed25519;
 pk=w7IGqmD9QlFJxWxRLOSj23do9QEIuVMCQHSHtzenNJI=

Some Lenovo firmware returns U32_MAX (0xffffffff) from GetFeatureValue()
to signal an unavailable or invalid fan RPM reading. Currently
lwmi_om_fan_get_set() passes that value straight through, so fanX_input
reports 4294967295 RPM instead of failing.

Define LWMI_FAN_RPM_INVALID (U32_MAX) and return -EIO from
lwmi_om_fan_get_set() when a fan RPM read returns it. This rejects
invalid readings both at runtime and during probe-time checks.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
 drivers/platform/x86/lenovo/wmi-other.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..612b13e16 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -96,6 +96,7 @@ enum lwmi_feature_id_psu {
 #define LWMI_FAN_ID(x) ((x) + LWMI_FAN_ID_BASE)
 
 #define LWMI_FAN_DIV 100
+#define LWMI_FAN_RPM_INVALID U32_MAX
 
 #define LWMI_CHARGE_BEHAVIOR_DISCHARGE	0x00
 #define LWMI_CHARGE_BEHAVIOR_AUTO	0x01
@@ -279,6 +280,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 		return err;
 
 	if (!set) {
+		if (retval == LWMI_FAN_RPM_INVALID)
+			return -EIO;
 		*val = retval;
 		return 0;
 	}

-- 
2.56.1

