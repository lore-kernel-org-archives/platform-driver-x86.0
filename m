Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184017;
	b=4zU/9DjM2aLhBjMz4Vl5yYa7C4XlbXFyszygUDeJiIw3iNqA8Q5NdJW0DXVN7EouFnPZ
	 JZ+HYH/9ZzQgMjoJ0+DRpX69WU5CtIhRD8PnPKcRDj8+K1cRnRjE5DXRVfPVeMm6PPjYj
	 y/7xMZNS03a5LdLVc5pzqSpnJUjhm8gAlXhM3o+vifKAe8kbRB/I8vM75cHiX8vV4eB89
	 1drLDIQLO6omVGIASGf/8oZ02WDKJV43Wt72+L2CKPDDkRoIHkyzjEGKP2ih/oP/FLcKa
	 w4uYFnokNfl2Qcw1bBdKXlaLfYt51+/zSZj0L2ww7ahFS+zRqgrWzpeP2DZwQ/DfpTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=+8K+H/Zdw1jYT1DKLXEDnOqVmibPTAm5zy895aEICc0=;
	b=zp0EpDirhGnk32lqp4Q7fIzEPWN7ze3Nf/GEdEIM5WODJrHR8NXGLqodjVdRD3IxesoV
	 RQHociL6MEfsx9EFu9XuuCRni6YqCwFq2jP2JHi5O/JOQwPhM5uz4ExVEUt6HYhTAtb27
	 /QgiBrVUpcie7WuPVlYdANgrWp4oEANASAKAhZpnoN430O9oTAL2Qwce02hM6cXY5jTLU
	 mW546kGsjA0QgWcksOpdappOqw8gMvIA0yGQtRDa0Fal3dvh0reP6jIUJIXLkJV+09LXE
	 EJeGpefcOmYCNobUsvBzHZEze5EnqAP+lNsVxifAxTu3Ccsd5xKtFFwTCc5im8j8Zgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlR4BGqD;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B26606A332
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 04:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B26606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlR4BGqD
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1aefd1bf74aso8014601c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 20:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184016; x=1796788816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+8K+H/Zdw1jYT1DKLXEDnOqVmibPTAm5zy895aEICc0=;
        b=rlR4BGqDuElzOvMTBWkZpzsiK/iEPLZsNOhPm5SYjp5q382KbP3O3FYvNV5xZ86bn7
         59Ka7ui5QilB+A9XK+ToeXIga05ZYa4ssMqu+RVHeySTEFBFRcbiD5cyCikzWnFfe8+o
         R4i7BFawMGFjoX9FjYKffZB4YmS5XlRw2QttroVweeSWSErw0/eQmlav5utR0FTtzedc
         y3C0sjjvJvmpoY/P5nLUb+VMRcgheURv5wpy0CA/c+BQrfUYBRo2FrRf/woylsyxpVSb
         RUGyTDk9dXPcTukp1X/OloLytoQ4ikSrXMJGc3FIbYLEhb9xAp1IWwO14RKwWQX3OmEg
         g3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184016; x=1796788816;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K+H/Zdw1jYT1DKLXEDnOqVmibPTAm5zy895aEICc0=;
        b=jJrX8BmuW7ggrGk6PRZpx+lJJ2FrL3rs250Ao878wyCT5JY/x1c/V778rpiTi3RBWb
         OyjPQHoNYqAA1rdOXZ7TyOEm41RX7wFB50sJWg2S/1/7BgT2WQ7y4X9rwEYvHW62iLVK
         qNynaImzTP1UieCCtTYgp3FI+A1OEAiGjpV65zK9kyx0NknYaO6COEi1YyYj4q7qw5+L
         BakcTbT8T2/oSh0Kpgkl+jC6PwzqaWRECfzwpNW+lBu9g2daXdeveYDuGWxaAIzszJbY
         KazGCdtUZg5weoRhX5NyYDNPqUJUwNxeGEmSv2ZjtMSwqzGrA2kT/2o/RNKhovj4f0e+
         o9DA==
X-Forwarded-Encrypted: i=1; AL+hErEnxtZ7MBLfxPYAHv2K2xKmY284qOdAavWFMocDpuhmUEQSu/X+in9bZ9QB8eFSoF/AC9UGfhDTMAJsBkvwrCZ3bHMo@vger.kernel.org
X-Gm-Message-State: APuU4Z/Jfmylo4Rm9d2xhM7yTm6Z+dzqlmDP4P64/pBlGHF4GX09+GSI
	67TDwH+WQUZFZHpBMzFBYQmwPEtF/XEC3kVDCd8SxnsUlPAwr3mpypQI
X-Gm-Gg: AZFdTZd5N9Wv1BNW2wiuzrICK6BOu2usbpqF1aOUAh2y3Z+5W4ML8ab2cgca/o4UvVn
	OGcwt8/+jKIAl8DRXMcCwcbB/nu4OjPg9N07o//RJ6koWdl8KdDIvNl3C8UEVy0pBQZqiOix1Z8
	HmpM+uXFSZDUL7Bb0FEeDCIhWVKNhsc1U3VSXe0aESYekbzEjgXim+/MgdmLWWIzvKO+9IpGBwb
	dMbMNgynmc1NDNBqDEPR0GSAGsZ52a3+HH1RXntSNc+Cr8WOGpk+RikkRlzML0Wd9/TKFtgrZcI
	WmnmoxRkGT8NInTD07P6srMoVvQtxP+3N0Nm/vRszbopI2IDPjdUqMTEFGpjkIQOTJlZAaV/avo
	YZPi1+oy5Oo/H2Q/aWYNe4/K7RL0btYMbk05L0uoyqnnO/9upt7QJbzwWs3GBd2om3A2mHf2Gbt
	SoOzW7QbVzxS8JM8IrWGDVj1SgwQvKIu+lc36jrMGybJAnYU7KCUYydMAEsGku/3y8+WtyOpOOu
	QwTNvWR9l2cOzq6NdujXd/E0Dp0ZmTOcVBBgjnkJo2XhGPznNqYwD9MgRBbV5lk5gRuqE/1zaLG
	0yqSX39Ap1WyY88bn2auO45Szygx26M2mHoUhfa4Ki+JBkkYLw3aGVtSxOhdOeMVSCVYzGZ/I8z
	g+gqqi1aO
X-Received: by 2002:a05:7022:1504:b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b56e28a3ccmr30771156c88.9.1796184015461;
        Tue, 01 Dec 2026 20:00:15 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm88145221c88.1.2026.12.01.20.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:00:15 -0800 (PST)
Message-ID: <90c6fa9e-6f3a-4618-af97-e39d8daf18ed@gmail.com>
Date: Tue, 1 Dec 2026 20:00:13 -0800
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
Subject: [PATCH v4 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ilpo,

Thanks for the review. I've split out the preparatory changes as you
suggested. HPT support is now in the last patch. The final driver code
is unchanged from v3.

I build-tested each patch with W=1.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Allow quirks to override the power
    check
  platform/x86: bitland-mifs-wmi: Add a quirk to hide extra controls
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 134 ++++++++++++++++++++++--
 1 file changed, 124 insertions(+), 10 deletions(-)


base-commit: 9c82959c37bf69c2ace8a0f975cf2129ec1fd982
