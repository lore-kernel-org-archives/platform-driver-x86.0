Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231061;
	b=BTukFPC9gni/QUTUalNEQz8CxBx6/hOSmRYrWEMufls5bg2g6Pf7xlSDubluz7k7jErf
	 xcQ2OKQU0eBDuE17ztbPiuYvUK9Nwacos05Q49CzLj7IotdWUoWBdUZj5nQBt3tMnFVQ6
	 F0qeGF9rlM8wIQWLs0a19OwH7CarrboQlZyvY2XrbFl1oPnso6fF6k/RdPtx80pkA1Vlx
	 q3yn9U+MAuw/X57RtHWpkCD46BX+yzajup5cJ5Zr4udqd3hf0UFz+diUKWboKlh4REqZU
	 n4KMAHgWVzjDilhpgN1nbwVKCvI17iHo4OuJJBaC4mPtRRLYOD06mWjfK9WDrKmC64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231061;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ova3fOx7NIUyoBN12RQ97Xgp9YI74bWbNUisb4evzD4=;
	b=W/OrT/3O/XNamBEuKyEFVi9Cx2Kn3/YPxCqfRZkgUOicaew+GZYZm7k1IE0Dgrvea/5P
	 9iZ8+lSGnviH8B3iWea10UUBQtRve+noUx8k+jhEM+EX2I/r74ChQ3enqN4Sv4afHypsh
	 HUkYDmVxxTSwxOPd/x0v0WylYnQ8oMlymw/kdWTnjNqAeQR7jm3BbsUtRLcgNBRGkh7xg
	 ioIRybfVlXfgrwooBsEaTc/0tFVgRj864T3EIwkskM5GYh4mbDzc/KBhhsrfUbVLheL0g
	 4x6L+FP+aQyrEoCBIrrEjhfQe3nsUyheg7eOoJ9fWLNz99URGmZMss0Dnit3hd/mhSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=LgrOTlRO;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 437E4606A32D
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 17:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 437E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=LgrOTlRO
DKIM2-Signature:  i=1; m=1; t=1796231058;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:aSBRWeOBkLgGjTD9XPxCEP98AGap
   wA3W4H5cx8/umtie5LbMx6h5261/nti5NgscBADz+p7Tk6R2A621n97gX2drd8s0xk1LhWq+3al
   g4pecW6Y9wQ1tfi5Tc1y6GvAaCn5HmwBXTgLe35b9Ei07qV/LefmFLTY47YzpS+iS2VD/32K90Y
   dwpXV1RmHqlKobfH3S9InI6JEjA+t3jDr0HvrGLZQ5gaYFAbl0Z4KE75oP/ghlnKQPJtomdda6Q
   fbw5sg1TnQmBCOz/X9Xon5ZrM7KAM+fYY290/1jprmJyg076AfmnmmA+Bd7UKV6WTvecTVtfSw4
   /i6AB8Ar/aHGDA==;
Message-Instance:  m=1;
 h=sha256:
   +/oAtoq1KMq5waS7g8gAGiybmL3DB9PvHwtqIJ08T0Y=:
   ova3fOx7NIUyoBN12RQ97Xgp9YI74bWbNUisb4evzD4=,
  sha512:
   cXXpfMtDdAoOJg5o02qduRXy8RlYbrwupBp/faONpvTstBB7qgDDHUtP0fMaw9oPeNnbr8jgWwSGhOd5HLXX6A==:
   1V0lISzv5G78wq/qhjA1n40ZpmGxgYUzTpfFVt4Uh+5Exgs6huzJPKVrg8oRhWNuKD+FXpOxzBRvnfA4yQWIxg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796231054; x=1796835854; i=w_armin@gmx.de;
	bh=ova3fOx7NIUyoBN12RQ97Xgp9YI74bWbNUisb4evzD4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=LgrOTlRONntboeHfRpEDHrstY8co7cRx9U/zpgPWUQmuY/btwmI4ujQ1YTNiiRHr
	 y0+3c7ToKhzIDveKlfSz2mCxG/5jFi0f6N5IN5j7xNyHkHD0M8wUEOvJMM8+vNhbR
	 zoK63jV6UT/1Q7elPNLPt5D58Fi91zV9jsnLqN0kYqYx1IDfRcsZsP9ijmFxbuEQA
	 fGkUhuXxPPjt+BaJdIbkIiZ5huoLHLnPrjIwsUei2FKhFfZEjDAboEWT0dDfwe4cL
	 Rro+DmOVM5temO1VbRhseFyZEW6EYbbFuCwfwAsKdjdF/E2lRF9Zm5UqCprd4DYI+
	 MfwM2ymLxGE60/sb0g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mzyuc-1yMvZA1X1S-00sgeo; Wed, 02
 Dec 2026 18:04:14 +0100
