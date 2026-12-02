Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184137;
	b=WZmXs81NZx11qVM06FNrw+Ju4HBCEAiSGqUsLI5J6C2flsqoaf8e1XzH66JObd9XBoRn
	 wZTt8Xqcnv3E09fLZ9l6FR/gkUJJI1tO0feHB47gHoarKC0f4/sguQhnqMFqakJFcwZ9j
	 GCUbVQWGazDdkzEBW2dj6KbB4A6fB0mQVy4lvy7G4a0dFB5z+drSATOhhL1wQqbdwPrN3
	 W51S8WqrJKzWu3IiFw0Eiq4DHC5Kmj4Pxc+4ILeQgGETtXduLPtU210ZrDRYpA8dLGrDT
	 bQzlJmNxHiwdpkoNHt++CiG15a288kTvFrd8oSd0oGM45/8MtgjTrKft3o/ZbRthgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i2Fovf1m9W9nAL8VZ/E17BlQaHfMDYJ/BUFGAK/u6zc=;
	b=Udk0khZh5eRuOpODiEiJoL8wbpSwZGrAAw14P0fCAqcjtgz44ENkAf6OTvb1v1Wv8WZm
	 8Fm0a69p3krptvygynCc7j0i5ap7OYttbEzlOfegLAg5cdtRCV+KaZL2hrIxhaMzxf+LY
	 P2N1z7GjEcmMFG2CLnmIltY+skk0Q8t2hL2QzEQcNUqJqdj13q54VAOYM/2jaXrDFxum8
	 gHi155zQ1tjo9eTzmS01Q8gt33ewDhRIeeQdBuaKVLnsJLfGaZxFSz5nvCYOIUplcY4/1
	 WS9wS6aMYmG/EbZ+HRWDVfu5pnp/2oq+HyP24FKD+XTKGSdOihLwF91scsELEVtObjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0Ya+pwT;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FF7606A322
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 04:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92FF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0Ya+pwT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so19374312c88.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 20:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184136; x=1796788936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i2Fovf1m9W9nAL8VZ/E17BlQaHfMDYJ/BUFGAK/u6zc=;
        b=Z0Ya+pwTxMC5Z+759GPNOK8fuYeCvluBhkJf+Jb3nJCDxxMX3ZygVOOClfBTL74qEQ
         wZz2UgUIR7a+yLQYyVxW2CI3+aF6veHa/yu2cfn/07L8tZFwEEHq0o5n9jjdA8DPR+08
         JTAI2zs6AJZ7Uexe3Amc5M/RiCzrgcq8hvH4YH/IkOAV+PRkJFzostgo4mqRWC+AuZL9
         saQTFL1j6COGEJc6yiQNCI8R4BG/wFaI6zvCy2fJCuCZhkuthJM+aOlu4hFkt/2nCySV
         0IGkbvQ5rm+ucz/C6cup1oNqUMU1MOyxfOGXnVNEyb/x34yOkwIGQcXcZmEeaHhdSK0L
         2NVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184136; x=1796788936;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2Fovf1m9W9nAL8VZ/E17BlQaHfMDYJ/BUFGAK/u6zc=;
        b=Hu+E18/4hNFt9/CMWTrsRk6XWvj4JLOI8tp/UkRZ8LRVy4UHN8XlWuCyw5v74cndpb
         Q7haX/f9de7w4jhowaQh04zYlDNspobDnMcfKoS/BX6HZgljOkk6oVvyW5FIqQ/UsftU
         iHbuNc+0yBEy0jpITK3CxK+PrycZaAYWKxSx3b9YD/2or9b7yy+kFNzGZW+2Z+QbSz/d
         v2EN/0CbixCXjhr6ndQYhD4BFpWZa8SlyXVbjwkoF/AJh3MxjePe2FA469llw+xt3PDC
         UyFTAkt+m9cXAJiYT8Tp+EdPoXDoOvthFHb9f6NnRXOJyA1en/R0UI/nlcV6dyZAKbdn
         ROYA==
