Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184197;
	b=YGr0FKK2ka3ZtojJ49d0+rtjJwnVQF0VujAyyZLwZt4pQxN9iDStRH39st+pCip+ePuS
	 cH/yTBeinAL3lLHewcpB2zSL7r7cdFN0XtbIBF+/RuvlzcAVdQe4f0Qw/wu/X0LYe2CSc
	 0TCGbHMwHdTefPoDjEWKqafWdZJKibLbOqysaMPgrqhsAXl/Lp3hU5nVf8+JT7U0qNGtd
	 MtG4wSSO9eDAV6BRYxDjQLZygu6PZgaOtzNT2ABGMk8s58Y2UrMWo4wXRCB3RkKxVDGYZ
	 adkEGnxoGrR+NIoWTcZ7aKqUVrEK8/800BFcNs3JnH0UedhFnB+bozKoeBurHqbWExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oR+xUQ1E0MNirpaPpw+UmtvMUdfcbdwT8rKCS7hunl8=;
	b=bwSzzfp29EvU0xFvpvYIl4lJB1bPs03N7RYoCLLhPcv2rAiP2IkFOAGnGUROfKRcEzLm
	 mWlMWgxks5cOenWKlKDLhAc7CuYdwVZfMz0vL2QPPC0zUKPM0UTpK0EPCbICMiDRhqGSb
	 4o35U4dEYY8O7yg5roqumlTOmXTGbcsYsZDq3jgx6YhVZ/u4k4G+kuM/pENGRyPPncbi4
	 xHTrZ+vBvgAtgXsXTtIkTaP98bx3gDumwewm2+/n5YPJGgoyVLNlz1gTu2U+00y7xJBvK
	 Y38E9SwR3qVR464Z3MN+n4nEI6N78hzgRhNnsvHZu1NoCzBvMtncgfro3HuRcXa/wkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKhuyaC0;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFF8606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 04:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKhuyaC0
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so20499691c88.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 20:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184196; x=1796788996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR+xUQ1E0MNirpaPpw+UmtvMUdfcbdwT8rKCS7hunl8=;
        b=KKhuyaC0dNvcUUm0uFYvRgo2SwwOKR+HW1HQrfSivMg7ydKMnT/wwDWa2tgX15wNbg
         VJg5+GpNlz8Qi7BBBpYPLo/W8lagiEyuH8RazSp8fS0FjKSVcKqDuDpxCu4NGx05Kqbk
         AJuY/wPssPwbax9jfIVegN59rI9oxwoiA9sVny/RRefCfwdEo/Ns+J3Ij3E7WjkRQwbV
         1Ia0khQDI0mVhrXbk1/ensxlXUUp4w5QdUMFgyPb9NTpUYqi2XINXeyPWPJohZYd8wxE
         UV3/NnEcrpGFr0gp7GqKV1jecC2Vb8oNXGA2gGGPCx1glyt1TRajxTHKTj+zKyAD6HeP
         c99w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184196; x=1796788996;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR+xUQ1E0MNirpaPpw+UmtvMUdfcbdwT8rKCS7hunl8=;
        b=HgJiaUsdre8R/7z/54Xy5sCNcuKdJoZJYSvqetLJgW4vis5y5vqE2dZW5ilJfjR1vL
         uaCzt1G7Notd5joNEAoLRfM5pXJR94S7Eru2ZoOsJGVLOzH7FuYAFSgjCccA1+vDyPGZ
         yT6Hp2i3sNsoOdpT503cB7+LiBMPbHPSrF/34JBTn51xYm3MjzzW9DvSPw2uT7i/Ha7s
         zRTcrLkhuiu62SyY24o1M7GZ7cxiYI2AGXgz6LsDrJRXO4h1h+rFC4iANMnwZAXKx/4I
         /s/tj4OLP/xr5KpDhO2gBclZV2MoltAlZuqNlVuwuYtRE6Ajmg1xZ8aBN8JQlN9LIjio
         N1Zw==
