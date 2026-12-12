Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075936;
	b=spdfpz7X4RLNgvqd5Bgww2Qd8n7pBMHKjeSDp41GOJjBwIIoqMAPihM0b72TOPyzB8oO
	 qy6skHVCp7L5rIOAzWSiRx/05yOVRhHhdoV1+N3p9m8tux0DQqOte1/EIFyoRVGI0MQ1R
	 zY/k0dfgAvuO172UOYetQFuAeYcZmYkhrmGM4HESa2JC1+ea9T0BxFzNds+I+79eUDHra
	 0fhcqjYnzh9wnR08mKZy538irtCFkGmZfbSZDhERSqKOfKJ2zAw2zFi7R5uJNMwtGjgMm
	 Mz/iEGR8Q/LPKPXZN5ZSrv4WmDSc4wnNIwFYB8CPZnfklVr3vZL7RfX56nnPKyxlvPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075936;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZTq59YcQiKxy80vR0GwTzv+J4R3EEG4BGBs/Kz1sHyc=;
	b=Oxmc7UXM0UsgZO0H6LoKsvfKL4IQLctUi+LISwdwoMgZTsImhyURIpdCkZgRpatzY6SB
	 V4bzUHQZWRP0/oTvUReiR01mvymUza1PVxoWwMo9RoMdjDnkk71Qdcy7EghbIz8HIFhwr
	 6HL7h/T/gHQOXSaCipekzxiBJWZGYK+MDWXkbMWwUgJwgkHACN1wrKXfrXu8+sRhsOc7u
	 vn8YTXuebdmDY5lTwBIl2g9O//DSgHAQxcVbCzc2atS1AjNzCQyszDgu/L+wwgYryFfw7
	 cEOnRAajs8haAfh2D2nLkwfiF8dQdDwphUbu52vqROGX6r46vZf7gaeou3WEaTaSRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cydkGD0r;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C5A606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 11:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cydkGD0r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797075933; x=1797335133;
	bh=ZTq59YcQiKxy80vR0GwTzv+J4R3EEG4BGBs/Kz1sHyc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cydkGD0rkjxOlK5g01Y8nCGWiENx8oFT59w/luG8peO4zTwqavOy8BVjKdNsRVl3h
	 IwfG4yVTnPFM7vdqOeqRPxYuk4umQHPmVRFEmDh/nK8mXPGrQKYznfvVEj1gFmdxoa
	 kG6p8Fds7JKN7nRp2k9vDAXCra9wq9HHC1khDL/Q2TK+YTi26BHkjyej8cBLzoeeWL
	 q0VfiVOLvu42+04AUD3N/9YVkNCApdOOC/wsh+JW/CLH6CzF8xH/BP1oRX9ifxQFKk
	 s8Hr6vdADEbY/fY1bwLNLvkGP0VgxzSPn4lZwSaPTXywwiYtT3gWkPEWySdvsG/HO0
	 +Oi2U7dH2yvwg==
Date: Sat, 12 Dec 2026 11:45:26 +0000
To: =?utf-8?B?0JTQtdC90LjRgSDQr9C60L7QstC70LXQsg==?= <mfthesun@vivaldi.net>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>, Fuwei Xie <12313607@mail.sustech.edu.cn>, platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, Nikita Dubrovskih <testname142@gmail.com>
Subject: Re: [PATCH v4 4/4] hwmon: honor-fmi: add DRA-XX fan support
Message-ID: <7R5ltgz5XZqheW73vl333rd2Mz-mmWBRJCQ_8buA-MyxEiSeNQpKEZhpYxgue0LjrGLA4YyfqnJbwD3ApKTzGtlB7vHkCXAyocS-ITJW5mA=@protonmail.com>
In-Reply-To: <0cf34113373c343b2e68164997230b5e@vivaldi.net>
References: <0cf34113373c343b2e68164997230b5e@vivaldi.net>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 039478324d9411279c9a29ba6468111e84726668
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Denis,

Thanks for  moving the fan support to honor-fmi.

I tested drivers/hwmon/honor-fmi.c from mainline on a HUAWEI MateBook 16
(CREM-WXX9, BIOS 2.32) with the Fedora 7.3.8 kernel, with one local
change: a DMI entry for sys_vendor "HUAWEI" and product_name
"CREM-WXX9". The direct \GFNS interface works the same way there:

- the honor_fmi hwmon device registers with fan1_input and fan2_input;
- it reported about 2140 and 1990 RPM, and in 9 paired reads each
  value was within 4 RPM of the EC fan speed registers that \GFNS
  returns (LFSV/RFSV), read directly with ec_read();
- unload, reload and unload worked, with no ACPI errors or warnings.

So the MateBook 16  can use the same driver. I will send a separate
patch adding it to the DMI table once this one is applied, so that it
does not conflict with the DRA-XX entry.

Two notes on v4: 4/4 does not Cc Nikita Dubrovskih, the honor-fmi
maintainer (added here), and does not update the "Supported systems"
list in Documentation/hwmon/honor-fmi.rst. Also, on lore 3/4 and 4/4
are not threaded  under the cover letter and were sent format=3Dflowed,
so b4 cannot assemble the series. 4/4 also has the format-patch header
pasted into the body: with git am, the commit gets the author
"=D0=94=D0=B5=D0=BD=D0=B8=D1=81 =D0=AF=D0=BA=D0=BE=D0=B2=D0=BB=D0=B5=D0=
=B2" and a message starting with the pasted
From/Date/Subject lines. Sending with git send-email or b4 would avoid
this.

Thanks,
Eren

