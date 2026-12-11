Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020639;
	b=DJo8NcO90G0hDOOj5BfChxhcg3lfdC4SMSXNYEANu1DphZhrhCC0X3eXxci5ojKSfxnt
	 oAL++sQrZ6zKDDYTONWijBwg+xO3fBLyDtguvoBrOOVebVy41QYvmcdJiUiSWp/NFTACf
	 dv2mRj939SNsWpXrEzL7qb7oeHt3nASBLOk8B2++NK2KcavDtt+cc6rfVUPr5uBcft2yf
	 W5lO+LmQhxx44YRD+GJucuHykfO1hX5PGt8ogYC2NQmauiAHRw8yToo+4ovks69UkpmRG
	 U7TRt6t8WK4hqpUQIzGvYTt024370WIYJQv3VecewRXhFmmnukuuH1jExXnc87ecHvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020639;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=6VV5O64TqW4/xKpIBIAf/tPnOAAomTF9RDVSOmDQHgs=;
	b=QqiKF6cH0/HHU8Wjal7TtJv1CJqw1Xbe6SxKF/Zh3acu+Pu3WOegNm3rUfS1refOYJ1t
	 T5lZrbKTa4f38LsIr+Bw4dD9fMgmnCdtbyL1ivkexKMASN87jjOx1lFoZ9Me8kPzncPzU
	 FD2E+5HlVz4cHnJujmpqmegkW+9Z0h04h/Rr38AQruMeV3Sf2o2QEotHKH8EajklfLHid
	 QiN+vk9dkMAXdvqGvAMbgnqVqiLe7GNycDFxyUXgRoBeZVBzM3j6UssSNIF6dC8KwsbiO
	 MsiWug8qvgBFHSaKBZoxJ6ExOUsbSsRmUmLr/8FODhctu0xsgLpsKIh0XcdyvyWxHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=kjNPpe4i;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17FA606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 20:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=kjNPpe4i
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 15980FCC27;
	Fri, 11 Dec 2026 20:23:50 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FlX2kpcl7kBi; Fri, 11 Dec 2026 20:23:48 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 2D48EFC29B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797020627;
	bh=6VV5O64TqW4/xKpIBIAf/tPnOAAomTF9RDVSOmDQHgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kjNPpe4ie28LomefpWpH+IunhkZynYm04fYKGQMTs2Ud8OBjw9pGWc6TMvYLmHYui
	 adhvp9FQMST0iiWHmfkShTUIwZWos4gciAgmMHuKNIwEs2hJgQbR1U+LJpSh0Nnq5e
	 2icMtSCP7/KM07LFBmGxEWLmR1yLA/towQ8DtSUNNfSQ0x6tdd3jkwesokG3XL49xq
	 C+uCtVq+RUkdjhn+VHuvZdh0Oou98W+OXtnQXHP2IFgEf9Swu112ydeYi0bMl6S+Wf
	 VTuTECSHf1NA8EF94nrvnm8GHMG551vRc7WSl8nDtePV+OlfD6JuaFzjPmB9L43NJ4
	 Q53vzvsBzEw+w==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v2 3/5] platform/x86: huawei-wmi: add refresh rate toggle key
Date: Fri, 11 Dec 2026 23:14:33 +0300
Message-ID: <20261211201436.79072-4-mfthesun@vivaldi.net>
In-Reply-To: <20261211201436.79072-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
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
index 809f03a98..fd96f5b06 100644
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

