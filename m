Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029010;
	b=buCeOHL8zKdmeTFCCN8chUOlWS854O3yIoexN9FYTKmzM3vBa5JAjnhl5l7B89bcowMA
	 Xsk9lc1PJ6R28rzUsIHEPJagaL3WMrucDRihLWjb0gFeWaTVfiAo4A3iNKp4jyXPkcoga
	 OAdaY9QE4H8nCMwf9B90pphgsgkJSCWnN+xoEZan65l2IL24aRDZFTHdXkAqkxCf7Yeut
	 8Mdnw6BWXWB8MnNE+6Zq7qsFziVQbKhx5KlK0ugljfWmg7zAY60ENRLsGXz428knVPcBs
	 cO3c6kjr3BdGaXN7yDxx4cTGC/2sFLIE/KiI/IJJX+Kg4oCCHyNGL6i4gXYdMqPfiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029010;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=6za1QKW40tR/8b28ppOoU4GPcKWEumSGKpTe0kXJRc4=;
	b=r5GHWB+9bW82BcvnWgwOHtl637uYyW+Tfv9nY4naI9p4KV05Wo+KRq1wpD6oNi+P6L8y
	 keSngIT+Im6hxdWA9A+E8s/FxysOgK2z9yXKgiZ+gpVuh0PoZi8FODpUoCW6iWaWra8FI
	 U5cYbTXx2EK3pIh/2ulDiscnmlw8nEMWR9mN9OkvB1iNj8Qp+5XIgRapbLRB6KugPsq+I
	 r97irA1jG2eCKxt5P4ASCPmJ2RtBNA3PQis3RpDKG/8U+RStSuwqUMAXQ99PN6Z/xZCQB
	 8dX9pnKP2pP5BLtjbDUKXi1emgbzIcNFyK9kwEO9OGh9NVxmxzjxc/WmepRP5NTHPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=OFNONEng;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F7C606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 22:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=OFNONEng
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id D6AC1FC22D;
	Fri, 11 Dec 2026 22:43:20 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q9UqAFNML1uM; Fri, 11 Dec 2026 22:43:18 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B70DBFC304
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797028998;
	bh=6za1QKW40tR/8b28ppOoU4GPcKWEumSGKpTe0kXJRc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OFNONEngVoDHlSmRdzOkvVijehSTXJV+DV6nYoArE2W8EkADadwC2SlTB/wNLKXpp
	 DHh5QZaNvia5BmjmLHUFfDYUkN4i6fF4IBlKH+Thd7mwWHsdljd8ip+xuMPF9MOk4t
	 XVjChrW5cyuBSdUrIPMEoRPGp1W4UOMH0OkZyygbOAZ1qxb2gP1tn4kS5811zc8H2k
	 DA8cz/igiiDsLk3/ArmQk5BXZba3cSl7n///1Usf5IQOEhagvSen0xnPBL7nVYotxm
	 eIw5220AZ0mpXIfUiCWZY2QbtItyADDZuXxOOtfixGAZyIUu4n8n3j3rvdae09WB8y
	 4s7Croi9WOFdw==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v3 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Sat, 12 Dec 2026 01:34:03 +0300
Message-ID: <20261211223404.113450-4-mfthesun@vivaldi.net>
In-Reply-To: <20261211223404.113450-1-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
 <20261211223404.113450-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

On the HONOR MagicBook Pro 16 (2024, DRA-XX) pressing Fn+R emits
HWMI event 0x2a7 to toggle the display refresh rate.

Map 0x2a7 to KEY_REFRESH_RATE_TOGGLE so userspace can switch
panel refresh rates.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 8a5826628..79849c03d 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -101,6 +101,7 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
 	/* Keyboard backlight mode changed by the EC (Fn+Space) */
 	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

