Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482963;
	b=iGjPD74REd6PzUanUNPeARrDQ21d3V0RDeU8n3vG+fA8KRkj2j9t2rb5pCR+toqmzyKF
	 BMg1wCO8rHbVLTZwJ4bLpjAZlYu00/OrYICLRiY6HAROUPY80Tw6OJsiLnRdlx7BOxUr5
	 5zid5qhOHSnj+Vpq+RsdHHN11HESz6U7nQAqkmGWOYtaiE8AbKjF5nhkdYhWJxPQyTRAk
	 T+D7q2K/FPzAJSzYNRbrlY6dsoooAL85n+zazx6JiGTaDcBM/2GO3i8A68a2SRH98O7eI
	 ICUv39Db+b4YqbBPXY6b1FzT9oed9hnX75dmXPCLeoMVKRmUlX8c+BgBvc4Vx76Cuaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482963;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=b2D3inCYFu6N8SVPKpQNm3iR40kJj9L84iZVO+6wzfQ=;
	b=fnva1UGl9pudF/7A9YA7NCzd6P/bAVV15euKzSbIsy3uyE6bNwMJIpfwfxV3QsPDO/+h
	 OBMSSsrPlIq4Wv81KfbtuweJ4qV8oBzcR0qiWHOuFHDByTF36prSX02quaJkGWbT9JnOZ
	 sZld5ViIQFPOHXEhpa6PN232dLN0Usds2Zn6B+cZZuPURCnG6+64//+f6lg4HiXwKOplG
	 KPDYiPawdWYm4pJw+kL5Xok53DxwPNsfyN90fug4RI7lHKxxNKUcv+WPGdqWtpfHtWwN6
	 Tc0zmkPRyV6xcL8bn6H58Ym9wVTWljq03wAqHDQT0MrAbUlhwJ2dUngBs+0I+WBbIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e9ySYkar;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D97606A31D;
	Thu, 17 Dec 2026 04:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e9ySYkar
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797482959; x=1797742159;
	bh=b2D3inCYFu6N8SVPKpQNm3iR40kJj9L84iZVO+6wzfQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e9ySYkary7bdstw1XlW7DfJQt5hBAfaZzie1GxjiVeScmQkUpFUgvUicZnfH9ij74
	 nyXVGUYFalEfMDZlqhsywW7RJxw8/nvjgB2Hm/IWnypXqP7gSoU3/VB5p3EZHbArib
	 xhxx9j12zF//LZp4Lba1Ejtv3JTaQNpm/dX0uGjse1DgQw8j0M3WrX9WUdLrTq9cN4
	 dVqFGHOkpPD5nR+ITBkSeS3ARsEHuFZ5Oh0FzdDzBvfKVxAiZ2TJe2abA7c38DlQaf
	 0HyB3+gLyqglTDDDFy1meyR6bGBmFHf1yus9BAIB8a4wM1ykI6ILMCoW0mSbeJXHjC
	 p0N04EeiAcZAA==
Date: Thu, 17 Dec 2026 04:49:10 +0000
To: =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Ayman Bagabas <ayman.bagabas@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, "12313607@mail.sustech.edu.cn" <12313607@mail.sustech.edu.cn>, "cian.ruane1@gmail.com" <cian.ruane1@gmail.com>, "mfthesun@vivaldi.net" <mfthesun@vivaldi.net>, "testname142@gmail.com" <testname142@gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Message-ID: <UwMfSVQXhOLEko8Ac3H996Z_Q3bSyacKpnV-U-oIhayaJX4MJEnH-5OrEYcmY4a-Waj8n5p2YBddGy3HxW-hDltCosukBqUfIMT-ErLpdA4=@protonmail.com>
In-Reply-To: <CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com> <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com> <CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 4f35a64f50e8ac3dba95909bbcdabcb4cb7949c0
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

Hi Christoph,

Thanks a lot for testing all of it.

> Sending 0/100 instead of 0/0 in mode 1 would fix the first one here. Do
> you know if that works on the CREM, too?

It does. At 61% on AC, 0/40 in mode 1 stopped charging and 0/100 in
mode 1 started it again. v2 is already in review-ilpo-next, so I sent a
fix on top of it. It writes 0/100 as is and reads the thresholds only
from \GBTT, which also fixes your second problem:

https://lore.kernel.org/all/20261217-charge-mode-fix-cref-v1-1-a9f322259551=
@protonmail.com/

Could you test it on the CREF-XX? If it works, you can drop your 1/5.
Stale thresholds left by an older kernel still show until the next
write, same as with your 1/5. No need for the full log, your summary
was enough.

> I can't tell if the FMI-XX and DRA-XX accept 4 bytes.

Denis has confirmed it on the DRA-XX, and it works on the CREM as well:
with { 0, 0, channel, 0 }, both fans match the raw EC registers, idle
and under load, with no ACPI errors. That leaves the FMI-XX. I've
added Nikita Dubrovskih, who maintains honor-fmi, to Cc for that one.

> I'll drop my 4/5. Feel free to add
> Tested-by: Christoph M=C3=BCllner <christophm30@gmail.com>
> for the CREF-XX to v5 3/3.

Fuwei posts the series, so the tag can go into the next version. On
battery the CREF-XX EC refuses every \STUB call, even a no-op one, and
huawei_wmi_cmd() turns the non-zero status into -ENODEV. Fuwei, could
you skip the write when the profile doesn't change and return -EBUSY on
battery, like Christoph's 4/5 did?

Thanks,
Eren

