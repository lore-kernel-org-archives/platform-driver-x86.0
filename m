Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028641;
	b=hSbnUw/vnEHw343zt8W4Zv57tCWLd6sbmHgI+9RTJRu1TUW1v5/RrmyWcZOYEqJWkD+x
	 6loYJDsXTKExJR7RMDWbugrYaHuejneSGh+g7s/DU3thg1xMS6eftsABhKAqK6CqawiL1
	 vUDcUuY+iRLh4Zpw93Gp80vdwH8+rluNC4XXa+YuIR9XKbVElRh2DX4otzLvGUGFh0uBT
	 o8GVpbgBOVXICbZ7jd7+ifGKVGkJgNhQHqHG9jsVa58YhW5rD3HyIi6aFEKYQUvebxC4A
	 2NCjE6CTIJJBbdrBR4/tHZ+rojXaEdLG0XBDSGjIZWs8MiXDm2eF9u0+/n3wl7Mo6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028641;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	b=FuvOPLywz/PvRWY0hcbh6MXYsXjZ/PJWoHhG22DvEAJWdr4qZgRtVOFZ4ta3w0kEUaFm
	 rRKUSe4+HtJZJmIX7xOYD0vQW/7ovRaOBJax+vzJ0GcTA117K4vIAI4aYHKznOEPWdTEi
	 e+LzzOH9r8eiCBnruF+zVaH/At7PhQO4XwvF78y57GFI4+k/iddQzArc6CDlU0VaCKFUF
	 gH8jcjz45GdggoVSHPt937WRao6UrUjL9++bPfIJPy/qnayt2mGxskpEq/8OElhxR6moM
	 4Z1fC2pe+fT+/W+MXxqXwpG0s/cpFYpDdCZ0w7+6mcV79pErGcGTIx2BnHIS8K5xMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=qc8sMi9Y;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9494A606A31D
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 22:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9494A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=qc8sMi9Y
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 03E24FC223;
	Fri, 11 Dec 2026 22:37:11 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c40T6RY_vu34; Fri, 11 Dec 2026 22:37:08 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B4411FC2C2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797028628;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qc8sMi9YMLna/v7e6XKTIhRywMl4vAh81s48zQJeCQdkcopm18cZOwr1G7GgEK+Kt
	 LvU6FqYtFlS+CMTRm7NFvjnGVmHv4L+9BVbMqXCBaWAHgqxzkpFS2Ah6oT6rCiGTzZ
	 jPsCY4HHhqVq7yEpaGdh1Z57U+9SMXgZnECbuXw9RGgJE5f/aBIWJgQX2nar2Utb23
	 mmWbR1jrIWeLM9gNTY/4VA02pJnSUQHvVG2UF2YEzq2Cst+MFajqL2cJdfDsFeCG37
	 neHwB99bm5F4j3nzQ0kFGTcN2YhvdA3kUUpCpmU8497haAQBZdx9DLOM81In3s+7GI
	 fnB2KzGQxyBJg==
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
Subject: [PATCH v3 1/4] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Sat, 12 Dec 2026 01:34:01 +0300
Message-ID: <20261211223404.113450-2-mfthesun@vivaldi.net>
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

On the HONOR MagicBook Pro 16 (2024, DRA-XX) the touchpad key (F3)
is handled by the embedded controller: it enables or disables the
touchpad itself and then reports the new state through the HWMI
event GUID as 0x2a3 (touchpad off) or 0x283 (touchpad on).

Map them to KEY_TOUCHPAD_ON and KEY_TOUCHPAD_OFF so userspace can
reflect the touchpad state (e.g. desktop OSD).

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c..6671bdca1 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -75,6 +75,7 @@ static struct huawei_wmi *huawei_wmi;
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
+	{ KE_KEY,    0x283, { KEY_TOUCHPAD_ON } },
 	{ KE_KEY,    0x284, { KEY_MUTE } },
 	{ KE_KEY,    0x285, { KEY_VOLUMEDOWN } },
 	{ KE_KEY,    0x286, { KEY_VOLUMEUP } },
@@ -91,6 +92,8 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x293, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x294, { KEY_KBDILLUMUP } },
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
+	/* Touchpad disabled by the EC, see 0x283 */
+	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
 	// Ignore Ambient Light Sensoring
 	{ KE_KEY,    0x2c1, { KEY_RESERVED } },
 	{ KE_END,	 0 }
-- 
2.53.0

