Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427799;
	b=kCu3eUfhcsF5Y3VH8oJu95/Sa+KbeTK7Q3DIb8jgIHEs3paq3x5oHPYO58GJb7rUObXk
	 sUAK6hdQw6PpR5ZyJk7A2vfVK6mD2vIKLWdpfX8Eadac4p8xa1DThVgVMqbhg++kuqTXP
	 hoGrQgMTH70HSe/rGRz+QdGl9Bs+DLGAdvRMDIK9IhxgFoSidRK7+EQ3pJM+5fva4mFc0
	 C0mxlYkpI+zdPi6ff80z9zaHrCAH2FPibExvaOC2NPkk28y63qvnP3/eLk65bdjrwq7c5
	 lZiXz6dN/ZVuFexwGiLrPX3grhEl44LUOYizWqFqTa+qo/wMvnkvyaupZoqr1BGssqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427799;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=80G/Q1E6rFHvq/e6K63bh8hx9d6G7Htht8T3h3oRN94=;
	b=e9OCPPwRnz9NzRbsuEDTiTrZZ/AuraaGKLsD9rVPBj0UAOUi01pyZR20Yu3TWlx4ouVZ
	 aYQZ+C5GaQeFKLj/yODbaG4UtsP7fl3tJCkI2BfZ097G1DJocIxMy1Y6R3GSM6wQS+k8D
	 ME1Z5FUG52Sz7BAu5JsvkWwxxaa8Rqc3AhB0SzyHBweT9oTIWsp+WUn0YjrHFLbNgApIx
	 ihC1y3EfdFFWJlS0qyy4NS6NqAqV2bC2Yc79N0S1qva2NxPODbvlk35DRn+e90hWE0lYR
	 hpof9N+g+bAgigh+0zzShsPkLjqIYqooHQLsryyubQEA8HHPezn6g4nmekBaiVoBSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ILOHgUS7;
	arc=none smtp.remote-ip=95.215.58.30
Received: from out-30.mta1.migadu.com (out-30.mta1.migadu.com [95.215.58.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C33B606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 03:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C33B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ILOHgUS7
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=80G/Q1E6rFHvq/e6K63bh8hx9d6G7Htht8T3h3oRN94=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798427797; v=1; x=1799032597;
 b=ILOHgUS70nC5pkL6IL0gboKq7KLf2FqiDQhSAbpXR8naXZ4g9EbhuDjbyKH02nyGc2E4tKir
 cM4/uPrd4EdkL/7g/7PzmJFCvsMy0CmddvxHqxUf2Yd3p7d3hLeNtTzdzn5ZdLZxoJBNi7KYUH5
 ZcFDSD3gd/VfnGxrZyaSsyr4=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 00ecef32a7deab1c;
	Mon, 28 Dec 2026 03:16:37 +0000
X-Mizu-Trace-ID: 00ecef32a7deab1c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 04:16:29 +0100
From: Denis Benato <denis.benato@linux.dev>
To: luke@ljones.dev
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
	corentin.chary@gmail.com, yaseen@ghoul.dev,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <f20a64b7-688f-46ca-8de8-53113b765157@linux.dev>
In-Reply-To: <20261227214655.72641-2-luke@ljones.dev>
References: <20261227214655.72641-2-luke@ljones.dev>
Subject: Re: [PATCH] MAINTAINERS: Remove myself from ASUS notebook drivers
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <f20a64b7-688f-46ca-8de8-53113b765157@linux.dev>

27 dic 2026 22:47:17 luke@ljones.dev:

> From: "Luke D. Jones" <luke@ljones.dev>
>
> I have not worked on these drivers for a long time and have handed
> the role over. Remove my entry.
>

Hi Luke!

Thanks for what you have done and our jorney on driver maintenance, it has =
been a pleasure!

As you can see one more maintainer has joined me and I hope many more will,=
 and with great joy of Ilpo too reviewing a lot of crazy things :D !

If the itch of fixing things returns you will get a welcome back!

Acked-by: Denis Benato <denis.benato@linux.dev>


> Signed-off-by: Luke D. Jones <luke@ljones.dev>
> ---
> MAINTAINERS | 1 -
> 1 file changed, 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccacbdb..0153f367af3f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4261,7 +4261,6 @@ F:=C2=A0=C2=A0=C2=A0 drivers/hwmon/asus-ec-sensors.=
c
>
> ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
> M: Corentin Chary <corentin.chary@gmail.com>
> -M: Luke D. Jones <luke@ljones.dev>
> M: Denis Benato <denis.benato@linux.dev>
> M: Ahmed Yaseen <yaseen@ghoul.dev>
> L: platform-driver-x86@vger.kernel.org
> --
> 2.54.0 (Apple Git-157)