X-Forwarded-Encrypted: i=1; AL+hErHOJUK8EPONJKgGnD7JnkFpUl5yVU0nRwH8zLL1bGJA9PKDRVqlY+LZYEQCRpQtpO2/rbTHA+16I7LuYjAZTDYuX61w@vger.kernel.org
X-Gm-Message-State: APuU4Z9zCGY3fsnReyU+RA1+aHpELjocPzIEf1sn2Gq4hBunnZ0B/H7m
	EOfvRhm+X+AQhv/C3e1A9UCVvfCXlYeKmvcsg6gW5QTlFDpS8BX0tU1tsaR/9kkL0LY=
X-Gm-Gg: AZFdTZejDG7EPVMDCXON2i/JdqVa60YlDB1XpEzW76KPmduk0OSHFKg6jPKSt8CizL4
	VtIsIwTGuDG031+3fC2ThAh71Jr4DdRcL7biMc8R8WviUJfz7S7dQ3w/fptDWfKsbK5g6Neo10B
	oPfLfQsluk9KSKvnQ85cpqJrVtNb/OqvABV2/0ogK5EqXS2cN5JZ30DAPuYJ0lvDFzw3piQkHT9
	tuswzCM1fCH026uWmFdJP6QV2IqbHo94dgVcZ/KwqrBxRYj9DT+feu2YTavKaIseeZ6bjHEgxsl
	NdTiJEjf7AmuImsP+jVsJuI/7rmhjtSlYMc3Un6T2oy4bFbFjNnc5EAzvh8SfQqkJMlaiI5OrGD
	4KNciR/nf5F+mE2Qi2ufIT0T0CQ00XT+EjAdTJx+0bdadr3AHzFaIKbxwTY30YQgUuO8SxSpY/8
	ShFTHIOVD06JYjVwArAx8RNd9PrdNWlZkw83wpHPMoAMvAHijv2iUQrJBlCxv2HxJp0pqY6V2NT
	2aql7np0q1ikmWXhHqHzPnwLCrioILsIrpYrYkWHTH33FMA+2y/RzNoh+79VN4L1frJakHIWHop
	U3jqnMlv59aGRVQlmHQZi93ud0G4Z6RVbshuUva97ao0e/R2rDGLtdj+T5QYSJLTthvgRJ/F31L
	GthxGqUla
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr28321724eec.2.1796184195540;
        Tue, 01 Dec 2026 20:03:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm80418512eec.9.2026.12.01.20.03.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:03:15 -0800 (PST)
Message-ID: <e4264510-501c-4d27-a60a-f37b5e23f3d7@gmail.com>
Date: Tue, 1 Dec 2026 20:03:14 -0800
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
Subject: [PATCH v4 3/4] platform/x86: bitland-mifs-wmi: Add a quirk to hide
 extra controls
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Language: en-US
In-Reply-To: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The WUJIE15 PRO HPT does not support the GPU mode, keyboard RGB mode
or fan-boost controls. Add a quirk to hide their sysfs attributes.
Existing models keep the same attributes and permissions.

No functional change intended.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 43f709714edac3d731378349f9fb5cbf6b1fc09b..9fa77e667a1a8ec7e152555fd47a56711e484095 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -108,6 +108,7 @@ struct bitland_mifs_quirks {
 	int (*check_performance_capability)(void);
 	const struct bitland_hwmon_config *hwmon;
 
+	bool disable_extra_controls;
 	bool return_code_at_end;
 	bool skip_ac_type_check;
 };
@@ -836,7 +837,27 @@ static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int n)
+{
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
+
+	if (data->quirks->disable_extra_controls)
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group laptop_group = {
+	.attrs_const = laptop_attrs,
+	.is_visible_const = laptop_attr_is_visible,
+};
+
+static const struct attribute_group *laptop_groups[] = {
+	&laptop_group,
+	NULL
+};
 
 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
