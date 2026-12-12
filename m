Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069681;
	b=R+ubpcUNg2UPVjrG8/H+CIq2JTXAInlecnQd1ttMLn/JpMCrY4vTy9YXapgN5sAgj6aV
	 +YdIHeA9hPConvvcU0O42RVQX4sosnPpv9w4Hmj4AOZzl2jrZbD0yAHYNd+mV97PXOKXy
	 8qH6GfA3wdWKGEQVfkvtAdyI5JP7N4HCCWh86g1XspG3o8IS0+v7XT6UoYnEkwKsw8yfw
	 VwxSgWgO1HfWgJiD5YMNH762pFrQaqHd7DAOtIGkrJvaCmYLiNzoCGA3is2ZkffaBAe9v
	 eazD+J7NDFaMrYYkCDxVRABPG0j5X/6Kwb9mORyRGRj4nPNCD0YVdllweF5LBALQBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069681;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding;
	bh=XNfXemxorXwKnJK7UeAOQodMEuw+of0jqGxKOf+/+lQ=;
	b=YUrSOyEQwGM5uDOfnK/fvAJLUstgx9pNXbo59ppP8Utg75Lrfznp0WY+CxbFB16GfhRk
	 WZqPgcdIKWAHngb3xSbLh2khIYRrqHjBuC6XeW+N+jHSpD9INjV6mLsKI6QEg5yLM5zRo
	 YUKBqRGYUtpR9Hi4bcay5Sl13e1K1ZjEJxmLKSda63roCCOF43lcyrpj1wM41Jw4OPSC/
	 7asCv40/Z59CYJdmR4EKJrbD9O+IAQ4G6fE6Jujjq5p4RFAFDgk622j5sSbsOKKER3jfp
	 aG6xAL1/jmtpqNm4RGE1C4B5Kg8DbSkcNPYXJ0q28GqCvf3r7+4x/iZ8ub3BatYYq7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b="FZB/jQyQ";
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0DC606A32F
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 10:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=FZB/jQyQ
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id B0126FCE1D;
	Sat, 12 Dec 2026 10:01:11 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDaTX811ZjKS; Sat, 12 Dec 2026 10:01:09 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 78DE5FCE25
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797069669;
	bh=XNfXemxorXwKnJK7UeAOQodMEuw+of0jqGxKOf+/+lQ=;
	h=Date:From:To:Cc:Subject:From;
	b=FZB/jQyQ7dpa3nG20iW4CguG8U5TxV3u1hDHx2tjiCMS3PB8jUnVQ/oXyWWefSQIa
	 42fqsbQh6V/phWGqN6+QQjSSL6bs8AKc0xeXBJFeinR5vYYFl47zmQQmhm5u1kNPvU
	 5NwNvYntmTroO+MDNaOSBV/mDH1ZjoZ107O/YIILHjxEEyUlpxExpUdqw0+JAzVUx3
	 m3htsdIQp88vCdvOVgPWfeQJzknNzwA6hhjgVy/0RhHFqBxCKr6oHrA8ZGEGX1G9AQ
	 uKUwjqzCz1NFqVqVBG+Vau54XvKHUfbb73//Meg5qMeLQf1jBd++sSfoUNK7nG7qVu
	 aIrJcn/HMItFA==
Date: Sat, 12 Dec 2026 10:01:09 +0000
From: =?UTF-8?Q?=D0=94=D0=B5=D0=BD=D0=B8=D1=81_=D0=AF=D0=BA=D0=BE=D0=B2?=
 =?UTF-8?Q?=D0=BB=D0=B5=D0=B2?= <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck
 <linux@roeck-us.net>, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>,
 Fuwei Xie <12313607@mail.sustech.edu.cn>,
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Message-ID: <063be69bc6cc8de0db58b2fabad44496@vivaldi.net>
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

 From 836aee0177f61672b38c1bb978c8aa33aa829390 Mon Sep 17 00:00:00 2001
 From: Denis Yakovlev <mfthesun@vivaldi.net>
Date: Thu, 10 Dec 2026 09:20:41 +0300
Subject: [PATCH v4 3/4] platform/x86: huawei-wmi: add refresh rate 
toggle key

On the HONOR MagicBook Pro 16 (2024, DRA-XX) pressing Fn+R emits
HWMI event 0x2a7 to toggle the display refresh rate.

Map 0x2a7 to KEY_REFRESH_RATE_TOGGLE so userspace can switch
panel refresh rates.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
  drivers/platform/x86/huawei-wmi.c | 1 +
  1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/huawei-wmi.c 
b/drivers/platform/x86/huawei-wmi.c
index 19c3bcbf3..2793dd541 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -104,6 +104,7 @@ static const struct key_entry huawei_wmi_keymap[] = 
{
  	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
  	/* Touchpad disabled by the EC, see 0x283 */
  	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
  	/* Keyboard backlight mode changed by the EC (Fn+Space) */
  	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
  	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

