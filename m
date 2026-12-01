Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159969;
	b=tdCyz2dud8XXgBzb3RuGbYh1rQlKFFyantpb7f3JR69xWm96xhnvXHQPcGsPxcZjnDGU
	 WDx9EP4m3giCNVB4DX2X7WGBbJjOBiafoTsHcjLhTrUgBpEcUbiyRbJu2y32FVi76j5fY
	 5U1j9ikle3gpIXkrYSrCOIZmQmUNY6Gvan9nlqoS4bPi6lhqQrhChotKt2WTqlwnhfVfu
	 5QLOh7wYw8G96g9Og8jca/fybEVSkK+tcMXaIUPHHADrSBZ8tkJ38Eyn2N1xv0qYyT9gs
	 MfVVt5oUhPixd284rkklLtn8IfCxKDy6/e7kydQv2EtQEBBlFTsyFPv7tPeTCXgBXWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159969;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=oBBfQPiV8uRy1Eh20/0hZgR82x1Cc5u44JkIxXdnOzI=;
	b=mu+bgHj5d/By2Qav1VBZ859tcHtb3nklxpW9zWDlUbuqbUBS7Gq1oJhcesULxAOX97AJ
	 wsRGOrFkIi1hTcmWVG6O//7s/iENVPON+HqOcWtwPeECvOAbr4XmfyOFRxemZ0x9/0yic
	 ApXMFRBbo4XMIDtE9KEqybXTtHHNJ8G0zrI+eJgBqLAKdC+2yKJZfhkNjxLIfMtw4Vab9
	 y1qLVXQFH4ueO9ZNN5uZcgOK0O4qK+ldkb/dKRuW35ieZL5SkfXqgj/5ve/IcFNoIHVRz
	 xCn/w6UlmFqvZKUxe9jmucrsN9B2gkPH/4IlYL9TOOT0xz7HQAc/qaHCGnRHiCpVqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="m/vAji6a";
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0334D606A692
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 21:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0334D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=m/vAji6a
DKIM2-Signature:  i=1; m=1; t=1796159966;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:TjEIlvlVCOlR8YZMbB/3pbZMTtGj
   egGMtNVxOpyYrUMMWUA4NHHglJgFx7KTG+AaYI9FahV+BgO2aLn4FO0r7fWVl7hxMZVSGJ4T8Nu
   r7jNxp8yMmwHmGVub2XNx65pdBH0beC2Ys0QLZcsegUsAnZ0Lru2YKWN+uZ2RlUhmN8fpbY2l9F
   Mbtw9x3vnwIxdH1JbFvuqdvuU89N2bRYo5jkeo0gbfLeliWjRyXdRdE3R59DpuOZ0+VjP5v1pdW
   zuTPVVYSli6/zJy7idOLxs33Jm8uHHHSrEvcpM2WYNOM1AQZGpJVzEO+pfb94eNFa6/3k38ST1S
   eJ+OYKOAfRaKWw==;
Message-Instance:  m=1;
 h=sha256:
   a8rxglrH+TZCC/m+F312z1C8/ZrQNBEWWczdVrqZEyI=:
   gGekDof/Lbig0WKi6kcRvxK5PwbB/x3wBqEPBqtOvAk=,
  sha512:
   AWOLVc3NLF+SwAkOltEdV3Hp90SONI2+78Mh3pNB5dswRB6Eui9fxGF1EK+uEPW1wVU3CiqbYPPbOJv+WsJYAw==:
   nUJk84rF21T8SwFGDKJBAcrEGGhg7FCY8n5vAjwfCTprcXzPL7h07Jj9n05Oxe3cXplzJXA0mJTCItka2dfHFg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796159955; x=1796764755; i=w_armin@gmx.de;
	bh=oBBfQPiV8uRy1Eh20/0hZgR82x1Cc5u44JkIxXdnOzI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=m/vAji6aujs2jlfxgSpRI17FyMysNzTcj18EUi8OUD2qfcHOQ+02RUm9QeNIwPtC
	 UwmOP+4UU7bZuk5OnBwLdbZuOEksD5N5cTrXZfFnFZKriV7RO+48Incrl5vlQSrOH
	 DDj6aA1gsvx4xnZw6cBehfz5nEM7W3fWVbxQr24BD4nJSuQCGZgd23R835vZh2yHz
	 Zo/dU5/gHWhdO2iikGYYajFAVo0WP+Dh7bGFS0ZB9LyHHtx0ZhWeH70XZo0/mYAzB
	 f76LtdFz2/+QqFqwTjFUBVAOqYRYDvj3i45QP6uibsR4wXjF0YZ9lujo0cGKJwSfY
	 8xGl15rjYkbPP5v8eA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N7QxB-1yZ4ZS2Gmj-00z6PY; Tue, 01
 Dec 2026 22:19:15 +0100
Message-ID: <5587e6a9-13b2-45d7-bf2c-502303db18aa@gmx.de>
Date: Tue, 1 Dec 2026 22:19:14 +0100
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
Subject: Re: [PATCH v3 1/2] platform/x86: lg-laptop: Fix possible LED deadlock
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 matan@svgalib.org
Cc: hansg@kernel.org, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org, daxter1992@gmail.com
References: <20261126151735.442375-1-W_Armin@gmx.de>
 <179613663864.15932.16598916582355354661.b4-ty@b4>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <179613663864.15932.16598916582355354661.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:4RsVRDG/p8kWzcLQqjOoWMD71HuEERUsNp/KVEw8dvl9s35CYhL
 8Pe1V3U/0Dcmu+iVuT+u6w6EqgMswiT3/5yguwjJKUQCyy5a3cmQL7rMrNiPRbrK7MTuGWl
 4ai3fFe6sO/ujh0kfF2V6f8w6CTno5xZleU+2u02I2T2+bXwI5ORl02fKetBRrtc5xYFwXX
 wrIgWMfnwSMQBX1mifcQw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:xbNb3OYfD0Y=;833syTqP9/U34/CcYwruu2gKDbY
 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
 fyormdwC1TqnA7mt8LInM=

Am 01.12.26 um 15:50 schrieb Ilpo J=C3=A4rvinen:
> On Thu, 26 Nov 2026 16:15:56 +0100, Armin Wolf wrote:
>=20
>> Calling ACPI control methods inside the .brightness_set callback
>> of a LED class device can cause deadlocks because this callback
>> must not sleep. Use .brightness_set_blocking instead.
>=20
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.

Thank you :)

Armin Wolf

> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>=20
> The list of commits applied:
> [1/2] platform/x86: lg-laptop: Fix possible LED deadlock
>        commit: 37d8b26727ba0ae78c44814ba5a1f423e5ba3764
> [2/2] platform/x86: lg-laptop: Improve keyboard backlight detection
>        commit: b354a3c972b6cef862da3ac525b16b04c461017c
>=20
> --
>   i.
>=20
>=20

