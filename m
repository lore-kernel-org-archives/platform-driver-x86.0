Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069213;
	b=Grc+VPw9tm0J7oHg6qfy2iSiwlYhzG34tHv5QwBFZQwL/RgLtxNYDMsdOhNehjoswAWa
	 d5gAA8FjC0QvJUm6PysS8HR/ubKCT+4Qy63rRjuQgcyKmU3lg4/L4rbiOZDKX7KRtb16n
	 Js5cZGWHdQ1B4IX5hYp6MCgvApyGOaq/y5kFPoEdRT3PcTFzDsqg7Iq8HBpsNEvi4vTss
	 BvwxbPxIClzIZf+Am/fx+yUyHDI5GA8NoLZBjTCt00Pfe2MNyjR7WIzzYbgQtCkMaADmt
	 CRJpY9vVAx2W6uv6MOFpr/BMvoE4XvaAOXqXKVkQxfI8apWTkJuBIPJSNntKzNNie0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069213;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding;
	bh=nF91WNEc8mW95N5jVqbpHw3hKqa5N8fr76QuxTxF2OQ=;
	b=22iI1PIfu3//k24ZH98RofaBqnXpvtsVBD/ly2O73d7PGhNrlgZezAzYWoYQXJVYfOwA
	 HWqTR70D1IQbcGJhSHTHkHb6nyKVgd84vXVaZPO9ZuwoDQTqECotATHkuBq0Gaj9s615N
	 Xc0YCOAbk4NuEkeeiRpvjfeQt+fcO18bGc87AEXgqBOP0M6ois43Z4BSuztIIwYM0MYu8
	 Xje3mwRfslyEgXJeVQgNWL6QMilIXKQwgfHjNLP4Ik0F3RLeR8sUusQWcBlbvihnq0vMp
	 g5cySutB3b4X5HPGiLc0YgNNGNDYSjVFwrOpjACBC2BlVofcccD72dhJhAlwcb1x35A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=ACpDC0Ts;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EA4606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=ACpDC0Ts
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 166E8FCE20;
	Sat, 12 Dec 2026 09:53:23 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2fTRgIDKx4jy; Sat, 12 Dec 2026 09:53:21 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net E9C7DFCE14
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797069200;
	bh=nF91WNEc8mW95N5jVqbpHw3hKqa5N8fr76QuxTxF2OQ=;
	h=Date:From:To:Cc:Subject:From;
	b=ACpDC0TsUAF1Nj3AAh96n0M1M5HISlBswaCbtlIv8NqM5bx/xa6e5zfrJ6K7kqHJF
	 NzZJ5pcEWzuWKEsLa7UTc0iJVyT+YNaJtDPF9MXMXdLdgf7Z1pvk5T5kjY2juhuroY
	 EMSQjOomBCSb/CxGuwyXlHOmwvInyeH5UhClC5Z6FYNfHLoaZ5nq3Ct0hSTp78+NwR
	 u8ffqH5yuSHY18r1iDKUnU6cCqdWqAPb7mREZYR0CHce7wnwh5m5p7FkKmDpm0iRtk
	 9l0A0S8/qnkQwECW37dB6a3z09Th4taXs8F/UMULF3mDDpnGmqmfnhfq6qd+enU3qb
	 w93c4AkiDYmig==
Date: Sat, 12 Dec 2026 09:53:20 +0000
From: =?UTF-8?Q?=D0=94=D0=B5=D0=BD=D0=B8=D1=81_=D0=AF=D0=BA=D0=BE=D0=B2?=
 =?UTF-8?Q?=D0=BB=D0=B5=D0=B2?= <mfthesun@vivaldi.net>
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
Cc: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>, Hans de Goede
 <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Ayman Bagabas <ayman.bagabas@gmail.com>,
 Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] platform/x86: huawei-wmi: expose native firmware
 power profiles
Message-ID: <e41a20c878ae9606acf35be9b9b4c7ed@vivaldi.net>
X-Sender: mfthesun@vivaldi.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

Hi Fuwei,

I tested your v5 series on the HONOR MagicBook Pro 16 DRA-XX.

Using only compatibility adjustments for the older Ubuntu 7.0 WMI
length/min_event_size API, with explicit length checks, the unchanged
profile code passed these tests:

- GTUB/STUB registration exposed balanced and performance;
- balanced/performance reads and writes worked;
- battery, Fn Lock, and Huawei WMI input worked;
- Fn+P switched balanced -> performance -> balanced;
- performance was preserved across s2idle suspend/resume.

I also found a robustness issue. A separate instrumented test module
forced EC mode 3. The EC accepted it, and the next read returned 3. 
After
reloading the module, the initial v5 read returned -ENODATA and
platform_profile was not registered.

This non-NVIDIA model may never use mode 3 during ordinary Fn+P
operation, so this is not evidence of a normal failure scenario.
Nevertheless, accepting 3 as performance, or otherwise handling such an
EC response without dropping the entire platform_profile interface,
would make the driver more robust.

I have dropped my competing platform_profile implementation. If v5 lands
first, I will rebase the remaining work on its WMI bus/reply interface.

Thanks,
Denis
