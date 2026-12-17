Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544021;
	b=ijS0ScAqbPX2B5umDtQ7ANTipPkMQirVU/ooO6xnf86OPd0quAMcXr+E6aXlemcBprBH
	 8YjVFhmGhgsrTlPhNKJMt+Nqg2iDgbvSuSK9kpXKm1+otH3vWhNeqic3e/cnMlXxbh7Pj
	 WVSuBvXN/m567NEN6T3KGuTzhJ+v43GEPmhJbmR6ZMWiIH//STwFGpcm58UI9ppFUE2zR
	 HbglHbs6wxnnnyMRsi540IZfoo4r6EWwmU2ytQWIQh4c0Hbeal0hlAARAsDLrSAPqIA2f
	 yav496dI6x17c1fHMZYTljAWXUz7SHudBb9eoMqqp+we7ergSdfdA5PZFySkkWOJJLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544021;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=uNv1gX/N625O1EmOmV3BnJiIL7CnSaE5Pc0PiA/OM7c=;
	b=gD1NXRo/DG4AYAY1skNc1TTe03yvESWqMpjSv4x+lWZfM9ofZxBv0eB6DACzjGiqLcz/
	 PygYQAZp0abq8M9/TY+1OKtt4S6GisfpwvBHe0NHtmDcQSJpLxkohKcgBpgNTMTNYtQO2
	 3hyjUqX3ulLJnFMlAbKoH1HoXqmBSfIEJMBHtIO+ncNL4xj56BcwlVuUZRfUpUBkW1GxX
	 C6RpouT2dmPS/8FoFyVXxP3VSLMTDiK+WPM2Cv2mdj6wrNOB42Cis/KfzmEoLWwt2MoKE
	 roEAd30WtKrQGzkVvkHqM7ekSCbtXFnw7BbDZPARVMCzqEFVV40R6l9NW2tjgA6EElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=hP53aHIL;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04395606A32F
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 21:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04395606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=hP53aHIL
DKIM2-Signature:  i=1; m=1; t=1797544019;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:QtJA0XM7ZYfD3vyFhe1X2MeMeuP4
   Ei5BPa5Uk6f6Lbu0U0c7EYj9mKsi5VIqMo7yyXWtGDDePoq3Hdc6lmqlmLhKyoGbq/1B/P7A4Mb
   iaiX0xKkQcS72QxQhOR5dmHZzR943VhaMT4Ef1IJDpldlRoUHrrhH/bezYmvyKsHKZAI9MYIJOr
   PO+NdfnXkZYr1r61hKuUvFEB9hdeOj9ivHeS+4Mzvn3pCYnbYVXDEkQYvqs8kEGUNOa/QotyMAx
   xcnZiwWxw8cEp+zqlQa7LxFvuS4HAZtRhYeKJWGaZ2dBd/YCP6VdyHN3SeE1m5F0sHIVqeq+ybv
   +GCPy3GaVkYkCw==;
Message-Instance:  m=1;
 h=sha256:
   MqQeOl14pF9B5zR/gVNyICcfraaIG6yWSAS69LDZes8=:
   5eQekN/QSuWlK9Bee2bYEMIo/JQT+egaDSkxqO4m0lg=,
  sha512:
   UojDsGcewG0xojNzx6P+f7y3M7d3JIMULRtQVfy10kJsGrDnCueeC43iqyhvWTeQTVzU32oyGfLnlmGtQNoy2A==:
   sY5qkx3FtulQyL49wkPAPtppuNaCBw28Fgd5iCqJi5FLOweR6Rl4GlIgFdZviROunRFaMMZS4esu6Gb+/m+Vjg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797543971; x=1798148771; i=w_armin@gmx.de;
	bh=uNv1gX/N625O1EmOmV3BnJiIL7CnSaE5Pc0PiA/OM7c=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=hP53aHILWh45JB1PNm1FFAptMSQIbxyR5HmgZmSoUP+HQwc29Skrq3pxOwHvEGVz
	 LDmmwtIJDpxebXz4WEVdUdVz/FaDXRDKSbRnmZqCF4CZ5DTpVCDKB6bY9BV7i3BvU
	 vxJuyEc6ivnu9GGNbMoWzoSZ6UTBceVmBr2MH0pARFdUyndmrPHWwzrvI7sgXs6Ll
	 GUlNEis0V7+pz+a28bbFusB/M5a9+eoVR0zDJ/kOuUX/cw6V5DQrTGuxVndOcggWJ
	 piav977Lifwa1Ic9hpC1evnPGyv7EkrA0GitllJCgrp1yySacc8q3er0SE6Jejr7E
	 e1hFhHEgt4idWE/OQA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N0X8u-1yYSnO3ZxM-0154oH; Thu, 17
 Dec 2026 22:46:11 +0100
