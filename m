Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197377;
	b=bcL9q/j/cK+2iWqTN4PTPt6+zAXIzMP0X/3lNaSp+VPnVN7oZZJheRHUUpWJsgVa0YbC
	 55K3VDz9miRRQsbflHQtndhWY62wZuErDoTqJqMS6wtMBpE4hbwhZkhNchlOBREH/PTB0
	 UZ6tJgiZBQ4Ovpjhzzq24kIIxooEN8pFnGgx0RMK8KigC8Dd5f8sPttDcZwV/khVwEMPF
	 JQJBESXwckAPC1J1/99xh8Y/4r4usV7P5tMg6EE25FriIO/J9F1ggeI+55cSlERKSIYib
	 LB6xeqXmXUrWR3Eydg+U9GiSeVEPrYSoEvOp630atO+YWnC0IbhMmSlhD5vJiGAEkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197377;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bxjnu0DvkfTNtamo3xCPoFP+cJlrBGWyGkKHu7fGJdg=;
	b=jjc6p9mezk4TJnraaVw/xB2V2l5tBSRprCroDd8scmgg075RnSHRvtb8ySxYRtlGWGPQ
	 6n43IXqUqVdeH2ib35Az8XVNhMz4K3MZQtvwgfOhu3iY8mWu88OuX66BYNOXn3U2sn01t
	 gSS7cCskS0hupdbC0WvWf34bhAnpKs2lbdOi/P/NThit5tapsafSWZGiNP/ZR7o5Gvc+d
	 l5rS+LmtXcZqnMTLJ9GAHGg0efNTMUG9mTCldc/cHpkeGTDfjFdQv8vDnD0Pb3aWUEcHv
	 nA3eCMzhSEUIKqb4YeWh+wrS6ohVqoFresyBB7oRuNtwInbvTCDQs/yMt9OOcG+6G0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="g6S/QNGK";
	arc=none smtp.remote-ip=91.218.175.52
Received: from mta0.migadu.com (out-52.mta0.migadu.com [91.218.175.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8267A606A334
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 21:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8267A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g6S/QNGK
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cJbN3OjVRaZZu3wUQFZUySwdKheEQXDB5pk+UkJLTvM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797197373; v=1; x=1797802173;
 b=g6S/QNGKJrMBHU3AN5rGjuJswfIyRDajq54FAoAgRv6oMTlu4fuhc4ozGZDKDx+4cPOF1VA5
 432d+C86RvwJX5O8CryzPYGEuTz/NJ2RJ3s8347+Gw2GA7mnxAoO/Sw9dBwAcWtqFtFnzbI4QE9
 WwZF+8cujZGMECIsyP83+jVM=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bbd723d75c734b06;
	Sun, 13 Dec 2026 21:29:33 +0000
X-Mizu-Trace-ID: bbd723d75c734b06
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v18 01/20] HID: asus: fix stale CONFIG_ACPI_PLATFORM_PROFILE reference
Date: Sun, 13 Dec 2026 21:29:03 +0000
Message-ID: <20261213212922.68817-2-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213212922.68817-1-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 699041135f75b ("platform profile: Extract the core from ACPI")
replaced CONFIG_ACPI_PLATFORM_PROFILE with the firmware-independent
CONFIG_PLATFORM_PROFILE but missed hid-asus.c. With the old symbol
undefined, the IS_REACHABLE() guards always evaluate to false, so the
Zenbook Duo Fn+F platform-profile cycling silently regressed.

Use the correct config name fixing the regression.

Fixes: 699041135f75b13af046e6d847d98f28a3311aae ("platform profile: Extract the core from ACPI")
Signed-off-by: Denis Benato <denis.benato@linux.dev>
---
 drivers/hid/hid-asus.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index ec08b3908465..e41874df5400 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -438,7 +438,7 @@ static int asus_platform_profile_cycle(struct asus_drvdata *drvdata)
 	struct asus_worker *worker = drvdata->worker;
 	struct asus_work_action *action, *pending;
 
-	if (!IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
+	if (!IS_REACHABLE(CONFIG_PLATFORM_PROFILE))
 		return 0;
 
 	guard(spinlock_irqsave)(&worker->lock);
@@ -870,7 +870,7 @@ static void asus_work(struct work_struct *work)
 		asus_kbd_wmi_fan(worker->hdev, &action->data.fan_hid_data);
 		break;
 	case PLATFORM_PROFILE_CYCLE:
-		if (!IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
+		if (!IS_REACHABLE(CONFIG_PLATFORM_PROFILE))
 			break;
 		ret = platform_profile_cycle();
 		if (ret)
-- 
2.47.3

