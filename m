Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.172.139.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529902;
	b=cj8+vgrBYaZOvTmIYLLN2RGMo1UMptGMscW5u6XZX84EdofQ8I32qBTHKCJa+Wiw726x
	 fIprcAsYH7AUKdk/tOAbwD2y6znJjT7xq1eRt7qHuA/YCbd5aFP0WITBALcfs6KwV6uBO
	 iDL/9aFWOfLW0lqSybPgy2WGEw+fYBSGee/EUg4KZXc8vBcDmEWW42BoUDInIp093fyo0
	 rXutPt8jBZs1fu363vp3VyjHnIFHBw6w+hHFYcFXCfVuv/gG9pcd28oqAoH68IQ2k2PQi
	 t3nRqetQfbLGO1g9tT4YDAa1vRwtjSxip3CtzQBsuOF+RASBNQU6bQkz/ZIOHOlIV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529902;
	h=DMARC-Filter:Received:X-Originating-IP:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=LNL2lNQX0N/qBP8I4e2aALlF2ZGqI+mQXLm1/cWuaOg=;
	b=SSF07VlAoTfFHLBCcYHuSIJVjp+tvjXRISt64S4HJIivQImGxWhMOiYM3rkVPNln00Px
	 YBn+pPUDuO/ZLRZk58EV/8ENFcuU3RptJrkflVIQUP8sqrKFfxzl3ANCcP1mVKFXM5MIp
	 imcJD0FXtdt0vQAHSw/AQ/t2aHz/cebhEhHVdsSY233RjbrUDZHH4IekhWhEhuQiJ7tNA
	 vbNtR2HpblAOWuFUA2Ub+YUGVBC+4ueDmSvbKXnjxR8c+J4LCAbWim0Ol2ka1yFNSlSMY
	 +RmbNm9gBQhT/ag7pFl1GS5ofYLQZf7HfSgzqfrCpdienfT9+TaGy/Sn5pCxpkINKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hana.im;
	spf=pass smtp.mailfrom=hana.im;
	dkim=pass header.d=hana.im header.i=@hana.im header.a=rsa-sha256 header.s=fb8DECAB367D45E8C header.b=rYbTUwod;
	arc=none smtp.remote-ip=23.172.139.244
Received: from mail-139-mta244.mxyeet.net (mail-139-mta244.mxyeet.net [23.172.139.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76112606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 07:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76112606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hana.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hana.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hana.im header.i=@hana.im header.a=rsa-sha256 header.s=fb8DECAB367D45E8C header.b=rYbTUwod
Received: from eu1.workspace.org ([193.108.130.81] eu1.workspace.org)
 (Authenticated sender: smartermail.eu1@mxyeet.net)
 by mail-139-mta244.mxyeet.net (MailFilter Outbound) with ESMTPSA id 1a2c0bc2f7a000dd64.006
 for <platform-driver-x86@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 07:38:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=hana.im; s=fb8DECAB367D45E8C;
	c=relaxed/relaxed; t=1798529888;
	h=from:to:subject:mime-version:date:message-id;
	bh=LNL2lNQX0N/qBP8I4e2aALlF2ZGqI+mQXLm1/cWuaOg=;
	b=rYbTUwod0Jgn6v4DfpJXJinRw3PauABhRpFz7KuLm14yNofY1TzsqbOBzQLqVXQAsUqNJvh4Zl+
	umSiq803HdJ+UB26EKIvzl4TbRuoh8vrtHiHc17oL8fW1nXD4LnsjvGKFAE/obJaZCZq7oGuixXXg
	/kl7Awtu5TDVJkXrKzgP7ZKfiMCGy+xB7O4A0eR1OO+lA66oSlF4oclSUb9sLz9u+0uT90GIQP8U2
	S1a8rzMkqHornEuR12UPAKTbyP5ylQtwbvs3X5g7Gq0DLJZbnxIcK59VR/2/CpBtDJbbzzlaLh/o+
	0x3nrgbfs4djFQCKBaBO/ofDgOgt/S5ZD2Ow==
Message-ID: <9b55a3f8-9ec2-454d-b1d5-6ff0d0c8cfe9@hana.im>
Date: Tue, 29 Dec 2026 15:35:38 +0800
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
Subject: Re: [PATCH v3 2/3] platform/x86: bitland-mifs-wmi: Support battery
 charge end threshold
To: Qianyou Wu <qianywu@gmail.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?b?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>
References: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
	<20261228-b4-bitland-mifs-tm2424-v3-2-84f407de38f5@gmail.com>
From: LTSlw <ltslw@hana.im>
In-Reply-To: <20261228-b4-bitland-mifs-tm2424-v3-2-84f407de38f5@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Qianyou,

>  +	/* Reset to 100% (0x00) first so Q_EC.LONL latches when switching thre=
sholds */

On my Redmi Book Pro 16 2026 (TM2425, BIOS RMAPT6B0P0909), all seven
thresholds use the same WMI codes as in your patch.

I was able to switch directly between thresholds without resetting
to 100%. With the battery at 80%, raising the limit to 90% resumed
charging, and lowering it to 70% stopped charging again.

What happens on TM2424 if you skip the reset?

I've posted my ACPI analysis and test results here:

https://lore.kernel.org/all/17b71cd0-a553-4e66-bd55-fe4d2a4b31be@hana.im/

Would you be interested in adding TM2425 support to this series?
I'd be happy to test it on my machine.

Best regards,
LTSlw

