Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719973;
	b=hrKOdu+2hZNNkDW4x3hpzk4QVHhSTt1ebTDiT8emtjj8yBkfSX/gChSWoFQ2tHwwGpZm
	 7TSo4KRT0Ryk+NtwUoCyRkpYPEwp6B7cDwzvHn1d9CuaZWLJfEydjNP4seWtKL/qWBgPi
	 xJ23WO9psro16dmkYXk1vLjWxTcbOk423Xobnn0+Ycee8RElSPQhQZmtR6tPv0mGHgbwH
	 qCpA0RJAhSV2QFWXAC77EGtKsxSWLAy8FR7tVmPIz0h/yx7VrgN5M6kQ4h1H/ll2ybW5W
	 K2hu7ucnjIAtloWVk0UML59jJ3UFdjMEBj8Ym+cQQBePun4Lq1Aqac23jxNQiqmkhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=vuXW8BPmkfLPOacoE+LANY94erdIJ6ssGXKo6z2WmfY=;
	b=nzacGRp6K8700l8+ZN3KNmkT2g4n/e/5bs1hJlwPEnyA0H0oLqllXT5jY3IfGHQ6X2VF
	 A34t1TkT3GYWiiEr8BV+s9eYjeaSU5DQuRRFb9cVIDftAvv9PVIKIXeI+j57EV82fXpzj
	 Vo/3hPPCnXx/94u2T6fMoYqdfGnWapEYAtc7fscJTsmhBLk9aEguvaErWtzYK3pCgNgBb
	 jqnD0kljnCzNPbF77/HVTVpmz2cbIqAr5ZsxYED5poLV2bMpuWFYBFo5a069nwhb+57Zf
	 BG+Jq0b8n1tGY+bwIbFmU0Vnl8PRHxpWim2bO7tb7x3alYaj5qO1eL/ZR3TVSlr/eNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=mCTpSjjQ;
	arc=none smtp.remote-ip=188.68.61.107
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10C8606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 08:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=mCTpSjjQ
Received: from mors-relay-8405.netcup.net (localhost [127.0.0.1])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jkCR60C7xz7FQv;
	Tue,  8 Dec 2026 09:52:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796719970;
	bh=OQmJwbk46cDn+q/RBnxp/1z7gJfTZVqKGJ3ltRNc/3g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mCTpSjjQbta7gg7FbN8/ISbzK5YPmKBurKE3bdywl6AK8ex8Zm1i2+ALx5diKk40f
	 dZwAH+GP3zfjGFEB+vGbfmDxGb2tgulbW7538JnijVim2xzaHd6c2/1e8Mb+UYgnqO
	 S4U8nhwwE2uCEcARcb5JTSD3alCrU0XH8w7WlAIBqV1xzQs3F7jjgmDungkgL+JmCk
	 DkYjFe7y22iD1hndkxQTLMM9ZQt1RPok6XYriaKKP9P7N7hEZLvOOXM05lJUHgReUk
	 Y0B5dfVIyEpGR7bGjFeaPXEyzm7ZFu1shdcvWA9VtY3IJEDKzC77CNyN1l1Dekb1Wk
	 XS97zHSNVuYtg==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8405.netcup.net (Postfix) with ESMTPS id 4jkCR56c2Hz7FQ3;
	Tue,  8 Dec 2026 09:52:49 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jkCR33PsLz8vKK;
	Tue,  8 Dec 2026 09:52:47 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 81BC05F8B3;
	Tue,  8 Dec 2026 09:52:02 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
Date: Tue, 8 Dec 2026 09:52:01 +0100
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
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Slex <alex22_7@hotmail.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev,
 Radhey Kalra <radheykalra901@gmail.com>,
 Sourav Nayak <nonameblank007@gmail.com>
References: 
 <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179671992295.1672154.5507403397522659525@mxe9fb.netcup.net>
X-NC-CID: vmG20eGHi5cbI3mp4AM218c5TWpym4O3k9QZ5FyLmoEnME/zi9Q=

On 11/29/26 17:52, Slex wrote:
> 
> since 7.3, on a Victus by HP Gaming Laptop 15-fb0xxx (board 8A3D,
> Ryzen 5 5600H, BIOS F.22, EC 35.48), unplugging the charger while the
> platform profile is "performance" leaves every core at 399 MHz, under
> full load too, until the charger is plugged in again.  7.2.9 and
> 7.1.13 never did it on this machine.  Kernel: 7.3.4 (Manjaro 7.3.4-3).

Not my area of expertise, but that sounds like something Sourav Nayak
tried to address with the patch "platform/x86: hp-wmi: fix power limit
failure for Victus 15-fb0xxx (8A3D)":
https://lore.kernel.org/all/20261025073406.10085-1-nonameblank007@gmail.com/

Could you give it a try (unless somebody soon shows up and telling us
that I got this completely wrong)?

Ciao, Thorsten

> The board came into hp_wmi_feature_boards[] with victus_s_board_params
> in Radhey Kalra's series "platform/x86: hp-wmi: Add Victus 15-fb0xxx
> ..." (v10, 2026-06-15), applied on 2026-07-01 to review-ilpo-next as
> 385bf4f87b05, 9ed0f2562f9a and 5417f92a1d46 (3/3 adds the 8A3D entry).
> Its first version kept 8A3D off the Victus S thermal-profile path; the
> series' tests do not mention running on battery or unplugging the
> charger.
> 
> On an AC event, victus_s_powersource_event() sends
> HPWMI_SET_POWER_LIMITS_QUERY (0x29) with PL1 = PL2 =
> HP_POWER_LIMIT_DEFAULT (0) when the cached profile is PERFORMANCE.
> This firmware answers with an error:
> 
>   hp_wmi: query 0x29 returned error 0x29
>   hp_wmi: Failed to actualize power limits: 41
> 
> Measured on the same boot, one sample per second of all cores'
> scaling_cur_freq, under 12 busy loops (amd-pstate-epp, governor
> performance, EPP performance, scaling_min_freq 1108930):
> 
> - unplugged in performance: 399/399/399 MHz (min/avg/max) through
>   30 s of load, ~16 W from the battery, the two lines above in the
>   log.  Writing "performance" to platform_profile on battery and
>   holding the load does not bring it back; plugging the charger in
>   does.
> 
> - unplugged in balanced (no 0x29 request is sent): 3.7 GHz on every
>   core through 20 s of load, ~83 W from the battery, nothing in the
>   log.  Done twice, the second time with TLP keeping "balanced" on AC.
> 
> The 0x29 request with 0/0 itself seems to leave this firmware's limits
> at their minimum, whatever it returns.  An OMEN Transcend 14 (8C58)
> user of an out-of-tree module reported the same request leaving
> PL1/PL2 at 0 W:
> https://github.com/OmenLinux/omen-rgb-keyboard/pull/24
> 
> As far as I can see, mainline still maps 8A3D to victus_s_board_params
> and still sends the request, and I found no report of this.
> 
> Workaround here: never be in "performance" at an AC change (with TLP:
> PLATFORM_PROFILE_ON_PRF="balanced").  Possible fixes: do not send the
> power-limit request on 8A3D (or on boards whose firmware rejects query
> 0x29), or stop sending it after the first error.
> 
> I can test patches on this machine.
> 
> Thanks

