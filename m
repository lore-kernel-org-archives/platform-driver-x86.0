Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159921;
	b=BgLhev8R2SF+kN6dCyNLfdYsLpesUteQ8qTVvIyglIogGmg3qSMoFdQdJu/OFltibBQG
	 nnF2BH+5SPlw/49620ZoQTpH+gRq7OPneM0RFOu3HfphvpjhIVXB+ia4St8CBfXh5uRV3
	 lyR4GLYc0tZRgiZx0iw/jnoL97PQsWESv2Tv9OkwEzwS2XfoHQ5LqiD/cEU+vOgDqueQZ
	 mnVOxPpQTZGIwaS3DD8t9djcurZpIfpWTEvtTnS5TgJIQanrdDevnqjwwgnOJODpsESct
	 V4E2AToPIYb8SQzgHElJtBtfPqU6rbx0CVkyLI1R5xNgMguas6X3cTu5/PVpYltcrcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159921;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=zzOlc7f9dgAo9aUv3EnQACP4sKYNPryEGjHmFy7z/3U=;
	b=EKt+/znbX9/FzUQPpSAbr4Pj7EqaJE4RxiJcvWjbV0zt4lfUzfR/0dwSQQG5yRKj/0GG
	 TeIR7tLuT1gS+AcSJ7ZuhQgHIwO4foj0fG6HlY4zKgFYmNxTCasAEYBbA6vHUw0YpYPjP
	 cMycaZuCaTqakj2FXmNokxVnJdL4qGO0oso7eyzJ3AEgAd3IAfrIakUHBBWLAbg6ppmWv
	 yh0D6TpB6vZphgI2eEntC+QlSp0i3QVfh1Ev/siroDen+Np8nDOctKMtD95SYdVcT8LYr
	 PSXt8AURJylMTR/9SJM7zj5g29YbSgmYdBJEEdc8JQI4M/57fHKdG011wG4z/At0ubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=d+V7dKjk;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2166606A331
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 21:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2166606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=d+V7dKjk
DKIM2-Signature:  i=1; m=1; t=1796159918;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:cMKldZE+CA0apWGm8BTTbyixy46n
   CLtfdiWJ7DS+wffOFWJCCCkjomYgXUz/tCSSjC9jLD7Z2Y4I0yQoOzg/0RBTS9k0gf6hTPE3///
   yrlm3/pwxvHeq3EYYWDE2VGGiMAEb4enmY3EUwpiJ0yINtzHcGmrWcucw8LV0HJtVOnPAyPwtFc
   snQqHsLJJs+rH4txQuZ00Afs18tnsDTsE3eTupyeE08rr36F6pr/oAdscBZhB5NPFxeYBoNbIE5
   BWKZPfvnYjwYvcZ4hAorJmk2BURVumdUDT8yspvAjdHnAwIP2AHhIZD0vqtjn+zCt2Jwmkp8FJ+
   ywo8agezfs2dMA==;
Message-Instance:  m=1;
 h=sha256:
   9UkvnPT5lLWReTrVkDZDTQK4rpExy+cbTjNpWUuobvA=:
   KW+rJ32+8TwuT54Gl6wcl6YKgDM7yzsWsR5OArzZsdc=,
  sha512:
   JmnoMcoFNs0N28kzpNjY5v1rtsdfxb6krHw56FlmCs5ukFga1dwLGK0xU6iJ9Z6X1Zf/6kNA7GnBIVB/7L6pPQ==:
   uH34ZF25KNEaRExS9gpQVb5gU08Hsjv9NVSvK4WZm1dbJPcP69kHI8pAV1sjyQo60WZjeaFO4a5SlTpPsHtRhg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796159915; x=1796764715; i=w_armin@gmx.de;
	bh=zzOlc7f9dgAo9aUv3EnQACP4sKYNPryEGjHmFy7z/3U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=d+V7dKjkvZ4fk5V9qiUlWhoiuE/TuE9D7FOU8t1AgOCUPIs8iM+QSI3Q2LZsDweh
	 +0xDXjK6w5qYmijyXZgY18tiop/SkxdktUys9v8N0Lu7DoZmiSMiznT0BqqLv03T1
	 MqS0Nr0Yu/ILum2vX5QWS/CMlV0NIvJ7o0J1g3UAJ+ofpXH+3oidt3G4/kbUgpppf
	 yZK9IqTuGuN+oTvH1xyWej+XgVpIV9brPOkX2qG0vSCjc4CtujLhNS2tcaT50kSDS
	 YB6VTr3m25WQGvIBs7NkVQkiiCp2zwkmsgzV3mb4BHJ0WDgGNb7g7rfRpsDDn51Aq
	 7Ayuxb6njCaCcyPwRA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MSKy8-1xwj9X12Yi-00KnOm; Tue, 01
 Dec 2026 22:18:35 +0100
Message-ID: <9cd03c55-16f5-4b95-b95f-0d6a5690d302@gmx.de>
Date: Tue, 1 Dec 2026 22:18:33 +0100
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
Subject: Re: [PATCH] platform/x86: lg-laptop: Fix input of super key
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 matan@svgalib.org
Cc: hansg@kernel.org, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org, helian.caumeil@clever.cloud
References: <20261103180750.228116-1-W_Armin@gmx.de>
 <179613662297.15932.14333263867872409175.b4-ty@b4>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <179613662297.15932.14333263867872409175.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:S80OIfoEWogbN4dl8l2zf+tMxsYR3AhuNaZmCUm+LIAvWiXrEo3
 KZcOzxZDZQxwSFL5jICobbJYvH/5PCvJjUeY8G7Xs2OKiE/AyG9bXnYNy5Oa2ruDI9xWDun
 Uvg30VUDfd9BvI/ebhp3zwnkHv09Rj//c0yA4ttUB0ixxS/k0cS6EFeaxdIxdoC6aC4GQs3
 2px+jrVAovPfUjmJ0Y2rQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Jt06gIWB+G8=;6vaPisy1zsg64ftlbXjia+cPPfv
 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
 03Z791dT+LPH+mayz95zw1qd6AfPMv6Ws4IhfFs=

Am 01.12.26 um 15:50 schrieb Ilpo J=C3=A4rvinen:
> On Tue, 03 Nov 2026 19:07:14 +0100, Armin Wolf wrote:
>=20
>> Some devices emit special event codes when the super key is pressed.
>> Mapping those events onto KEY_UNKNOWN by the sparse keymap seems to
>> confuse userspace, causing duplicated super key input events.
>>
>> Prevent this by ignoring those event codes.
>>
>>
>> [...]
>=20
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>=20
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.

Thank you :)

Could you please route this commit thru the fixes branch? I think this=20
would be justified in this case because the underlying error causes a
regression in functionality (super key issues) on existing devices.

Thanks,
Armin Wolf

> The list of commits applied:
> [1/1] platform/x86: lg-laptop: Fix input of super key
>        commit: 9e60bf3fb734f8de4eda159fe7d0bac465cb32d6
>=20
> --
>   i.
>=20
>=20