Message-ID: <ca64627f-5eaa-43e4-a518-47ca47dc1091@gmx.de>
Date: Wed, 2 Dec 2026 18:04:10 +0100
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
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: matan@svgalib.org, Hans de Goede <hansg@kernel.org>,
 platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
 helian.caumeil@clever.cloud
References: <20261103180750.228116-1-W_Armin@gmx.de>
 <179613662297.15932.14333263867872409175.b4-ty@b4>
 <9cd03c55-16f5-4b95-b95f-0d6a5690d302@gmx.de>
 <c0bdcaae-e369-3595-ca91-33219c17bd8f@linux.intel.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <c0bdcaae-e369-3595-ca91-33219c17bd8f@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:WOzXI8ngNd9DVbgXD8oOmCY5MqUMMYQa7lXPkxOZqAvfW/5OfII
 PvYseyACtJ/Rs5nyJJN5aSzwoAxgK4Ybg8xWQ5lLFuwJIfd6h3ZfusDZbAxxOUXb4r8LDVq
 eA47gV9UunRMP7O0+3u0CP32F3Q6cX19cEmPTAvWjTf8Ly1MEqBtc3Y2Dr6VUaY93ogi21K
 hGLI5eGh4PnDeyAujwo5g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bGoaN2/bHMM=;KdHN3XEz1YTqyQVpiCACoatnEVS
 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
 8cCPa6w3L3sEBxhecDzr49WamQ7/5Kbc6LYntqU=

Am 01.12.26 um 22:30 schrieb Ilpo J=C3=A4rvinen:
> On Tue, 1 Dec 2026, Armin Wolf wrote:
>=20
>> Am 01.12.26 um 15:50 schrieb Ilpo J=C3=A4rvinen:
>>> On Tue, 03 Nov 2026 19:07:14 +0100, Armin Wolf wrote:
>>>
>>>> Some devices emit special event codes when the super key is pressed.
>>>> Mapping those events onto KEY_UNKNOWN by the sparse keymap seems to
>>>> confuse userspace, causing duplicated super key input events.
>>>>
>>>> Prevent this by ignoring those event codes.
>>>>
>>>>
>>>> [...]
>>>
>>> Thank you for your contribution, it has been applied to my local
>>> review-ilpo-next branch. Note it will show up in the public
>>> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
>>> local branch there, which might take a while.
>>>
>>> FYI [if applicable to your patch], as per Linus' policy change, also
>>> fixes are mostly routed through for-next unless the fix is for a
>>> commit introduced in the most recent cycle or is clearly a regression
>>> fix.
>>
>> Thank you :)
>>
>> Could you please route this commit thru the fixes branch? I think this =
would
>> be justified in this case because the underlying error causes a
>> regression in functionality (super key issues) on existing devices.
>=20
> Hi,
>=20
> We're now at -rc5, so that would win approx 2 weeks depending on how slo=
w
> LKP is, doesn't seem a big difference.
>=20

Alright, then you can keep it in for-next.

Thanks,
Armin Wolf