X-Forwarded-Encrypted: i=1; AL+hErEj5daFYxl2myvAUgCFPaxm2mssS49OjcfcG2YKjN8W2qz3mlxR+uRI207UBLlRBd3sojfJ3UJ6m6s1yEj/CJ6ispkr@vger.kernel.org
X-Gm-Message-State: APuU4Z8CNgNFQiBwgZluL8AYKo/6QpVxnBQRkhjzexyZR2tKRPNsTp5m
	bA4lWaBJ2mZHsbjxids4x+IIdzq0rLp16P+wbLx35+GqV2u2/AeB2wfB
X-Gm-Gg: AZFdTZfaFy5dd08qMGjFuEnj7ltfnFN/6LYsNz7ieSRiaJbXb1kyElESUaCaiMMi/kC
	D71lJz/Y3a57QxqSbG9i7/uFJ/GCme+TiRYldXy9IMtRvCiEExfysiaKboy3YjwEgSAzjJ6wwKX
	xx813AZNUvP13E+3NEKFvBTdzRUgcy+5M33ey7ak+afCuuPWCZZB85omNGZ1r3KUaZSvz1/a6ba
	DCRQ8aX2ZfhLeahpxFR7Fg/CpY/n8lXtYiVUYTc10s2pYFV8cyfs569GusNyz+COrN3R8Dfia+p
	XJTG28YngkqPE6htVGZBlfdPIN8Sn51d/hOSnRAuZwSCt4qb/IwQxBqLnV2fccxW5pZBrSPLsK5
	ZZa7kw2eT+zHlFKnfSl8D5L2qtnh146z6MOf4vsaPKo33tlJib10NTk+IINbbwTE5uZpTyXPssh
	204wXEUQqaALEOGzcRt5T9hcZMcHBH4j2eqtBLfQVoTpsj5ZhPuIdfcCQ6gPKPSDF67yCVQMLDJ
	0AWOtNwFSaNQeYs9yysnT9Z9CTr1RdOu7ZePymKlRB/SC/a7CsdwIQ6PbvsdUxd9+uRRwuAKOMY
	WYMgbaJaQN49qdapN8OONELejg8IE8hWn2Dji9S6pnN3FGEUmdykXfsOWYI6UJidpQ0w6PIwBEV
	Ayod24PkBknuWqHS2EZzdWcMWtPa0Fg==
X-Received: by 2002:a05:693c:8803:20b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-3869b9cf99amr31568969eec.3.1796184135584;
        Tue, 01 Dec 2026 20:02:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm51193930eec.4.2026.12.01.20.02.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:02:15 -0800 (PST)
Message-ID: <69404180-51af-4232-95f0-8f728e2d978c@gmail.com>
Date: Tue, 1 Dec 2026 20:02:14 -0800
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
Subject: [PATCH v4 2/4] platform/x86: bitland-mifs-wmi: Allow quirks to
 override the power check
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Language: en-US
In-Reply-To: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The WUJIE15 PRO HPT needs a different power check before allowing the
performance profile. Add an optional callback to the quirks and keep
the existing check when no callback is provided.

No functional change intended.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 04125c602f3bde13426fa463415cdafe0b0d07fe..43f709714edac3d731378349f9fb5cbf6b1fc09b 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -105,6 +105,7 @@ static const struct bitland_hwmon_config default_hwmon_config;
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	int (*check_performance_capability)(void);
 	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
@@ -362,6 +363,9 @@ static int bitland_pp_check_capability(struct bitland_mifs_wmi_data *data)
 	struct bitland_mifs_output_head_rc output;
 	int ret;
 
+	if (data->quirks->check_performance_capability)
+		return data->quirks->check_performance_capability();
+
 	if (data->quirks->skip_ac_type_check)
 		return power_supply_is_system_supplied() > 0 ? 0 : -EOPNOTSUPP;
 