Message-ID: <d5f2a254-7f1d-4494-baf9-55d8be60bbb7@gmx.de>
Date: Thu, 17 Dec 2026 22:46:05 +0100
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
Subject: Re: [PATCH v3 8/9] platform: dell: pc: Return -ENODEV if SMBIOS
 replies are too short
To: Brian Mak <bmak@nvidia.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
 Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Prasanth Ksr <prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, platform-driver-x86@vger.kernel.org,
 Dell.Client.Kernel@dell.com, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-9-bmak@nvidia.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261207221954.74225-9-bmak@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Ys8Em68+8zjwrdIKizRlBtiAzX73mLlvEXuGpFDTJu+VIOcV9cu
 JMZ6kwZQSBT8E+ylDC1Xl8j4GAQEMduPvVf2G5eJqd90dMRDBo29fI4lcaZYDpxljfbYroO
 uhsgi+zimSuHQuSOAwoYMNXkI4JrCPhCyGBgHJo7WbmEEBAqmVCIKxy3SNmCSXjL77S2Oej
 SSNnE1AEBordBVBIQepPg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:lmYwCyOYPII=;S4ksYNOLJV9HfFMyQLWZzmDyzgh
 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
 HLX1I58cFwg81jD

Am 07.12.26 um 23:19 schrieb Brian Mak:
> Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
> buffer-based WMI API"), SMBIOS calls fail with -ENODATA when the
> firmware's reply is shorter than the request buffer, as on the Dell
> XPS 16 Creator Edition. dell-pc then fails to probe with -ENODATA.
>=20
> Return -ENODEV instead, so an error doesn't get logged.

Hi,

i do not think that this is actually a good idea, silencing errors=20
without addressing the underlying issue is bad practice.

Would it be Ok for dell-pc to fail probing for now as long as the other=20
dell-specific drivers (like the WMI event driver) continue to work? This=
=20
would allow people to start using basic functionality until either Dell
fixes the underlying WMI firmware interface or we add support for=20
whatever SMBIOS interface Dell is using on aarch64-based devices.

In short: users should notice when a particular driver fails to load due=
=20
to issues with the underlying firmware interface, so i do not approve of=
=20
this patch.

Thanks,
Armin Wolf

> Signed-off-by: Brian Mak <bmak@nvidia.com>
> ---
>   drivers/platform/dell/dell-pc.c | 2 ++
>   1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/platform/dell/dell-pc.c b/drivers/platform/dell/del=
l-pc.c
> index becdd9aaef29..f8a265172fb8 100644
> --- a/drivers/platform/dell/dell-pc.c
> +++ b/drivers/platform/dell/dell-pc.c
> @@ -264,6 +264,8 @@ static int dell_pc_faux_probe(struct faux_device *fd=
ev)
>   		return -ENODEV;
>  =20
>   	ret =3D thermal_get_supported_modes(&supported_modes);
> +	if (ret =3D=3D -ENODATA) /* -ENODATA if SMBIOS call reply fails valida=
tion */
> +		return -ENODEV;
>   	if (ret < 0)
>   		return ret;
>  =20

