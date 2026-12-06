Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596550;
	b=zQK2Gn2jqMgY4CZWHIpsD5lHvQIIB0EdWV9Yfbtrt/CRbM0pj3ifTwDO0WGbfsqpXi2N
	 eQ9i0sW5vNjn3Bk16q2nBgey/Cms3o3+fcAWXNM/f3GHwDF6hJkTl/aKtilvRkyu4jQqc
	 912r51PmnURTrm1UVvzeMtyQvEXAbrL7qx81FHsf2LklofUdrso7EQML8GHWAjFAbw83n
	 ZQjRDTEuYtP130Vw+9JCAuvO84ZI8JM/FnR0BGkzO6W61vxR60wJxXLp3m+URyZYpkghJ
	 p1pMHozgRUSvdvhcrTrp6EA+tITMBfAYlsr65auRdPY8jLFrcA7Z9rZp+u6ym2MbvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VmiCLr4WhuJmvDLMWBeCRfNpui8jkCs9ovAlXr1cye4=;
	b=ZdTTpiW7gwQuOUpsTN35ABCL4RKmVHHiGdfr5VrPk2k7NjV1oOGjPSXg3eHGMFwMlcCt
	 uH5bnQC7V06NEfvNEZKonVfhD8pB+6ZIifabCHoCxBSA0uBdetgXtDUyVBHZG7i6h+Q3W
	 942/O+RysMtBbuMDT5PvnYNjvJbsdXSbNcZzgvi6LVM1mJfvbz7IdV+565FhXXnsB4HjC
	 uhCYtSkzM8dvkvQtJvEbeUO80sgzaxMYP6AI3Tleh17QgLJkebqnZnUUPYboeuArk5C00
	 9/VLS0LSy+KnfUERHB0+LtA7xSDbQ9h+sLCSFsXY0qNqsbvPaKXlcagbDZlTZybPWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TR3T0mqZ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E69606A322
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 22:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TR3T0mqZ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3869f03af6aso3330181eec.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 14:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596549; x=1797201349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmiCLr4WhuJmvDLMWBeCRfNpui8jkCs9ovAlXr1cye4=;
        b=TR3T0mqZDFxr2ZPQ2rgpw6ARqOR86aZiZxyRrjNTR8l7cgHrmj2dB+Mu8OxTMgL0lz
         x1CGeeVPvp8wWi3uGV2g3XS3938f6Oz2h0ZnUIFlwkLQwC+NnQID7uOBBxUv6uiLzbki
         l6QnAYujXaEjvqAxRnL/xMuhxsjHvbpJQhKAZb9A770quz2OCRwTEU0lZeb8th17UncM
         8L9p7xFtjVmK8gF7wiSZwi8k7maYSyzHCylVL4K+bniMTDOofJJzctBEN4lxzkC/sJDj
         0+7FeTIGTkcD39+fiEbM32ygyK0r/n95b+pmdMIYM1dRHrcyJBmE5bCjwfxOcarcjPc7
         4x5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596549; x=1797201349;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmiCLr4WhuJmvDLMWBeCRfNpui8jkCs9ovAlXr1cye4=;
        b=UYuOT2Y6DsJ5dQslpDeJRqmcx6HpHf+u9T+DIPJnjiMljEh6aNc5I4Agj0e1HthCN9
         llLg8cMiaRhFv8y38X1y8jhfFSSlpS1wqk/IRn88FzhgGPwRJSYnW/tP3K2t6pBdRW7N
         Eas19+vISsNJag1oB0hWVCcVAwkfGe1i9iPOhMhkxbAinXH86B7ye6eG/lfeZ0C0XXjG
         hfr9hhnZvP/Ke6WRQg5WFbgjFskvtNSrbjdM8JgjSiqj4LMAmTjx7Y0yJQiwFDONF5Er
         88ntX6lzZwWB5CVJ/rbz/GO1hZi7EtfFiAY6bhMfGnuGCqfSMvE8avDf5LDH4idfQiWc
         HL4g==
