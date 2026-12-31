Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738749;
	b=hYLJE0sgNztemilzW8v6UiPzwvCLO2KkBMolh6BEJp7AlHoO/rpwplPVg0OKCMmHXSAU
	 i8ukVd5vc57Ljx0IhZpmJjQ4L5Jaa2OUIUF3wKFZvoWEWFse7r2tRGTCXbBhfftS6bwM0
	 wIEqFYML+vx7lb084ohICDxlGDIiPAgAQ1+vyNEfvIHj7Q0QixhapmTzQBp5qF1TdikVd
	 Ngxuc594aXiba+VKcw6Q8KXU0lZ1+qrmUdVFHAondYBdKmjKDtavS67S5kKxKQTspnGdj
	 8hVzf8Zjz30OXA1YEvvGL3UQx3bIslUtwHY+UrY9X7X8J2wPuttQPIn4ManoJlRCM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738749;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HwTTQUBeUjZ4nMok6cihlh0nj6Y4lsFlfgjC6WgqNpY=;
	b=FcZzxWZrfmvze0/nbkoua6DWBMUoa60pnWi2i8MPQ6CjHW8Xft20BZJD7mQShIKvI/r0
	 wKUmnxAplfa5uhcioTJVJfKo+EvTxLKlbR4gTk6cL3zxjrXRCIvjGoxVjsrYt2Z0BzQMK
	 Jcgy3okxjUBs86qw1XU+XsR3Y3tVJQ86NVXCWOYBKBQTrq5tVHgu5n+Bs2a0hIBVoQom2
	 WYZYUYoj46KcruER+uwmqqgih5Ful0SKcS6eA2tGnggYtgZf2xBAzRuvwsBYFFme7FOIv
	 Oon47eQnT/pRy46oF/L8eTvENxWfc7z7p4ygIkbQkCnncjavVfspoK93bVESFVwvCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sdmvgdbm;
	arc=none smtp.remote-ip=91.218.175.241
Received: from out-241.mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F32606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 17:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sdmvgdbm
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uudvwFWRxAP1cMV2NIsfdDNGOQBgf/i9Vu5sRxpNpak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798738745; v=1; x=1799343545;
 b=Sdmvgdbm72Bab86svj6jqqWpC7y2S6qDPNlU4nxD/+j0XmH8GBM43nOaax/hcdrSS1ZmAQgb
 2nk4t+tRYYBQ22/oqUK5TZe0BVtDgWLVwuDcOjfACzkNAqGaSrNKAA4aiKHvXB/M4PkOu7L4KOb
 ks3N/8ZxomveE84SVwXKQqYQ=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 39cae478ff7b903e;
	Thu, 31 Dec 2026 17:39:05 +0000
X-Mizu-Trace-ID: 39cae478ff7b903e
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: jorge.lopez2@hp.com,
	meatuni001@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>
Subject: [PATCH] MAINTAINERS, mailmap: update Muhammad Bilal's email address
Date: Fri,  1 Jan 2027 03:22:58 +0500
Message-ID: <20261231222258.78200-1-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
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

I now use my linux.dev address for kernel work. Update the HP BIOSCFG
entry and map the old address to the new one.

Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 .mailmap    | 1 +
 MAINTAINERS | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index d64d3af09c10..bfa4658f36ab 100644
--- a/.mailmap
+++ b/.mailmap
@@ -776,6 +776,7 @@ Morten Welinder <terra@gnome.org>
 Morten Welinder <welinder@anemone.rentec.com>
 Morten Welinder <welinder@darter.rentec.com>
 Morten Welinder <welinder@troll.com>
+Muhammad Bilal <muhammad.bilal@linux.dev> <meatuni001@gmail.com>
 Muhammad Usama Anjum <usama.anjum@arm.com> <musamaanjum@gmail.com>
 Muhammad Usama Anjum <usama.anjum@arm.com> <usama.anjum@collabora.com>
 Mukesh Ojha <quic_mojha@quicinc.com> <mojha@codeaurora.org>
diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..8cc74ce97145 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12327,7 +12327,7 @@ F:	drivers/hwmon/honor-fmi.c
 
 HP BIOSCFG DRIVER
 M:	Jorge Lopez <jorge.lopez2@hp.com>
-R:	Muhammad Bilal <meatuni001@gmail.com>
+R:	Muhammad Bilal <muhammad.bilal@linux.dev>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	drivers/platform/x86/hp/hp-bioscfg/
-- 
2.98.0

