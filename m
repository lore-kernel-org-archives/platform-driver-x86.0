Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928392;
	b=FGhRY7IirEKwuxj/0LLAaU6DSJmtGG4N9xcXqNaDYWI6y/mU4jYRdZznJ/3nuisXdYzn
	 ar3h+arwM2w5cSNVxX21+YTexvm+AUMU7pskvr60Tpj0aMToFNk93f9w7FwGxPw68rre2
	 mZrSs0C8TtF8ItZSilB9YQ2KnC99y3LxszuioGhRjFY4dy0TQ9ZpAohoH3mS490PIIyqt
	 TqDG15iEJesdx+bkA2GqG3xRKnOJagiq6fAdjhWZCFzlYuGhSOCst7XyYH+AUGKseEYeJ
	 wNaK8f4axifephIgkpBgtH4v55quthnis+X/Sy74vkaaboHzJX9AcHfsxmcEd3QSmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928392;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	b=uAdS7Cpo5zr0kV6DZhK89t+CqSbIa0Xs1caWkdPykaSIhzfikvL0gx1Wa9mUwe7U30Ls
	 FxI3xNy6rKLZ9/d06W+zuzrdmsXECmw0n2X44jnyIQM+pF7YpKJtVLFhcWXIVvMUd57jy
	 u42hsyiHf3JyxjEo1IWcqHFBZ4PRyCnS0ddNjxQlHn/4v3JXWpeRf13hCFcAKRuoel0M5
	 GM1fQUSQ8CSCL1e88S2I4Z3tqW2P9DKVKiS+uffraSNgRXLE2MJkgEFmsbLuMFRtNo+zh
	 Ln9ry6I/7QbSM7CvMDxWjbvGENCKNM98lv9gMHbd3fw4bnp5xtb6lTCYU/L3UcG1Y/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=bti3i0E+;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9117F606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 18:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9117F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=bti3i0E+
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id A2E22FC2FE;
	Thu, 10 Dec 2026 18:46:01 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ljK6WZ6OGQA3; Thu, 10 Dec 2026 18:45:59 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net B52F7FC00C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1796928359;
	bh=RPYyXdVqnuBEXJ8wzCvrUPm0wOFI4y+e4Z9AB7mDuLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bti3i0E+75ykI2uZqYP41vr6OjI3pOtRLczlgysKgTr53GClgSR+rOjljiJ1efn10
	 o4/f68mfe4HKWkWseNfftz3O+5ivBY7no9On/kFrfz3EHNDvAQiYmkr2BiBY8bPlNq
	 ZCX9wFeh6VDhOJCsDOmueUjb7CFoJxDvIxQZk34YR0uQX9CFw9qrqYWqeWWPcX0tk2
	 pjSAOa1RUrLxd95hrZfvElnTw9APfZ/1OUZEa3ymJa+7Cipgphn/4YyyuCeMWoWBl5
	 j6siMlH2m1sA3uzgtEfBTeKV+TcNZXZ8wf9THJwBEVttu7bC1z6D0dvE7xNQx7Ow6k
	 TDhxj/cjD+t1A==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH 1/5] platform/x86: huawei-wmi: add touchpad toggle keys
Date: Thu, 10 Dec 2026 21:45:45 +0300
Message-ID: <20261210184549.20798-2-mfthesun@vivaldi.net>
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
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