X-Forwarded-Encrypted: i=1; AL+hErEVMC7OGN8Cgr3xWBLDrYrA3Oucppl/DkquZc/wdKsSmNf6+aBk5JqMXuTdQSbBiFjCcimPEcW7+kGYwOrTqgcAkAyt@vger.kernel.org
X-Gm-Message-State: APuU4Z/DUi5yvonuqU4lqIdC6pZHJA3bZma+DELjGGyzDk1Lt+fqcD+q
	UJk2Ho0YmnL3dzwbyUrqA8+4ROTxRDrMx1N2pbR3AM8okGkNYDm1EXJY
X-Gm-Gg: AZFdTZdWX3Ww9F6sxFTAUQnrNtD+bCjULH8oOh9einMElGOA+hxlP0KAASYfkM9BtOY
	yh7SD1UIL8rzQF3leWiI+uMYysEmDWgEB4UtqKOnrJ9ElmqnLtiJQMynjFTJTjtCsoXXH3QoeiB
	2FYHfJBTcw9cjiTngxtfc1OnSc8enIw2mWQJ85pap4Ox1dhiGfOqASS1kBk4/DcDU1UjSvqpc8j
	v+IiVyFcwzS5w+bsBrtCGiDrTSG+hYev02JERltXuNSBAVX+rHxQ3SJzIszuF+spf1jC3+ro/uy
	cQLYQQcfpXQIgo+AcjRm3wJHPsh+GUtef25k+/qXCYqNQyGwm0sOz7up24CmGnaBIxcKYnI98tq
	nH1i0mqFEfOn3b7JCKyGmlxZ7Ho+0TvyqzBLF6tppE4JC5SsSCkuQ+izsg7WbHOTlx5iAt7gABP
	R9aMvH5mee7RdHFNTpNh+qQ+ytkXG5FFeZ3L/6hyU18GsDjND6cz4lzxP94TsZy5CPMq54cup8u
	sU21kdI9Ihgo4mELw/9q7iW3P36eyGusD8xagBqcypjAP1aJ0kBmnZkL1EsBvIyfTbwFQMDLFwm
	I9LrozgULtbl+qamT9e6nfhTYCCKUhxy+NKYuGcrBS97+UtBD3GM0kpWvhPxFq/5ICad0cvCm3a
	C7BHm2D0v
X-Received: by 2002:a05:7300:10d:b0:386:96fb:28c with SMTP id 5a478bee46e88-38742d9b0dfmr12632683eec.18.1796596549145;
        Sun, 06 Dec 2026 14:35:49 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm35905223eec.13.2026.12.06.14.35.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:48 -0800 (PST)
Message-ID: <8e70ca3d-213c-4dc8-9f93-79246ca0c760@gmail.com>
Date: Sun, 6 Dec 2026 14:35:47 -0800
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
Subject: [PATCH v5 3/4] platform/x86: bitland-mifs-wmi: Allow skipping profile
 restoration on resume
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Language: en-US
In-Reply-To: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I found that HPT firmware handles the profile across s2idle: it keeps
performance on AC and selects balanced if I unplug the charger during
sleep. I observed both cases with the resume profile writes disabled.

Add a quirk to let such models keep the firmware-selected profile.
Existing models continue to restore the saved profile.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index a0665b6b224725f9400b7c2847f33dcf564b78da..1ba7375ae025261122797ca87b4a71ee0d4d5fa1 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -120,6 +120,7 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool skip_profile_restore; /* Firmware handles the profile on resume */
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -588,8 +589,9 @@ static int bitland_mifs_wmi_resume(struct device *dev)
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	int ret;
 
-	/* Skip event device, or nothing was saved on suspend */
-	if (!data->pp_dev || !data->profile_saved)
+	/* Skip event device, firmware-managed profiles, or missing saved state */
+	if (!data->pp_dev || data->quirks->skip_profile_restore ||
+	    !data->profile_saved)
 		return 0;
 
 	ret = laptop_profile_set(dev, data->saved_profile);
